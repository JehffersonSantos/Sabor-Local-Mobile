import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'pagamento2_widget.dart' show Pagamento2Widget;
import 'package:flutter/material.dart';

class Pagamento2Model extends FlutterFlowModel<Pagamento2Widget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for numerocartao widget.
  FocusNode? numerocartaoFocusNode;
  TextEditingController? numerocartaoTextController;
  String? Function(BuildContext, String?)? numerocartaoTextControllerValidator;
  // State field(s) for validade widget.
  FocusNode? validadeFocusNode;
  TextEditingController? validadeTextController;
  String? Function(BuildContext, String?)? validadeTextControllerValidator;
  // State field(s) for cvv widget.
  FocusNode? cvvFocusNode;
  TextEditingController? cvvTextController;
  String? Function(BuildContext, String?)? cvvTextControllerValidator;
  // State field(s) for nome widget.
  FocusNode? nomeFocusNode;
  TextEditingController? nomeTextController;
  String? Function(BuildContext, String?)? nomeTextControllerValidator;
  // Stores action output result for [Backend Call - API (tokenizacartao)] action in Seta widget.
  ApiCallResponse? apiResult92j;
  // Stores action output result for [Backend Call - API (criarcobranca)] action in Seta widget.
  ApiCallResponse? criarcobranca;
  // Stores action output result for [Backend Call - API (pagarcobranca)] action in Seta widget.
  ApiCallResponse? apiResultnzh;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    numerocartaoFocusNode?.dispose();
    numerocartaoTextController?.dispose();

    validadeFocusNode?.dispose();
    validadeTextController?.dispose();

    cvvFocusNode?.dispose();
    cvvTextController?.dispose();

    nomeFocusNode?.dispose();
    nomeTextController?.dispose();
  }
}
