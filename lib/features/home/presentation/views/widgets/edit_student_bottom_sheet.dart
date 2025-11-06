import 'package:firebase_test/core/widgets/custom_button.dart';
import 'package:firebase_test/core/widgets/custom_text_field.dart';
import 'package:firebase_test/features/home/domain/entities/student_entity.dart';
import 'package:firebase_test/features/home/presentation/manager/cubits/update_student_cubit/update_student_cubit.dart';
import 'package:firebase_test/features/home/presentation/manager/cubits/get_students_cubit/get_students_cubit.dart';
import 'package:firebase_test/features/home/domain/repos/student_repo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/srevices/get_it_service.dart';

class EditStudentBottomSheet extends StatefulWidget {
  final StudentEntity student;
  final String documentId;

  const EditStudentBottomSheet({
    super.key,
    required this.student,
    required this.documentId,
  });

  @override
  State<EditStudentBottomSheet> createState() => _EditStudentBottomSheetState();
}

class _EditStudentBottomSheetState extends State<EditStudentBottomSheet> {
  late String studentName;
  late String id;
  late int age;
  late bool status;
  late bool isMale;
  late List<String> favouriteSubjects;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  AutovalidateMode autovalidateMode = AutovalidateMode.disabled;

  @override
  void initState() {
    super.initState();
    // Initialize with existing student data
    studentName = widget.student.studentName;
    id = widget.student.studentID;
    age = widget.student.age;
    status = widget.student.status;
    isMale = widget.student.isMale;
    favouriteSubjects = List.from(widget.student.favouriteSubjects);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<UpdateStudentCubit, UpdateStudentState>(
      listener: (context, state) {
        if (state is UpdateStudentSuccess) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Student Updated Successfully'),
              backgroundColor: Colors.green,
            ),
          );
          Navigator.pop(context);
          // Refresh the student list
          context.read<GetStudentsCubit>().fetchStudents();
        } else if (state is UpdateStudentFailure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(state.message), backgroundColor: Colors.red),
          );
        }
      },
      builder: (context, state) {
        return Padding(
          padding: EdgeInsets.only(
            bottom: MediaQuery.of(context).viewInsets.bottom,
            left: 16,
            right: 16,
            top: 24,
          ),
          child: SingleChildScrollView(
            child: Form(
              key: formKey,
              autovalidateMode: autovalidateMode,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Edit Student',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 20),

                  CustomTextFormField(
                    initialValue: studentName,
                    onSaved: (value) {
                      studentName = value!.trim();
                    },
                    hintText: 'Enter Student Name',
                    keyboardType: TextInputType.text,
                  ),
                  const SizedBox(height: 12),

                  CustomTextFormField(
                    initialValue: id.toString(),
                    onSaved: (value) {
                      id = value!.trim();
                    },
                    hintText: 'Enter Student ID',
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 12),

                  CustomTextFormField(
                    initialValue: age.toString(),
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
                    initialValue: favouriteSubjects.join(', '),
                    onSaved: (value) {
                      favouriteSubjects = value!
                          .split(',')
                          .map((e) => e.trim())
                          .where((e) => e.isNotEmpty)
                          .toList();
                    },
                    hintText:
                        'Enter Favourite Subjects (e.g. Maths, Science, Arabic)',
                    keyboardType: TextInputType.text,
                  ),
                  const SizedBox(height: 24),

                  state is UpdateStudentLoading
                      ? const Center(child: CircularProgressIndicator())
                      : CustomButton(
                          text: 'Update Student',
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
                                id: widget
                                    .documentId, // Use the document ID from Firestore
                              );
                              context.read<UpdateStudentCubit>().updateStudent(
                                student: studentEntity,
                                documentId: widget.documentId,
                              );
                            } else {
                              setState(() {
                                autovalidateMode = AutovalidateMode.always;
                              });
                            }
                          },
                        ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
