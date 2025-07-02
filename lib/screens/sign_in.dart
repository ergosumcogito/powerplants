import 'dart:math';

import 'package:flutter/material.dart';
import 'package:frontend/widgets/custom_input_widget.dart';
import 'package:frontend/l10n/app_localizations.dart';

class SignIn extends StatefulWidget {
  const SignIn({Key? key}) : super(key: key);

  @override
  State<SignIn> createState() => _SignInState();
}

class _SignInState extends State<SignIn> with TickerProviderStateMixin {
  final _nameController = TextEditingController();
  final _passwordController = TextEditingController();
  final _repeatPasswordController = TextEditingController();

  late final ScrollController _leftCtrl;
  late final ScrollController _rightCtrl;
  late final AnimationController _bgAnimCtrl;

  bool _showSignUp = false;

  @override
  void initState() {
    super.initState();
    _leftCtrl = ScrollController();
    _rightCtrl = ScrollController();
    _bgAnimCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 300),
    )..addListener(_syncScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _leftCtrl.hasClients && _rightCtrl.hasClients) {
        _syncScroll();
        _bgAnimCtrl.repeat();
      }
    });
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
        ),
        CustomInputWidget(
          controller: _passwordController,
          label: 'Password',
          hint: 'Enter Password...',
          isRequired: true,
          isPassword: true,
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.bottomCenter,
          child: Center(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  Navigator.of(context).pushReplacementNamed('/homeoverview');
                });
              },
              child: Container(
                margin: EdgeInsets.only(top: 8, bottom: 8),
                width: 350,
                height: 50,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: Text(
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
        ),
        CustomInputWidget(
          controller: _passwordController,
          label: 'Password',
          hint: 'Enter Password...',
          isRequired: true,
          isPassword: true,
        ),
        CustomInputWidget(
          controller: _repeatPasswordController,
          label: 'Repeat Password',
          hint: 'Repeat Password...',
          isRequired: true,
          isPassword: true,
        ),
        const SizedBox(height: 16),
        Align(
          alignment: Alignment.bottomCenter,
          child: Center(
            child: GestureDetector(
              onTap: () {
                setState(() {
                  Navigator.of(context).pushReplacementNamed('/homeoverview');
                });
              },
              child: Container(
                margin: EdgeInsets.only(top: 8, bottom: 8),
                width: 350,
                height: 50,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: Text(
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
}
