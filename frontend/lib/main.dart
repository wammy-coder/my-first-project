import 'package:flutter/material.dart';
import 'firebase_push_service.dart';
import 'package:serverpod_auth_idp_flutter/serverpod_auth_idp_flutter.dart';
import 'backend_service.dart';
import 'razorpay_service.dart';
import 'tourvia_theme.dart';
import 'admin_full.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await FirebasePushService.initialize();
  await BackendService.initializeAuth();
  runApp(const TourviaApp());
}

class TourviaApp extends StatelessWidget {
  const TourviaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Tourvia',
      theme: tourviaTheme(),
      home: const SplashScreen(),
    );
  }
}

// -------------------- APP DATA --------------------

class Tour {
  final int? id;
  final String title;
  final String location;
  final String price;
  final IconData icon;
  final String imageAsset;

  const Tour({
    this.id,
    required this.title,
    required this.location,
    required this.price,
    required this.icon,
    required this.imageAsset,
  });
}

List<Tour> allTours = [
  Tour(
    title: 'Goa Beach Trip',
    location: 'Goa',
    price: '₹7,499',
    icon: Icons.beach_access,
    imageAsset: 'assets/categories/beaches.png',
  ),
  Tour(
    title: 'Manali Escape',
    location: 'Himachal Pradesh',
    price: '₹8,999',
    icon: Icons.terrain,
    imageAsset: 'assets/categories/mountains.png',
  ),
  Tour(
    title: 'Rajasthan Heritage',
    location: 'Rajasthan',
    price: '₹10,999',
    icon: Icons.account_balance,
    imageAsset: 'assets/categories/heritage.png',
  ),
  Tour(
    title: 'Kerala Backwaters',
    location: 'Kerala',
    price: '₹9,999',
    icon: Icons.forest,
    imageAsset: 'assets/categories/nature.png',
  ),
  Tour(
    title: 'Kashmir Valley',
    location: 'Kashmir',
    price: '₹11,999',
    icon: Icons.landscape,
    imageAsset: 'assets/categories/mountains.png',
  ),
  Tour(
    title: 'Jaipur City Tour',
    location: 'Jaipur',
    price: '₹6,499',
    icon: Icons.location_city,
    imageAsset: 'assets/categories/heritage.png',
  ),
];

class AppData {
  // User-specific data starts empty for a fresh frontend session.
  static final List<Tour> wishlist = [];

  static Tour? cartTour;
  static int cartQuantity = 1;

  static final List<Map<String, String>> bookings = [];

  static bool isLoggedIn = false;
  static String userRole = 'user';
  static bool get isAdmin => userRole == 'admin';
  static bool notificationsEnabled = true;
  static bool darkMode = false;
  static String language = 'English';
  static String userName = 'Tourvia User';
  static String userEmail = 'user@tourvia.com';
  static String userPhone = '+91 98765 43210';

  static final List<Map<String, String>> notifications = [
    {
      'title': 'Special travel offer',
      'message': 'Get exciting offers on selected trips.',
      'type': 'offer',
    },
  ];

  static void startSession({
    String? name,
    required String email,
    String role = 'user',
  }) {
    isLoggedIn = true;
    userRole = role.trim().toLowerCase() == 'admin' ? 'admin' : 'user';
    userEmail = email.trim();

    if (name != null && name.trim().isNotEmpty) {
      userName = name.trim();
    } else {
      final localPart = email.trim().split('@').first.replaceAll(
            RegExp(r'[^A-Za-z0-9 ]'),
            ' ',
          );

      final words = localPart
          .split(RegExp(r'\s+'))
          .where((word) => word.isNotEmpty)
          .map(
            (word) => word[0].toUpperCase() + word.substring(1).toLowerCase(),
          )
          .toList();

      userName = words.isEmpty ? 'Tourvia User' : words.join(' ');
    }
  }

  static void logout() {
    isLoggedIn = false;
    userRole = 'user';
    userName = 'Tourvia User';
    userEmail = 'user@tourvia.com';
    userPhone = '+91 98765 43210';
    wishlist.clear();
    cartTour = null;
    cartQuantity = 1;
    bookings.clear();
    notifications
      ..clear()
      ..add({
        'title': 'Welcome to Tourvia',
        'message': 'Login to start planning your next trip.',
        'type': 'system',
      });
  }
}

// -------------------- SPLASH / AUTH --------------------

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const LoginPage()),
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              TourviaColors.dark,
              TourviaColors.primary,
              TourviaColors.accent,
            ],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 120,
                height: 120,
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(32),
                ),
                child: Image.asset(
                  'assets/tourvia_logo.png',
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(height: 22),
              const Text(
                'TOURVIA',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 3,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Explore. Experience. Remember.',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();
  late final EmailAuthController authController;

  @override
  void initState() {
    super.initState();
    authController = EmailAuthController(
      client: BackendService.client,
      startScreen: EmailFlowScreen.login,
    );
  }

  @override
  void dispose() {
    authController.dispose();
    super.dispose();
  }

  Future<void> login() async {
    if (!formKey.currentState!.validate()) return;

    try {
      await authController.login();

      final profile = await BackendService.ensureProfile(
        email: authController.emailController.text.trim(),
      );

      await BackendService.saveFcmToken(FirebasePushService.token);

      if (profile?.blocked == true) {
        await BackendService.signOut();
        throw Exception('Your account has been blocked by admin.');
      }

      AppData.startSession(
        name: profile?.fullName ??
            authController.emailController.text.trim().split('@').first,
        email: authController.emailController.text.trim(),
        role: profile?.role ?? 'user',
      );

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
        (_) => false,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(_authErrorMessage(error))),
      );
    }
  }

  Future<void> forgotPassword() async {
    final email = authController.emailController.text.trim();

    final emailPattern = RegExp(
      r'^[^\s@]+@[^\s@]+\.[^\s@]+$',
    );

    if (email.isEmpty || !emailPattern.hasMatch(email)) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter your valid registered email first.'),
        ),
      );
      return;
    }

    // Fresh controller only for this password-reset request.
    // This prevents an old request ID / old auth flow state being reused.
    final resetController = EmailAuthController(
      client: BackendService.client,
      startScreen: EmailFlowScreen.requestPasswordReset,
    );

    resetController.emailController.text = email;

    try {
      // STEP 1: Request a fresh OTP.
      await resetController.startPasswordReset();

      if (!mounted) return;

      final otpController = TextEditingController();

      // STEP 2: Get the exact 4-digit code from the user.
      final verificationCode = await showDialog<String>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Check your email'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'A new 4-digit verification code was sent to $email',
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: otpController,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  autofocus: true,
                  decoration: const InputDecoration(
                    labelText: '4-digit code',
                    prefixIcon: Icon(Icons.verified_outlined),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () {
                  final code = otpController.text.trim();

                  if (!RegExp(r'^\d{4}$').hasMatch(code)) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Enter the complete 4-digit code.',
                        ),
                      ),
                    );
                    return;
                  }

                  Navigator.pop(dialogContext, code);
                },
                child: const Text('Verify'),
              ),
            ],
          );
        },
      );

      await Future<void>.delayed(
        const Duration(milliseconds: 350),
      );
      otpController.dispose();

      if (verificationCode == null || !mounted) return;

      // Important: verify against THIS fresh reset request.
      resetController.verificationCodeController.text = verificationCode;

      await resetController.verifyPasswordResetCode();

      if (!mounted) return;

      // STEP 3: Ask for the new TourVia password only after OTP succeeds.
      final newPasswordController = TextEditingController();
      final confirmPasswordController = TextEditingController();

      final newPassword = await showDialog<String>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Create new TourVia password'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'This changes only your TourVia password. '
                  'Your Gmail password will not change.',
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: newPasswordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'New password',
                    prefixIcon: Icon(Icons.lock_outline),
                  ),
                ),
                const SizedBox(height: 12),
                TextField(
                  controller: confirmPasswordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: 'Confirm new password',
                    prefixIcon: Icon(Icons.lock_reset_outlined),
                  ),
                ),
              ],
            ),
            actions: [
              FilledButton(
                onPressed: () {
                  final password = newPasswordController.text;

                  if (password.length < 8) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Password must be at least 8 characters.',
                        ),
                      ),
                    );
                    return;
                  }

                  if (password != confirmPasswordController.text) {
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      const SnackBar(
                        content: Text(
                          'Passwords do not match.',
                        ),
                      ),
                    );
                    return;
                  }

                  Navigator.pop(dialogContext, password);
                },
                child: const Text('Change password'),
              ),
            ],
          );
        },
      );

      await Future<void>.delayed(
        const Duration(milliseconds: 350),
      );

      newPasswordController.dispose();
      confirmPasswordController.dispose();

      if (newPassword == null || !mounted) return;

      // STEP 4: Save the new password.
      resetController.passwordController.text = newPassword;

      await resetController.finishPasswordReset();

      // finishPasswordReset authenticates the account.
      final profile = await BackendService.ensureProfile(
        email: email,
      );

      if (profile?.blocked == true) {
        await BackendService.signOut();
        throw Exception(
          'Your account has been blocked by admin.',
        );
      }

      AppData.startSession(
        name: profile?.fullName ?? email.split('@').first,
        email: email,
        role: profile?.role ?? 'user',
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Password changed successfully.',
          ),
        ),
      );

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (_) => const HomePage(),
        ),
        (_) => false,
      );
    } catch (error) {
      if (!mounted) return;

      final message = error.toString();

      String friendly = message.replaceFirst('Exception: ', '');

      if (message.contains('PasswordReset') && message.contains('invalid')) {
        friendly = 'Verification code is invalid or expired. '
            'Please request a new code and use the newest email.';
      } else if (message.contains('tooManyAttempts')) {
        friendly = 'Too many reset attempts. Please wait and try again.';
      }

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(friendly)),
      );
    } finally {
      resetController.dispose();
    }
  }

  String _authErrorMessage(Object error) {
    final message = error.toString();
    if (message.contains('Invalid credentials') ||
        message.contains('Password')) {
      return 'Invalid email or password.';
    }
    return message.replaceFirst('Exception: ', '');
  }

  @override
  Widget build(BuildContext context) {
    return AuthForm(
      title: 'Welcome back',
      subtitle: 'Login to continue your journey',
      button: 'Login',
      footer: 'New to Tourvia? Create account',
      formKey: formKey,
      fields: [
        TextFormField(
          controller: authController.emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'Email',
            prefixIcon: Icon(Icons.email_outlined),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter your email';
            }
            final email = value.trim();
            final emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
            if (!emailPattern.hasMatch(email)) {
              return 'Enter a valid email address';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: authController.passwordController,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Password',
            prefixIcon: Icon(Icons.lock_outline),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please enter your password';
            }
            if (value.length < 8) {
              return 'Password must be at least 8 characters';
            }
            return null;
          },
        ),
        Align(
          alignment: Alignment.centerRight,
          child: TextButton(
            onPressed: forgotPassword,
            child: const Text('Forgot Password?'),
          ),
        ),
      ],
      onSubmit: login,
      onFooter: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const SignupPage()),
      ),
    );
  }
}

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final confirmController = TextEditingController();
  late final EmailAuthController authController;

  @override
  void initState() {
    super.initState();
    authController = EmailAuthController(
      client: BackendService.client,
      startScreen: EmailFlowScreen.startRegistration,
    );
  }

  @override
  void dispose() {
    nameController.dispose();
    confirmController.dispose();
    authController.dispose();
    super.dispose();
  }

  Future<void> signup() async {
    if (!formKey.currentState!.validate()) return;

    final registrationPassword = authController.passwordController.text;

    try {
      await authController.startRegistration();

      if (!mounted) return;

      final codeController = TextEditingController();

      final verified = await showDialog<bool>(
        context: context,
        barrierDismissible: false,
        builder: (dialogContext) {
          return AlertDialog(
            title: const Text('Verify your email'),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'We sent a 4-digit verification code to '
                  '${authController.emailController.text.trim()}.',
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: codeController,
                  keyboardType: TextInputType.number,
                  maxLength: 4,
                  autocorrect: false,
                  decoration: const InputDecoration(
                    labelText: 'Verification code',
                    prefixIcon: Icon(Icons.verified_outlined),
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(dialogContext, false),
                child: const Text('Cancel'),
              ),
              FilledButton(
                onPressed: () async {
                  try {
                    authController.verificationCodeController.text =
                        codeController.text.trim();

                    await authController.verifyRegistrationCode();

                    authController.passwordController.text =
                        registrationPassword;

                    await authController.finishRegistration();

                    if (dialogContext.mounted) {
                      Navigator.pop(dialogContext, true);
                    }
                  } catch (error) {
                    if (!dialogContext.mounted) return;
                    ScaffoldMessenger.of(dialogContext).showSnackBar(
                      SnackBar(
                        content: Text(
                          error.toString().replaceFirst('Exception: ', ''),
                        ),
                      ),
                    );
                  }
                },
                child: const Text('Verify'),
              ),
            ],
          );
        },
      );

      await Future<void>.delayed(
        const Duration(milliseconds: 350),
      );
      codeController.dispose();

      if (verified != true || !mounted) return;

      final email = authController.emailController.text.trim();

      final profile = await BackendService.ensureProfile(
        fullName: nameController.text.trim(),
        email: email,
      );

      await BackendService.saveFcmToken(FirebasePushService.token);

      AppData.startSession(
        name: profile?.fullName ?? nameController.text.trim(),
        email: email,
        role: profile?.role ?? 'user',
      );

      if (!mounted) return;

      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => const HomePage()),
        (_) => false,
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error.toString().replaceFirst('Exception: ', ''),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return AuthForm(
      title: 'Create your account',
      subtitle: 'Start planning your next adventure',
      button: 'Sign up',
      footer: 'Already have an account? Login',
      formKey: formKey,
      fields: [
        TextFormField(
          controller: nameController,
          decoration: const InputDecoration(
            labelText: 'Full name',
            prefixIcon: Icon(Icons.person_outline),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter your full name';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: authController.emailController,
          keyboardType: TextInputType.emailAddress,
          decoration: const InputDecoration(
            labelText: 'Email',
            prefixIcon: Icon(Icons.email_outlined),
          ),
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return 'Please enter your email';
            }
            final email = value.trim();
            final emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
            if (!emailPattern.hasMatch(email)) {
              return 'Enter a valid email address';
            }
            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: authController.passwordController,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Password',
            prefixIcon: Icon(Icons.lock_outline),
          ),
          validator: (value) {
            final password = value ?? '';

            if (password.trim().isEmpty) {
              return 'Please enter your password';
            }

            if (password.length < 8) {
              return 'Use at least 8 characters';
            }

            return null;
          },
        ),
        const SizedBox(height: 12),
        TextFormField(
          controller: confirmController,
          obscureText: true,
          decoration: const InputDecoration(
            labelText: 'Confirm password',
            prefixIcon: Icon(Icons.lock_reset_outlined),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Please confirm your password';
            }

            if (value != authController.passwordController.text) {
              return 'Passwords do not match';
            }

            return null;
          },
        ),
      ],
      onSubmit: signup,
      onFooter: () => Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginPage()),
      ),
    );
  }
}

class AuthForm extends StatelessWidget {
  final String title;
  final String subtitle;
  final String button;
  final String footer;
  final GlobalKey<FormState> formKey;
  final List<Widget> fields;
  final VoidCallback onSubmit;
  final VoidCallback onFooter;

  const AuthForm({
    super.key,
    required this.title,
    required this.subtitle,
    required this.button,
    required this.footer,
    required this.formKey,
    required this.fields,
    required this.onSubmit,
    required this.onFooter,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 460),
              child: Form(
                key: formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    SizedBox(
                      height: 80,
                      child: Image.asset('assets/tourvia_logo.png'),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontSize: 29,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      subtitle,
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: TourviaColors.muted),
                    ),
                    const SizedBox(height: 26),
                    ...fields,
                    const SizedBox(height: 22),
                    FilledButton(
                      onPressed: onSubmit,
                      child: Text(button),
                    ),
                    TextButton(
                      onPressed: onFooter,
                      child: Text(footer),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// -------------------- HOME --------------------

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selected = 0;
  final searchController = TextEditingController();
  bool loadingTours = true;

  @override
  void initState() {
    super.initState();
    _loadBackendTours();
  }

  Future<void> _loadBackendTours() async {
    try {
      final backendTours = await BackendService.getTours();
      if (!mounted) return;

      setState(() {
        allTours = backendTours.map((tour) {
          return Tour(
            id: tour.id,
            title: tour.title,
            location: tour.location,
            price: '₹${tour.price.toStringAsFixed(0)}',
            icon: _tourIcon(tour.category),
            imageAsset: _tourImage(tour.category),
          );
        }).toList();
        loadingTours = false;
      });
    } catch (_) {
      if (!mounted) return;
      setState(() => loadingTours = false);
    }
  }

  IconData _tourIcon(String category) {
    switch (category.toLowerCase()) {
      case 'beach':
        return Icons.beach_access;
      case 'mountain':
        return Icons.terrain;
      case 'heritage':
        return Icons.account_balance;
      case 'nature':
        return Icons.forest;
      default:
        return Icons.travel_explore;
    }
  }

  String _tourImage(String category) {
    switch (category.toLowerCase()) {
      case 'beach':
        return 'assets/categories/beaches.png';
      case 'mountain':
        return 'assets/categories/mountains.png';
      case 'heritage':
        return 'assets/categories/heritage.png';
      case 'nature':
        return 'assets/categories/nature.png';
      case 'adventure':
        return 'assets/categories/adventure.png';
      case 'city':
      case 'city trips':
        return 'assets/categories/city_trips.png';
      default:
        return 'assets/categories/city_trips.png';
    }
  }

  void openPage(Widget page) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => page),
    );
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const AppDrawer(),
      appBar: AppBar(
        title: const Text(
          'Tourvia',
          style: TextStyle(fontWeight: FontWeight.w900),
        ),
        actions: [
          IconButton(
            onPressed: () {
              if (AppData.notificationsEnabled) {
                openPage(const NotificationsPage());
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Notifications are turned off'),
                  ),
                );
              }
            },
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
        children: [
          const Text(
            'Where will you go next?',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 6),
          const Text(
            'Find your perfect trip and make memories.',
            style: TextStyle(color: TourviaColors.muted),
          ),
          const SizedBox(height: 18),
          TextField(
            controller: searchController,
            onSubmitted: (_) => openPage(
              SearchPage(query: searchController.text.trim()),
            ),
            decoration: InputDecoration(
              hintText: 'Search destinations...',
              prefixIcon: const Icon(Icons.search),
              suffixIcon: IconButton(
                onPressed: () => openPage(
                  SearchPage(query: searchController.text.trim()),
                ),
                icon: const Icon(Icons.arrow_forward),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            height: 195,
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: const LinearGradient(
                colors: [
                  TourviaColors.dark,
                  TourviaColors.primary,
                  TourviaColors.accent,
                ],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'PLAN YOUR ESCAPE',
                  style: TextStyle(
                    color: Colors.white70,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Your next adventure\nstarts here.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 25,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const Spacer(),
                FilledButton.tonal(
                  onPressed: () => openPage(const CategoriesScreen()),
                  child: const Text('Explore now'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Popular destinations',
                style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
              ),
              TextButton(
                onPressed: () => openPage(const CategoriesScreen()),
                child: const Text('See all'),
              ),
            ],
          ),
          if (loadingTours)
            const Padding(
              padding: EdgeInsets.all(20),
              child: Center(child: CircularProgressIndicator()),
            )
          else
            ...allTours.take(4).map((tour) => TourTile(
                  tour: tour,
                  onTap: () => openPage(DestinationPage(tour: tour)),
                )),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selected,
        onDestinationSelected: (value) {
          setState(() => selected = value);
          if (value == 1) openPage(const CategoriesScreen());
          if (value == 2) openPage(const CartScreen());
          if (value == 3) openPage(const ProfilePage());
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.category_outlined),
            selectedIcon: Icon(Icons.category),
            label: 'Categories',
          ),
          NavigationDestination(
            icon: Icon(Icons.shopping_bag_outlined),
            selectedIcon: Icon(Icons.shopping_bag),
            label: 'Cart',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class TourTile extends StatelessWidget {
  final Tour tour;
  final VoidCallback onTap;

  const TourTile({
    super.key,
    required this.tour,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 6,
        ),
        leading: CircleAvatar(
          backgroundColor: TourviaColors.soft,
          child: Icon(tour.icon, color: TourviaColors.primary),
        ),
        title: Text(
          tour.title,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        subtitle: Text(tour.location),
        trailing: Text(
          tour.price,
          style: const TextStyle(
            color: TourviaColors.primary,
            fontWeight: FontWeight.w900,
          ),
        ),
        onTap: onTap,
      ),
    );
  }
}

// -------------------- DRAWER / DASHBOARD --------------------

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [TourviaColors.dark, TourviaColors.primary],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.travel_explore,
                    color: TourviaColors.primary,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Tourvia',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                Text(
                  AppData.userName,
                  style: const TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          _item(
            context,
            Icons.dashboard_outlined,
            'Dashboard',
            const DashboardPage(),
          ),
          _item(
            context,
            Icons.person_outline,
            'Profile',
            const ProfilePage(),
          ),
          _item(
            context,
            Icons.settings_outlined,
            'Settings & Accounts',
            const SettingsPage(),
          ),
          if (AppData.isAdmin)
            _item(
              context,
              Icons.admin_panel_settings_outlined,
              'Admin Page',
              const FullAdminPage(),
            ),
          _item(
            context,
            Icons.favorite_border,
            'Wishlist',
            const WishlistPage(),
          ),
          _item(
            context,
            Icons.book_online_outlined,
            'My Bookings',
            const BookingsPage(),
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {
              showDialog(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Logout'),
                  content: const Text('Are you sure you want to logout?'),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogContext),
                      child: const Text('Cancel'),
                    ),
                    FilledButton(
                      onPressed: () async {
                        Navigator.pop(dialogContext);

                        try {
                          await BackendService.signOut();
                        } catch (_) {}

                        AppData.logout();

                        if (!context.mounted) return;

                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const LoginPage(),
                          ),
                          (_) => false,
                        );
                      },
                      child: const Text('Logout'),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _item(
    BuildContext context,
    IconData icon,
    String title,
    Widget page,
  ) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: () {
        Navigator.pop(context);
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
    );
  }
}

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  bool loading = true;
  int bookingCount = 0;
  int wishlistCount = 0;
  int cartCount = 0;
  int tripCount = 0;

  @override
  void initState() {
    super.initState();
    _loadDashboard();
  }

  Future<void> _loadDashboard() async {
    try {
      final results = await Future.wait([
        BackendService.client.booking.getMyBookings(),
        BackendService.client.wishlist.getWishlist(),
        BackendService.client.cart.getCart(),
        BackendService.getTours(),
      ]);

      if (!mounted) return;

      setState(() {
        bookingCount = (results[0] as List).length;
        wishlistCount = (results[1] as List).length;
        cartCount = (results[2] as List).length;
        tripCount = (results[3] as List).length;
        loading = false;
      });
    } catch (error) {
      if (!mounted) return;

      setState(() => loading = false);

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error.toString().replaceFirst('Exception: ', ''),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard'),
        actions: [
          IconButton(
            onPressed: loading ? null : _loadDashboard,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: loading
          ? const Center(
              child: CircularProgressIndicator(),
            )
          : RefreshIndicator(
              onRefresh: _loadDashboard,
              child: GridView.count(
                physics: const AlwaysScrollableScrollPhysics(),
                padding: const EdgeInsets.all(20),
                crossAxisCount: 2,
                mainAxisSpacing: 14,
                crossAxisSpacing: 14,
                children: [
                  StatCard(
                    'Bookings',
                    '$bookingCount',
                    Icons.book_online_outlined,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const BookingsPage(),
                      ),
                    ).then((_) => _loadDashboard()),
                  ),
                  StatCard(
                    'Wishlist',
                    '$wishlistCount',
                    Icons.favorite_border,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const WishlistPage(),
                      ),
                    ).then((_) => _loadDashboard()),
                  ),
                  StatCard(
                    'Cart Items',
                    '$cartCount',
                    Icons.shopping_bag_outlined,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CartScreen(),
                      ),
                    ).then((_) => _loadDashboard()),
                  ),
                  StatCard(
                    'Trips',
                    '$tripCount',
                    Icons.map_outlined,
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CategoriesScreen(),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final VoidCallback? onTap;

  const StatCard(
    this.title,
    this.value,
    this.icon, {
    super.key,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, color: TourviaColors.primary, size: 34),
            const SizedBox(height: 10),
            Text(
              value,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              title,
              style: const TextStyle(color: TourviaColors.muted),
            ),
          ],
        ),
      ),
    );
  }
}

// -------------------- CATEGORIES --------------------

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      ('Mountains', Icons.terrain, 'assets/categories/mountains.png'),
      ('Beaches', Icons.beach_access, 'assets/categories/beaches.png'),
      ('Heritage', Icons.account_balance, 'assets/categories/heritage.png'),
      ('Nature', Icons.forest, 'assets/categories/nature.png'),
      ('Adventure', Icons.paragliding, 'assets/categories/adventure.png'),
      ('City Trips', Icons.location_city, 'assets/categories/city_trips.png'),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Categories',
          style: TextStyle(fontWeight: FontWeight.w800),
        ),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.86,
        ),
        itemCount: categories.length,
        itemBuilder: (context, index) {
          final item = categories[index];

          return Material(
            color: Colors.transparent,
            borderRadius: BorderRadius.circular(18),
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => CategoryDetailPage(
                    title: item.$1,
                    icon: item.$2,
                  ),
                ),
              ),
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    item.$3,
                    fit: BoxFit.cover,
                  ),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.transparent,
                          Colors.transparent,
                          Color(0x22000000),
                          Color(0xCC000000),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 45,
                    child: Center(
                      child: Container(
                        width: 54,
                        height: 54,
                        decoration: BoxDecoration(
                          color: const Color(0xFFF7F2FF),
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withValues(alpha: 0.16),
                              blurRadius: 8,
                              offset: const Offset(0, 3),
                            ),
                          ],
                        ),
                        child: Icon(
                          item.$2,
                          color: TourviaColors.primary,
                          size: 28,
                        ),
                      ),
                    ),
                  ),
                  Positioned(
                    left: 8,
                    right: 8,
                    bottom: 13,
                    child: Text(
                      item.$1,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w900,
                        shadows: [
                          Shadow(
                            color: Colors.black54,
                            blurRadius: 5,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class CategoryDetailPage extends StatelessWidget {
  final String title;
  final IconData icon;

  const CategoryDetailPage({
    super.key,
    required this.title,
    required this.icon,
  });

  List<Tour> get categoryTours {
    final normalized = title.toLowerCase();

    return allTours.where((tour) {
      final name = tour.title.toLowerCase();
      final location = tour.location.toLowerCase();

      switch (normalized) {
        case 'mountains':
          return name.contains('manali') ||
              name.contains('kashmir') ||
              location.contains('himachal') ||
              location.contains('kashmir');

        case 'beaches':
          return name.contains('goa') || location.contains('goa');

        case 'heritage':
          return name.contains('rajasthan') ||
              name.contains('jaipur') ||
              location.contains('rajasthan') ||
              location.contains('jaipur');

        case 'nature':
          return name.contains('kerala') || location.contains('kerala');

        case 'adventure':
          return name.contains('manali') || name.contains('kashmir');

        case 'city trips':
          return name.contains('jaipur') || location.contains('jaipur');

        default:
          return false;
      }
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final trips = categoryTours;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: trips.isEmpty
          ? const Center(child: Text('No trips available'))
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: trips.length,
              itemBuilder: (context, index) {
                final tour = trips[index];
                return TourTile(
                  tour: tour,
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => DestinationPage(tour: tour),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

// -------------------- SEARCH / DESTINATION --------------------

class SearchPage extends StatefulWidget {
  final String query;

  const SearchPage({super.key, this.query = ''});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  late String query;

  @override
  void initState() {
    super.initState();
    query = widget.query;
  }

  @override
  Widget build(BuildContext context) {
    final results = allTours.where((tour) {
      final q = query.toLowerCase().trim();
      return q.isEmpty ||
          tour.title.toLowerCase().contains(q) ||
          tour.location.toLowerCase().contains(q);
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            autofocus: widget.query.isEmpty,
            onChanged: (value) => setState(() => query = value),
            decoration: const InputDecoration(
              hintText: 'Search destinations...',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 18),
          if (results.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 40),
              child: Center(child: Text('No destinations found')),
            ),
          ...results.map(
            (tour) => TourTile(
              tour: tour,
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DestinationPage(tour: tour),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class DestinationPage extends StatelessWidget {
  final Tour tour;

  const DestinationPage({
    super.key,
    required this.tour,
  });

  void addToCart(BuildContext context) {
    AppData.cartTour = tour;
    AppData.cartQuantity = 1;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${tour.title} added to cart'),
        action: SnackBarAction(
          label: 'VIEW',
          onPressed: () => Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const CartScreen()),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isWishlisted = AppData.wishlist.any(
      (item) => item.title == tour.title,
    );

    return Scaffold(
      appBar: AppBar(
        title: Text(tour.title),
        actions: [
          IconButton(
            onPressed: () {
              if (isWishlisted) {
                AppData.wishlist.removeWhere(
                  (item) => item.title == tour.title,
                );
              } else {
                AppData.wishlist.add(tour);
              }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isWishlisted
                        ? 'Removed from wishlist'
                        : 'Added to wishlist',
                  ),
                ),
              );
            },
            icon: Icon(
              isWishlisted ? Icons.favorite : Icons.favorite_border,
            ),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: SizedBox(
              height: 240,
              width: double.infinity,
              child: Image.asset(
                tour.imageAsset,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            tour.title,
            style: const TextStyle(
              fontSize: 28,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            tour.location,
            style: const TextStyle(color: TourviaColors.muted),
          ),
          const SizedBox(height: 20),
          const Text(
            'About this trip',
            style: TextStyle(fontSize: 21, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 8),
          const Text(
            'Discover beautiful places, local experiences, food, culture and unforgettable adventures with Tourvia.',
            style: TextStyle(color: TourviaColors.muted, height: 1.5),
          ),
          const SizedBox(height: 22),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                tour.price,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w900,
                  color: TourviaColors.primary,
                ),
              ),
              const Text('per person'),
            ],
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: () => addToCart(context),
            icon: const Icon(Icons.shopping_bag_outlined),
            label: const Text('Add to Cart'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => CheckoutPage(
                  tourId: tour.id,
                  title: tour.title,
                  location: tour.location,
                  price: tour.price,
                  quantity: 1,
                ),
              ),
            ),
            child: const Text('Book Now'),
          ),
        ],
      ),
    );
  }
}

// -------------------- CART / CHECKOUT --------------------

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  int get priceValue {
    final tour = AppData.cartTour;
    if (tour == null) return 0;
    return int.tryParse(
          tour.price.replaceAll(RegExp(r'[^0-9]'), ''),
        ) ??
        0;
  }

  int get total => priceValue * AppData.cartQuantity;

  void removeCart() {
    setState(() {
      AppData.cartTour = null;
      AppData.cartQuantity = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final tour = AppData.cartTour;

    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: tour == null
          ? const Center(
              child: Text(
                'Your cart is empty',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            )
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          child: Icon(tour.icon),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                tour.title,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  fontSize: 17,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(tour.location),
                              const SizedBox(height: 5),
                              Text(
                                tour.price,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Column(
                          children: [
                            Row(
                              children: [
                                IconButton(
                                  onPressed: AppData.cartQuantity > 1
                                      ? () => setState(
                                            () => AppData.cartQuantity--,
                                          )
                                      : null,
                                  icon: const Icon(
                                    Icons.remove_circle_outline,
                                  ),
                                ),
                                Text(
                                  '${AppData.cartQuantity}',
                                  style: const TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                                IconButton(
                                  onPressed: () => setState(
                                    () => AppData.cartQuantity++,
                                  ),
                                  icon: const Icon(
                                    Icons.add_circle_outline,
                                  ),
                                ),
                              ],
                            ),
                            TextButton.icon(
                              onPressed: removeCart,
                              icon: const Icon(Icons.delete_outline),
                              label: const Text('Remove'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Total',
                          style: TextStyle(fontWeight: FontWeight.w700),
                        ),
                        Text(
                          '₹$total',
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                FilledButton(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => CheckoutPage(
                        tourId: tour.id,
                        title: tour.title,
                        location: tour.location,
                        price: tour.price,
                        quantity: AppData.cartQuantity,
                        totalPrice: total,
                      ),
                    ),
                  ),
                  child: const Text('Proceed to booking'),
                ),
              ],
            ),
    );
  }
}

class CheckoutPage extends StatefulWidget {
  final int? tourId;
  final String title;
  final String location;
  final String price;
  final int quantity;
  final int? totalPrice;

  const CheckoutPage({
    super.key,
    required this.tourId,
    required this.title,
    required this.location,
    required this.price,
    this.quantity = 1,
    this.totalPrice,
  });

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final formKey = GlobalKey<FormState>();
  final nameController = TextEditingController();
  final mobileController = TextEditingController();
  final dateController = TextEditingController();
  bool paying = false;

  @override
  void dispose() {
    nameController.dispose();
    mobileController.dispose();
    dateController.dispose();
    super.dispose();
  }

  Future<void> selectDate() async {
    final today = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: today,
      firstDate: today,
      lastDate: today.add(const Duration(days: 365)),
    );

    if (picked != null) {
      dateController.text = '${picked.day.toString().padLeft(2, '0')}/'
          '${picked.month.toString().padLeft(2, '0')}/'
          '${picked.year}';
      setState(() {});
    }
  }

  Future<void> confirmBooking() async {
    if (!formKey.currentState!.validate() || paying) return;

    if (!razorpaySupported) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Payment test Android app/device par hoga. Chrome par Razorpay checkout supported nahi hai.',
          ),
        ),
      );
      return;
    }

    final tourId = widget.tourId;
    if (tourId == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content:
              Text('Tour server se sync nahi hua. Home reload karke try karo.'),
        ),
      );
      return;
    }

    final parts = dateController.text.split('/');
    if (parts.length != 3) return;

    final bookingDate = DateTime(
      int.parse(parts[2]),
      int.parse(parts[1]),
      int.parse(parts[0]),
    );

    final total = widget.totalPrice ??
        ((int.tryParse(widget.price.replaceAll(RegExp(r'[^0-9]'), '')) ?? 0) *
            widget.quantity);

    setState(() => paying = true);

    try {
      final booking = await BackendService.client.booking.createBooking(
        tourId: tourId,
        travellerName: nameController.text.trim(),
        mobile: mobileController.text.trim(),
        bookingDate: bookingDate,
        quantity: widget.quantity,
      );

      final bookingId = booking.id;
      if (bookingId == null) {
        throw Exception('Booking ID not generated.');
      }

      final order =
          await BackendService.client.payment.createPaymentOrder(bookingId);

      final keyId = order.keyId;
      final orderId = order.orderId;
      final amount = order.amountPaise;

      if (keyId.isEmpty || orderId.isEmpty || amount <= 0) {
        throw Exception('Invalid Razorpay order from server.');
      }

      final result = await openRazorpayCheckout(
        keyId: keyId,
        orderId: orderId,
        amountPaise: amount,
        name: nameController.text.trim(),
        email: AppData.userEmail,
        mobile: mobileController.text.trim(),
        description: widget.title,
      );

      final paidBooking = await BackendService.client.payment.verifyPayment(
        bookingId: bookingId,
        razorpayOrderId: result.orderId,
        razorpayPaymentId: result.paymentId,
        razorpaySignature: result.signature,
      );

      if (paidBooking.status != 'Confirmed' ||
          paidBooking.paymentStatus != 'Paid') {
        throw Exception('Payment verification failed.');
      }

      AppData.cartTour = null;
      AppData.cartQuantity = 1;

      if (!mounted) return;

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => BookingSuccessPage(
            title: widget.title,
            total: '₹$total',
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error.toString().replaceFirst('Exception: ', ''),
          ),
        ),
      );
    } finally {
      if (mounted) setState(() => paying = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.totalPrice ??
        ((int.tryParse(
                  widget.price.replaceAll(RegExp(r'[^0-9]'), ''),
                ) ??
                0) *
            widget.quantity);

    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: Form(
        key: formKey,
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              widget.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              '${widget.location} • ${widget.quantity} person(s)',
              style: const TextStyle(color: TourviaColors.muted),
            ),
            const SizedBox(height: 8),
            Text(
              'Total: ₹$total',
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w900,
                color: TourviaColors.primary,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Traveller details',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'Full name',
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter your full name';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: mobileController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                labelText: 'Mobile number',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return 'Please enter mobile number';
                }
                if (!RegExp(r'^[0-9]{10}$').hasMatch(value.trim())) {
                  return 'Enter a valid 10-digit mobile number';
                }
                return null;
              },
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: dateController,
              readOnly: true,
              onTap: selectDate,
              decoration: const InputDecoration(
                labelText: 'Travel date',
                prefixIcon: Icon(Icons.calendar_today_outlined),
              ),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Please select travel date';
                }
                return null;
              },
            ),
            const SizedBox(height: 22),
            const Text(
              'Payment',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 12),
            const Card(
              child: ListTile(
                leading: Icon(Icons.account_balance_wallet_outlined),
                title: Text('Razorpay Secure Payment'),
                subtitle: Text(
                  'Test Mode • Booking confirms only after server verification.',
                ),
              ),
            ),
            const SizedBox(height: 22),
            FilledButton(
              onPressed: paying ? null : confirmBooking,
              child: paying
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    )
                  : const Text('Pay & Confirm Booking'),
            ),
          ],
        ),
      ),
    );
  }
}

class BookingSuccessPage extends StatelessWidget {
  final String title;
  final String total;

  const BookingSuccessPage({
    super.key,
    required this.title,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const CircleAvatar(
                radius: 42,
                backgroundColor: Color(0xFFE8F7EF),
                child: Icon(Icons.check, size: 48, color: Colors.green),
              ),
              const SizedBox(height: 18),
              const Text(
                'Booking Confirmed!',
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.w900),
              ),
              const SizedBox(height: 8),
              Text(
                '$title\nTotal: $total',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: () => Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => const HomePage()),
                  (_) => false,
                ),
                child: const Text('Back to Home'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -------------------- WISHLIST --------------------

class WishlistPage extends StatefulWidget {
  const WishlistPage({super.key});

  @override
  State<WishlistPage> createState() => _WishlistPageState();
}

class _WishlistPageState extends State<WishlistPage> {
  @override
  Widget build(BuildContext context) {
    final wishlist = AppData.wishlist;

    return Scaffold(
      appBar: AppBar(title: const Text('Wishlist')),
      body: wishlist.isEmpty
          ? const Center(
              child: Text(
                'Your wishlist is empty',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: wishlist.length,
              itemBuilder: (context, index) {
                final tour = wishlist[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 14),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(12),
                    leading: CircleAvatar(
                      child: Icon(tour.icon),
                    ),
                    title: Text(
                      tour.title,
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    subtitle: Text('${tour.location} • ${tour.price}'),
                    trailing: IconButton(
                      icon: const Icon(
                        Icons.favorite,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        setState(() {
                          wishlist.removeAt(index);
                        });
                      },
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DestinationPage(tour: tour),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}

// -------------------- PROFILE / SETTINGS --------------------

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Center(
            child: CircleAvatar(
              radius: 46,
              child: Icon(Icons.person, size: 52),
            ),
          ),
          const SizedBox(height: 12),
          Center(
            child: Text(
              AppData.userName,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
          Center(
            child: Text(
              AppData.userEmail,
              style: const TextStyle(color: TourviaColors.muted),
            ),
          ),
          const SizedBox(height: 24),
          FeatureTile(
            'Profile Details',
            Icons.person_outline,
            () async {
              await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => const ProfileDetailsPage(),
                ),
              );
              setState(() {});
            },
          ),
          FeatureTile(
            'Settings & Accounts',
            Icons.settings_outlined,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const SettingsPage()),
            ),
          ),
          FeatureTile(
            'My Bookings',
            Icons.book_online_outlined,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const BookingsPage()),
            ),
          ),
          FeatureTile(
            'Wishlist',
            Icons.favorite_border,
            () => Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => const WishlistPage()),
            ),
          ),
          if (AppData.isAdmin)
            FeatureTile(
              'Admin Page',
              Icons.admin_panel_settings_outlined,
              () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const AdminPage()),
              ),
            ),
        ],
      ),
    );
  }
}

class FeatureTile extends StatelessWidget {
  final String title;
  final IconData icon;
  final VoidCallback onTap;

  const FeatureTile(
    this.title,
    this.icon,
    this.onTap, {
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: TourviaColors.soft,
          child: Icon(icon, color: TourviaColors.primary),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w800),
        ),
        trailing: const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
    );
  }
}

class ProfileDetailsPage extends StatefulWidget {
  const ProfileDetailsPage({super.key});

  @override
  State<ProfileDetailsPage> createState() => _ProfileDetailsPageState();
}

class _ProfileDetailsPageState extends State<ProfileDetailsPage> {
  late final TextEditingController nameController;
  late final TextEditingController emailController;
  late final TextEditingController phoneController;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController(text: AppData.userName);
    emailController = TextEditingController(text: AppData.userEmail);
    phoneController = TextEditingController(text: AppData.userPhone);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    super.dispose();
  }

  void save() {
    final emailPattern = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');
    final phonePattern = RegExp(r'^[0-9]{10}$');

    if (nameController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter your name')),
      );
      return;
    }

    if (!emailPattern.hasMatch(emailController.text.trim())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid email')),
      );
      return;
    }

    if (!phonePattern.hasMatch(phoneController.text.trim())) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a valid 10-digit phone')),
      );
      return;
    }

    AppData.userName = nameController.text.trim();
    AppData.userEmail = emailController.text.trim();
    AppData.userPhone = phoneController.text.trim();

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile updated')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile Details')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          TextField(
            controller: nameController,
            decoration: const InputDecoration(
              labelText: 'Name',
              prefixIcon: Icon(Icons.person_outline),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(
              labelText: 'Email',
              prefixIcon: Icon(Icons.email_outlined),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: phoneController,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'Phone',
              prefixIcon: Icon(Icons.phone_outlined),
            ),
          ),
          const SizedBox(height: 22),
          FilledButton(
            onPressed: save,
            child: const Text('Save changes'),
          ),
        ],
      ),
    );
  }
}

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  void chooseLanguage() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return SimpleDialog(
          title: const Text('Choose language'),
          children: ['English', 'Hindi', 'Gujarati'].map((language) {
            return SimpleDialogOption(
              onPressed: () {
                setState(() => AppData.language = language);
                Navigator.pop(dialogContext);
              },
              child: Text(language),
            );
          }).toList(),
        );
      },
    );
  }

  void showPrivacy() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Privacy & Security'),
        content: const Text(
          'Your profile and booking information are currently stored for this '
          'frontend session. Secure backend authentication and encrypted '
          'persistent storage will be connected in the backend phase.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void accountSettings() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Account Settings'),
        content: const Text(
          'Manage your profile, account information and logout options.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.pop(context);
              AppData.logout();
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (_) => false,
              );
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings & Accounts')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  value: AppData.notificationsEnabled,
                  onChanged: (value) {
                    setState(() {
                      AppData.notificationsEnabled = value;
                    });
                  },
                  title: const Text('Notifications'),
                  subtitle: const Text('Travel and booking updates'),
                ),
                ListTile(
                  leading: const Icon(Icons.language),
                  title: const Text('Language'),
                  trailing: Text(AppData.language),
                  onTap: chooseLanguage,
                ),
                ListTile(
                  leading: const Icon(Icons.lock_outline),
                  title: const Text('Privacy & Security'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: showPrivacy,
                ),
                ListTile(
                  leading: const Icon(Icons.manage_accounts_outlined),
                  title: const Text('Account settings'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: accountSettings,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// -------------------- BOOKINGS --------------------

class BookingsPage extends StatefulWidget {
  const BookingsPage({super.key});

  @override
  State<BookingsPage> createState() => _BookingsPageState();
}

class _BookingsPageState extends State<BookingsPage> {
  bool loading = true;
  String? errorText;
  List<dynamic> bookings = [];

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final rows = await BackendService.client.booking.getMyBookings();
      if (!mounted) return;
      setState(() {
        bookings = rows;
        loading = false;
        errorText = null;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        loading = false;
        errorText = e.toString().replaceFirst('Exception: ', '');
      });
    }
  }

  Future<void> _cancelBooking(dynamic booking) async {
    final id = booking.id;

    if (id == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Booking ID not found.'),
        ),
      );
      return;
    }

    final paid = booking.paymentStatus.toString().toLowerCase() == 'paid';

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Cancel booking?'),
          content: Text(
            paid
                ? 'This booking is already paid. '
                    'The booking will be cancelled, but refund is handled separately.'
                : 'Are you sure you want to cancel this booking?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('No'),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Yes, Cancel'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    try {
      final success = await BackendService.client.booking.cancelBooking(id);

      if (!success) {
        throw Exception('Unable to cancel booking.');
      }

      await _load();

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Booking cancelled successfully.'),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            error.toString().replaceFirst('Exception: ', ''),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Bookings'),
        actions: [
          IconButton(
            onPressed: loading
                ? null
                : () {
                    setState(() => loading = true);
                    _load();
                  },
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: loading
          ? const Center(child: CircularProgressIndicator())
          : errorText != null
              ? Center(child: Text(errorText!))
              : bookings.isEmpty
                  ? const Center(
                      child: Text(
                        'No bookings yet',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.all(20),
                      itemCount: bookings.length,
                      itemBuilder: (context, index) {
                        final booking = bookings[index];
                        final d = booking.bookingDate;
                        final date = '${d.day.toString().padLeft(2, '0')}/'
                            '${d.month.toString().padLeft(2, '0')}/${d.year}';

                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          child: ListTile(
                            leading: const CircleAvatar(
                              child: Icon(Icons.luggage),
                            ),
                            title: Text(
                              booking.tourTitle,
                              style: const TextStyle(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            subtitle: Text(
                              '${booking.location} • $date\n'
                              '${booking.status} • ${booking.paymentStatus}',
                            ),
                            isThreeLine: true,
                            trailing: SizedBox(
                              width: 95,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    '₹${booking.totalAmount.toStringAsFixed(0)}',
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w900,
                                    ),
                                  ),
                                  if (booking.status.toString().toLowerCase() !=
                                      'cancelled')
                                    TextButton(
                                      onPressed: () => _cancelBooking(booking),
                                      style: TextButton.styleFrom(
                                        padding: EdgeInsets.zero,
                                        minimumSize: const Size(0, 30),
                                      ),
                                      child: const Text(
                                        'Cancel',
                                        style: TextStyle(
                                          color: Colors.red,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
    );
  }
}

// -------------------- ADMIN --------------------

class _AdminCategoryImage extends StatelessWidget {
  final String title;
  final String imagePath;

  const _AdminCategoryImage(this.title, this.imagePath);

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(14),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            imagePath,
            fit: BoxFit.cover,
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 8),
              color: Colors.black54,
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AdminPage extends StatelessWidget {
  const AdminPage({super.key});

  @override
  Widget build(BuildContext context) {
    final revenue = AppData.bookings.fold<int>(
      0,
      (sum, booking) =>
          sum +
          (int.tryParse(
                (booking['total'] ?? '').replaceAll(RegExp(r'[^0-9]'), ''),
              ) ??
              0),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Admin Page')),
      body: GridView.count(
        padding: const EdgeInsets.all(20),
        crossAxisCount: 2,
        mainAxisSpacing: 14,
        crossAxisSpacing: 14,
        children: [
          SizedBox(
            width: double.infinity,
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Admin Categories',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Expanded(
                      child: GridView.count(
                        crossAxisCount: 2,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                        childAspectRatio: 1.15,
                        children: const [
                          _AdminCategoryImage(
                            'Mountains',
                            'assets/categories/mountains.png',
                          ),
                          _AdminCategoryImage(
                            'Beaches',
                            'assets/categories/beaches.png',
                          ),
                          _AdminCategoryImage(
                            'Heritage',
                            'assets/categories/heritage.png',
                          ),
                          _AdminCategoryImage(
                            'Nature',
                            'assets/categories/nature.png',
                          ),
                          _AdminCategoryImage(
                            'Adventure',
                            'assets/categories/adventure.png',
                          ),
                          _AdminCategoryImage(
                            'City Trips',
                            'assets/categories/city_trips.png',
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          StatCard(
            'Users',
            '1,248',
            Icons.people_outline,
            onTap: () => showAdminDialog(
              context,
              'Users',
              'User management module',
              '1,248 registered users',
            ),
          ),
          StatCard(
            'Bookings',
            '${AppData.bookings.length}',
            Icons.book_online_outlined,
            onTap: () => showAdminDialog(
              context,
              'Bookings',
              'Current booking count',
              '${AppData.bookings.length} booking(s)',
            ),
          ),
          StatCard(
            'Trips',
            '${allTours.length}',
            Icons.map_outlined,
            onTap: () => showAdminDialog(
              context,
              'Trips',
              'Available tour packages',
              '${allTours.length} tour packages',
            ),
          ),
          StatCard(
            'Revenue',
            '₹$revenue',
            Icons.currency_rupee,
            onTap: () => showAdminDialog(
              context,
              'Revenue',
              'Current booking revenue',
              '₹$revenue from confirmed bookings',
            ),
          ),
        ],
      ),
    );
  }

  void showAdminDialog(
    BuildContext context,
    String title,
    String heading,
    String value,
  ) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(title),
        content: Text('$heading\n\n$value'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

// -------------------- NOTIFICATIONS --------------------

class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  @override
  Widget build(BuildContext context) {
    final notifications = AppData.notifications;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          if (notifications.isNotEmpty)
            IconButton(
              tooltip: 'Clear all',
              onPressed: () {
                setState(() {
                  notifications.clear();
                });
              },
              icon: const Icon(Icons.clear_all),
            ),
        ],
      ),
      body: notifications.isEmpty
          ? const Center(
              child: Text(
                'No notifications',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: notifications.length,
              itemBuilder: (context, index) {
                final notification = notifications[index];
                final isBooking = notification['type'] == 'booking';

                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: ListTile(
                    leading: CircleAvatar(
                      child: Icon(
                        isBooking ? Icons.check_circle : Icons.local_offer,
                      ),
                    ),
                    title: Text(
                      notification['title'] ?? '',
                      style: const TextStyle(fontWeight: FontWeight.w800),
                    ),
                    subtitle: Text(notification['message'] ?? ''),
                    onTap: () => showDialog(
                      context: context,
                      builder: (_) => AlertDialog(
                        title: Text(notification['title'] ?? ''),
                        content: Text(notification['message'] ?? ''),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(context),
                            child: const Text('Close'),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}
