import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'create_club_widget.dart' show CreateClubWidget;
import 'package:flutter/material.dart';

class CreateClubModel extends FlutterFlowModel<CreateClubWidget> {
  ///  Local state fields for this page.

  String? image;

  bool wrongadres = false;

  int? quantity;

  String? imagePath;

  ///  State fields for stateful widgets in this page.

  bool isDataUploading_uploadDataWg10 = false;
  FFUploadedFile uploadedLocalFile_uploadDataWg10 =
      FFUploadedFile(bytes: Uint8List.fromList([]), originalFilename: '');
  String uploadedFileUrl_uploadDataWg10 = '';

  // State field(s) for name widget.
  FocusNode? nameFocusNode;
  TextEditingController? nameTextController;
  String? Function(BuildContext, String?)? nameTextControllerValidator;
  // State field(s) for city widget.
  FocusNode? cityFocusNode;
  TextEditingController? cityTextController;
  String? Function(BuildContext, String?)? cityTextControllerValidator;
  // State field(s) for address widget.
  FocusNode? addressFocusNode;
  TextEditingController? addressTextController;
  String? Function(BuildContext, String?)? addressTextControllerValidator;
  // State field(s) for courts widget.
  FocusNode? courtsFocusNode;
  TextEditingController? courtsTextController;
  String? Function(BuildContext, String?)? courtsTextControllerValidator;
  // State field(s) for price widget.
  FocusNode? priceFocusNode;
  TextEditingController? priceTextController;
  String? Function(BuildContext, String?)? priceTextControllerValidator;
  // State field(s) for schedule widget.
  FocusNode? scheduleFocusNode;
  TextEditingController? scheduleTextController;
  String? Function(BuildContext, String?)? scheduleTextControllerValidator;
  // Stores action output result for [Custom Action - getLatLngFromAddress] action in Button widget.
  LatLng? latlng;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  ClubsRow? club;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    nameFocusNode?.dispose();
    nameTextController?.dispose();

    cityFocusNode?.dispose();
    cityTextController?.dispose();

    addressFocusNode?.dispose();
    addressTextController?.dispose();

    courtsFocusNode?.dispose();
    courtsTextController?.dispose();

    priceFocusNode?.dispose();
    priceTextController?.dispose();

    scheduleFocusNode?.dispose();
    scheduleTextController?.dispose();
  }
}
