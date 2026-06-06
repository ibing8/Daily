import 'package:flutter/material.dart';
import 'package:daily_apps/core.dart';
import 'package:daily_apps/model/response/users.dart';

class LoginController extends State<LoginView> {
  static late LoginController instance;
  late LoginView view;

  @override
  void initState() {
    super.initState();
    instance = this;
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.build(context, this);

  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String? username;
  String? password;
  Users? users;

  doLogin() async {
    bool isValid = formKey.currentState!.validate();
    if(!isValid)
      return;

    showLoading();

    bool isSuccess = await AuthService().login(
      username: username!,
      password: password!
    );

    hideLoading();

    if (!isSuccess) {
      showInfoDialog("Wrong username or password!");
      return;
    }
    users = await UsersService().getUser(AuthService.usernames.toString());
    setState(() {});

    Get.offAll(MainNavigationView());
  }
}
    