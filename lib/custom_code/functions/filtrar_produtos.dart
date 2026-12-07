import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/schema/structs/index.dart';
import '/flutter_flow/ff_builtin_enums.dart';

List<dynamic> filtrarProdutos(
  List<dynamic> produtos,
  String categoria,
  String busca,
) {
  final textoBusca = busca.trim().toLowerCase();
  final categoriaAtual = categoria.trim().toLowerCase();

  return produtos.where((produto) {
    if (produto is! Map) return false;

    final nomeProduto = (produto['nome'] ?? '').toString().toLowerCase();

    final categoriaProduto =
        (produto['categoria'] ?? '').toString().toLowerCase();

    final categoriaValida = categoriaAtual == 'todos' ||
        categoriaAtual.isEmpty ||
        categoriaProduto == categoriaAtual;

    final nomeValido = textoBusca.isEmpty || nomeProduto.contains(textoBusca);

    return categoriaValida && nomeValido;
  }).toList();
}
