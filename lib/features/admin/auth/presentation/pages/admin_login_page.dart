import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../application/admin_auth_controller.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../../../core/theme/app_text_styles.dart';
import '../../../../../core/widgets/admin/admin_text_field.dart';
import '../../../../../core/widgets/app_button.dart';

class AdminLoginPage extends ConsumerStatefulWidget {
  const AdminLoginPage({super.key});
  @override
  ConsumerState<AdminLoginPage> createState() => _AdminLoginPageState();
}

class _AdminLoginPageState extends ConsumerState<AdminLoginPage> {
  final _user = TextEditingController();
  final _pass = TextEditingController();
  String? _error;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.navy,
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 360),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text('لوحة تحكم smeta', style: AppTextStyles.headlineAr.copyWith(color: AppColors.gold, fontSize: 24)),
              const SizedBox(height: 32),
              AdminTextField(label: 'اسم المستخدم', controller: _user),
              const SizedBox(height: 16),
              AdminTextField(label: 'كلمة المرور', controller: _pass, obscure: true),
              if (_error != null) ...[
                const SizedBox(height: 12),
                Text(_error!, style: const TextStyle(color: AppColors.error, fontSize: 13)),
              ],
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: AppButton.primary(label: 'دخول', onPressed: () {
                  final ok = ref.read(adminAuthControllerProvider.notifier).login(_user.text.trim(), _pass.text.trim());
                  if (ok) {
                    context.go('/admin');
                  } else {
                    setState(() => _error = 'بيانات الدخول غير صحيحة');
                  }
                }),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}