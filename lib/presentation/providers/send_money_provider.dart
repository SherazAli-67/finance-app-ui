import 'package:finance_app_ui/core/app_data.dart';
import 'package:finance_app_ui/core/models/contact_model.dart';
import 'package:material_ui/material_ui.dart';

class SendMoneyProvider extends ChangeNotifier {
  int selectedContactIndex = AppData.selectedContactIndex;
  int selectedCurrencyIndex = 1;

  ContactModel get selectedContact => AppData.contacts[selectedContactIndex];

  void selectContact(int index) {
    selectedContactIndex = index;
    notifyListeners();
  }

  void selectCurrency(int index) {
    selectedCurrencyIndex = index;
    notifyListeners();
  }
}
