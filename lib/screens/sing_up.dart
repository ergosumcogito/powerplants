import 'package:flutter/material.dart';
import 'package:frontend/widgets/custom_input_widget.dart';
import 'package:frontend/widgets/custom_scaffold_widget.dart';
import 'package:frontend/l10n/app_localizations.dart';

class SignUp extends StatefulWidget {
  const SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> with SingleTickerProviderStateMixin {
  final TextEditingController accountNameController = TextEditingController();
  final TextEditingController accountPasswordController =
      TextEditingController();
  final TextEditingController accountPasswordRepeatController =
      TextEditingController();
  bool isAccountNameValid = true;
  bool isAccountPasswordValid = true;
  bool isAccountPasswordRepeatValid = true;

  late final ScrollController _leftCtrl;
  late final ScrollController _rightCtrl;
  late final AnimationController _animCtrl;

  @override
  void initState() {
    super.initState();
    _leftCtrl = ScrollController();
    _rightCtrl = ScrollController();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 20),
    )..addListener(_syncScroll);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && _leftCtrl.hasClients && _rightCtrl.hasClients) {
        _syncScroll();
        _animCtrl.repeat();
      }
    });
  }

  void _syncScroll() {
    if (!_leftCtrl.hasClients || !_rightCtrl.hasClients) return;

    final maxLeft = _leftCtrl.position.maxScrollExtent;
    final maxRight = _rightCtrl.position.maxScrollExtent;
    final t = _animCtrl.value;

    _leftCtrl.jumpTo(t * maxLeft);
    _rightCtrl.jumpTo((1 - t) * maxRight);
  }

  @override
  void dispose() {
    _animCtrl.dispose();
    _leftCtrl.dispose();
    _rightCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          buildBackgroundGrid(),
          Hero(
            tag: 'sign_card',
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(24))),
                child: Padding(
                  padding: EdgeInsets.only(
                    top: 24.0,
                    left: 24,
                    right: 24,
                    bottom: 32,
                  ),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        CustomInputWidget(
                          controller: accountNameController,
                          label: 'Username',
                          hint: 'Enter Username...',
                          isRequired: true,
                          isValid: isAccountNameValid,
                        ),
                        CustomInputWidget(
                          controller: accountPasswordController,
                          label: 'Password',
                          hint: 'Enter Password...',
                          isRequired: true,
                          isValid: isAccountNameValid,
                          isPassword: true,
                        ),
                        CustomInputWidget(
                          controller: accountPasswordRepeatController,
                          label: 'Repeat Password',
                          hint: 'Repeat Password...',
                          isRequired: true,
                          isValid: isAccountPasswordRepeatValid,
                          isPassword: true,
                        ),
                        Align(
                          alignment: Alignment.bottomCenter,
                          child: Center(
                            child: GestureDetector(
                              onTap: () {
                                setState(() {
                                  Navigator.of(context)
                                      .pushReplacementNamed('/homeoverview');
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
                                    AppLocalizations.of(context)!
                                        .add_plant_confirm,
                                    style: TextStyle(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .onPrimary,
                                      fontSize: 20,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          spacing: 4,
                          children: [
                            Text(
                              'Already have an account?',
                              style: Theme.of(context).textTheme.bodySmall,
                            ),
                            GestureDetector(
                              onTap: () {
                                setState(() {
                                  Navigator.of(context)
                                      .pushReplacementNamed('/signin');
                                });
                              },
                              child: Text(
                                'Sign in!',
                                style: Theme.of(context)
                                    .textTheme
                                    .bodySmall!
                                    .copyWith(
                                      color: Theme.of(context)
                                          .colorScheme
                                          .secondary,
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
                                  style: Theme.of(context)
                                      .textTheme
                                      .bodySmall!
                                      .copyWith(
                                        color: Theme.of(context)
                                            .colorScheme
                                            .secondary,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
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

  Widget buildBackgroundGrid() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SingleChildScrollView(
          controller: _leftCtrl,
          child: Column(
            spacing: 4,
            children: List.generate(
              8,
              (i) => buildBackgroundTile(i),
            ),
          ),
        ),
        SingleChildScrollView(
          controller: _rightCtrl,
          child: Column(
            spacing: 4,
            children: List.generate(
              8,
              (i) => buildBackgroundTile(i),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildBackgroundTile(int index) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Theme.of(context).colorScheme.secondary,
      ),
      width: MediaQuery.of(context).size.width / 2 - 8,
      height: 250,
    );
  }
}
