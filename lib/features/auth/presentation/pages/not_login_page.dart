import 'package:go_router/go_router.dart';
import 'package:hospital_app/common/widgets/custom_app_bar.dart';
import 'package:hospital_app/common/widgets/nav_botton_icon.dart';
import 'package:hospital_app/common/widgets/primary_button.dart';
import 'package:material_ui/material_ui.dart';
import 'package:hospital_app/common/constants/app_icons.dart';
import 'package:hospital_app/common/theme/app_theme.dart';
class NotLoginPage extends StatelessWidget{
  const NotLoginPage({super.key});

  static const String _title = 'You are not signed in';
  static const String _subTitle = 'Sign in to manage your profile \nand appointments.';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: 'Profile'),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          // mainAxisSize: MainAxisSize.min,
          children: [
            Material(
              color: AppColor.primary.p60,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(50),
                side: BorderSide(color: AppColor.primary, width: 1.2),
              ),
              clipBehavior: Clip.antiAlias,
              child: const SizedBox(
                width: 72,
                height: 72,
                child: Center(
                  child: AppSvgIcon(
                    AppIcons.profile, 
                    color: Colors.white, 
                    size: 42
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              _title,
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: Colors.black,
                fontSize: 24
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              _subTitle,
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: AppColor.primary,
                fontSize: 18,
              ),
              textAlign: TextAlign.center,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 12),
              child: PrimaryButton(
                label: 'Sign In / Sign Up',
                onPressed: () => context.push('/login'),
                backgroundColor: AppColor.primary.p60,
                style: ElevatedButton.styleFrom(
                  side: const BorderSide(color: AppColor.primary, width: 1.2),
                ),
              ),
            )
                       
          ],
        ),
      ),
    );
  }

}