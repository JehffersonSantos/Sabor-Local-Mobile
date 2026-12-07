import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/flutter_flow/form_field_controller.dart';
import '/index.dart';
import 'logado_widget.dart' show LogadoWidget;
import 'package:flutter/material.dart';

class LogadoModel extends FlutterFlowModel<LogadoWidget> {
  ///  Local state fields for this page.

  String? categoriaSelecionada;

  String? textoBusca;

  ///  State fields for stateful widgets in this page.

  // Stores action output result for [Backend Call - API (buscarProduto)] action in logado widget.
  ApiCallResponse? respostaProdutos;
  // State field(s) for TextField widget.
  FocusNode? textFieldFocusNode;
  TextEditingController? textController;
  String? Function(BuildContext, String?)? textControllerValidator;
  // State field(s) for categoriaSelecionada widget.
  FormFieldController<List<String>>? categoriaSelecionadaValueController;
  String? get categoriaSelecionadaValue =>
      categoriaSelecionadaValueController?.value?.firstOrNull;
  set categoriaSelecionadaValue(String? val) =>
      categoriaSelecionadaValueController?.value = val != null ? [val] : [];

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    textFieldFocusNode?.dispose();
    textController?.dispose();
  }
}
