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

enum ErrorType implements _i1.SerializableModel {
  CouldNotFindUser,
  CouldNotFindUserById,
  CouldNotFindFriends,
  UsernameTaken,
  NoFriendRequest,
  FriendRequestAlreadyExists,
  UnknownError,
  DatabaseError;

  static ErrorType fromJson(int index) {
    switch (index) {
      case 0:
        return ErrorType.CouldNotFindUser;
      case 1:
        return ErrorType.CouldNotFindUserById;
      case 2:
        return ErrorType.CouldNotFindFriends;
      case 3:
        return ErrorType.UsernameTaken;
      case 4:
        return ErrorType.NoFriendRequest;
      case 5:
        return ErrorType.FriendRequestAlreadyExists;
      case 6:
        return ErrorType.UnknownError;
      case 7:
        return ErrorType.DatabaseError;
      default:
        throw ArgumentError(
            'Value "$index" cannot be converted to "ErrorType"');
    }
  }

  @override
  int toJson() => index;
  @override
  String toString() => name;
}
