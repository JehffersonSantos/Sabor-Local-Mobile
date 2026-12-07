import 'dart:convert';
import '../schema/structs/index.dart';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart' show Color, DateTimeRange;
// Redundant when the data-type schema export already re-exports it.
// ignore: unnecessary_import
import 'package:from_css_color/from_css_color.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'api_manager.dart';

export 'api_manager.dart' show ApiCallResponse;

const _kPrivateApiFunctionName = 'ffPrivateApiCall';

class BuscaCEPCall {
  static Future<ApiCallResponse> call({
    String? cep = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'buscaCEP',
      apiUrl: 'viacep.com.br/ws/${cep}/json/',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? rua(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.logradouro''',
      ));
  static String? bairro(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.bairro''',
      ));
  static String? cidade(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.localidade''',
      ));
  static String? uf(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.uf''',
      ));
}

class ApiCadastraClienteCall {
  static Future<ApiCallResponse> call({
    String? nome = '',
    String? email = '',
    String? cpf = '',
    String? telefone = '',
    String? senha = '',
  }) async {
    final ffApiRequestBody = '''
{
  "nome": ${nome == null ? 'null' : '"${escapeStringForJson(nome)}"'},
  "celular": ${telefone == null ? 'null' : '"${escapeStringForJson(telefone)}"'},
  "cpf": ${cpf == null ? 'null' : '"${escapeStringForJson(cpf)}"'},
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'},
  "senha": ${senha == null ? 'null' : '"${escapeStringForJson(senha)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'apiCadastraCliente',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:2SCd6T4a/cadastra_Cliente',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? cliente(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.id''',
      ));
}

class ApiEncaminharCodigoValidacaoCall {
  static Future<ApiCallResponse> call({
    String? email = '',
  }) async {
    final ffApiRequestBody = '''
{
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'apiEncaminharCodigoValidacao',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:2SCd6T4a/SendGrid_Email',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiCadastrarEnderecoCall {
  static Future<ApiCallResponse> call({
    String? logradouro = '',
    String? numero = '',
    int? clienteId,
    String? cep = '',
    String? bairro = '',
    String? complemento = '',
    String? referencia = '',
    String? cidade = '',
    String? estado = '',
    bool? padrao,
  }) async {
    final ffApiRequestBody = '''
{
  "logradouro": ${logradouro == null ? 'null' : '"${escapeStringForJson(logradouro)}"'},
  "numero": ${numero == null ? 'null' : '"${escapeStringForJson(numero)}"'},
  "cliente_id": ${clienteId},
  "cep": ${cep == null ? 'null' : '"${escapeStringForJson(cep)}"'},
  "bairro": ${bairro == null ? 'null' : '"${escapeStringForJson(bairro)}"'},
  "complemento": ${complemento == null ? 'null' : '"${escapeStringForJson(complemento)}"'},
  "referencia": ${referencia == null ? 'null' : '"${escapeStringForJson(referencia)}"'},
  "cidade": " ${escapeStringForJson(cidade)}",
  "estado": ${estado == null ? 'null' : '"${escapeStringForJson(estado)}"'},
  "padrao": ${padrao}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'apiCadastrarEndereco',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:2SCd6T4a/salvaEndereco',
      callType: ApiCallType.POST,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ValidacpfcadastradoCall {
  static Future<ApiCallResponse> call({
    String? cpf = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'validacpfcadastrado',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:2SCd6T4a/verifica_cpf',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'cpf': cpf,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic naocastrado(dynamic response) => getJsonField(
        response,
        r'''$''',
      );
}

class ValidotpCall {
  static Future<ApiCallResponse> call({
    String? otp = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'validotp',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:2SCd6T4a/valida_otp',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'otp': otp,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static dynamic otp(dynamic response) => getJsonField(
        response,
        r'''$''',
      );
}

class DeletarUserCall {
  static Future<ApiCallResponse> call({
    int? id,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'deletarUser',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:Rq2tL_uj/user/${id}',
      callType: ApiCallType.DELETE,
      headers: {},
      params: {
        'id': id,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class DeletaclienteCall {
  static Future<ApiCallResponse> call({
    int? clienteId,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'deletacliente',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:Rq2tL_uj/cliente/${clienteId}',
      callType: ApiCallType.DELETE,
      headers: {},
      params: {
        'cliente_id': clienteId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class VerificaUserCall {
  static Future<ApiCallResponse> call({
    String? id = '',
  }) async {
    final ffApiRequestBody = '''
{
  "id":${id == null ? 'null' : '"${escapeStringForJson(id)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'verificaUser',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:2SCd6T4a/verifica_user',
      callType: ApiCallType.PATCH,
      headers: {},
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class BuscarProdutoCall {
  static Future<ApiCallResponse> call({
    String? nome = '',
    String? descricao = '',
    int? quantidadeDisponivel,
    int? preco,
    bool? precisaProduzir,
    String? categoria = '',
    String? urlImagem = '',
    String? imagem = '',
    String? busca = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'buscarProduto',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:Rq2tL_uj/produto',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'categoria': categoria,
        'busca': busca,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static List? todosProdutos(dynamic response) => getJsonField(
        response,
        r'''$[:]''',
        true,
      ) as List?;
}

class PegarProdutoCall {
  static Future<ApiCallResponse> call({
    String? produtoId = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'pegarProduto',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:Rq2tL_uj/produto/${produtoId}',
      callType: ApiCallType.GET,
      headers: {},
      params: {},
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? idProduto(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.id''',
      ));
  static String? nomeProduto(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.nome''',
      ));
  static String? descricaoProduto(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.descricao''',
      ));
  static double? precoProduto(dynamic response) =>
      castToType<double>(getJsonField(
        response,
        r'''$.preco''',
      ));
  static String? categoriaProduto(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.categoria''',
      ));
  static String? imagemProduto(dynamic response) =>
      castToType<String>(getJsonField(
        response,
        r'''$.url_imagem''',
      ));
}

class FazerLoginCall {
  static Future<ApiCallResponse> call({
    String? email = '',
    String? senha = '',
  }) async {
    final ffApiRequestBody = '''
{
  "email": ${email == null ? 'null' : '"${escapeStringForJson(email)}"'},
  "password": ${senha == null ? 'null' : '"${escapeStringForJson(senha)}"'}
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'FazerLogin',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:PnS7fRqN/auth/login',
      callType: ApiCallType.POST,
      headers: {
        'Key': 'Content-Type  Value: application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.JSON,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static String? authtoken(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.authToken''',
      ));
}

class PegarDadosClienteCall {
  static Future<ApiCallResponse> call({
    String? authtoken = '',
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'pegarDadosCliente',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:2SCd6T4a/buscaCliente',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'authtoken': authtoken,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? clienteID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.id''',
      ));
  static String? celular(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.celular''',
      ));
  static String? cpf(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.cpf''',
      ));
  static int? userID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.user_id''',
      ));
  static int? statusClienteID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.status_cliente_id''',
      ));
}

class PegarDadosUsuarioCall {
  static Future<ApiCallResponse> call({
    int? userId,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'pegarDadosUsuario',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:Rq2tL_uj/user/${userId}',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'user_id': userId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? userID(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.id''',
      ));
  static String? nome(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.name''',
      ));
  static String? email(dynamic response) => castToType<String>(getJsonField(
        response,
        r'''$.email''',
      ));
}

class CriarclienteassasCall {
  static Future<ApiCallResponse> call({
    String? auth = '',
  }) async {
    final ffApiRequestBody = '''
{
  "authtoken": "${auth}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'criarclienteassas',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:2SCd6T4a/criarclienteasaas',
      callType: ApiCallType.POST,
      headers: {
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.TEXT,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class CriarcobrancaCall {
  static Future<ApiCallResponse> call({
    String? tipo = '',
    String? valor = '',
    String? datavenc = '',
    String? descricao = '',
    String? authtoken = '',
  }) async {
    final ffApiRequestBody = '''
{
  "tipo": "${tipo}",
  "valor": "${valor}",
  "datavenc": "${datavenc}",
  "descricao": "${descricao}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'criarcobranca',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:2SCd6T4a/criarcobrancao',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authtoken}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.TEXT,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }

  static int? transid(dynamic response) => castToType<int>(getJsonField(
        response,
        r'''$.TRANSACAO.id''',
      ));
}

class TokenizacartaoCall {
  static Future<ApiCallResponse> call({
    String? creditCardCcv = '',
    String? creditCardExpiryYear = '',
    String? creditCardExpiryMonth = '',
    String? creditCardNumber = '',
    String? creditCardHolderName = '',
    String? authtoken = '',
  }) async {
    final ffApiRequestBody = '''
{
  "creditCardHolderName": "${creditCardHolderName}",
  "creditCardNumber": "${creditCardNumber}",
  "creditCardExpiryMonth": "${creditCardExpiryMonth}",
  "creditCardExpiryYear": "${creditCardExpiryYear}",
  "creditCardCcv": "${creditCardCcv}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'tokenizacartao',
      apiUrl: 'https://x8ki-letl-twmt.n7.xano.io/api:2SCd6T4a/toknzcartao',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authtoken}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.TEXT,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PagarcobrancaCall {
  static Future<ApiCallResponse> call({
    String? id = '',
    String? authtoken = '',
  }) async {
    final ffApiRequestBody = '''
{
  "idcobrancao": "${id}"
}''';
    return ApiManager.instance.makeApiCall(
      callName: 'pagarcobranca',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:2SCd6T4a/pagcobrancacartaocred',
      callType: ApiCallType.POST,
      headers: {
        'Authorization': 'Bearer ${authtoken}',
        'Content-Type': 'application/json',
      },
      params: {},
      body: ffApiRequestBody,
      bodyType: BodyType.TEXT,
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class PegarEnderecoCall {
  static Future<ApiCallResponse> call({
    int? enderecoId,
  }) async {
    return ApiManager.instance.makeApiCall(
      callName: 'pegarEndereco',
      apiUrl:
          'https://x8ki-letl-twmt.n7.xano.io/api:Rq2tL_uj/endereco/${enderecoId}',
      callType: ApiCallType.GET,
      headers: {},
      params: {
        'endereco_id': enderecoId,
      },
      returnBody: true,
      encodeBodyUtf8: false,
      decodeUtf8: false,
      cache: false,
      isStreamingApi: false,
      alwaysAllowBody: false,
    );
  }
}

class ApiPagingParams {
  int nextPageNumber = 0;
  int numItems = 0;
  dynamic lastResponse;

  ApiPagingParams({
    required this.nextPageNumber,
    required this.numItems,
    required this.lastResponse,
  });

  @override
  String toString() =>
      'PagingParams(nextPageNumber: $nextPageNumber, numItems: $numItems, lastResponse: $lastResponse,)';
}

String _toEncodable(dynamic item) {
  if (item is DateTime) {
    return item.toIso8601String();
  }
  if (item is Color) {
    return item.toCssString();
  }
  if (item is LatLng) {
    return item.serialize();
  }
  if (item is DateTimeRange) {
    String millis(DateTime d) =>
        '${d.isUtc ? 'u' : 'l'}${d.millisecondsSinceEpoch}';
    return '${millis(item.start)}|${millis(item.end)}';
  }
  if (item is FFPlace) {
    return jsonEncode({
      'latLng': item.latLng.serialize(),
      'name': item.name,
      'address': item.address,
      'city': item.city,
      'state': item.state,
      'country': item.country,
      'zipCode': item.zipCode,
    });
  }
  return item;
}

String _serializeList(List? list) {
  list ??= <String>[];
  try {
    return json.encode(list, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("List serialization failed. Returning empty list.");
    }
    return '[]';
  }
}

String _serializeJson(dynamic jsonVar, [bool isList = false]) {
  jsonVar ??= (isList ? [] : {});
  try {
    return json.encode(jsonVar, toEncodable: _toEncodable);
  } catch (_) {
    if (kDebugMode) {
      print("Json serialization failed. Returning empty json.");
    }
    return isList ? '[]' : '{}';
  }
}

String? escapeStringForJson(String? input) {
  if (input == null) {
    return null;
  }
  final encoded = jsonEncode(input);
  return encoded.substring(1, encoded.length - 1);
}
