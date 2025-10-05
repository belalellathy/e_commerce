import 'package:e_commerce/shared/utils/validator.dart';
import 'package:flutter/material.dart';

class TextForm extends StatefulWidget {
  const TextForm({
    required this.hintText,
    required this.emailOrPassword,
    super.key,
    required this.controller,
  });
  final String hintText;
  final String emailOrPassword;
  final TextEditingController controller;

  @override
  State<TextForm> createState() => _TextFormState();
}

class _TextFormState extends State<TextForm> {
  bool obse = false;

  @override
  void initState() {
    super.initState();
    obse = widget.emailOrPassword == "Password";
  }

  @override
  Widget build(BuildContext context) {
    
    return Column(
      children: [
        TextFormField(
          controller: widget.controller,
          obscureText: obse,
          style: TextStyle(color: Colors.black, fontFamily: 'popins'),
          decoration: InputDecoration(
            errorStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            filled: true,
            suffixIcon: widget.emailOrPassword == "Password"
                ? IconButton(
                    icon: obse
                        ? Icon(
                            Icons.visibility_off_outlined,
                            color: Colors.black54,
                          )
                        : Icon(
                            Icons.remove_red_eye_outlined,
                            color: Colors.black54,
                          ),
                    onPressed: () {
                      obse = !obse;
                      setState(() {});
                      // Toggle password visibility
                    },
                  )
                : null,

            hintText: widget.hintText,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
          ),
          validator: (value) {
            if (widget.emailOrPassword == "Email") {
              return Validator.validateEmail(value);
            } else if (widget.emailOrPassword == "Password") {
              return Validator.validatePassword(value);
            } else if (widget.emailOrPassword == "Full Name") {
              return Validator.validateName(value);
            } else if (widget.emailOrPassword == "Mobile Number") {
              return Validator.validateMobileNumber(value);
            }

            return null;
          },
        ),
      ],
    );
  }
}
