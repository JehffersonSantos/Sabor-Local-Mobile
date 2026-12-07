import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'item_selecionado_widget.dart' show ItemSelecionadoWidget;
import 'package:flutter/material.dart';

class ItemSelecionadoModel extends FlutterFlowModel<ItemSelecionadoWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for campoPreferencia widget.
  FocusNode? campoPreferenciaFocusNode;
  TextEditingController? campoPreferenciaTextController;
  String? Function(BuildContext, String?)?
      campoPreferenciaTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    campoPreferenciaFocusNode?.dispose();
    campoPreferenciaTextController?.dispose();
  }
}
