import 'package:flutter/material.dart';

void main() {
  runApp(const PDFApp());
}

const bg = Color(0xFFE1EFFC);
const cream = Color(0xFFF8EBD0);
const blue = Color(0xFF3265D8);
const purple = Color(0xFF414071);
const ink = Color(0xFF2B2D42);

bool loggedIn = false;

class PDFApp extends StatelessWidget {
  const PDFApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'PDF ToolKit',
      theme: ThemeData(
        scaffoldBackgroundColor: bg,
        colorScheme: ColorScheme.fromSeed(seedColor: blue),
        useMaterial3: true,
      ),
      home: const WelcomeScreen(),
    );
  }
}

void msg(BuildContext c, String t) {
  ScaffoldMessenger.of(c)
      .showSnackBar(SnackBar(content: Text(t), duration: const Duration(seconds: 1)));
}

void goTab(BuildContext c, int i) {
  Widget page;
  if (i == 0) {
    page = loggedIn ? const ToolsScreen() : const WelcomeScreen();
  } else if (i == 1) {
    page = const ToolsScreen();
  } else if (i == 2) {
    page = const AboutScreen();
  } else {
    page = loggedIn ? const SettingsScreen() : const LoginScreen();
  }
  Navigator.pushAndRemoveUntil(
      c, MaterialPageRoute(builder: (_) => page), (r) => false);
}

class AppBack extends StatelessWidget {
  const AppBack({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: IconButton(
        padding: EdgeInsets.zero,
        icon: const Icon(Icons.arrow_back, color: ink),
        onPressed: () {
          if (Navigator.canPop(context)) Navigator.pop(context);
        },
      ),
    );
  }
}

class Heading extends StatelessWidget {
  final String text;
  final double size;
  final TextAlign align;
  const Heading(this.text,
      {super.key, this.size = 28, this.align = TextAlign.left});

  @override
  Widget build(BuildContext context) => Text(text,
      textAlign: align,
      style: TextStyle(
          fontSize: size, fontWeight: FontWeight.bold, color: purple));
}

class SubText extends StatelessWidget {
  final String text;
  final TextAlign align;
  const SubText(this.text, {super.key, this.align = TextAlign.left});

  @override
  Widget build(BuildContext context) => Text(text,
      textAlign: align,
      style: const TextStyle(fontSize: 15, color: Color(0xFF55576B)));
}

class LabeledField extends StatelessWidget {
  final String label;
  final String hint;
  final bool obscure;
  final TextInputType type;
  const LabeledField(
      {super.key,
        required this.label,
        required this.hint,
        this.obscure = false,
        this.type = TextInputType.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 14),
        Text(label,
            style: const TextStyle(
                fontSize: 16, fontWeight: FontWeight.w600, color: ink)),
        const SizedBox(height: 6),
        TextField(
          obscureText: obscure,
          keyboardType: type,
          decoration: InputDecoration(
            hintText: hint,
            filled: true,
            fillColor: cream,
            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(6),
                borderSide: BorderSide.none),
          ),
        ),
      ],
    );
  }
}

class BlueButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  const BlueButton({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: blue,
          foregroundColor: Colors.white,
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
        ),
        onPressed: onTap,
        child: Text(text,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
      ),
    );
  }
}

class BottomNav extends StatelessWidget {
  final int index;
  const BottomNav({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    final items = [
      [Icons.home, 'Home'],
      [Icons.build_outlined, 'Tools'],
      [Icons.info_outline, 'About'],
      [Icons.person_outline, loggedIn ? 'Profile' : 'Login'],
    ];
    return Container(
      color: bg,
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: SafeArea(
        top: false,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: List.generate(4, (i) {
            final sel = i == index;
            return InkWell(
              onTap: () => goTab(context, i),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(items[i][0] as IconData,
                        size: 30, color: sel ? ink : blue),
                    Text(items[i][1] as String,
                        style: TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: sel ? ink : blue)),
                  ],
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const Spacer(flex: 2),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: const [
                  Icon(Icons.picture_as_pdf, color: blue, size: 40),
                  SizedBox(width: 10),
                  Heading('PDF ToolKit', size: 34),
                ],
              ),
              const Spacer(),
              const Icon(Icons.file_open_outlined, size: 120, color: blue),
              const SizedBox(height: 24),
              const Heading('Your Cozy PDF Corner', size: 22),
              const SizedBox(height: 8),
              const SubText('All your PDF Tools, tucked in one warm little place',
                  align: TextAlign.center),
              const Spacer(),
              BlueButton(
                text: 'Create Your account',
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const SignUpScreen())),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text('Already have an account? ',
                      style: TextStyle(fontSize: 15, color: ink)),
                  InkWell(
                    onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (_) => const LoginScreen())),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      color: purple,
                      child: const Text('LOGIN!',
                          style: TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                              fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBack(),
              const Heading('Create account'),
              const SizedBox(height: 4),
              const SubText('Join PDF Toolkit in a few steps'),
              const LabeledField(label: 'Full name', hint: 'Your name'),
              const LabeledField(
                  label: 'Email',
                  hint: 'name@email.com',
                  type: TextInputType.emailAddress),
              const LabeledField(
                  label: 'Password', hint: '••••••••••', obscure: true),
              const LabeledField(
                  label: 'Confirm password', hint: '••••••••••', obscure: true),
              const SizedBox(height: 28),
              BlueButton(
                text: 'Sign up',
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const OtpScreen())),
              ),
              const SizedBox(height: 18),
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const LoginScreen())),
                  child: const Text.rich(TextSpan(
                    text: 'Already have an account ? ',
                    style: TextStyle(color: ink),
                    children: [
                      TextSpan(
                          text: 'log in',
                          style: TextStyle(fontWeight: FontWeight.bold))
                    ],
                  )),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final items = [
      [Icons.person, 'Account', ink],
      [Icons.account_circle, 'Profile', blue],
      [Icons.palette_outlined, 'Theme', Colors.brown],
      [Icons.notifications_none, 'Notifications', Colors.grey],
      [Icons.lightbulb_outline, 'AI', ink],
    ];
    return Scaffold(
      bottomNavigationBar: const BottomNav(index: 3),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBack(),
              const Heading('Settings'),
              const SizedBox(height: 4),
              const SubText('Manage your app preferences'),
              const SizedBox(height: 20),
              ...items.map((e) => GestureDetector(
                onTap: () => msg(context, '${e[1]} - coming soon'),
                child: Container(
                  width: double.infinity,
                  height: 64,
                  margin: const EdgeInsets.only(bottom: 18),
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  color: cream,
                  child: Row(
                    children: [
                      Icon(e[0] as IconData,
                          color: e[2] as Color, size: 30),
                      const SizedBox(width: 16),
                      Text(e[1] as String,
                          style: const TextStyle(
                              fontSize: 20, color: ink)),
                    ],
                  ),
                ),
              )),
            ],
          ),
        ),
      ),
    );
  }
}

class ResetScreen extends StatelessWidget {
  const ResetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBack(),
              const Center(
                  child: Icon(Icons.vpn_key_outlined, size: 80, color: purple)),
              const SizedBox(height: 20),
              const Center(child: Heading('Reset password', size: 26)),
              const SizedBox(height: 10),
              const Center(
                  child: SubText('Enter your email and we will send you a code',
                      align: TextAlign.center)),
              const LabeledField(
                  label: 'Email',
                  hint: 'name@email.com',
                  type: TextInputType.emailAddress),
              const SizedBox(height: 24),
              BlueButton(
                text: 'Send code',
                onTap: () => Navigator.push(context,
                    MaterialPageRoute(builder: (_) => const OtpScreen())),
              ),
              const Spacer(),
              Center(
                child: TextButton(
                  onPressed: () => Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const LoginScreen()),
                          (r) => false),
                  child: const Text('Back to login',
                      style: TextStyle(fontSize: 18, color: purple)),
                ),
              ),
              const SizedBox(height: 12),
            ],
          ),
        ),
      ),
    );
  }
}

class OtpScreen extends StatefulWidget {
  const OtpScreen({super.key});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  final List<FocusNode> nodes = List.generate(4, (_) => FocusNode());
  final List<TextEditingController> ctrls =
  List.generate(4, (_) => TextEditingController());

  @override
  void dispose() {
    for (final n in nodes) {
      n.dispose();
    }
    for (final c in ctrls) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const AppBack(),
              Container(
                width: 90,
                height: 90,
                decoration: const BoxDecoration(
                    color: Color(0xFF2AA3DB), shape: BoxShape.circle),
                child: const Icon(Icons.send, color: Colors.white, size: 42),
              ),
              const SizedBox(height: 28),
              const Heading('OTP', size: 34),
              const SizedBox(height: 10),
              const SubText('Enter the 4-digit code sent to your email',
                  align: TextAlign.center),
              const SizedBox(height: 36),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(4, (i) {
                  return SizedBox(
                    width: 60,
                    child: TextField(
                      controller: ctrls[i],
                      focusNode: nodes[i],
                      textAlign: TextAlign.center,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      style: const TextStyle(
                          fontSize: 22, fontWeight: FontWeight.bold),
                      decoration: InputDecoration(
                        counterText: '',
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(6)),
                      ),
                      onChanged: (v) {
                        if (v.isNotEmpty && i < 3) {
                          nodes[i + 1].requestFocus();
                        } else if (v.isEmpty && i > 0) {
                          nodes[i - 1].requestFocus();
                        }
                      },
                    ),
                  );
                }),
              ),
              const SizedBox(height: 40),
              BlueButton(
                text: 'Submit',
                onTap: () => Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginScreen()),
                        (r) => false),
              ),
              const Spacer(),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text("Didn't get the code? ",
                      style: TextStyle(fontSize: 15, color: ink)),
                  GestureDetector(
                    onTap: () => msg(context, 'Code sent again'),
                    child: const Text('Resend',
                        style: TextStyle(
                            fontSize: 15,
                            color: blue,
                            fontWeight: FontWeight.bold)),
                  ),
                ],
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNav(index: 3),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBack(),
              const Center(child: Icon(Icons.lock, size: 80, color: ink)),
              const SizedBox(height: 18),
              const Center(child: Heading('Welcome Back!', size: 28)),
              const SizedBox(height: 8),
              const Center(child: SubText('Login to Continue to PDF ToolKit')),
              const LabeledField(
                  label: 'Email',
                  hint: 'name@gmail.com',
                  type: TextInputType.emailAddress),
              const LabeledField(
                  label: 'Password', hint: '••••••••••', obscure: true),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const ResetScreen())),
                  child: const Text('Forgot password?',
                      style: TextStyle(color: ink, fontSize: 15)),
                ),
              ),
              BlueButton(
                text: 'login',
                onTap: () {
                  loggedIn = true;
                  Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(builder: (_) => const ToolsScreen()),
                          (r) => false);
                },
              ),
              const SizedBox(height: 16),
              Center(
                child: GestureDetector(
                  onTap: () => Navigator.push(context,
                      MaterialPageRoute(builder: (_) => const SignUpScreen())),
                  child: const Text.rich(TextSpan(
                    text: "Don't have an account? ",
                    style: TextStyle(color: ink),
                    children: [
                      TextSpan(
                          text: 'Sign Up',
                          style: TextStyle(fontWeight: FontWeight.bold))
                    ],
                  )),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class ToolInfo {
  final IconData icon;
  final String title;
  final String desc;
  final String pick;
  final String action;
  const ToolInfo(this.icon, this.title, this.desc, this.pick, this.action);
}

const toolList = [
  ToolInfo(Icons.merge_type, 'Merge PDF',
      'Combine many PDFs into one file', 'Select PDF files', 'Merge now'),
  ToolInfo(Icons.call_split, 'Split PDF',
      'Break one PDF into separate pages', 'Select a PDF file', 'Split now'),
  ToolInfo(Icons.compress, 'Compress PDF',
      'Make your PDF smaller in size', 'Select a PDF file', 'Compress now'),
  ToolInfo(Icons.image_outlined, 'Image to PDF',
      'Turn your photos into a PDF', 'Select images', 'Convert now'),
  ToolInfo(Icons.lock_outline, 'Protect PDF',
      'Lock your PDF with a password', 'Select a PDF file', 'Protect now'),
  ToolInfo(Icons.rotate_right, 'Rotate PDF',
      'Rotate the pages of your PDF', 'Select a PDF file', 'Rotate now'),
];

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNav(index: 1),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBack(),
              const Heading('PDF Tools'),
              const SizedBox(height: 4),
              const SubText('Pick a tool to get started'),
              const SizedBox(height: 20),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
                children: toolList
                    .map((t) => GestureDetector(
                  onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (_) => ToolPage(tool: t))),
                  child: Container(
                    color: cream,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(t.icon, size: 44, color: blue),
                        const SizedBox(height: 10),
                        Text(t.title,
                            style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: ink)),
                      ],
                    ),
                  ),
                ))
                    .toList(),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class ToolPage extends StatefulWidget {
  final ToolInfo tool;
  const ToolPage({super.key, required this.tool});

  @override
  State<ToolPage> createState() => _ToolPageState();
}

class _ToolPageState extends State<ToolPage> {
  bool picked = false;
  bool working = false;
  bool done = false;
  int angle = 90;

  Future<void> run() async {
    setState(() {
      working = true;
      done = false;
    });
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() {
      working = false;
      done = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final t = widget.tool;
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBack(),
              Heading(t.title),
              const SizedBox(height: 4),
              SubText(t.desc),
              const SizedBox(height: 24),
              GestureDetector(
                onTap: () => setState(() {
                  picked = true;
                  done = false;
                }),
                child: Container(
                  width: double.infinity,
                  height: 160,
                  decoration: BoxDecoration(
                    color: cream,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(color: blue, width: 1.5),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(picked ? Icons.check_circle : t.icon,
                          size: 48, color: blue),
                      const SizedBox(height: 10),
                      Text(picked ? 'File selected' : t.pick,
                          style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: ink)),
                    ],
                  ),
                ),
              ),
              if (t.title == 'Protect PDF')
                const LabeledField(
                    label: 'Password', hint: '••••••••••', obscure: true),
              if (t.title == 'Rotate PDF') ...[
                const SizedBox(height: 16),
                const Text('Rotate by',
                    style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: ink)),
                const SizedBox(height: 8),
                Row(
                  children: [90, 180, 270]
                      .map((a) => Padding(
                    padding: const EdgeInsets.only(right: 10),
                    child: ChoiceChip(
                      label: Text('$a°'),
                      selected: angle == a,
                      onSelected: (_) => setState(() => angle = a),
                    ),
                  ))
                      .toList(),
                ),
              ],
              const SizedBox(height: 28),
              BlueButton(
                text: working ? 'Please wait...' : t.action,
                onTap: () {
                  if (!picked) {
                    msg(context, 'Please select a file first');
                  } else if (!working) {
                    run();
                  }
                },
              ),
              if (done) ...[
                const SizedBox(height: 20),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  color: cream,
                  child: Row(
                    children: const [
                      Icon(Icons.check_circle, color: blue, size: 30),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text('Done! Your file is ready.',
                            style: TextStyle(fontSize: 16, color: ink)),
                      ),
                    ],
                  ),
                ),
              ],
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: const BottomNav(index: 2),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const AppBack(),
              const Center(
                  child: Icon(Icons.picture_as_pdf, size: 90, color: blue)),
              const SizedBox(height: 16),
              const Center(child: Heading('PDF ToolKit', size: 30)),
              const SizedBox(height: 8),
              const Center(child: SubText('Version 1.0.0')),
              const SizedBox(height: 24),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: cream,
                child: const Text(
                  'PDF ToolKit keeps all your PDF tools in one warm little '
                      'place. Merge, split, compress and protect your files '
                      'easily.',
                  style: TextStyle(fontSize: 16, color: ink),
                ),
              ),
              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}