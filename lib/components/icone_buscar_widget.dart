import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'icone_buscar_model.dart';
export 'icone_buscar_model.dart';

class IconeBuscarWidget extends StatefulWidget {
  const IconeBuscarWidget({super.key});

  @override
  State<IconeBuscarWidget> createState() => _IconeBuscarWidgetState();
}

class _IconeBuscarWidgetState extends State<IconeBuscarWidget> {
  late IconeBuscarModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => IconeBuscarModel());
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
          'https://storage.googleapis.com/flutterflow-io-6f20.appspot.com/projects/sabor-local-versao-pagina-logado-z9cv74/assets/xmr4mrmwj6sy/Novo_Projeto_(15).png',
          width: 200.0,
          height: 200.0,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}
