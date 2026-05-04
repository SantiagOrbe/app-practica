import 'package:fl_components/widgets/widgets.dart';
import 'package:flutter/material.dart';



class InputScreen extends StatelessWidget {

  const InputScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final GlobalKey<FormState> myFormKey = GlobalKey<FormState>();

    final Map<String, String> formValues = {
      'first_name': 'Santiago',
      'last_name': 'Orbe',
      'email': 'Santiago@gmail.com',
      'password': '123456',
      'role': 'Admin'
    };

    return Scaffold(
      appBar: AppBar(
        title: const Text('Inputs y Forms'),
      ),
      body:    SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Form(
            key: myFormKey,
            child: Column(
              children: [
            
                CustomInputField(labelText: 'Nombre', hintText: 'Nombre del usuairo', formProperty: 'first_name', formValues: formValues),
                const SizedBox( height: 30 ),
            
                CustomInputField(labelText: 'Apellido', hintText: 'Apellido del usuairo', formProperty: 'last_name', formValues: formValues),
                const SizedBox( height: 30 ),
            
                CustomInputField(labelText: 'Correo', hintText: 'Correo del usuairo', keyboardType: TextInputType.emailAddress, formProperty: 'email', formValues: formValues),
                const SizedBox( height: 30 ),
            
                CustomInputField(labelText: 'Contrasenia', hintText: 'Contrasenia del usuairo',  obscureText: true, formProperty: 'password', formValues: formValues),
                const SizedBox( height: 30 ),
            
                DropdownButtonFormField<String>(
                  items: [
                    const DropdownMenuItem(value: 'Admin', child: Text('Admin')),
                    const DropdownMenuItem(value: 'Superuser', child: Text('Superuser')),
                    const DropdownMenuItem(value: 'Developer', child: Text('Developer')),
                    const DropdownMenuItem(value: 'Jr. Developer', child: Text('Jr. Developer')),

                  ], 
                  onChanged: (value){
                    formValues['role'] = value ?? 'Admin';
                  }
                ),

                ElevatedButton(
                  child: const SizedBox(
                    width: double.infinity,
                    child: Center(
                      child: Text('Guardar'),
                    ),
                  ),
                  onPressed: () {
                    FocusScope.of(context).requestFocus(FocusNode());
                  },
                )
              ],
            ),
          ),
        ),
      ), 
    );
  }
}
