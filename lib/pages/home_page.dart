import 'package:flutter/material.dart';
import '../widgets/molecules/info_card.dart';
import '../widgets/molecules/user_profile_header.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Widgets con Atomic Design'),
        backgroundColor: Colors.black87,
      ),
      backgroundColor: Colors.grey[200],
      body: Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const UserProfileHeader(
                imageUrl: 'https://media.licdn.com/dms/image/v2/C5603AQF_oPl6vfT0xw/profile-displayphoto-shrink_200_200/profile-displayphoto-shrink_200_200/0/1517029519360?e=2147483647&v=beta&t=XHJKZls81je4HFhVKRaFKQtYHWM0dDcP9UShW5fE_C4',
                userName: 'Ali Zunun',
                userHandle: '@ali.dev',
              ),
              const SizedBox(height: 50),

              const InfoCard(
                iconData: Icons.cloud_upload_rounded,
                text: 'Subir Archivo',
                backgroundColor: Color(0xFF5A67D8),
              ),
              const SizedBox(height: 24),
              const InfoCard(
                iconData: Icons.notifications_active,
                text: 'Ver Notificaciones',
                backgroundColor: Color(0xFF38A169),
              ),
            ],
          ),
        ),
      ),
    );
  }
}