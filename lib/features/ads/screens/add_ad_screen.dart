import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:nearbuy/core/constants/colors.dart';
import 'package:nearbuy/features/auth/bloc/auth_bloc.dart';

class AddAdScreen extends StatefulWidget {
  const AddAdScreen({super.key});

  @override
  State<AddAdScreen> createState() => _AddAdScreenState();
}

class _AddAdScreenState extends State<AddAdScreen> {
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _descriptionController = TextEditingController();

  final List<XFile> _selectedImages = [];

  final List<String> _categories = const [
    'Fashion',
    'Tech',
    'Furniture',
    'Gaming',
    'Books',
    'Others',
  ];

  String? _selectedCategory;

  final ImagePicker _picker = ImagePicker();

  @override
  void dispose() {
    _nameController.dispose();
    _priceController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  // ---------------- IMAGE PICKER ----------------

  Future<void> _pickImages() async {
    final List<XFile> images = await _picker.pickMultiImage();

    if (images.isEmpty) return;

    setState(() {
      final remainingSlots = 5 - _selectedImages.length;

      // add only up to 5 images
      _selectedImages.addAll(images.take(remainingSlots));
    });
  }

  // ---------------- SUBMIT ----------------

  void _submit() {
    if (_nameController.text.isEmpty ||
        _descriptionController.text.isEmpty ||
        _priceController.text.isEmpty ||
        _selectedCategory == null ||
        _selectedImages.isEmpty) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Please fill all fields")));
      return;
    }

    context.read<AuthBloc>().add(
      AddProduct(
        name: _nameController.text.trim(),
        description: _descriptionController.text.trim(),
        price: double.parse(_priceController.text),
        category: _selectedCategory!,
        images: _selectedImages,
      ),
    );
  }

  // ---------------- UI ----------------

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (!state.isLoading && !state.isError && state.failure == null) {
          Navigator.pop(context);
        }

        if (state.isError && state.failure != null) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.failure!.message)));
        }
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Stack(
            children: [
              SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 120.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _topBar(),
                    SizedBox(height: 16.h),
                    _photosSection(),
                    SizedBox(height: 24.h),
                    _inputLabel("Item Title"),
                    _textField(_nameController, "e.g. Vintage Polaroid Camera"),
                    SizedBox(height: 18.h),
                    _inputLabel("Category"),
                    _categorySelector(),
                    SizedBox(height: 18.h),
                    _inputLabel("Price"),
                    _priceField(),
                    SizedBox(height: 18.h),
                    _inputLabel("Description"),
                    _descriptionField(),
                  ],
                ),
              ),
              _bottomButton(),
            ],
          ),
        ),
      ),
    );
  }

  // ---------------- TOP BAR ----------------

  Widget _topBar() {
    return Row(
      children: [
        IconButton(
          icon: const Icon(Icons.arrow_back_ios_new),
          onPressed: () => Navigator.pop(context),
        ),
        const Spacer(),
        Text(
          "New Listing",
          style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.w800),
        ),
        const Spacer(),
        TextButton(
          onPressed: () {
            setState(() {
              _selectedCategory = null;
              _selectedImages.clear();
              _nameController.clear();
              _priceController.clear();
              _descriptionController.clear();
            });
          },
          child: const Text("Clear"),
        ),
      ],
    );
  }

  // ---------------- PHOTOS ----------------

  Widget _photosSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Photos",
              style: TextStyle(fontSize: 14.sp, fontWeight: FontWeight.bold),
            ),
            Text(
              "${_selectedImages.length}/5 added",
              style: TextStyle(fontSize: 11.sp, color: Colors.grey),
            ),
          ],
        ),
        SizedBox(height: 10.h),
        SizedBox(
          height: 160.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemCount: 5,
            separatorBuilder: (_, _) => SizedBox(width: 12.w),
            itemBuilder: (context, index) {
              if (index < _selectedImages.length) {
                return _imagePreview(_selectedImages[index], index);
              }
              return _addImageBox();
            },
          ),
        ),
        SizedBox(height: 6.h),
        Text(
          "The first photo will be your main cover.",
          style: TextStyle(fontSize: 11.sp, color: Colors.grey),
        ),
      ],
    );
  }

  Widget _addImageBox() {
    return GestureDetector(
      onTap: _selectedImages.length < 5 ? _pickImages : null,
      child: Container(
        width: 100.w,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: Colors.grey.shade300),
          color: Colors.grey.shade100,
        ),
        child: const Icon(Icons.add_a_photo, color: Colors.grey),
      ),
    );
  }

  Widget _imagePreview(XFile image, int index) {
    return Stack(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(16.r),
          child: Image.file(
            File(image.path),
            width: index == 0 ? 120.w : 100.w,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          top: 6,
          right: 6,
          child: GestureDetector(
            onTap: () {
              setState(() {
                _selectedImages.removeAt(index);
              });
            },
            child: const CircleAvatar(
              radius: 12,
              backgroundColor: Colors.black54,
              child: Icon(Icons.close, size: 14, color: Colors.white),
            ),
          ),
        ),
        if (index == 0)
          Positioned(
            bottom: 6,
            left: 6,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: kPrimaryGreen,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                "Main",
                style: TextStyle(fontSize: 10, fontWeight: FontWeight.bold),
              ),
            ),
          ),
      ],
    );
  }

  // ---------------- CATEGORY ----------------

  Widget _categorySelector() {
    return Wrap(
      spacing: 10.w,
      runSpacing: 10.h,
      children: _categories.map((category) {
        final isSelected = _selectedCategory == category;
        return GestureDetector(
          onTap: () => setState(() => _selectedCategory = category),
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
            decoration: BoxDecoration(
              color: isSelected ? kPrimaryGreen : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(20.r),
            ),
            child: Text(category),
          ),
        );
      }).toList(),
    );
  }

  // ---------------- INPUTS ----------------

  Widget _inputLabel(String text) =>
      Text(text, style: TextStyle(fontWeight: FontWeight.bold));

  Widget _textField(TextEditingController controller, String hint) {
    return TextField(
      controller: controller,
      decoration: InputDecoration(hintText: hint),
    );
  }

  Widget _priceField() {
    return TextField(
      controller: _priceController,
      keyboardType: TextInputType.number,
      decoration: const InputDecoration(prefixText: "₹ "),
    );
  }

  Widget _descriptionField() {
    return TextField(
      controller: _descriptionController,
      maxLines: 5,
      decoration: const InputDecoration(hintText: "Describe the item"),
    );
  }

  // ---------------- BUTTON ----------------

  Widget _bottomButton() {
    return BlocBuilder<AuthBloc, AuthState>(
      builder: (context, state) {
        return Align(
          alignment: Alignment.bottomCenter,
          child: Padding(
            padding: EdgeInsets.all(16.w),
            child: SizedBox(
              height: 56.h,
              width: double.infinity,
              child: ElevatedButton(
                onPressed: state.isLoading ? null : _submit,
                style: ElevatedButton.styleFrom(backgroundColor: kPrimaryGreen),
                child: state.isLoading
                    ? const CircularProgressIndicator(color: Colors.black)
                    : const Text(
                        "List Item",
                        style: TextStyle(color: Colors.black),
                      ),
              ),
            ),
          ),
        );
      },
    );
  }
}
