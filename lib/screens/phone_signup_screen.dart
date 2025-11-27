import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:bbakids/controller/auth_controller.dart';
import 'package:bbakids/utils/validators.dart';
import 'package:bbakids/utils/app_theme.dart';

class PhoneSignupScreen extends StatelessWidget {
  final AuthController authController = Get.find<AuthController>();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController otpController = TextEditingController();
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Welcome to BBaKids'),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(24.0),
        child: Form(
          key: formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(height: 40),
              Icon(
                Icons.phone_android,
                size: 80,
                color: AppTheme.primaryColor,
              ),
              SizedBox(height: 30),
              Text(
                'Enter your phone number',
                style: Theme.of(context).textTheme.displayMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 10),
              Text(
                'We\'ll send you a verification code',
                style: Theme.of(context).textTheme.bodyMedium,
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 40),
              Obx(() => !authController.isOTPSent.value
                  ? _buildPhoneInput()
                  : _buildOTPInput()),
              SizedBox(height: 20),
              Obx(() {
                if (authController.errorMessage.value.isNotEmpty) {
                  return Container(
                    padding: EdgeInsets.all(12),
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
              SizedBox(height: 20),
              Obx(() => ElevatedButton(
                    onPressed: authController.isLoading.value
                        ? null
                        : () => _handleSubmit(),
                    child: authController.isLoading.value
                        ? CircularProgressIndicator(color: Colors.white)
                        : Text(
                            authController.isOTPSent.value
                                ? 'Verify OTP'
                                : 'Send OTP',
                            style: TextStyle(fontSize: 16),
                          ),
                  )),
              if (authController.isOTPSent.value) ..._buildResendButton(),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhoneInput() {
    return TextFormField(
      controller: phoneController,
      keyboardType: TextInputType.number,
      inputFormatters: [
        FilteringTextInputFormatter.digitsOnly,
        LengthLimitingTextInputFormatter(10),
      ],
      decoration: InputDecoration(
        labelText: 'Phone Number',
        hintText: 'Enter your 10-digit phone number',
        prefixIcon: Icon(Icons.phone),
        prefixText: '+91 ',
      ),
      validator: Validators.validatePhoneNumber,
      onChanged: (_) => authController.clearError(),
    );
  }

  Widget _buildOTPInput() {
    return Column(
      children: [
        Text(
          'Enter the 6-digit code sent to',
          style: TextStyle(fontSize: 16),
        ),
        SizedBox(height: 5),
        Text(
          '+91 ${phoneController.text}',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppTheme.primaryColor,
          ),
        ),
        SizedBox(height: 30),
        PinCodeTextField(
          appContext: Get.context!,
          length: 6,
          controller: otpController,
          keyboardType: TextInputType.number,
          pinTheme: PinTheme(
            shape: PinCodeFieldShape.box,
            borderRadius: BorderRadius.circular(12),
            fieldHeight: 50,
            fieldWidth: 40,
            activeFillColor: Colors.white,
            selectedFillColor: AppTheme.primaryColor.withOpacity(0.1),
            inactiveFillColor: Colors.grey.shade100,
          ),
          enableActiveFill: true,
          onChanged: (_) => authController.clearError(),
          validator: Validators.validateOTP,
        ),
      ],
    );
  }

  List<Widget> _buildResendButton() {
    return [
      SizedBox(height: 20),
      Obx(() => Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Didn\'t receive the code? '),
              authController.resendCountdown.value > 0
                  ? Text(
                      'Resend in ${authController.resendCountdown.value}s',
                      style: TextStyle(color: AppTheme.subtextColor),
                    )
                  : GestureDetector(
                      onTap: () => _resendOTP(),
                      child: Text(
                        'Resend',
                        style: TextStyle(
                          color: AppTheme.primaryColor,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
            ],
          )),
    ];
  }

  void _handleSubmit() {
    if (!authController.isOTPSent.value) {
      if (formKey.currentState!.validate()) {
        authController.sendOTP(phoneController.text.trim());
      }
    } else {
      final otpError = Validators.validateOTP(otpController.text);
      if (otpError == null) {
        authController.verifyOTP(otpController.text);
      } else {
        authController.errorMessage.value = otpError;
      }
    }
  }

  void _resendOTP() {
    authController.sendOTP(phoneController.text.trim());
  }
}