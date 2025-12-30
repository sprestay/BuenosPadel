import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'create_inventory_widget.dart' show CreateInventoryWidget;
import 'package:flutter/material.dart';

class CreateInventoryModel extends FlutterFlowModel<CreateInventoryWidget> {
  ///  Local state fields for this page.

  String? image;

  bool wrongadres = false;

  int? quantity;

  String? imagePath;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataWg1 = false;
  FFUploadedFile uploadedLocalFile_uploadDataWg1 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataWg1 = '';

  // State field(s) for name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  // State field(s) for quantity widget.
  FocusNode? quantityFocusNode;
  TextEditingController? quantityTextController;
  String? Function(BuildContext, String?)? quantityTextControllerValidator;
  // State field(s) for price widget.
  FocusNode? priceFocusNode;
  TextEditingController? priceTextController;
  String? Function(BuildContext, String?)? priceTextControllerValidator;
  // State field(s) for desk widget.
  FocusNode? deskFocusNode;
  TextEditingController? deskTextController;
  String? Function(BuildContext, String?)? deskTextControllerValidator;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    quantityFocusNode?.dispose();
    quantityTextController?.dispose();

    priceFocusNode?.dispose();
    priceTextController?.dispose();

    deskFocusNode?.dispose();
    deskTextController?.dispose();
  }
}
