/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _i1;
import 'example.dart' as _i2;
import 'friends.dart' as _i3;
import 'listeningHistory.dart' as _i4;
import 'reactions.dart' as _i5;
import 'supermembers.dart' as _i6;
import 'package:superbuds_client/src/protocol/supermembers.dart' as _i7;
import 'package:superbuds_client/src/protocol/listeningHistory.dart' as _i8;
export 'example.dart';
export 'friends.dart';
export 'listeningHistory.dart';
export 'reactions.dart';
export 'supermembers.dart';
export 'client.dart';

class Protocol extends _i1.SerializationManager {
  Protocol._();

  factory Protocol() => _instance;

  static final Protocol _instance = Protocol._();

  @override
  T deserialize<T>(
    dynamic data, [
    Type? t,
  ]) {
    t ??= T;
    if (t == _i2.Example) {
      return _i2.Example.fromJson(data) as T;
    }
    if (t == _i3.Friends) {
      return _i3.Friends.fromJson(data) as T;
    }
    if (t == _i4.ListeningHistory) {
      return _i4.ListeningHistory.fromJson(data) as T;
    }
    if (t == _i5.Reaction) {
      return _i5.Reaction.fromJson(data) as T;
    }
    if (t == _i6.Supermembers) {
      return _i6.Supermembers.fromJson(data) as T;
    }
    if (t == _i1.getType<_i2.Example?>()) {
      return (data != null ? _i2.Example.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i3.Friends?>()) {
      return (data != null ? _i3.Friends.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i4.ListeningHistory?>()) {
      return (data != null ? _i4.ListeningHistory.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i5.Reaction?>()) {
      return (data != null ? _i5.Reaction.fromJson(data) : null) as T;
    }
    if (t == _i1.getType<_i6.Supermembers?>()) {
      return (data != null ? _i6.Supermembers.fromJson(data) : null) as T;
    }
    if (t == List<String>) {
      return (data as List).map((e) => deserialize<String>(e)).toList() as T;
    }
    if (t == List<_i7.Supermembers>) {
      return (data as List)
          .map((e) => deserialize<_i7.Supermembers>(e))
          .toList() as T;
    }
    if (t == List<_i8.ListeningHistory>) {
      return (data as List)
          .map((e) => deserialize<_i8.ListeningHistory>(e))
          .toList() as T;
    }
    return super.deserialize<T>(data, t);
  }

  @override
  String? getClassNameForObject(Object? data) {
    String? className = super.getClassNameForObject(data);
    if (className != null) return className;
    if (data is _i2.Example) {
      return 'Example';
    }
    if (data is _i3.Friends) {
      return 'Friends';
    }
    if (data is _i4.ListeningHistory) {
      return 'ListeningHistory';
    }
    if (data is _i5.Reaction) {
      return 'Reaction';
    }
    if (data is _i6.Supermembers) {
      return 'Supermembers';
    }
    return null;
  }

  @override
  dynamic deserializeByClassName(Map<String, dynamic> data) {
    var dataClassName = data['className'];
    if (dataClassName is! String) {
      return super.deserializeByClassName(data);
    }
    if (dataClassName == 'Example') {
      return deserialize<_i2.Example>(data['data']);
    }
    if (dataClassName == 'Friends') {
      return deserialize<_i3.Friends>(data['data']);
    }
    if (dataClassName == 'ListeningHistory') {
      return deserialize<_i4.ListeningHistory>(data['data']);
    }
    if (dataClassName == 'Reaction') {
      return deserialize<_i5.Reaction>(data['data']);
    }
    if (dataClassName == 'Supermembers') {
      return deserialize<_i6.Supermembers>(data['data']);
    }
    return super.deserializeByClassName(data);
  }
}
