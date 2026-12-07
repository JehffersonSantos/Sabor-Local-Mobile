import '/backend/api_requests/api_calls.dart';
import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'cadastropag2_widget.dart' show Cadastropag2Widget;
import 'package:flutter/material.dart';

class Cadastropag2Model extends FlutterFlowModel<Cadastropag2Widget> {
  ///  State fields for stateful widgets in this page.

  final formKey1 = GlobalKey<FormState>();
  final formKey2 = GlobalKey<FormState>();
  // State field(s) for CEP_TF widget.
  FocusNode? cepTfFocusNode;
  TextEditingController? cepTfTextController;
  String? Function(BuildContext, String?)? cepTfTextControllerValidator;
  String? _cepTfTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '⌂ CEP: is required';
    }

    if (val.length < 8) {
      return 'Requires at least 8 characters.';
    }
    if (val.length > 8) {
      return 'Maximum 8 characters allowed, currently ${val.length}.';
    }

    return null;
  }

  // Stores action output result for [Backend Call - API (buscaCEP)] action in CEP_TF widget.
  ApiCallResponse? respdaContaViaCep;
  // State field(s) for Logradouro_TF widget.
  FocusNode? logradouroTFFocusNode;
  TextEditingController? logradouroTFTextController;
  String? Function(BuildContext, String?)? logradouroTFTextControllerValidator;
  // State field(s) for Numero_TF widget.
  FocusNode? numeroTFFocusNode;
  TextEditingController? numeroTFTextController;
  String? Function(BuildContext, String?)? numeroTFTextControllerValidator;
  String? _numeroTFTextControllerValidator(BuildContext context, String? val) {
    if (val == null || val.isEmpty) {
      return '▤ Numero: is required';
    }

    return null;
  }

  // State field(s) for Bairro_TF widget.
  FocusNode? bairroTFFocusNode;
  TextEditingController? bairroTFTextController;
  String? Function(BuildContext, String?)? bairroTFTextControllerValidator;
  // State field(s) for UF_TF widget.
  FocusNode? ufTfFocusNode;
  TextEditingController? ufTfTextController;
  String? Function(BuildContext, String?)? ufTfTextControllerValidator;
  // State field(s) for COMPLEMENTO_TF widget.
  FocusNode? complementoTfFocusNode;
  TextEditingController? complementoTfTextController;
  String? Function(BuildContext, String?)? complementoTfTextControllerValidator;
  // State field(s) for Cidade widget.
  FocusNode? cidadeFocusNode;
  TextEditingController? cidadeTextController;
  String? Function(BuildContext, String?)? cidadeTextControllerValidator;
  // Stores action output result for [Validate Form] action in SeguirButton widget.
  bool? campos;
  // Stores action output result for [Backend Call - API (apiCadastrarEndereco)] action in SeguirButton widget.
  ApiCallResponse? apiResultg0e;

  @override
  void initState(BuildContext context) {
    cepTfTextControllerValidator = _cepTfTextControllerValidator;
    numeroTFTextControllerValidator = _numeroTFTextControllerValidator;
  }

  @override
  void dispose() {
    cepTfFocusNode?.dispose();
    cepTfTextController?.dispose();

    logradouroTFFocusNode?.dispose();
    logradouroTFTextController?.dispose();

    numeroTFFocusNode?.dispose();
    numeroTFTextController?.dispose();

    bairroTFFocusNode?.dispose();
    bairroTFTextController?.dispose();

    ufTfFocusNode?.dispose();
    ufTfTextController?.dispose();

    complementoTfFocusNode?.dispose();
    complementoTfTextController?.dispose();

    cidadeFocusNode?.dispose();
    cidadeTextController?.dispose();
  }
}
