import 'package:flutter/material.dart'
    show ChangeNotifier, Color, Colors, VoidCallback;
import 'package:shared_preferences/shared_preferences.dart';
import 'flutter_flow/flutter_flow_util.dart';
import 'dart:convert';

class FFAppState extends ChangeNotifier {
  static FFAppState _instance = FFAppState._internal();

  factory FFAppState() {
    return _instance;
  }

  FFAppState._internal();

  static void reset() {
    _instance = FFAppState._internal();
  }

  Future initializePersistedState() async {
    prefs = await SharedPreferences.getInstance();
    _safeInit(() {
      _itensCarrinho = prefs.getStringList('ff_itensCarrinho')?.map((x) {
            try {
              return jsonDecode(x);
            } catch (e) {
              print("Can't decode persisted json. Error: $e.");
              return {};
            }
          }).toList() ??
          _itensCarrinho;
    });
  }

  void update(VoidCallback callback) {
    callback();
    notifyListeners();
  }

  late SharedPreferences prefs;

  List<dynamic> _listaProdutos = [];
  List<dynamic> get listaProdutos => _listaProdutos;
  set listaProdutos(List<dynamic> value) {
    _listaProdutos = value;
  }

  void addToListaProdutos(dynamic value) {
    listaProdutos.add(value);
  }

  void removeFromListaProdutos(dynamic value) {
    listaProdutos.remove(value);
  }

  void removeAtIndexFromListaProdutos(int index) {
    listaProdutos.removeAt(index);
  }

  void updateListaProdutosAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    listaProdutos[index] = updateFn(_listaProdutos[index]);
  }

  void insertAtIndexInListaProdutos(int index, dynamic value) {
    listaProdutos.insert(index, value);
  }

  /// Lista de itens do carrinho
  List<dynamic> _itensCarrinho = [];
  List<dynamic> get itensCarrinho => _itensCarrinho;
  set itensCarrinho(List<dynamic> value) {
    _itensCarrinho = value;
    prefs.setStringList(
        'ff_itensCarrinho', value.map((x) => jsonEncode(x)).toList());
  }

  void addToItensCarrinho(dynamic value) {
    itensCarrinho.add(value);
    prefs.setStringList(
        'ff_itensCarrinho', _itensCarrinho.map((x) => jsonEncode(x)).toList());
  }

  void removeFromItensCarrinho(dynamic value) {
    itensCarrinho.remove(value);
    prefs.setStringList(
        'ff_itensCarrinho', _itensCarrinho.map((x) => jsonEncode(x)).toList());
  }

  void removeAtIndexFromItensCarrinho(int index) {
    itensCarrinho.removeAt(index);
    prefs.setStringList(
        'ff_itensCarrinho', _itensCarrinho.map((x) => jsonEncode(x)).toList());
  }

  void updateItensCarrinhoAtIndex(
    int index,
    dynamic Function(dynamic) updateFn,
  ) {
    itensCarrinho[index] = updateFn(_itensCarrinho[index]);
    prefs.setStringList(
        'ff_itensCarrinho', _itensCarrinho.map((x) => jsonEncode(x)).toList());
  }

  void insertAtIndexInItensCarrinho(int index, dynamic value) {
    itensCarrinho.insert(index, value);
    prefs.setStringList(
        'ff_itensCarrinho', _itensCarrinho.map((x) => jsonEncode(x)).toList());
  }

  /// salva o token de login
  String _authtoken = '';
  String get authtoken => _authtoken;
  set authtoken(String value) {
    _authtoken = value;
  }

  /// Identificar o registro na tabela CLIENTE
  int _clienteID = 0;
  int get clienteID => _clienteID;
  set clienteID(int value) {
    _clienteID = value;
  }

  /// Identificar o usuário na tabela user
  int _userID = 0;
  int get userID => _userID;
  set userID(int value) {
    _userID = value;
  }

  String _nomeCliente = '';
  String get nomeCliente => _nomeCliente;
  set nomeCliente(String value) {
    _nomeCliente = value;
  }

  String _idtransacao = '';
  String get idtransacao => _idtransacao;
  set idtransacao(String value) {
    _idtransacao = value;
  }

  /// Só o primeiro nome do cliente
  String _primeiroNome = '';
  String get primeiroNome => _primeiroNome;
  set primeiroNome(String value) {
    _primeiroNome = value;
  }

  String _emailCliente = '';
  String get emailCliente => _emailCliente;
  set emailCliente(String value) {
    _emailCliente = value;
  }

  String _telefoneCliente = '';
  String get telefoneCliente => _telefoneCliente;
  set telefoneCliente(String value) {
    _telefoneCliente = value;
  }

  String _cpfCliente = '';
  String get cpfCliente => _cpfCliente;
  set cpfCliente(String value) {
    _cpfCliente = value;
  }
}

void _safeInit(Function() initializeField) {
  try {
    initializeField();
  } catch (_) {}
}

Future _safeInitAsync(Function() initializeField) async {
  try {
    await initializeField();
  } catch (_) {}
}
