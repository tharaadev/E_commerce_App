import 'package:e_commerce/core/widgets/custom_textField.dart';
import 'package:flutter/material.dart';

class PasswordField  extends StatefulWidget{
    final void Function(String?)? onSaved;

  const PasswordField({super.key, this.onSaved});

  @override
  State<PasswordField> createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
    bool obscureText=true;
  @override
  Widget build(BuildContext context) {
 return  CustomTextFormfield(
    obscureText: obscureText,
                  icon: GestureDetector(
                    onTap: (){
                        obscureText=!obscureText;
                        setState(() {
                          
                        },);
                    },
                    child:obscureText? Icon(Icons.remove_red_eye):Icon(Icons.visibility_off)),
                  hintText: 'كلمة المرور', textInputType: TextInputType.visiblePassword,
                   onSaved:widget.onSaved
                   
                   ,);
  }
}