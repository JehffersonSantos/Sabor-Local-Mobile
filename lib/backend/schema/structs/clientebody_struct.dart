// ignore_for_file: unnecessary_getters_setters

import '/backend/schema/util/schema_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class ClientebodyStruct extends BaseStruct {
  ClientebodyStruct({
    String? authtokenauth,
  }) : _authtokenauth = authtokenauth;

  // "authtokenauth" field.
  String? _authtokenauth;
  String get authtokenauth => _authtokenauth ?? '';
  set authtokenauth(String? val) => _authtokenauth = val;

  bool hasAuthtokenauth() => _authtokenauth != null;

  static ClientebodyStruct fromMap(Map<String, dynamic> data) =>
      ClientebodyStruct(
        authtokenauth: data['authtokenauth'] as String?,
      );

  static ClientebodyStruct? maybeFromMap(dynamic data) => data is Map
      ? ClientebodyStruct.fromMap(data.cast<String, dynamic>())
      : null;

  Map<String, dynamic> toMap() => {
        'authtokenauth': _authtokenauth,
      }.withoutNulls;

  @override
  Map<String, dynamic> toSerializableMap() => {
        'authtokenauth': serializeParam(
          _authtokenauth,
          ParamType.String,
        ),
      }.withoutNulls;

  static ClientebodyStruct fromSerializableMap(Map<String, dynamic> data) =>
      ClientebodyStruct(
        authtokenauth: deserializeParam(
          data['authtokenauth'],
          ParamType.String,
          false,
        ),
      );

  @override
  String toString() => 'ClientebodyStruct(${toMap()})';

  @override
  bool operator ==(Object other) {
    return other is ClientebodyStruct && authtokenauth == other.authtokenauth;
  }

  @override
  int get hashCode => const ListEquality().hash([authtokenauth]);
}

ClientebodyStruct createClientebodyStruct({
  String? authtokenauth,
}) =>
    ClientebodyStruct(
      authtokenauth: authtokenauth,
    );
