import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:testing_app/features.dart';
import 'favorites.dart';

class HomePage extends StatelessWidget {
  static String routeName = '/';

  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Testing Sample'),
        actions: <Widget>[
          TextButton.icon(
            onPressed: () {
              context.go('/${FavoritesPage.routeName}');
            },
            icon: const Icon(Icons.favorite_border),
            label: const Text('Favorites'),
          ),
        ],
      ),
      body: Wrap(
        direction: Axis.horizontal,
        // mainAxisAlignment: MainAxisAlignment.center,
        children: [
          ElevatedButton(
            onPressed: ()async {
              handlePermission(Permission.sms, 'SMS');
            },
            child: Text('Solicitar permiso de sms')
          ),
          ElevatedButton(
            onPressed: () async {
              const phone = '9991402885';
              const message = 'Hola 👋, este es un mensaje automático desde flutter.';

              await sendSMSDirectly(phone, message);
            },
            child: Text('Enviar sms directamente')
          ),
          ElevatedButton(
            onPressed: () async {
              const phone = '9991402885';
              const message = 'Hola 👋, este es un mensaje automático.';

              await openSMSApp(phone, message);
            },
            child: Text('Abrir app de sms')
          ),
        ],
      ),
    );
  }
}