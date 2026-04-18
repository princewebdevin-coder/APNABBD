import 'package:flutter/material.dart';

import '../models/course_model.dart';
import '../models/note_model.dart';
import '../models/subject_model.dart';

class AppConstants {
  static const String appName = 'ApnaBBD';
  static const String defaultSemester = 'Semester 4';
}

class AppColors {
  static const Color primary = Color(0xFF1F4AA8);
  static const Color secondary = Color(0xFF0D9276);
  static const Color accent = Color(0xFFFFC857);
  static const Color surface = Color(0xFFF6F8FC);
  static const Color textPrimary = Color(0xFF1A2233);
}

class AppMockData {
  static const List<CourseModel> courses = [
    CourseModel(id: 'btech', name: 'B.Tech'),
  ];

  static const List<String> semesters = [
    'Semester 1',
    'Semester 2',
    'Semester 3',
    'Semester 4',
    'Semester 5',
    'Semester 6',
    'Semester 7',
    'Semester 8',
  ];

  static const List<SubjectModel> subjects = [
    SubjectModel(name: 'Organizational Behavior', code: 'OB401'),
    SubjectModel(name: 'Statistical & Numerical Techniques', code: 'SNT402'),
    SubjectModel(name: 'Database Management Systems', code: 'DBMS403'),
    SubjectModel(name: 'Data Structure Using C', code: 'DSC404'),
    SubjectModel(name: 'Big Data Analytics & Architecture', code: 'BDA405'),
    SubjectModel(name: 'DevOps', code: 'DEV406'),
    SubjectModel(name: 'Indian Constitution', code: 'IC407'),
  ];

  static const List<NoteModel> notes = [
    NoteModel(
      title: 'DBMS Unit 1 Notes',
      subject: 'Database Management Systems',
      description: 'Relational model, ER diagrams, and normalization basics.',
    ),
    NoteModel(
      title: 'DevOps Quick Revision',
      subject: 'DevOps',
      description: 'CI/CD, containers, automation, and deployment essentials.',
    ),
    NoteModel(
      title: 'Big Data Architecture Overview',
      subject: 'Big Data Analytics & Architecture',
      description: 'Hadoop ecosystem and distributed processing concepts.',
    ),
  ];

  static const List<String> notices = [
    'Mid-semester exams begin next Monday.',
    'Assignment submission portal closes on Friday at 5 PM.',
    'Department seminar on cloud deployment this weekend.',
  ];
}
