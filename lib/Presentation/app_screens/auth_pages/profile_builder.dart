import 'dart:typed_data';
import 'package:flutter/material.dart';
import 'package:homing/Data/models/userModel.dart';
import 'package:homing/Data/repositories/userRepository.dart';
import 'package:homing/Domain/services/pushNotification.dart';
import 'package:homing/Presentation/app_screens/fragment_pages/home_page.dart';
import 'package:homing/Presentation/controllers/profile_controller.dart';
import 'package:homing/Presentation/widgets/button_Model/basic_button.dart';
import 'package:homing/Presentation/widgets/textfield_Model/basic_textfield.dart';


import '../../../config/utils/navigation_utils.dart';
import '../../../config/utils/ui_utils.dart';

class ProfileBuilder extends StatefulWidget {
  const ProfileBuilder({Key? key}) : super(key: key);

  @override
  State<ProfileBuilder> createState() => _ProfileBuilderState();
}

class _ProfileBuilderState extends State<ProfileBuilder> {
  late TextEditingController fullName = TextEditingController();
  late TextEditingController userName = TextEditingController();
  late TextEditingController bio = TextEditingController();
  Uint8List? _compressedImage;

  @override
  void initState() {
    super.initState();
    fullName = TextEditingController();
    userName = TextEditingController();
    bio = TextEditingController();
  }

  @override
  void dispose() {
    fullName.dispose();
    userName.dispose();
    bio.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            const SizedBox(height: 60),
            Image.asset('assets/images/homing.png', scale: 8),
            const SizedBox(height: 25),
            const Text(
              "Create a new profile",
              style: TextStyle(
                fontWeight: FontWeight.w500,
                fontSize: 28,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 5),
            const Text(
              "Complete your profile to continue",
              style: TextStyle(
                fontWeight: FontWeight.w300,
                fontSize: 18,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 25),
            Stack(
              children: [
                if (_compressedImage != null)
                  CircleAvatar(
                    radius: 64,
                    backgroundImage: MemoryImage(_compressedImage!),
                  )
                else
                  const CircleAvatar(
                    radius: 64,
                    backgroundImage: AssetImage('assets/images/user_dp.png'),
                  ),
                Positioned(
                  bottom: -10,
                  left: 80,
                  child: IconButton(
                    onPressed: profileState,
                    icon: const Icon(
                      Icons.add_a_photo,
                      color: Colors.grey,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            BasicTextField(
              controller: fullName,
              hinttext: 'Full name',
              hiddentext: false,
              suffix: const Icon(
                Icons.person_2_outlined,
                color: Colors.white,
              ),
              suffixontap: () {},
            ),
            const SizedBox(height: 15),
            BasicTextField(
              controller: userName,
              hinttext: 'User name',
              hiddentext: false,
              suffix: const Icon(
                Icons.email_outlined,
                color: Colors.white,
              ),
              suffixontap: () {},
            ),
            const SizedBox(height: 15),
            BasicTextField(
              controller: bio,
              hinttext: 'Bio',
              hiddentext: false,
              suffix: const Icon(
                Icons.email_outlined,
                color: Colors.white,
              ),
              suffixontap: () {},
            ),
            const SizedBox(height: 25),
            Basic_Button(
              Action_name: 'Continue',
              ontap: createProfile,
            ),
          ],
        ),
      ),
    );
  }

  ///profile creator
  void createProfile() async {
    UserRepository userRepository = UserRepository();
    String? phoneNumber = await getPhoneNumber();
    String? fcmToken = await PushMessagingService().getDeviceToken();
    UserModel user = UserModel(
      fullName: fullName.text,
      userName: userName.text,
      bio: bio.text,
      profileImageUrl: '',
      phoneNumber: phoneNumber,
      fcmToken: fcmToken,
      isOnline: true,
      isTyping: false,
    );
    showProgressbar(context, 'Compressing image...');

    if(fullName.text.isEmpty){
      showSnackbar(context, Colors.red, 'Name is required');
    }

    if(userName.text.isEmpty){
      showSnackbar(context,Colors.red ,'Create a User Name');
    }

    if(bio.text.isEmpty){
      showSnackbar(context, Colors.red, 'Bio is required');
    }

    else{
      userRepository.saveUser(user, _compressedImage!).then((response) {
        // Show a progress indicator while uploading the image
        showProgressbar(context, 'Uploading image...');
        if (response.startsWith('Data saved')) {
          Future.delayed(const Duration(seconds: 1), () {
            hideProgressbar(context);
            nextScreenReplace(context, const Homepage());
          });
        } else {
          showSnackbar(context, Colors.red, response);
        }
      });
    }
  }

  ///image selector
  void profileState() {
    ProfileController().selectImage().then((compressedImage) {
      setState(() {
        _compressedImage = compressedImage;
      });
    });
  }
}
