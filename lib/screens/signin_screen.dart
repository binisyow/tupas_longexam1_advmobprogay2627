import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants.dart';
import '../models/user.dart';
import '../services/user_service.dart';
import '../widgets/custom_dialogs.dart';
import '../widgets/custom_inkwell_button.dart';
import '../widgets/custom_textformfield.dart';

class SigninScreen extends StatefulWidget {
	const SigninScreen({super.key});

	@override
	State<SigninScreen> createState() => _SigninScreenState();
}

class _SigninScreenState extends State<SigninScreen> {
	final usernameController = TextEditingController();
	final passwordController = TextEditingController();
	final formKey = GlobalKey<FormState>();
	bool obscurePassword = true;

	Future<void> login() async {
		try {
			final User user = await UserService().login(
				usernameController.text,
				passwordController.text,
			);
			if (!mounted) return;
			Navigator.pushReplacementNamed(context, '/home', arguments: user);
		} catch (error) {
			if (!mounted) return;
			customDialog(
				context,
				title: 'Error',
				content: error.toString().replaceFirst('Exception: ', ''),
			);
		}
	}

	@override
	Widget build(BuildContext context) {
		return Scaffold(
			body: SingleChildScrollView(
				child: SizedBox(
					height: ScreenUtil().screenHeight,
					child: Form(
						key: formKey,
						child: Column(
							mainAxisAlignment: MainAxisAlignment.spaceBetween,
							children: [
								Container(height: 40.h, color: FB_DARK_PRIMARY),
								Padding(
									padding: EdgeInsets.symmetric(horizontal: 25.w),
									child: Column(
										children: [
											Image.asset('assets/images/logo.png', height: 230.h, width: 230.w),
											SizedBox(height: 30.h),
											CustomTextFormField(
												height: 12.h,
												width: 12.w,
												controller: usernameController,
												fontSize: 17.sp,
												fontColor: FB_DARK_PRIMARY,
												hintText: 'Username',
												validator: (value) => value == null || value.isEmpty ? 'Enter your username' : null,
												onSaved: (_) {},
											),
											SizedBox(height: 10.h),
											CustomTextFormField(
												height: 12.h,
												width: 12.w,
												controller: passwordController,
												fontSize: 17.sp,
												fontColor: FB_DARK_PRIMARY,
												hintText: 'Password',
												isObscure: obscurePassword,
												validator: (value) => value == null || value.isEmpty ? 'Enter your password' : null,
												onSaved: (_) {},
												suffixIcon: IconButton(
													icon: Icon(obscurePassword ? Icons.visibility_off : Icons.visibility),
													onPressed: () => setState(() => obscurePassword = !obscurePassword),
												),
											),
											SizedBox(height: 40.h),
											CustomInkwellButton(
												buttonName: 'Login',
												height: 40.h,
												width: ScreenUtil().screenWidth,
												fontSize: 15.sp,
												onTap: () {
													if (formKey.currentState!.validate()) login();
												},
											),
										],
									),
								),
								Container(
									height: 55.h,
									width: ScreenUtil().screenWidth,
									color: FB_DARK_PRIMARY,
									alignment: Alignment.center,
									child: Text(
										'Use a DummyJSON test account to sign in',
										style: TextStyle(color: Colors.grey.shade200, fontSize: 14.sp),
									),
								),
							],
						),
					),
				),
			),
		);
	}
}
