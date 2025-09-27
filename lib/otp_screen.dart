import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sms_autofill/sms_autofill.dart';

class SMSVerifications extends StatefulWidget {
  final String phoneNumber;
  const SMSVerifications({super.key, required this.phoneNumber});

  @override
  State<SMSVerifications> createState() => _SMSVerificationsState();
}

class _SMSVerificationsState extends State<SMSVerifications> {
  String otpCode = "";
  late final SmsAutoFill smsController;

  @override
  void initState() {
    super.initState();
    initSmsController();
  }

  void initSmsController() async {
    smsController = SmsAutoFill();
    await getAppSignatureID();
    listenOtp();
  }

  Future<void> getAppSignatureID() async {
    var appSignatureID = await smsController.getAppSignature;
    if (kDebugMode) {
      print("appSignatureID -- $appSignatureID");
    }
  }

  Future<void> listenOtp() async {
    smsController.listenForCode();
    smsController.code.listen((code) {
      if (kDebugMode) {
        print("SMS Code: $code");
      }
    });
  }

  @override
  void dispose() {
    smsController.unregisterListener();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final int codeLength = 4;
    final List<Color> bgColors = List.generate(
      codeLength,
          (index) => index < otpCode.length ? Color(0xFF5C6BFF) : Colors.white,
    );

    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // #title
              const Text(
                'Verify Phone',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24.0, fontWeight: FontWeight.w500),
              ),
              const SizedBox(height: 16.0),

              // #instructions
              Text(
                'Code has been sent to ${widget.phoneNumber}',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16.0),
              ),
              const SizedBox(height: 32.0),

              // #sms_code_input
              Center(
                child: PinFieldAutoFill(
                  currentCode: otpCode,
                  codeLength: codeLength,
                  onCodeChanged: (code) {
                    otpCode = code ?? "";
                    setState(() {});
                  },
                  decoration: BoxLooseDecoration(
                    radius: const Radius.circular(8),
                    strokeWidth: 1,
                    strokeColorBuilder: PinListenColorBuilder(
                      Colors.blue,
                      Colors.black26,
                    ),
                    bgColorBuilder: FixedColorListBuilder(bgColors),
                    textStyle: const TextStyle(fontSize: 22),
                  ),
                ),
              ),
              const SizedBox(height: 30.0),

              // #resend_sms_link
              Center(
                child: Text(
                  'Did not get OTP Code ?',
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
                ),
              ),
              Center(
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    'Resend Code',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Color(0xFF5C6BFF),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 28.0),

              // #verify_button
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xFF5C6BFF),
                  minimumSize: const Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Verify',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}