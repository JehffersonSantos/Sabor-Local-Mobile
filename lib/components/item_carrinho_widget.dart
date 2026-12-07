import '/flutter_flow/ff_builtin_enums.dart';
import '/flutter_flow/flutter_flow_count_controller.dart';
import '/flutter_flow/flutter_flow_icon_button.dart';
import '/flutter_flow/flutter_flow_theme.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'item_carrinho_model.dart';
export 'item_carrinho_model.dart';

class ItemCarrinhoWidget extends StatefulWidget {
  const ItemCarrinhoWidget({
    super.key,
    required this.dadosProduto,
    this.parameter1,
    this.parameter2,
    this.parameter3,
    required this.parameter4,
    required this.indiceCarrinho,
    this.observacaoTexto,
  });

  final dynamic dadosProduto;
  final dynamic parameter1;
  final dynamic parameter2;
  final dynamic parameter3;

  /// quantidadeItens
  final dynamic parameter4;

  final int? indiceCarrinho;
  final String? observacaoTexto;

  @override
  State<ItemCarrinhoWidget> createState() => _ItemCarrinhoWidgetState();
}

class _ItemCarrinhoWidgetState extends State<ItemCarrinhoWidget> {
  late ItemCarrinhoModel _model;

  @override
  void setState(VoidCallback callback) {
    super.setState(callback);
    _model.onUpdate();
  }

  @override
  void initState() {
    super.initState();
    _model = createModel(context, () => ItemCarrinhoModel());
  }

  @override
  void dispose() {
    _model.maybeDispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 0.0, 4.0),
      child: Container(
        width: double.infinity,
        height: 80.0,
        decoration: BoxDecoration(
          color: Color(0xFFFFF8ED),
          border: Border.all(
            color: FlutterFlowTheme.of(context).accent3,
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.max,
          crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
          textBaseline: TextBaseline.alphabetic,
          children: [
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(0.0, 0.0, 8.0, 0.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(0.0),
                child: Image.network(
                  getJsonField(
                    widget.dadosProduto,
                    r'''$.url_imagem''',
                  ).toString(),
                  width: 80.0,
                  height: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
            ),
            Flexible(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment:
                    (FFMainAxisAlignment.spaceEvenly).flutterValue,
                crossAxisAlignment: (FFCrossAxisAlignment.center).flutterValue,
                textBaseline: TextBaseline.alphabetic,
                children: [
                  Text(
                    getJsonField(
                      widget.dadosProduto,
                      r'''$.nome''',
                    ).toString(),
                    textAlign: TextAlign.center,
                    style: FlutterFlowTheme.of(context).bodyMedium.override(
                          font: GoogleFonts.inter(
                            fontWeight: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .fontStyle,
                          ),
                          color: FlutterFlowTheme.of(context).tertiary,
                          fontSize: 14.0,
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .bodyMedium
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).bodyMedium.fontStyle,
                        ),
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment:
                        (FFMainAxisAlignment.center).flutterValue,
                    children: [
                      if (widget.observacaoTexto != '')
                        InkWell(
                          splashColor: Colors.transparent,
                          focusColor: Colors.transparent,
                          hoverColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          onTap: () async {
                            await showDialog(
                              context: context,
                              builder: (alertDialogContext) {
                                return AlertDialog(
                                  title: Text('Preferencia do Cliente'),
                                  content: Text(widget.observacaoTexto!),
                                  actions: [
                                    TextButton(
                                      onPressed: () =>
                                          Navigator.pop(alertDialogContext),
                                      child: Text('Ok'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          child: Text(
                            'Com Preferência',
                            style: FlutterFlowTheme.of(context)
                                .bodyMedium
                                .override(
                                  font: GoogleFonts.inter(
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                                  color: Colors.black,
                                  fontSize: 12.0,
                                  letterSpacing: 0.0,
                                  fontWeight: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontWeight,
                                  fontStyle: FlutterFlowTheme.of(context)
                                      .bodyMedium
                                      .fontStyle,
                                ),
                          ),
                        ),
                      if (widget.observacaoTexto == '')
                        Text(
                          'Sem Preferência',
                          style:
                              FlutterFlowTheme.of(context).bodyMedium.override(
                                    font: GoogleFonts.inter(
                                      fontWeight: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontWeight,
                                      fontStyle: FlutterFlowTheme.of(context)
                                          .bodyMedium
                                          .fontStyle,
                                    ),
                                    color: Colors.black,
                                    fontSize: 12.0,
                                    letterSpacing: 0.0,
                                    fontWeight: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontWeight,
                                    fontStyle: FlutterFlowTheme.of(context)
                                        .bodyMedium
                                        .fontStyle,
                                  ),
                        ),
                      if (widget.observacaoTexto != '')
                        Icon(
                          Icons.message_sharp,
                          color: Colors.black,
                          size: 10.0,
                        ),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.max,
                    mainAxisAlignment:
                        (FFMainAxisAlignment.center).flutterValue,
                    children: [
                      Text(
                        'R\$',
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Colors.black,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                      Text(
                        (double preco, int quantidade) {
                          return (preco * quantidade)
                              .toStringAsFixed(2)
                              .replaceAll('.', ',');
                        }(
                            getJsonField(
                              widget.dadosProduto,
                              r'''$.preco''',
                            ),
                            getJsonField(
                              widget.dadosProduto,
                              r'''$.quantidade''',
                            )),
                        style: FlutterFlowTheme.of(context).bodyMedium.override(
                              font: GoogleFonts.inter(
                                fontWeight: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontWeight,
                                fontStyle: FlutterFlowTheme.of(context)
                                    .bodyMedium
                                    .fontStyle,
                              ),
                              color: Colors.black,
                              letterSpacing: 0.0,
                              fontWeight: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontWeight,
                              fontStyle: FlutterFlowTheme.of(context)
                                  .bodyMedium
                                  .fontStyle,
                            ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsetsDirectional.fromSTEB(8.0, 0.0, 8.0, 0.0),
              child: Container(
                width: 100.0,
                height: 40.0,
                decoration: BoxDecoration(
                  color: Color(0xFFE6D6C8),
                  borderRadius: BorderRadius.circular(8.0),
                  shape: BoxShape.rectangle,
                ),
                child: FlutterFlowCountController(
                  decrementIconBuilder: (enabled) => Icon(
                    Icons.remove_rounded,
                    color: enabled
                        ? FlutterFlowTheme.of(context).secondaryText
                        : FlutterFlowTheme.of(context).alternate,
                    size: 24.0,
                  ),
                  incrementIconBuilder: (enabled) => Icon(
                    Icons.add_rounded,
                    color: enabled
                        ? FlutterFlowTheme.of(context).primary
                        : FlutterFlowTheme.of(context).alternate,
                    size: 24.0,
                  ),
                  countBuilder: (count) => Text(
                    count.toString(),
                    style: FlutterFlowTheme.of(context).titleLarge.override(
                          font: GoogleFonts.interTight(
                            fontWeight: FlutterFlowTheme.of(context)
                                .titleLarge
                                .fontWeight,
                            fontStyle: FlutterFlowTheme.of(context)
                                .titleLarge
                                .fontStyle,
                          ),
                          letterSpacing: 0.0,
                          fontWeight: FlutterFlowTheme.of(context)
                              .titleLarge
                              .fontWeight,
                          fontStyle:
                              FlutterFlowTheme.of(context).titleLarge.fontStyle,
                        ),
                  ),
                  count: _model.countControllerValue ??= getJsonField(
                    widget.dadosProduto,
                    r'''$.quantidade''',
                  ),
                  updateCount: (count) async {
                    safeSetState(() => _model.countControllerValue = count);
                    FFAppState().updateItensCarrinhoAtIndex(
                      widget.indiceCarrinho!,
                      (_) => <String, dynamic>{
                        'id': getJsonField(
                          widget.dadosProduto,
                          r'''$.id''',
                        ),
                        'nome': getJsonField(
                          widget.dadosProduto,
                          r'''$.nome''',
                        ),
                        'preco': getJsonField(
                          widget.dadosProduto,
                          r'''$.preco''',
                        ),
                        'url_imagem': getJsonField(
                          widget.dadosProduto,
                          r'''$.url_imagem''',
                        ),
                        'preferencia': getJsonField(
                          widget.dadosProduto,
                          r'''$.preferencia''',
                        ),
                        'quantidade': _model.countControllerValue,
                      },
                    );
                    _model.updatePage(() {});
                  },
                  stepSize: 1,
                  minimum: 1,
                  contentPadding:
                      EdgeInsetsDirectional.fromSTEB(12.0, 0.0, 12.0, 0.0),
                ),
              ),
            ),
            Align(
              alignment: AlignmentDirectional(0.88, -0.4),
              child: Padding(
                padding: EdgeInsetsDirectional.fromSTEB(0.0, 16.0, 6.0, 0.0),
                child: FlutterFlowIconButton(
                  borderRadius: 20.0,
                  buttonSize: 30.0,
                  fillColor: FlutterFlowTheme.of(context).tertiary,
                  icon: Icon(
                    Icons.restore_from_trash,
                    color: FlutterFlowTheme.of(context).info,
                    size: 15.0,
                  ),
                  onPressed: () async {
                    FFAppState().removeAtIndexFromItensCarrinho(
                        widget.indiceCarrinho!);
                    FFAppState().update(() {});
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
