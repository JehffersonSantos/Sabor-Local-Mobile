import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'login_widget.dart' show LoginWidget;
import 'package:flutter/material.dart';

class LoginModel extends FlutterFlowModel<LoginWidget> {
  ///  State fields for stateful widgets in this page.

  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  // State field(s) for email_TF widget.
  FocusNode? emailTFFocusNode;
  TextEditingController? emailTFTextController;
  String? Function(BuildContext, String?)? emailTFTextControllerValidator;
  // State field(s) for senha_TF widget.
  late FocusNode senhaTFPasswordVisibilityFocusNode;
  FocusNode? senhaTFFocusNode;
  TextEditingController? senhaTFTextController;
  late bool senhaTFVisibility;
  String? Function(BuildContext, String?)? senhaTFTextControllerValidator;
  // Stores action output result for [Backend Call - API (FazerLogin)] action in buttonEntrar widget.
  ApiCallResponse? fazerLoginResultado;
  // Stores action output result for [Backend Call - API (pegarDadosCliente)] action in buttonEntrar widget.
  ApiCallResponse? respostaCliente;
  // Stores action output result for [Backend Call - API (pegarDadosUsuario)] action in buttonEntrar widget.
  ApiCallResponse? respostaUsuario;

  @override
  void initState(BuildContext context) {
    senhaTFPasswordVisibilityFocusNode = FocusNode();
    senhaTFVisibility = false;
  }

  @override
  void dispose() {
    emailTFFocusNode?.dispose();
    emailTFTextController?.dispose();

    senhaTFFocusNode?.dispose();
    senhaTFTextController?.dispose();
    senhaTFPasswordVisibilityFocusNode.dispose();
  }
}
