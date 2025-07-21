import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/user_controller.dart';
import '../../../widgets/custom_app_bar.dart';

class UserDetailView extends StatelessWidget {
  final UserController controller = Get.find<UserController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: 'User Details',
        showBackButton: true,
      ),
      body: Obx(() {
        final user = controller.selectedUser.value;

        if (user == null) {
          return const Center(
            child: Text('No user selected'),
          );
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildInfoCard(
                'Personal Information',
                [
                  _buildInfoRow('Name', user.name),
                  _buildInfoRow('Username', user.username),
                  _buildInfoRow('Email', user.email),
                  _buildInfoRow('Phone', user.phone),
                  _buildInfoRow('Website', user.website),
                ],
              ),
              const SizedBox(height: 16),
              _buildInfoCard(
                'Address',
                [
                  _buildInfoRow('Street', user.address.street),
                  _buildInfoRow('Suite', user.address.suite),
                  _buildInfoRow('City', user.address.city),
                  _buildInfoRow('Zipcode', user.address.zipcode),
                  _buildInfoRow('Coordinates', '${user.address.geo.lat}, ${user.address.geo.lng}'),
                ],
              ),
              const SizedBox(height: 16),
              _buildInfoCard(
                'Company',
                [
                  _buildInfoRow('Name', user.company.name),
                  _buildInfoRow('Catch Phrase', user.company.catchPhrase),
                  _buildInfoRow('BS', user.company.bs),
                ],
              ),
            ],
          ),
        );
      }),
    );
  }

  Widget _buildInfoCard(String title, List<Widget> children) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: const TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.grey,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: const TextStyle(
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}