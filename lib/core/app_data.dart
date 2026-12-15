import 'package:finance_app_ui/constants/string_const.dart';
import 'package:finance_app_ui/core/asset_res.dart';
import 'package:finance_app_ui/core/models/contact_model.dart';
import 'package:finance_app_ui/core/models/payment_card_model.dart';
import 'package:finance_app_ui/core/models/quick_action_model.dart';
import 'package:finance_app_ui/core/models/transaction_model.dart';

class AppData {
  static const balance = StringConst.balanceValue;
  static const greeting = StringConst.helloSheraz;

  static const currencies = [StringConst.eur, StringConst.usd, StringConst.usd];

  static const transactions = [
    TransactionModel(name: 'Starbucks', time: 'Today, at 11:48 PM', amount: '- \$23.25', logo: AssetRes.txStarbucks),
    TransactionModel(name: 'Netflix', time: '15 Nov 2022, at 05:50 PM', amount: '- \$239.25', logo: AssetRes.txNetflix),
    TransactionModel(name: 'Figma Sub', time: '22 Nov 2022, at 10.48 AM', amount: '- \$12.99', logo: AssetRes.txFigma),
    TransactionModel(name: 'Zahir Mays', time: '10 Jan 2022, at 08:59 PM', amount: '- \$23.25', logo: AssetRes.txZahir),
    TransactionModel(name: 'Kelly Jane', time: '10 Jan 2022', amount: '- \$23.25', logo: AssetRes.txKelly),
  ];

  static const quickActions = [
    QuickActionModel(label: StringConst.send, icon: AssetRes.icSend),
    QuickActionModel(label: StringConst.bill, icon: AssetRes.icBill),
    QuickActionModel(label: StringConst.recharge, icon: AssetRes.icMobile),
    QuickActionModel(label: StringConst.more, icon: AssetRes.icMore),
  ];

  static const contacts = [
    ContactModel(name: 'Leslie Alexander', phone: '+18 899 100 221', avatar: AssetRes.contact2, amount: '\$2,140.00'),
    ContactModel(name: 'Cody Fisher', phone: '+18 899 455 112', avatar: AssetRes.contact1, amount: '\$4,220.00'),
    ContactModel(name: 'Eleanor Pena', phone: '+18 899 788 889', avatar: AssetRes.contactEleanor, amount: '\$7,857.00'),
    ContactModel(name: 'Jerome Bell', phone: '+18 899 334 778', avatar: AssetRes.contact3, amount: '\$1,980.00'),
    ContactModel(name: 'Kristin Watson', phone: '+18 899 667 441', avatar: AssetRes.contact4, amount: '\$3,450.00'),
  ];

  static const selectedContactIndex = 2;

  static const paymentCards = [
    PaymentCardModel(name: StringConst.masterCard, logo: AssetRes.mastercardMark),
  ];
}
