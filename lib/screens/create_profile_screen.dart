import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:bbakids/controller/auth_controller.dart';
import 'package:bbakids/utils/constants.dart';
import 'package:bbakids/utils/validators.dart';
import 'package:bbakids/utils/app_theme.dart';

class CreateProfileScreen extends StatelessWidget {
  final AuthController authController = Get.find<AuthController>();
  final TextEditingController nameController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final selectedAgeGroup = ''.obs;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Create Child Profile'),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(24.0),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 20),
              Icon(
                Icons.child_care,
                size: 80,
                color: AppTheme.primaryColor,
              ),
              SizedBox(height: 30),
              Text(
                'Tell us about your child',
                style: Theme.of(context).textTheme.displayMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
              TextFormField(
                controller: nameController,
                decoration: InputDecoration(
                  labelText: 'Child\'s Name',
                  hintText: 'Enter your child\'s name',
                  prefixIcon: Icon(Icons.person),
                ),
                validator: Validators.validateChildName,
                onChanged: (_) => authController.clearError(),
              ),
              SizedBox(height: 30),
              Text(
                'Select Age Group',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
              ),
              SizedBox(height: 20),
              Expanded(
                child: GridView.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 1.2,
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                  ),
                  itemCount: Constants.ageGroups.length,
                  itemBuilder: (context, index) {
                    final ageGroup = Constants.ageGroups[index];
                    return Obx(() => GestureDetector(
                          onTap: () {
                            selectedAgeGroup.value = ageGroup['value'];
                            authController.clearError();
                          },
                          child: Container(
                            decoration: BoxDecoration(
                              color: selectedAgeGroup.value == ageGroup['value']
                                  ? AppTheme.primaryColor.withOpacity(0.1)
                                  : Colors.white,
                              border: Border.all(
                                color:
                                    selectedAgeGroup.value == ageGroup['value']
                                        ? AppTheme.primaryColor
                                        : AppTheme.disabledColor,
                                width: 2,
                              ),
                              borderRadius: BorderRadius.circular(16),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  ageGroup['icon'],
                                  style: TextStyle(fontSize: 40),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  ageGroup['label'],
                                  style: TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color:
                                        selectedAgeGroup.value ==
                                                ageGroup['value']
                                            ? AppTheme.primaryColor
                                            : AppTheme.textColor,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ],
                            ),
                          ),
                        ));
                  },
                ),
              ),
              Obx(() {
                if (authController.errorMessage.value.isNotEmpty) {
                  return Container(
                    padding: EdgeInsets.all(12),
                    margin: EdgeInsets.only(bottom: 20),
                    decoration: BoxDecoration(
                      color: AppTheme.errorColor.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text(
                      authController.errorMessage.value,
                      style: TextStyle(color: AppTheme.errorColor),
                      textAlign: TextAlign.center,
                    ),
                  );
                }
                return SizedBox.shrink();
              }),
              Obx(() => ElevatedButton(
                    onPressed: authController.isLoading.value
                        ? null
                        : () => _handleNext(),
                    child: authController.isLoading.value
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            'Next',
                            style: TextStyle(fontSize: 16),
                          ),
                  )),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  void _handleNext() {
    if (formKey.currentState!.validate()) {
      if (selectedAgeGroup.value.isEmpty) {
        authController.errorMessage.value = 'Please select an age group';
        return;
      }

      authController.createProfile(
        nameController.text.trim(),
        selectedAgeGroup.value,
      );
    }
  }
}