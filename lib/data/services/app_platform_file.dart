import 'dart:io';
import 'dart:typed_data';

import 'package:cross_file/cross_file.dart';
import 'package:file_picker/file_picker.dart';

/// A concrete [PlatformFile] implementation that wraps local paths,
/// memory buffers, or URIs.
base class AppPlatformFile extends PlatformFile {
  AppPlatformFile({
    required this.name,
    this.path,
    Uri? uri,
    Uint8List? bytes,
    int? size,
  })  : _bytes = bytes,
        _size = size,
        uri = uri ?? (path != null ? Uri.file(path) : Uri.parse(''));

  @override
  final String name;

  @override
  final String? path;

  @override
  final Uri uri;

  final Uint8List? _bytes;
  final int? _size;

  @override
  XFile get xFile {
    if (path != null) {
      return XFile(path!, name: name, bytes: _bytes);
    }
    if (_bytes != null) {
      return XFile.fromData(_bytes, name: name);
    }
    return XFile(uri.toString(), name: name);
  }

  @override
  Future<int> length() async {
    final s = _size;
    if (s != null) return s;
    final b = _bytes;
    if (b != null) return b.length;
    if (path != null) {
      try {
        return await xFile.length();
      } catch (_) {}
    }
    return 0;
  }

  @override
  int? lengthSync() {
    final s = _size;
    if (s != null) return s;
    final b = _bytes;
    if (b != null) return b.length;
    if (path != null) {
      try {
        return File(path!).lengthSync();
      } catch (_) {}
    }
    return null;
  }

  @override
  Future<Uint8List> readAsBytes() async {
    final b = _bytes;
    if (b != null) return b;
    return await xFile.readAsBytes();
  }

  @override
  Stream<Uint8List> readAsByteStream() {
    final b = _bytes;
    if (b != null) {
      return Stream.value(b);
    }
    return xFile.openRead();
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is PlatformFile && other.name == name && other.uri == uri;
  }

  @override
  int get hashCode => Object.hash(name, uri);
}
