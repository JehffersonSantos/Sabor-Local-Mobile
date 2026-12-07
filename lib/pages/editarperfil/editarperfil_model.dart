import '/flutter_flow/flutter_flow_util.dart';
import 'editarperfil_widget.dart' show EditarperfilWidget;
import 'package:flutter/material.dart';

class EditarperfilModel extends FlutterFlowModel<EditarperfilWidget> {
  ///  State fields for stateful widgets in this page.

  // State field(s) for campoEmail widget.
  FocusNode? campoEmailFocusNode1;
  TextEditingController? campoEmailTextController1;
  String? Function(BuildContext, String?)? campoEmailTextController1Validator;
  // State field(s) for campoEmail widget.
  FocusNode? campoEmailFocusNode2;
  TextEditingController? campoEmailTextController2;
  String? Function(BuildContext, String?)? campoEmailTextController2Validator;
  // State field(s) for campoTelefone widget.
  FocusNode? campoTelefoneFocusNode;
  TextEditingController? campoTelefoneTextController;
  String? Function(BuildContext, String?)? campoTelefoneTextControllerValidator;
  // State field(s) for campoCPF widget.
  FocusNode? campoCPFFocusNode;
  TextEditingController? campoCPFTextController;
  String? Function(BuildContext, String?)? campoCPFTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    campoEmailFocusNode1?.dispose();
    campoEmailTextController1?.dispose();

    campoEmailFocusNode2?.dispose();
    campoEmailTextController2?.dispose();

    campoTelefoneFocusNode?.dispose();
    campoTelefoneTextController?.dispose();

    campoCPFFocusNode?.dispose();
    campoCPFTextController?.dispose();
  }
}
