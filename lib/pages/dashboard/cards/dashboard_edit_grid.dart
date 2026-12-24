import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:statisfuel/global/available_tile.dart';
import 'package:statisfuel/i18n/strings.g.dart';
import 'package:statisfuel/pages/dashboard/cards/dashboard_card.dart';
import 'package:statisfuel/pages/dashboard/state/cubit.dart';
import 'package:statisfuel/theme/accent_color.dart';
import 'package:statisfuel/theme/app_config.dart';

const double _tileHeight = 96;
const double _gap = AppConfig.spacing * 1.5;

/// Position and size of each card in the edit grid.
Map<DashboardCardType, Rect> _slotsOf(List<DashboardCard> cards, double width) {
  final columnWidth = (width - _gap) / 2;
  final rows = dashboardRows(cards);
  return {
    for (final (rowIndex, row) in rows.indexed)
      for (final (column, card) in row.indexed)
        card.type: Rect.fromLTWH(
          column * (columnWidth + _gap),
          rowIndex * (_tileHeight + _gap),
          card.wide ? width : columnWidth,
          _tileHeight,
        ),
  };
}

/// Order of [cards] that puts [dragged] in the slot closest to [center].
///
/// Only depends on the position and on the order of the other cards, so the
/// grid never oscillates between two orders while the finger is still.
List<DashboardCard> reorderedCards(
  List<DashboardCard> cards,
  DashboardCardType dragged, {
  required Offset center,
  required double width,
}) {
  final card = cards.firstWhere((card) => card.type == dragged);
  final others = cards.where((card) => card.type != dragged).toList();
  var best = cards;
  var bestDistance = double.infinity;
  var bestRows = 0;
  for (var index = 0; index <= others.length; index++) {
    final candidate = [...others]..insert(index, card);
    final slot = _slotsOf(candidate, width)[dragged]!;
    final distance = (slot.center - center).distance;
    final rows = dashboardRows(candidate).length;
    // The same slot can be reached with several orders: the one leaving the
    // fewest empty columns is kept.
    final isSameSlot = (distance - bestDistance).abs() < 0.01;
    if (isSameSlot ? rows < bestRows : distance < bestDistance) {
      best = candidate;
      bestDistance = distance;
      bestRows = rows;
    }
  }
  return best;
}

/// Edit mode of the dashboard cards: the cards are reduced to their title,
/// in the two columns of the dashboard, to be moved, resized or removed. The
/// removed cards are listed below, to be added back.
class DashboardEditGrid extends StatefulWidget {
  final List<DashboardCard> cards;

  const DashboardEditGrid({super.key, required this.cards});

  @override
  State<DashboardEditGrid> createState() => _DashboardEditGridState();
}

class _DashboardEditGridState extends State<DashboardEditGrid> {
  final _gridKey = GlobalKey();

  /// Order displayed during a drag; saved when the card is dropped.
  List<DashboardCard>? _draggedOrder;
  DashboardCardType? _dragged;

  /// Position of the finger inside the dragged tile, and on the screen.
  Offset _anchor = Offset.zero;
  Offset _pointer = Offset.zero;
  EdgeDraggingAutoScroller? _autoScroller;

  List<DashboardCard> get _cards => _draggedOrder ?? widget.cards;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _autoScroller?.stopAutoScroll();
    final scrollable = Scrollable.maybeOf(context);
    _autoScroller = scrollable == null
        ? null
        : EdgeDraggingAutoScroller(
            scrollable,
            velocityScalar: 50,
            // The grid moves under the finger.
            onScrollViewScrolled: _onDragMoved,
          );
  }

  @override
  void dispose() {
    _autoScroller?.stopAutoScroll();
    super.dispose();
  }

  void _onDragStarted(DashboardCardType type) {
    HapticFeedback.mediumImpact();
    setState(() {
      _dragged = type;
      _draggedOrder = widget.cards;
    });
  }

  void _onDragMoved() {
    final dragged = _dragged;
    final grid = _gridKey.currentContext?.findRenderObject() as RenderBox?;
    if (!mounted || dragged == null || grid == null) {
      return;
    }
    final width = grid.size.width;
    final size = _slotsOf(_cards, width)[dragged]!.size;
    final topLeft = _pointer - _anchor;
    final order = reorderedCards(
      _cards,
      dragged,
      center: grid.globalToLocal(topLeft) + size.center(Offset.zero),
      width: width,
    );
    if (order.indexWhere((card) => card.type == dragged) !=
        _cards.indexWhere((card) => card.type == dragged)) {
      setState(() => _draggedOrder = order);
    }
    _autoScroller?.startAutoScrollIfNecessary(topLeft & size);
  }

  void _onDragEnded() {
    _autoScroller?.stopAutoScroll();
    final order = _draggedOrder;
    if (order == null) {
      return;
    }
    // Saved first: the grid already has the new order when rebuilt.
    context.read<DashboardCubit>().setCards(order);
    setState(() {
      _dragged = null;
      _draggedOrder = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final available = [
      for (final type in DashboardCardType.values)
        if (!widget.cards.any((card) => card.type == type)) type,
    ];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: _gap,
      children: [
        Text(t.dashboard.edit.cards, style: textTheme.displaySmall),
        Text(
          widget.cards.isEmpty
              ? t.dashboard.edit.empty
              : t.dashboard.edit.cardsHint,
          style: textTheme.bodyMedium,
        ),
        LayoutBuilder(
          builder: (context, constraints) => _buildGrid(constraints.maxWidth),
        ),
        Text(t.dashboard.edit.available, style: textTheme.displaySmall),
        if (available.isEmpty)
          Text(t.dashboard.edit.allAdded, style: textTheme.bodyMedium),
        for (final type in available)
          AvailableTile(
            icon: type.icon,
            title: type.title,
            onAdd: () => context.read<DashboardCubit>().addCard(type),
          ),
      ],
    );
  }

  Widget _buildGrid(double width) {
    final slots = _slotsOf(_cards, width);
    final rowCount = dashboardRows(_cards).length;
    return SizedBox(
      key: _gridKey,
      width: width,
      height: rowCount == 0 ? 0 : rowCount * (_tileHeight + _gap) - _gap,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Always in the same order, so that moving a card only changes its
          // position (and does not interrupt the drag).
          for (final type in DashboardCardType.values)
            if (slots[type] case final slot?)
              AnimatedPositioned.fromRect(
                key: ValueKey(type),
                duration: const Duration(milliseconds: 200),
                curve: Curves.easeOut,
                rect: slot,
                child: _buildTile(
                  _cards.firstWhere((card) => card.type == type),
                  slot.size,
                ),
              ),
        ],
      ),
    );
  }

  /// Dragged immediately from its handle, or after a long press anywhere
  /// else.
  Widget _buildTile(DashboardCard card, Size size) {
    return Builder(
      builder: (tileContext) {
        Offset anchorOf(Object _, BuildContext __, Offset position) {
          final tile = tileContext.findRenderObject()! as RenderBox;
          _pointer = position;
          return _anchor = tile.globalToLocal(position);
        }

        void onUpdate(DragUpdateDetails details) {
          _pointer = details.globalPosition;
          _onDragMoved();
        }

        final feedback = SizedBox.fromSize(
          size: size,
          child: Material(
            type: MaterialType.transparency,
            child: _CardTile(card: card, isLifted: true),
          ),
        );
        final maxDrags = _dragged == null ? 1 : 0;

        return LongPressDraggable<DashboardCardType>(
          maxSimultaneousDrags: maxDrags,
          dragAnchorStrategy: anchorOf,
          onDragStarted: () => _onDragStarted(card.type),
          onDragUpdate: onUpdate,
          onDragEnd: (_) => _onDragEnded(),
          hapticFeedbackOnStart: false,
          feedback: feedback,
          child: Opacity(
            opacity: _dragged == card.type ? 0.3 : 1,
            child: _CardTile(
              card: card,
              handleBuilder: (handle) => Draggable<DashboardCardType>(
                maxSimultaneousDrags: maxDrags,
                dragAnchorStrategy: anchorOf,
                onDragStarted: () => _onDragStarted(card.type),
                onDragUpdate: onUpdate,
                onDragEnd: (_) => _onDragEnded(),
                feedback: feedback,
                child: handle,
              ),
            ),
          ),
        );
      },
    );
  }
}

class _CardTile extends StatelessWidget {
  final DashboardCard card;

  /// Follows the finger, above the other cards.
  final bool isLifted;
  final Widget Function(Widget handle)? handleBuilder;

  const _CardTile({
    required this.card,
    this.isLifted = false,
    this.handleBuilder,
  });

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final accent = accentColorOf(context);
    final cubit = isLifted ? null : context.read<DashboardCubit>();
    const handle = SizedBox.square(
      dimension: 40,
      child: Icon(Icons.drag_handle),
    );
    return Container(
      decoration: BoxDecoration(
        color: scheme.surfaceContainerLow,
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        border: Border.all(
          color: isLifted ? accent : scheme.onSurface.withValues(alpha: 0.12),
        ),
      ),
      padding: const EdgeInsets.only(left: AppConfig.padding),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            children: [
              Icon(card.type.icon, size: 20, color: accent),
              const Spacer(),
              _button(
                icon: card.wide ? Icons.close_fullscreen : Icons.open_in_full,
                tooltip: card.wide
                    ? t.dashboard.edit.shrink
                    : t.dashboard.edit.expand,
                onPressed: () => cubit?.toggleCardSize(card.type),
              ),
              _button(
                icon: Icons.delete_outline,
                tooltip: t.dashboard.edit.remove,
                onPressed: () => cubit?.removeCard(card.type),
              ),
            ],
          ),
          Row(
            children: [
              Expanded(
                child: Text(
                  card.type.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context)
                      .textTheme
                      .bodyMedium
                      ?.copyWith(height: 1.2),
                ),
              ),
              handleBuilder?.call(handle) ?? handle,
            ],
          ),
        ],
      ),
    );
  }

  Widget _button({
    required IconData icon,
    required String tooltip,
    required VoidCallback onPressed,
  }) {
    return IconButton(
      onPressed: onPressed,
      // No tooltip on the lifted tile, drawn above the page.
      tooltip: isLifted ? null : tooltip,
      icon: Icon(icon, size: 18),
      padding: EdgeInsets.zero,
      style: IconButton.styleFrom(
        fixedSize: const Size.square(40),
        minimumSize: const Size.square(40),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
    );
  }
}
