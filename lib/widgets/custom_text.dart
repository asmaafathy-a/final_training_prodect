import 'package:flutter/material.dart';

// ignore: must_be_immutable
class CustomTextField extends StatefulWidget {
  CustomTextField({
    super.key,
    required this.onChanged,
    required this.hintText,
    this.fixIcon,
  });

  Function(String) onChanged;
  String hintText;
  Icon? fixIcon;

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool isPasswordSecure = true;
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      validator: (value) {
        if (value!.isEmpty) {
          return 'Please enter ${widget.hintText}';
        } else if ('${widget.hintText}' == 'Email' &&
            !RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(value)) {
          return 'please enter valid email';
        } else if ('${widget.hintText}' == 'Password' && value.length < 6) {
          return 'password must be at least 6 characters';
        }
        return null;
      },

      onChanged: widget.onChanged,
      obscureText: widget.hintText == 'Password' ? isPasswordSecure : false,

      decoration: InputDecoration(
        prefixIcon: widget.fixIcon,
        prefixIconColor: Colors.white,
        labelText: widget.hintText,
        suffixIcon: widget.hintText == 'Password'
            ? IconButton(
                onPressed: () {
                  setState(() {
                    isPasswordSecure = !isPasswordSecure;
                  });
                },
                icon: Icon(
                  isPasswordSecure == true
                      ? Icons.visibility
                      : Icons.visibility_off,
                ),
                color: Colors.white,
              )
            : null,
        hintStyle: TextStyle(color: Colors.white),
        labelStyle: TextStyle(color: Colors.white),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
