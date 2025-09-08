import 'package:uuid/uuid.dart';

/// A utility class for generating unique identifiers.
///
/// This abstracts the underlying UUID package, allowing for easy
/// replacement or customization of the ID generation logic in one place.
class UuidGenerator {
  final Uuid _uuid;

  UuidGenerator() : _uuid = const Uuid();

  /// Generates a new v4 UUID.
  String generateV4() => _uuid.v4();
}
