import 'package:freezed_annotation/freezed_annotation.dart';

part 'document_model.codegen.freezed.dart';
part 'document_model.codegen.g.dart';

@freezed
abstract class DocumentModel with _$DocumentModel {
  const factory DocumentModel({
    required String id,
    required String title,
    required String imageUrl,
  }) = _DocumentModel;

  factory DocumentModel.fromJson(Map<String, dynamic> json) =>
      _$DocumentModelFromJson(json);
}
