import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';

class ProfileController extends GetxController{
  TextEditingController nameController = TextEditingController(text: "YasinAK");
  TextEditingController phoneController = TextEditingController(text: "+98 09945040125");
  TextEditingController bioController = TextEditingController(text: "Every one want it, arrive it");

  void editProfile() async{

  }

  XFile? pickedFile;
  void selectImage({required BuildContext context}) async {
    final ImagePicker _imagePicker = ImagePicker();

    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                "Select Image",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text("Gallery"),
                onTap: () async {
                  final XFile? image = await _imagePicker.pickImage(
                    source: ImageSource.gallery,
                    imageQuality: 80, // optional: compress image
                  );
                  Navigator.pop(context); // close bottom sheet
                  if (image != null) {
                   pickedFile = image;

                    // Use the image.path or File(image.path)
                  }
                },
              ),
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text("Camera"),
                onTap: () async {
                  final XFile? image = await _imagePicker.pickImage(
                    source: ImageSource.camera,
                    imageQuality: 80,
                  );
                  Navigator.pop(context);
                  if (image != null) {
                    pickedFile = image;
                    // Use the image.path or File(image.path)
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }


}
