import 'dart:convert';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:frontend/models/account.dart';
import 'package:frontend/services/account_service.dart';
import 'package:frontend/services/api_client.dart';
import 'package:frontend/widgets/custom_input_widget.dart';
import 'package:frontend/l10n/app_localizations.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SignIn extends StatefulWidget {
  const SignIn({Key? key}) : super(key: key);

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> with TickerProviderStateMixin {
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _repeatPasswordController = TextEditingController();

  bool isNameValid = true;
  bool isPasswordValid = true;
  bool isRepeatPasswordValid = true;

  late final ScrollController _leftCtrl;
  late final ScrollController _rightCtrl;
  late final AnimationController _bgAnimCtrl;

  bool _showSignUp = false;
  late final AccountService _accountService;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _leftCtrl = ScrollController();
    _rightCtrl = ScrollController();
    _bgAnimCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 300),
    )..addListener(_syncScroll);

    _accountService = AccountService(ApiClient('http://10.0.2.2:8080/api'));

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _leftCtrl.hasClients && _rightCtrl.hasClients) {
        _syncScroll();
        _bgAnimCtrl.repeat();
      }
    });
    handleSharedPrefsLogin();
  }

  void _syncScroll() {
    if (!_leftCtrl.hasClients || !_rightCtrl.hasClients) return;
    final maxLeft = _leftCtrl.position.maxScrollExtent;
    final maxRight = _rightCtrl.position.maxScrollExtent;
    final t = _bgAnimCtrl.value;
    _leftCtrl.jumpTo(t * maxLeft);
    _rightCtrl.jumpTo((1 - t) * maxRight);
  }

  @override
  void dispose() {
    _bgAnimCtrl.dispose();
    _leftCtrl.dispose();
    _rightCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleSignIn() async {
    final loginName = _nameController.text.trim();
    final password = _passwordController.text;

    setState(() {
      if (loginName.isEmpty) {
        isNameValid = false;
        return;
      }

      if (password.isEmpty) {
        isPasswordValid = false;
        return;
      }

      _isLoading = true;
    });
    try {
      final token = await _accountService.login(loginName, password);

      isNameValid = true;
      isPasswordValid = true;

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('jwt_token', token);

      final accounts = await _accountService.getAllAccounts();
      final match = accounts.firstWhere(
        (a) => a.loginName == loginName && a.loginPassword == password,
      );
      await prefs.setString('account', jsonEncode(match.toJson()));

      Navigator.of(context).pushReplacementNamed(
        '/homeoverview',
        arguments: match,
      );
    } catch (e) {
      setState(() {
        isNameValid = false;
        isPasswordValid = false;
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  Future<void> _handleSignUp() async {
    final loginName = _nameController.text.trim();
    final password = _passwordController.text;
    final repeat = _repeatPasswordController.text.trim();

    setState(() {
      if (loginName.isEmpty) {
        isNameValid = false;
        return;
      } else {
        isNameValid = true;
      }

      if (password.isEmpty) {
        isPasswordValid = false;
        return;
      }

      if (repeat.isEmpty) {
        isRepeatPasswordValid = false;
        return;
      }

      if (password != repeat) {
        isPasswordValid = false;
        isRepeatPasswordValid = false;
        return;
      }

      if (_passwordController.text != password) {
        isPasswordValid = false;
        isRepeatPasswordValid = false;
        return;
      }

      isNameValid = true;
      isPasswordValid = true;
      isRepeatPasswordValid = true;

      _isLoading = true;
    });

    if (!isNameValid || !isPasswordValid || !isRepeatPasswordValid) {
      return;
    }

    try {
      final newAccount = Account(
        publicName: loginName,
        loginName: loginName,
        loginPassword: password,
      );

      final created = await _accountService.createAccount(newAccount, null);
      final token = await _accountService.login(loginName, password);
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('jwt_token', token);

      prefs.setString('account', jsonEncode(created.toJson()));

      Navigator.of(context).pushReplacementNamed(
        '/homeoverview',
        arguments: created,
      );
    } catch (e) {
      setState(() {
        isNameValid = false;
        isPasswordValid = false;
      });
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          _buildBackgroundGrid(),
          Hero(
            tag: 'sign_card',
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: colorScheme.surface,
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(24),
                  ),
                ),
                child: AnimatedSize(
                  alignment: Alignment.topCenter,
                  duration: const Duration(milliseconds: 300),
                  curve: Curves.easeInOut,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(24, 24, 24, 32),
                    child: SingleChildScrollView(
                      child: _showSignUp
                          ? _buildSignUpContent(
                              onToggle: () =>
                                  setState(() => _showSignUp = false),
                            )
                          : _buildSignInContent(
                              onToggle: () =>
                                  setState(() => _showSignUp = true),
                            ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignInContent({required VoidCallback onToggle}) {
    return Column(
      key: const ValueKey('sign_in'),
      children: [
        CustomInputWidget(
          controller: _nameController,
          label: 'Username',
          hint: 'Enter Username...',
          isRequired: true,
          isValid: isNameValid,
        ),
        CustomInputWidget(
          controller: _passwordController,
          label: 'Password',
          hint: 'Enter Password...',
          isRequired: true,
          isPassword: true,
          isValid: isPasswordValid,
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.bottomCenter,
          child: Center(
            child: GestureDetector(
              // onTap: () {
              //   setState(() {
              //     Navigator.of(context).pushReplacementNamed('/homeoverview');
              //   });
              // },
              onTap: _isLoading ? null : _handleSignIn,
              child: Container(
                margin: EdgeInsets.only(top: 8, bottom: 8),
                width: 350,
                height: 50,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: _isLoading
                      ? CircularProgressIndicator(
                          color: Theme.of(context).colorScheme.onPrimary,
                        )
                      : Text(
                          AppLocalizations.of(context)!.add_plant_confirm,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onPrimary,
                            fontSize: 20,
                          ),
                        ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "Don't have an account?",
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(width: 4),
            GestureDetector(
              onTap: onToggle,
              child: Text(
                'Sign up!',
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: Theme.of(context).colorScheme.secondary,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 48.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 4,
            children: [
              Text(
                'Read our',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'privacy notice!',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Sign Up form
  Widget _buildSignUpContent({required VoidCallback onToggle}) {
    return Column(
      key: const ValueKey('sign_up'),
      children: [
        CustomInputWidget(
          controller: _nameController,
          label: 'Username',
          hint: 'Enter Username...',
          isRequired: true,
          isValid: isNameValid,
        ),
        CustomInputWidget(
          controller: _passwordController,
          label: 'Password',
          hint: 'Enter Password...',
          isRequired: true,
          isPassword: true,
          isValid: isPasswordValid,
        ),
        CustomInputWidget(
          controller: _repeatPasswordController,
          label: 'Repeat Password',
          hint: 'Repeat Password...',
          isRequired: true,
          isPassword: true,
          isValid: isRepeatPasswordValid,
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.bottomCenter,
          child: Center(
            child: GestureDetector(
              // onTap: () {
              //   setState(() {
              //     Navigator.of(context).pushReplacementNamed('/homeoverview');
              //   });
              // },
              onTap: _isLoading ? null : _handleSignUp,
              child: Container(
                margin: EdgeInsets.only(top: 8, bottom: 8),
                width: 350,
                height: 50,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: _isLoading
                      ? CircularProgressIndicator(
                          color: Theme.of(context).colorScheme.onPrimary,
                        )
                      : Text(
                          AppLocalizations.of(context)!.add_plant_confirm,
                          style: TextStyle(
                            color: Theme.of(context).colorScheme.onPrimary,
                            fontSize: 20,
                          ),
                        ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(height: 24),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Already have an account?',
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(width: 4),
            GestureDetector(
              onTap: onToggle,
              child: Text(
                'Sign in!',
                style: Theme.of(context).textTheme.bodySmall!.copyWith(
                      color: Theme.of(context).colorScheme.secondary,
                      fontWeight: FontWeight.bold,
                    ),
              ),
            ),
          ],
        ),
        Padding(
          padding: const EdgeInsets.only(top: 48.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 4,
            children: [
              Text(
                'Read our',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              GestureDetector(
                onTap: () {},
                child: Text(
                  'privacy notice!',
                  style: Theme.of(context).textTheme.bodySmall!.copyWith(
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Background grid builder
  Widget _buildBackgroundGrid() {
    return Row(
      children: [
        Expanded(
            child: Padding(
          padding: const EdgeInsets.only(right: 4, left: 8),
          child: _buildScrollingColumn(_leftCtrl),
        )),
        Expanded(
            child: Padding(
          padding: const EdgeInsets.only(left: 4, right: 8),
          child: _buildScrollingColumn(_rightCtrl),
        )),
      ],
    );
  }

  Widget _buildScrollingColumn(ScrollController ctrl) {
    return SingleChildScrollView(
      clipBehavior: Clip.none,
      controller: ctrl,
      child: Column(
        children: List.generate(100, (i) {
          final rndIndex = Random().nextInt(10);
          return Container(
            margin: const EdgeInsets.only(bottom: 4),
            width: double.infinity,
            height: 250,
            decoration: BoxDecoration(boxShadow: [
              BoxShadow(
                color: Colors.black45,
                spreadRadius: 1,
                blurRadius: 3,
                offset: Offset(0, 0), // changes position of shadow
              ),
            ]),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/images/bg_$rndIndex.jpg',
                fit: BoxFit.cover,
              ),
            ),
          );
        }),
      ),
    );
  }

  void handleSharedPrefsLogin() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('jwt_token');
  }
}
