import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gap/gap.dart';
import 'package:whisker_interview/features/auth/auth.dart';
import 'package:whisker_interview/features/shared/data/repositories/user_profile_repository.dart';
import 'package:whisker_interview/utils/extensions/context_extensions.dart';

class ProfileSection extends ConsumerStatefulWidget {
  const ProfileSection({super.key});

  @override
  ConsumerState<ProfileSection> createState() => _ProfileSectionState();
}

class _ProfileSectionState extends ConsumerState<ProfileSection> {
  final _nameController = TextEditingController();
  final _repo = MockUserProfileRepository();
  bool _isEditing = false;
  bool _isSaving = false;
  String? _errorMessage;
  String? _successMessage;

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Future<void> _onSave(String userId) async {
    setState(() {
      _isSaving = true;
      _errorMessage = null;
      _successMessage = null;
    });

    try {
      final updatedName = await _repo.updateDisplayName(
        userId: userId,
        newName: _nameController.text,
      );

      if (!mounted) return;

      setState(() {
        _isSaving = false;
        _isEditing = false;
        _successMessage = 'Name updated to "$updatedName"';
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isSaving = false;
        _errorMessage = e.toString();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final authState = ref.watch(authProvider);
    final user = switch (authState) {
      AuthStateAuthenticated(:final user) => user,
      _ => null,
    };

    if (user == null) return const SizedBox.shrink();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Display Name', style: context.textStyles.subheader1),
            TextButton(
              onPressed: () {
                setState(() {
                  _isEditing = !_isEditing;
                  if (_isEditing) {
                    _nameController.text = user.name;
                  }
                  _errorMessage = null;
                  _successMessage = null;
                });
              },
              child: Text(
                _isEditing ? 'Cancel' : 'Edit',
                style: context.textStyles.body1.copyWith(
                  color: context.colors.accent1,
                ),
              ),
            ),
          ],
        ),
        if (!_isEditing)
          Text(user.name, style: context.textStyles.body1)
        else ...[
          TextField(
            controller: _nameController,
            decoration: InputDecoration(
              hintText: 'Enter display name',
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 10,
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
          ),
          const Gap(8),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: _isSaving ? null : () => _onSave(user.id),
              child: _isSaving
                  ? const SizedBox(
                      height: 18,
                      width: 18,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: Colors.white,
                      ),
                    )
                  : const Text('Save'),
            ),
          ),
        ],
        if (_errorMessage != null) ...[
          const Gap(8),
          Text(
            _errorMessage!,
            style: context.textStyles.body1.copyWith(
              color: context.colors.error,
            ),
          ),
        ],
        if (_successMessage != null) ...[
          const Gap(8),
          Text(
            _successMessage!,
            style: context.textStyles.body1.copyWith(
              color: context.colors.success,
            ),
          ),
        ],
      ],
    );
  }
}
