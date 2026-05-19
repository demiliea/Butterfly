part of '../selection.dart';

class HandSelection extends ToolSelection<HandTool> {
  HandSelection(super.selected);

  @override
  List<Widget> buildProperties(BuildContext context) {
    return [
      ...super.buildProperties(context),
      CheckboxListTile(
        value: selected.first.moveSelection,
        title: Text(AppLocalizations.of(context).moveSelectionWithHand),
        subtitle: Text(
          AppLocalizations.of(context).moveSelectionWithHandDescription,
        ),
        onChanged: (value) => update(
          context,
          selected
              .map(
                (e) => e.copyWith(
                  moveSelection: value ?? selected.first.moveSelection,
                ),
              )
              .toList(),
        ),
      ),
    ];
  }

  @override
  Selection insert(dynamic element) {
    if (element is HandTool) {
      return HandSelection([...selected, element]);
    }
    return super.insert(element);
  }
}
