import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class photoPicker extends StatelessWidget {
  const photoPicker(this._pickedImage, {super.key});
  final XFile? _pickedImage;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: double.maxFinite,
      decoration: BoxDecoration(color: Colors.white),
      child: Row(
        spacing: 8,
        children: [
          Container(
            height: 50,
            width: 100,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(10),
                bottomLeft: Radius.circular(10),
              ),
              color: Colors.grey,
            ),
            child: Center(
              child: Text(
                'Photo',
                style: TextStyle(color: Colors.white, fontSize: 20),
              ),
            ),
          ),
          Text(
            _pickedImage==null ? 'Select Photos': _pickedImage.name,
            style: TextTheme.of(
              context,
            ).bodyMedium?.copyWith(color: Colors.black),
          ),
        ],
      ),
    );
  }
}
