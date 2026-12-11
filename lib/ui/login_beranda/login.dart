import 'package:flutter/material.dart';
import '../../service/login_service.dart';
import '../../theme/clinic_theme.dart';
import 'beranda.dart';

const _ink = ClinicColors.ink;
const _teal = ClinicColors.teal;
const _muted = ClinicColors.muted;
const _page = ClinicColors.page;

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _usernameCtrl = TextEditingController();
  final _passwordCtrl = TextEditingController();
  bool _isLoading = false;
  bool _sembunyikanPassword = true;

  @override
  void dispose() {
    _usernameCtrl.dispose();
    _passwordCtrl.dispose();
    super.dispose();
  }

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);
    final berhasil = await LoginService().login(
      _usernameCtrl.text.trim(),
      _passwordCtrl.text,
    );
    if (!mounted) return;
    setState(() => _isLoading = false);

    if (berhasil) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const BerandaPage()),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Username atau password tidak valid')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _page,
      body: Stack(
        children: [
          Positioned(
            top: -145,
            right: -120,
            child: Container(
              width: 330,
              height: 330,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFE2ECE8),
              ),
            ),
          ),
          SafeArea(
            child: Center(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1050),
                  child: LayoutBuilder(
                    builder: (context, constraints) {
                      final isWide = constraints.maxWidth >= 760;
                      if (isWide) {
                        return Row(
                          children: [
                            const Expanded(
                              flex: 5,
                              child: _BrandPanel(),
                            ),
                            const SizedBox(width: 26),
                            Expanded(
                              flex: 5,
                              child: _loginCard(),
                            ),
                          ],
                        );
                      }
                      return Column(
                        children: [
                          const _BrandPanel(compact: true),
                          const SizedBox(height: 18),
                          _loginCard(),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _loginCard() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: const Color(0xFFE7EEEB)),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14173B3D),
            blurRadius: 35,
            offset: Offset(0, 16),
          ),
        ],
      ),
      child: Form(
        key: _formKey,
        child: AutofillGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                decoration: BoxDecoration(
                  color: const Color(0xFFEDF5F1),
                  borderRadius: BorderRadius.circular(30),
                ),
                child: const Text(
                  'AKSES KLINIK',
                  style: TextStyle(
                    color: _teal,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Selamat datang',
                style: TextStyle(
                  color: _ink,
                  fontSize: 28,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.8,
                ),
              ),
              const SizedBox(height: 7),
              const Text(
                'Masuk untuk melanjutkan ke ruang kerja Anda.',
                style: TextStyle(color: _muted, fontSize: 14, height: 1.5),
              ),
              const SizedBox(height: 28),
              _fieldLabel('Username'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _usernameCtrl,
                autofillHints: const [AutofillHints.username],
                textInputAction: TextInputAction.next,
                decoration: _inputDecoration(
                  hint: 'Masukkan username',
                  icon: Icons.person_outline_rounded,
                ),
                validator: (value) => value == null || value.trim().isEmpty
                    ? 'Username wajib diisi'
                    : null,
              ),
              const SizedBox(height: 19),
              _fieldLabel('Password'),
              const SizedBox(height: 8),
              TextFormField(
                controller: _passwordCtrl,
                autofillHints: const [AutofillHints.password],
                obscureText: _sembunyikanPassword,
                textInputAction: TextInputAction.done,
                decoration: _inputDecoration(
                  hint: 'Masukkan password',
                  icon: Icons.lock_outline_rounded,
                ).copyWith(
                  suffixIcon: IconButton(
                    tooltip: _sembunyikanPassword
                        ? 'Tampilkan password'
                        : 'Sembunyikan password',
                    icon: Icon(
                      _sembunyikanPassword
                          ? Icons.visibility_outlined
                          : Icons.visibility_off_outlined,
                    ),
                    color: _muted,
                    onPressed: () => setState(
                      () => _sembunyikanPassword = !_sembunyikanPassword,
                    ),
                  ),
                ),
                validator: (value) => value == null || value.isEmpty
                    ? 'Password wajib diisi'
                    : null,
                onFieldSubmitted: (_) => _login(),
              ),
              const SizedBox(height: 26),
              SizedBox(
                width: double.infinity,
                height: 54,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _login,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _teal,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: _teal.withValues(alpha: 0.65),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 21,
                          width: 21,
                          child: CircularProgressIndicator(
                            strokeWidth: 2,
                            color: Colors.white,
                          ),
                        )
                      : const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              'Masuk ke akun',
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            SizedBox(width: 9),
                            Icon(Icons.arrow_forward_rounded, size: 19),
                          ],
                        ),
                ),
              ),
              const SizedBox(height: 22),
              const Divider(color: Color(0xFFEDF1EF), height: 1),
              const SizedBox(height: 17),
              const Row(
                children: [
                  Icon(
                    Icons.info_outline_rounded,
                    size: 16,
                    color: _muted,
                  ),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'Akun demo: admin / admin',
                      style: TextStyle(
                        color: _muted,
                        fontSize: 12,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _fieldLabel(String text) {
    return Text(
      text,
      style: const TextStyle(
        color: _ink,
        fontSize: 13,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  InputDecoration _inputDecoration({
    required String hint,
    required IconData icon,
  }) {
    return InputDecoration(
      hintText: hint,
      hintStyle: const TextStyle(color: Color(0xFFA0ADAA), fontSize: 14),
      prefixIcon: Icon(icon, color: _muted, size: 20),
      filled: true,
      fillColor: const Color(0xFFF7F9F8),
      contentPadding: const EdgeInsets.symmetric(vertical: 17, horizontal: 16),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE5ECE9)),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFE5ECE9)),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: _teal, width: 1.5),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFD66E68)),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(14),
        borderSide: const BorderSide(color: Color(0xFFD66E68), width: 1.5),
      ),
    );
  }
}

class _BrandPanel extends StatelessWidget {
  const _BrandPanel({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: BoxConstraints(minHeight: compact ? 174 : 530),
      padding: EdgeInsets.all(compact ? 24 : 42),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF1E5655), Color(0xFF173B3D)],
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: compact ? -56 : -76,
            top: compact ? -86 : -78,
            child: Container(
              width: compact ? 190 : 270,
              height: compact ? 190 : 270,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                    color: Colors.white.withValues(alpha: 0.08), width: 28),
              ),
            ),
          ),
          if (compact)
            Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  _logo(size: 76),
                  const SizedBox(width: 18),
                  const Expanded(child: _BrandCopy(compact: true)),
                ],
              ),
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _logo(size: 92),
                const SizedBox(height: 155),
                const _BrandCopy(),
                const SizedBox(height: 24),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.09),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: Colors.white.withValues(alpha: 0.12),
                    ),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.verified_user_outlined,
                        color: Color(0xFFAAD7C9),
                        size: 17,
                      ),
                      SizedBox(width: 9),
                      Text(
                        'Satu ruang untuk layanan yang lebih baik',
                        style: TextStyle(
                          color: Color(0xFFE0EEEA),
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }

  Widget _logo({required double size}) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(size * 0.2),
        child: Image.asset(
          'assets/images/klinik_logo.png',
          fit: BoxFit.contain,
          semanticLabel: 'Logo Klinik',
        ),
      ),
    );
  }
}

class _BrandCopy extends StatelessWidget {
  const _BrandCopy({this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'KLINIK',
          style: TextStyle(
            color: Colors.white,
            fontSize: compact ? 21 : 30,
            fontWeight: FontWeight.w800,
            letterSpacing: compact ? 2 : 3,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          compact
              ? 'Ruang sehat, layanan yang lebih dekat.'
              : 'Ruang sehat,\nlayanan yang lebih dekat.',
          style: TextStyle(
            color: const Color(0xFFD4E5DF),
            fontSize: compact ? 12 : 19,
            height: 1.45,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
