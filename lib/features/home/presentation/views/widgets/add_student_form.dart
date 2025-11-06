import 'dart:developer';
import 'package:firebase_test/core/widgets/custom_button.dart';
import 'package:firebase_test/core/widgets/custom_text_field.dart';
import 'package:firebase_test/features/home/domain/entities/student_entity.dart';
import 'package:firebase_test/features/home/presentation/manager/cubits/add_student_cubit/add_students_cubit.dart';
import 'package:firebase_test/features/home/presentation/views/students_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddStudentForm extends StatefulWidget {
  const AddStudentForm({super.key});

  @override
  State<AddStudentForm> createState() => _AddStudentFormState();
}

class _AddStudentFormState extends State<AddStudentForm> {
  late String studentName;
  late String id;
  late int age = 0;
  late bool status = false;
  late bool isMale = true;
  late List<String> favouriteSubjects = [];

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AddStudentsCubit, AddStudentsState>(
      listener: (context, state) {
        if (state is AddStudentsSucess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Student Added Successfully'),
              backgroundColor: Colors.green,
            ),
          );
          formKey.currentState?.reset();
          setState(() {
            status = false;
            isMale = true;
            favouriteSubjects.clear();
          });
        } else if (state is AddStudentsFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errMessage),
              backgroundColor: Colors.red,
            ),
          );
        }
      },
      builder: (context, state) {
        return Form(
          key: formKey,
          autovalidateMode: autovalidateMode,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 12),
              CustomTextFormField(
                onSaved: (value) {
                  studentName = value!.trim();
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Student name is required';
                  }
                  if (value.trim().length < 3) {
                    return 'Name must be at least 3 characters';
                  }
                  if (!RegExp(r'^[a-zA-Z\s]+$').hasMatch(value)) {
                    return 'Name can only contain letters and spaces';
                  }
                  return null;
                },
                hintText: 'Enter Student Name',
                keyboardType: TextInputType.text,
              ),
              const SizedBox(height: 12),
              CustomTextFormField(
                onSaved: (value) {
                  id = value!.trim();
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Student ID is required';
                  }
                  if (!RegExp(r'^\d+$').hasMatch(value)) {
                    return 'ID must be a valid number';
                  }
                  return null;
                },
                hintText: 'Enter Student ID',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),

              CustomTextFormField(
                onSaved: (value) {
                  age = int.tryParse(value!.trim()) ?? 0;
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Age is required';
                  }

                  final intAge = int.tryParse(value.trim());
                  if (intAge == null) {
                    return 'Please enter a valid age';
                  }

                  if (intAge < 18 || intAge > 35) {
                    return 'Age must be between 18 and 35';
                  }

                  return null;
                },
                hintText: 'Enter Student Age (18-35)',
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Student Status (Pass / Fail)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                  Switch(
                    value: status,
                    activeColor: Colors.green,
                    inactiveThumbColor: Colors.red,
                    inactiveTrackColor: Colors.red[200],
                    onChanged: (value) {
                      setState(() {
                        status = value;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Gender (Male / Female)',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: Colors.grey[800],
                    ),
                  ),
                  Switch(
                    value: isMale,
                    activeColor: Colors.blue,
                    inactiveThumbColor: Colors.pink,
                    inactiveTrackColor: Colors.pink[200],
                    onChanged: (value) {
                      setState(() {
                        isMale = value;
                      });
                    },
                  ),
                ],
              ),
              const SizedBox(height: 12),

              CustomTextFormField(
                onSaved: (value) {
                  favouriteSubjects = value!
                      .split(',')
                      .map((e) => e.trim())
                      .where((e) => e.isNotEmpty)
                      .toList();
                },
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter at least one subject';
                  }
                  final subjects = value
                      .split(',')
                      .map((e) => e.trim())
                      .where((e) => e.isNotEmpty)
                      .toList();
                  if (subjects.isEmpty) {
                    return 'Please enter at least one valid subject';
                  }
                  return null;
                },
                hintText:
                    'Enter Favourite Subjects (e.g. Maths, Science, Arabic)',
                keyboardType: TextInputType.text,
              ),
              const SizedBox(height: 24),

              state is AddStudentsLoading
                  ? const Center(child: CircularProgressIndicator())
                  : CustomButton(
                      text: 'Add Student',
                      onPressed: () {
                        if (formKey.currentState!.validate()) {
                          formKey.currentState!.save();
                          final studentEntity = StudentEntity(
                            studentName: studentName,
                            studentID: id,
                            age: age,
                            status: status,
                            isMale: isMale,
                            favouriteSubjects: favouriteSubjects,
                            id: id,
                          );
                          context.read<AddStudentsCubit>().addStudent(
                            studentEntity,
                          );
                        } else {
                          setState(() {
                            autovalidateMode = AutovalidateMode.always;
                          });
                        }
                      },
                    ),
              const SizedBox(height: 24),
              CustomButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const StudentsView(),
                    ),
                  );
                },
                text: 'Get Students',
              ),
            ],
          ),
        );
      },
    );
  }
}
