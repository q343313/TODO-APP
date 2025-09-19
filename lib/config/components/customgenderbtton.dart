


import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../getx/addusercontroller.dart';

class GenderDropdown extends StatelessWidget {
  final AddUserController addUserController;
  const GenderDropdown( {super.key,required this.addUserController});

  @override
  Widget build(BuildContext context) {
    return Obx(()=>DropdownButtonFormField<String>(
      value: addUserController.selectedgender,
      style: TextStyle(fontFamily: "title",fontSize: 12,color: Colors.black),
      hint: const Text("Gender"), // 🔹 Default text
      decoration: InputDecoration(
        border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.blue)
        ),
        contentPadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      ),
      items: addUserController.genders.map((String category) {
        return DropdownMenuItem<String>(
          value: category,
          child: Text(category),
        );
      }).toList(),
      onChanged: (value){
        addUserController.change_gender(value!);
        print(addUserController.selectedgender);
      },
    ));
  }
}