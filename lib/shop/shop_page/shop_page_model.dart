import '/flutter_flow/flutter_flow_util.dart';
import '/index.dart';
import 'shop_page_widget.dart' show ShopPageWidget;
import 'package:flutter/material.dart';

class ShopPageModel extends FlutterFlowModel<ShopPageWidget> {
  ///  Local state fields for this page.

  bool isTrainers = false;

  bool isInventory = false;

  bool isMerch = false;

  bool isSubscriptions = false;

  bool isMyPurchases = true;

  ///  State fields for stateful widgets in this page.

  // State field(s) for PageView widget.
  PageController? pageViewController;

  int get pageViewCurrentIndex => pageViewController != null &&
          pageViewController!.hasClients &&
          pageViewController!.page != null
      ? pageViewController!.page!.round()
      : 0;
  // Stores action output result for [Bottom Sheet - abonement] action in Container widget.
  bool? abonementBought;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {}
}
