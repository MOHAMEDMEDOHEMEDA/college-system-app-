import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'mock_enrollment_repository.dart';
import 'mock_enrollment_repository.dart';
import 'enrollment_cubit.dart';
import 'enrollment_state.dart';
import 'enrollment_repository.dart';

class CourseEnrollmentScreen extends StatelessWidget {
  const CourseEnrollmentScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Course Enrollment'),
      ),
      body: BlocProvider(
        create: (_) => EnrollmentCubit(MockEnrollmentRepository())..loadCourses(),
        child: BlocBuilder<EnrollmentCubit, EnrollmentState>(
          builder: (context, state) {
            if (state is EnrollmentLoading) {
              return const Center(child: CircularProgressIndicator());
            } else if (state is EnrollmentError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Error: ${state.error}', style: const TextStyle(color: Colors.red)),
                    ElevatedButton(
                      onPressed: () => context.read<EnrollmentCubit>().loadCourses(),
                      child: const Text('Retry'),
                    ),
                  ],
                ),
              );
            } else if (state is EnrollmentSuccess) {
              return ListView.builder(
                itemCount: state.courses.length,
                itemBuilder: (context, index) {
                  final course = state.courses[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    child: ListTile(
                      title: Text(course.title),
                      subtitle: Text('${course.code} • ${course.credits} Credits'),
                      trailing: ElevatedButton(
                        onPressed: () async {
                          await context.read<EnrollmentCubit>().enroll(course.id);
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Successfully enrolled in course!')),
                            );
                          }
                        },
                        child: const Text('Enroll'),
                      ),
                    ),
                  );
                },
              );
            }
            return const Center(child: Text('No courses available'));
          },
        ),
      ),
    );
  }
}
