import 'dart:io';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/add_exhibition_model.dart';
import 'package:riverpod_sm_practise/features/add_exhibition/add_exhibition_repository.dart';
import 'package:riverpod_sm_practise/features/auth/data/exhibition_repository.dart';
import 'package:riverpod_sm_practise/features/auth/model/exhibition_model.dart';

import '../../core/network/exhibition_providers.dart';

class AddExhibitionState {
  final bool isLoading;
  final int currentStep;
  final String? errorMessage;
  final AddExhibitionModel exhibition;
  final List<Exhibition> myExhibitions;

  const AddExhibitionState({
    this.isLoading = false,
    this.currentStep = 0,
    this.errorMessage,
    this.exhibition = const AddExhibitionModel(),
    this.myExhibitions = const [],
  });

  AddExhibitionState copyWith({
    bool? isLoading,
    int? currentStep,
    String? errorMessage,
    AddExhibitionModel? exhibition,
    List<Exhibition>? myExhibitions,
  }) {
    return AddExhibitionState(
      isLoading: isLoading ?? this.isLoading,
      currentStep: currentStep ?? this.currentStep,
      errorMessage: errorMessage,
      exhibition: exhibition ?? this.exhibition,
      myExhibitions: myExhibitions ?? this.myExhibitions,
    );
  }
}

class AddExhibitionViewModel extends StateNotifier<AddExhibitionState> {

  final AddExhibitionRepository repository;

  final exhibitionNameController = TextEditingController();

  final categoryController = TextEditingController();

  final venueController = TextEditingController();

  final addressController = TextEditingController();

  final emailController = TextEditingController();

  final countryController = TextEditingController();

  final stateController = TextEditingController();

  final cityController = TextEditingController();

  final aboutExhibitionController = TextEditingController();

  final aboutOrganiserController = TextEditingController();

  final whyExhibitController = TextEditingController();

  final whyVisitController = TextEditingController();

  final speakersController = TextEditingController();

  final sessionController = TextEditingController();

  final sponsorController = TextEditingController();

  final partnersController = TextEditingController();

  final privacyPolicyController = TextEditingController();

  final termsController = TextEditingController();

  final supportController = TextEditingController();

  final visitorController = TextEditingController();

  final exhibitorProfileController = TextEditingController();
  final ImagePicker _picker = ImagePicker();

  final startDateController = TextEditingController();
  final endDateController = TextEditingController();



  DateTime? startDate;
  DateTime? endDate;

  bool isEdit = false;

  String? editingExhibitionId;

  final ExhibitionRepository exhibitionRepository;

  AddExhibitionViewModel(
      this.repository,
      this.exhibitionRepository,
      ) : super(const AddExhibitionState());
  /// Returns an error message if step 1's required fields aren't filled in
  /// correctly, or null if the step is good to advance from.
  String? validateStepOne() {
    if (exhibitionNameController.text.trim().isEmpty) {
      return "Exhibition name is required";
    }
    if (categoryController.text.trim().isEmpty) {
      return "Category is required";
    }
    if (venueController.text.trim().isEmpty) {
      return "Venue is required";
    }
    if (countryController.text.trim().isEmpty) {
      return "Country is required";
    }
    if (stateController.text.trim().isEmpty) {
      return "State is required";
    }
    if (cityController.text.trim().isEmpty) {
      return "City is required";
    }
    if (addressController.text.trim().isEmpty) {
      return "Address is required";
    }

    final email = emailController.text.trim();
    if (email.isNotEmpty &&
        !RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$').hasMatch(email)) {
      return "Enter a valid email address";
    }

    if (startDate == null) {
      return "Start date is required";
    }
    if (endDate == null) {
      return "End date is required";
    }
    if (endDate!.isBefore(startDate!)) {
      return "End date cannot be before the start date";
    }

    return null;
  }

  /// Returns an error message if step 2's (Media) required fields aren't
  /// filled in correctly, or null if the step is good to advance from.
  String? validateStepTwo() {
    final hasImage = state.exhibition.exhibitionImage != null ||
        (state.exhibition.exhibitionImageUrl?.trim().isNotEmpty ?? false);

    if (!hasImage) {
      return "Exhibition image is required";
    }

    return null;
  }

  /// Returns an error message if step 3's (Details) required fields aren't
  /// filled in correctly, or null if the step is good to advance from.
  String? validateStepThree() {
    if (aboutExhibitionController.text.trim().isEmpty) {
      return "About exhibition is required";
    }

    return null;
  }

  void nextStep() {

    switch (state.currentStep) {

      case 0:
        saveStepOne();
        break;

      case 2:
        saveStepThree();
        break;

      case 3:
        saveStepFour();
        break;
    }

    if (state.currentStep < 4) {
      state = state.copyWith(
        currentStep: state.currentStep + 1,
      );
    }
  }

  void previousStep() {
    if (state.currentStep > 0) {
      state = state.copyWith(
        currentStep: state.currentStep - 1,
      );
    }
  }

  void updateExhibition(AddExhibitionModel exhibition) {
    state = state.copyWith(exhibition: exhibition);
  }

  void saveStepOne() {
    updateExhibition(
      state.exhibition.copyWith(
        exhibitionName: exhibitionNameController.text.trim(),
        category: categoryController.text.trim(),
        venue: venueController.text.trim(),
        exhibitionAddress: addressController.text.trim(),
        email: emailController.text.trim(),
        country: countryController.text.trim(),
        state: stateController.text.trim(),
        city: cityController.text.trim(),
        startingDate: startDate,
        endingDate: endDate,
      ),
    );
  }

  void saveStepThree() {
    updateExhibition(
      state.exhibition.copyWith(
        aboutExhibition: aboutExhibitionController.text.trim(),
        speakers: speakersController.text.trim(),
        session: sessionController.text.trim(),
        sponsor: sponsorController.text.trim(),
        privacyPolicy: privacyPolicyController.text.trim(),
        partners: partnersController.text.trim(),
        termsOfService: termsController.text.trim(),
      ),
    );
  }

  void saveStepFour() {
    updateExhibition(
      state.exhibition.copyWith(
        aboutOrganiser: aboutOrganiserController.text.trim(),
        whyExhibit: whyExhibitController.text.trim(),
        whyVisit: whyVisitController.text.trim(),
      ),
    );
  }

  Future<bool> submitExhibition({
    required String token,
  }) async {
    try {
      state = state.copyWith(
        isLoading: true,
        errorMessage: null,
      );

      print(state.exhibition.exhibitionName);
      print(state.exhibition.category);
      print(state.exhibition.aboutExhibition);
      print(state.exhibition.aboutOrganiser);
      print(state.exhibition.country);
      print(state.exhibition.city);

      saveStepFour();

      if (isEdit) {

        await repository.updateExhibition(
          token: token,
          exhibitionId: editingExhibitionId!,
          exhibition: state.exhibition,
        );

      } else {

        await repository.addExhibition(
          token: token,
          exhibition: state.exhibition,
        );

      }

      state = state.copyWith(isLoading: false);

      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );

      return false;
    }
  }

  Future<void> fetchMyExhibitions() async {
    state = state.copyWith(isLoading: true);

    try {
      final list = await repository.fetchMyExhibitions();

      print("MY EXHIBITIONS COUNT : ${list.length}");

      state = state.copyWith(
        isLoading: false,
        myExhibitions: list,
      );
    } catch (e) {
      print(e);

      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );
    }
  }


  Future<bool> deleteExhibition(String exhibitionId) async {
    try {
      state = state.copyWith(isLoading: true);

      await repository.deleteExhibition(exhibitionId);

      // Refresh list after deleting
      await fetchMyExhibitions();

      state = state.copyWith(isLoading: false);

      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        errorMessage: e.toString(),
      );

      return false;
    }
  }


  Future<void> loadForEdit(String id) async {

    state = state.copyWith(isLoading: true);

    isEdit = true;

    editingExhibitionId = id;

    final exhibition =
    await exhibitionRepository.fetchExhibitionDetail(id);

    print("Exhibition Image : ${exhibition.exhibitionUrl}");
    print("Layout Image : ${exhibition.layoutUrl}");
    print("Brochure : ${exhibition.exhibitionBrochureUrl}");

    exhibitionNameController.text =
        exhibition.exhibitionName ?? "";

    categoryController.text =
        exhibition.category ?? "";

    venueController.text =
        exhibition.venue ?? "";

    addressController.text =
        exhibition.exhibitionAddress ?? "";

    emailController.text =
        exhibition.email ?? "";

    countryController.text =
        exhibition.country ?? "";

    stateController.text =
        exhibition.state ?? "";

    cityController.text =
        exhibition.city ?? "";

    aboutExhibitionController.text =
        exhibition.aboutExhibition ?? "";

    speakersController.text =
        exhibition.speakers ?? "";

    sessionController.text =
        exhibition.session ?? "";

    sponsorController.text =
        exhibition.sponsor ?? "";

    privacyPolicyController.text =
        exhibition.privacyPolicy ?? "";

    partnersController.text =
        exhibition.partners ?? "";

    termsController.text =
        exhibition.termsOfService ?? "";

    aboutOrganiserController.text =
        exhibition.aboutOrganiser ?? "";

    whyExhibitController.text =
        exhibition.whyExhibit ?? "";

    whyVisitController.text =
        exhibition.whyVisit ?? "";

    startDate = exhibition.startingDate;

    endDate = exhibition.endingDate;

    startDateController.text =
    "${startDate!.day}/${startDate!.month}/${startDate!.year}";

    endDateController.text =
    "${endDate!.day}/${endDate!.month}/${endDate!.year}";

    state = state.copyWith(
      exhibition: state.exhibition.copyWith(
        exhibitionImageUrl: exhibition.exhibitionUrl,
        layoutUrl: exhibition.layoutUrl,
        brochureUrl: exhibition.exhibitionBrochureUrl,
      ),
    );

    saveStepOne();

    saveStepThree();
    saveStepFour();

    state = state.copyWith(isLoading: false);
  }

  Future<void> pickExhibitionImage() async {

    print("pickExhibitionImage Started");

    final XFile? file = await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    print("Selected File : $file");

    if (file == null) return;

    updateExhibition(
      state.exhibition.copyWith(
        exhibitionImage: File(file.path),
        exhibitionImageUrl: null,
      ),
    );
  }

  Future<void> pickLayout() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['png', 'jpg', 'jpeg', 'pdf'],
    );

    if (result == null) return;

    updateExhibition(
      state.exhibition.copyWith(
        layout: File(result.files.single.path!),
        layoutUrl: null,
      ),
    );
  }

  Future<void> pickBrochure() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['pdf'],
    );

    if (result == null) return;

    updateExhibition(
      state.exhibition.copyWith(
        exhibitionBrochure: File(result.files.single.path!),
        brochureUrl: null,
      ),
    );
  }


  Future<void> pickDate({
    required BuildContext context,
    required bool isStartDate,
  }) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (picked == null) return;

    if (isStartDate) {
      startDate = picked;
      startDateController.text =
      "${picked.day}/${picked.month}/${picked.year}";
    } else {
      endDate = picked;
      endDateController.text =
      "${picked.day}/${picked.month}/${picked.year}";
    }

    state = state.copyWith(); // rebuild UI
  }


  void reset() {

    isEdit = false;

    editingExhibitionId = null;

    startDate = null;

    endDate = null;

    exhibitionNameController.clear();
    categoryController.clear();
    venueController.clear();
    addressController.clear();
    emailController.clear();

    countryController.clear();
    stateController.clear();
    cityController.clear();

    aboutExhibitionController.clear();
    speakersController.clear();
    sessionController.clear();
    sponsorController.clear();

    privacyPolicyController.clear();
    partnersController.clear();
    termsController.clear();

    aboutOrganiserController.clear();
    whyExhibitController.clear();
    whyVisitController.clear();

    startDateController.clear();
    endDateController.clear();

    state = const AddExhibitionState();
  }

  @override
  void dispose() {

    exhibitionNameController.dispose();
    categoryController.dispose();
    venueController.dispose();
    addressController.dispose();
    emailController.dispose();

    countryController.dispose();
    stateController.dispose();
    cityController.dispose();

    aboutExhibitionController.dispose();
    aboutOrganiserController.dispose();

    whyExhibitController.dispose();
    whyVisitController.dispose();

    speakersController.dispose();
    sessionController.dispose();
    sponsorController.dispose();

    partnersController.dispose();
    privacyPolicyController.dispose();
    termsController.dispose();
    supportController.dispose();

    visitorController.dispose();
    exhibitorProfileController.dispose();

    super.dispose();
  }

}



final addExhibitionRepositoryProvider =
Provider<AddExhibitionRepository>((ref) {
  return AddExhibitionRepository(
    ref.read(apiClientProvider),
  );
});

final addExhibitionViewModelProvider =
StateNotifierProvider<AddExhibitionViewModel, AddExhibitionState>((ref) {
  return AddExhibitionViewModel(
    ref.read(addExhibitionRepositoryProvider), ref.read(exhibitionRepositoryProvider),);
});