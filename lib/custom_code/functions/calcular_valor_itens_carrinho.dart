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

double calcularValorItensCarrinho(List<dynamic> itens) {
  double total = 0.0;

  for (final item in itens) {
    if (item is! Map) continue;

    final preco = item['preco'];
    final quantidade = item['quantidade'];

    final valor = preco is num
        ? preco.toDouble()
        : double.tryParse(preco?.toString() ?? '') ?? 0.0;

    final unidades = quantidade is num
        ? quantidade.toInt()
        : int.tryParse(quantidade?.toString() ?? '') ?? 0;

    total += valor * unidades;
  }

  return total;
}
