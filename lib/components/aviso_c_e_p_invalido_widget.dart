import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'aviso_c_e_p_invalido_model.dart';
export 'aviso_c_e_p_invalido_model.dart';

class AvisoCEPInvalidoWidget extends StatefulWidget {
  const AvisoCEPInvalidoWidget({super.key});

  @override
  State<AvisoCEPInvalidoWidget> createState() => _AvisoCEPInvalidoWidgetState();
}

class _AvisoCEPInvalidoWidgetState extends State<AvisoCEPInvalidoWidget> {
  late AvisoCEPInvalidoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => AvisoCEPInvalidoModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: double.infinity,
      decoration: BoxDecoration(
        color: FlutterFlowTheme.of(context).secondaryBackground,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(8.0),
        child: Image.network(
          'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/sabor-local-versaocarrinho-mp6kk7/assets/2ub2uc7stqpw/788754a9-b5fa-4bbf-9a87-3c463067f5c8.png',
          width: double.infinity,
          height: double.infinity,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
