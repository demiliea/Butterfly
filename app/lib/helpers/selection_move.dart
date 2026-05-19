import 'package:butterfly/cubits/current_index.dart';
import 'package:butterfly/cubits/settings.dart';
import 'package:butterfly/handlers/handler.dart';

/// Whether the active hand tool should move the current selection instead of
/// panning the canvas. Only applies when the select tool is the main handler
/// (for example temporary hand while selecting).
bool shouldHandMoveSelection(CurrentIndexCubit cubit) {
  final selectHandler = cubit.fetchHandler<SelectHandler>(disableTemporary: true);
  if (selectHandler == null || !selectHandler.hasActiveSelection) {
    return false;
  }
  final handler = cubit.getHandler();
  if (handler is! HandHandler) return false;
  return handler.data.moveSelection;
}

/// Whether a two-finger gesture should move the selection instead of the canvas.
bool shouldGestureMoveSelection(
  ButterflySettings settings,
  CurrentIndexCubit cubit,
) {
  if (!settings.moveSelectionOnGesture) return false;
  final selectHandler = cubit.fetchHandler<SelectHandler>(disableTemporary: true);
  return selectHandler != null && selectHandler.hasActiveSelection;
}
