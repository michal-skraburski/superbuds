/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod/serverpod.dart' as _i1;
import 'ErrorType.dart' as _i2;

abstract class ResultException
    implements
        _i1.SerializableException,
        _i1.SerializableModel,
        _i1.ProtocolSerialization {
  ResultException._({
    required this.message,
    required this.errorType,
  });

  factory ResultException({
    required String message,
    required _i2.ErrorType errorType,
  }) = _ResultExceptionImpl;

  factory ResultException.fromJson(Map<String, dynamic> jsonSerialization) {
    return ResultException(
      message: jsonSerialization['message'] as String,
      errorType:
          _i2.ErrorType.fromJson((jsonSerialization['errorType'] as int)),
    );
  }

  String message;

  _i2.ErrorType errorType;

  /// Returns a shallow copy of this [ResultException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  ResultException copyWith({
    String? message,
    _i2.ErrorType? errorType,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      'message': message,
      'errorType': errorType.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      'message': message,
      'errorType': errorType.toJson(),
    };
  }

  @override
  String toString() {
    return _i1.SerializationManager.encode(this);
  }
}

class _ResultExceptionImpl extends ResultException {
  _ResultExceptionImpl({
    required String message,
    required _i2.ErrorType errorType,
  }) : super._(
          message: message,
          errorType: errorType,
        );

  /// Returns a shallow copy of this [ResultException]
  /// with some or all fields replaced by the given arguments.
  @_i1.useResult
  @override
  ResultException copyWith({
    String? message,
    _i2.ErrorType? errorType,
  }) {
    return ResultException(
      message: message ?? this.message,
      errorType: errorType ?? this.errorType,
    );
  }
}
