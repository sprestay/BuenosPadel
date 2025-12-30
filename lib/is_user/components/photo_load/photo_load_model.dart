import '/flutter_flow/flutter_flow_util.dart';
import 'photo_load_widget.dart' show PhotoLoadWidget;
import 'package:flutter/material.dart';

class PhotoLoadModel extends FlutterFlowModel<PhotoLoadWidget> {
  ///  Local state fields for this component.

  bool isChoised = false;

  ///  State fields for stateful widgets in this component.

  bool isDataUploading_localUploadCamera = false;
  FFUploadedFile uploadedLocalFile_localUploadCamera =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Custom Action - isImageFile] action in Container widget.
  bool? isImageCamera;
  bool isDataUploading_localUpload = false;
  FFUploadedFile uploadedLocalFile_localUpload =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');

  // Stores action output result for [Custom Action - isImageFile] action in Container widget.
  bool? isImage;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
