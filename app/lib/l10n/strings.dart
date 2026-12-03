import 'package:cbebirrbybr7/state/app_state.dart';

const Map<String, String> _am = {
  'Send Money': 'ገንዘብ ላክ',
  'Fuel Pay': 'ነዳጅ ክፍያ',
  'Air Time': 'አየር ሰዓት',
  'Cash Out': 'ገንዘብ አውጣ',
  'Play and Win': 'ተጫወት እና አሸንፍ',
  'Scheduled Pay': 'የታቀደ ክፍያ',
  'Money Transfer': 'ገንዘብ ማስተላለፍ',
  'Money Request': 'ገንዘብ ጥያቄ',
  'Balance': 'ቀሪ ሂሳብ',
  'Reward': 'ሽልማት',
  'Welcome back': 'እንኳን ደህና መጡ',
  'QUICK ACCESS': 'ፈጣን መዳረሻ',
  'Transaction Details': 'የግብይት ዝርዝር',
  'Cards': 'ካርዶች',
  'Banks': 'ባንኮች',
  'Services': 'አገልግሎቶች',
  'More': 'ተጨማሪ',
  'Language': 'ቋንቋ',
  'Electricity': 'ኤሌክትሪክ',
  'Water': 'ውሃ',
  'Internet': 'ኢንተርኔት',
  'TV': 'ቴሌቪዥን',
  'Insurance': 'ኢንሹራንስ',
  'Tax': 'ግብር',
  'Confirm': 'አረጋግጥ',
  'Cancel': 'ሰርዝ',
  'Amount (ETB)': 'መጠን (ብር)',
};

/// Translate a UI string if Amharic is selected.
String t(String s) => AppState.instance.amharic ? (_am[s] ?? s) : s;
