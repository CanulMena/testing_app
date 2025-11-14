import 'package:permission_handler/permission_handler.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:telephony/telephony.dart';

Future<void> handlePermission(Permission permission, String name) async {
  var status = await permission.request();

  if (status.isGranted) {
    Fluttertoast.showToast(msg: '$name permission granted');
  } else if (status.isPermanentlyDenied) {
    Fluttertoast.showToast(msg: '$name permission permanently denied. Enable it in settings.');
    openAppSettings();
  } else if (status.isRestricted) {
    Fluttertoast.showToast(msg: '$name permission restricted by system.');
  } else if (status.isLimited) {
    Fluttertoast.showToast(msg: '$name permission limited access granted.');
  } else {
    Fluttertoast.showToast(msg: '$name permission denied');
  }
}

Future<void> openSMSApp(String phoneNumber, String message) async {
  final Uri smsUri = Uri(
    scheme: 'sms',
    path: phoneNumber,
    queryParameters: <String, String>{'body': message},
  );

  print('🔍 Intentando abrir: $smsUri');

  try {
    final canLaunch = await canLaunchUrl(smsUri);
    print('📱 ¿Puede lanzar? $canLaunch');

    if (!canLaunch) {
      Fluttertoast.showToast(msg: '❌ No hay app que maneje SMS en este dispositivo.');
      return;
    }

    final launched = await launchUrl(smsUri);
    print('🚀 Resultado de launchUrl: $launched');

    if (!launched) {
      Fluttertoast.showToast(msg: '⚠️ No se pudo abrir la app de mensajes.');
    }

  } catch (e, st) {
    print('❌ Excepción: $e');
    print('🧩 Stacktrace: $st');
    Fluttertoast.showToast(msg: '❌ Error inesperado: $e');
  }
}

final Telephony telephony = Telephony.instance;

Future<void> sendSMSDirectly(String phone, String message) async {
  // Pedimos permiso (por si no está concedido aún)
  final bool? permissionsGranted = await telephony.requestPhoneAndSmsPermissions;

  if (permissionsGranted == true) {
    try {
      await telephony.sendSms(
        to: phone,
        message: message,
      );
      Fluttertoast.showToast(msg: "📤 SMS enviado a $phone");
    } catch (e) {
      Fluttertoast.showToast(msg: "❌ Error al enviar SMS: $e");
    }
  } else {
    Fluttertoast.showToast(msg: "🚫 Permiso SMS no concedido");
  }
}
