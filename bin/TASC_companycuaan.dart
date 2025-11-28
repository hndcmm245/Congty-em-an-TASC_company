import 'dart:io';
import '../lib/employee.dart';

List<Employee> employees = [];

void main() {
  while (true) {
    print(' :)))))) TASC company Cua An ((((((: ');
    print('1. Add new Employee');
    print('2. Get all Employee');
    print('3. Update Employee');
    print('4. Show all Employee');
    print('5. Exit');
    stdout.write('Choose 1-5: ');
    final choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        addNewEmployee();
        break;
      case '2':
        final list = getAllEmployee();
        print('There are ${list.length} employees.');
        break;
      case '3':
        updateEmployee();
        break;
      case '4':
        showAllEmployee();
        break;
      case '5':
        print('Exit program...');
        return;
      default:
        print('Invalid, try again!');
    }
    print('');
  }
}

DateTime? _parseBirthday(String input) {
  final parts = input.split('/');
  if (parts.length != 3) return null;
  final day = int.tryParse(parts[0]);
  final month = int.tryParse(parts[1]);
  final year = int.tryParse(parts[2]);
  if (day == null || month == null || year == null) return null;
  return DateTime(year, month, day);
}

void addNewEmployee() {
  print('Add New Employee');

  stdout.write('Enter ID: ');
  final idInput = stdin.readLineSync();
  final id = int.tryParse(idInput ?? '');
  if (id == null) {
    print('Invalid fomat!');
    return;
  }

  stdout.write('Enter Full Name: ');
  final fullName = stdin.readLineSync() ?? '';

  stdout.write('Enter Birthday (dd/mm/yyyy): ');
  final birthdayInput = stdin.readLineSync() ?? '';
  final birthday = _parseBirthday(birthdayInput);
  if (birthday == null) {
    print('Invalid format!');
    return;
  }

  stdout.write('Enter Address: ');
  final address = stdin.readLineSync() ?? '';

  stdout.write('Enter Phone Number: ');
  final phoneNumber = stdin.readLineSync() ?? '';

  final employee = Employee(
    id: id,
    fullName: fullName,
    birthday: birthday,
    address: address,
    phoneNumber: phoneNumber,
  );

  employees.add(employee);
  print('Employee added successfully!');
}

List<Employee> getAllEmployee() {
  return employees;
}

void updateEmployee() {
  print('Update Employee');

  stdout.write('Enter ID of employee to update: ');
  final idInput = stdin.readLineSync();
  final id = int.tryParse(idInput ?? '');
  if (id == null) {
    print('Invalid ID!');
    return;
  }

  final index = employees.indexWhere((e) => e.id == id);
  if (index == -1) {
    print('Employee not found!');
    return;
  }

  final employee = employees[index];
  print('Current info:');
  print(employee);
  print('Enter new values (leave blank to keep old)');

  stdout.write('New Full Name (${employee.fullName}): ');
  final newName = stdin.readLineSync();
  if (newName != null && newName.isNotEmpty) {
    employee.fullName = newName;
  }

  stdout.write(
      'New Birthday dd/mm/yyyy (${employee.birthday.day}/${employee.birthday.month}/${employee.birthday.year}): ');
  final newBirthdayInput = stdin.readLineSync();
  if (newBirthdayInput != null && newBirthdayInput.isNotEmpty) {
    final newBirthday = _parseBirthday(newBirthdayInput);
    if (newBirthday != null) {
      employee.birthday = newBirthday;
    } else {
      print('Birthday not changed (invalid format).');
    }
  }

  stdout.write('New Address (${employee.address}): ');
  final newAddress = stdin.readLineSync();
  if (newAddress != null && newAddress.isNotEmpty) {
    employee.address = newAddress;
  }

  stdout.write('New Phone Number (${employee.phoneNumber}): ');
  final newPhone = stdin.readLineSync();
  if (newPhone != null && newPhone.isNotEmpty) {
    employee.phoneNumber = newPhone;
  }

  print('Employee has been updated');
}

void showAllEmployee() {
  print('All Employees');

  if (employees.isEmpty) {
    print('No employees found.');
    return;
  }

  for (final e in getAllEmployee()) {
    print(e);
  }
}
