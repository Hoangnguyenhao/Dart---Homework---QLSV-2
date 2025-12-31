import 'dart:io';

class Student {
  String id;
  String name;
  int age;

  Student(this.id, this.name, this.age);
}

void main() {
  List<Student> students = [];
  int choice = -1;

  while (choice != 0) {
    print('===== STUDENT MANAGEMENT MENU =====');
    print('1. Add student');
    print('2. Show student list');
    print('3. Find student by ID');
    print('0. Exit');
    stdout.write('Choose an option: ');

    choice = int.parse(stdin.readLineSync()!);

    if (choice == 1) {
      stdout.write('Enter student ID: ');
      String id = stdin.readLineSync()!;

      stdout.write('Enter student name: ');
      String name = stdin.readLineSync()!;

      stdout.write('Enter student age: ');
      int age = int.parse(stdin.readLineSync()!);

      students.add(Student(id, name, age));
      print('Student added successfully.');
    } 
    else if (choice == 2) {
      if (students.isEmpty) {
        print('Student list is empty.');
      } else {
        for (var s in students) {
          print('ID: ${s.id}, Name: ${s.name}, Age: ${s.age}');
        }
      }
    } 
    else if (choice == 3) {
      stdout.write('Enter student ID to find: ');
      String searchId = stdin.readLineSync()!;
      bool found = false;

      for (var s in students) {
        if (s.id == searchId) {
          print('ID: ${s.id}, Name: ${s.name}, Age: ${s.age}');
          found = true;
          break;
        }
      }

      if (!found) {
        print('Student not found.');
      }
    } 
    else if (choice == 0) {
      print('Program exited.');
    } 
    else {
      print('Invalid option.');
    }

    print('');
  }
}
