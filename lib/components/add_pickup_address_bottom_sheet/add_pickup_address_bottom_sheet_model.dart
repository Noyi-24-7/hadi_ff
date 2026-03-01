import '/backend/supabase/supabase.dart';
import '/flutter_flow/flutter_flow_util.dart';
import 'add_pickup_address_bottom_sheet_widget.dart'
    show AddPickupAddressBottomSheetWidget;
import 'package:flutter/material.dart';

class AddPickupAddressBottomSheetModel
    extends FlutterFlowModel<AddPickupAddressBottomSheetWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for tfcountry widget.
  FocusNode? tfcountryFocusNode;
  TextEditingController? tfcountryTextController;
  String? Function(BuildContext, String?)? tfcountryTextControllerValidator;
  // State field(s) for tfstate widget.
  FocusNode? tfstateFocusNode;
  TextEditingController? tfstateTextController;
  String? Function(BuildContext, String?)? tfstateTextControllerValidator;
  // State field(s) for tfLGA widget.
  FocusNode? tfLGAFocusNode;
  TextEditingController? tfLGATextController;
  String? Function(BuildContext, String?)? tfLGATextControllerValidator;
  // State field(s) for tfAddressLine1 widget.
  FocusNode? tfAddressLine1FocusNode;
  TextEditingController? tfAddressLine1TextController;
  String? Function(BuildContext, String?)?
      tfAddressLine1TextControllerValidator;
  // Stores action output result for [Backend Call - Insert Row] action in Button widget.
  PickupAddressesRow? addPickupAddress;

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    tfcountryFocusNode?.dispose();
    tfcountryTextController?.dispose();

    tfstateFocusNode?.dispose();
    tfstateTextController?.dispose();

    tfLGAFocusNode?.dispose();
    tfLGATextController?.dispose();

    tfAddressLine1FocusNode?.dispose();
    tfAddressLine1TextController?.dispose();
  }
}
