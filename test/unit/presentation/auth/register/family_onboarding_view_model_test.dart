import 'package:bourgo_arena_mobile/presentation/auth/register/viewmodels/family_onboarding_view_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:checks/checks.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late FamilyOnboardingViewModel viewModel;

  setUp(() {
    viewModel = FamilyOnboardingViewModel();
  });

  void fillForm({
    String firstName = 'Jane',
    String lastName = 'Doe',
    DateTime? birthDate,
    String gender = 'female',
  }) {
    viewModel.firstNameController.text = firstName;
    viewModel.lastNameController.text = lastName;
    viewModel.setBirthDate(birthDate ?? DateTime.utc(2014, 5, 1));
    viewModel.setGender(gender);
  }

  group('FamilyOnboardingViewModel.commitPendingEntry -', () {
    test('commits a fully-filled child the user never tapped add on', () {
      fillForm();

      final committed = viewModel.commitPendingEntry();

      check(committed).isTrue();
      check(viewModel.members.length).equals(1);
      check(viewModel.members.first.firstName).equals('Jane');
    });

    test('returns true and adds nothing when the form is empty', () {
      final committed = viewModel.commitPendingEntry();

      check(committed).isTrue();
      check(viewModel.members).isEmpty();
    });

    test('returns false and surfaces errors on partial input', () {
      viewModel.firstNameController.text = 'Jane';

      final committed = viewModel.commitPendingEntry();

      check(committed).isFalse();
      check(viewModel.members).isEmpty();
      check(viewModel.hasLastNameError).isTrue();
    });

    test('does not double-add a child already committed via addMember', () {
      fillForm();
      viewModel.addMember();

      final committed = viewModel.commitPendingEntry();

      check(committed).isTrue();
      check(viewModel.members.length).equals(1);
    });
  });
}
