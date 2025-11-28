

class Employee {
  int id;
  String fullName;
  DateTime birthday;
  String address;
  String phoneNumber;

  Employee({
    required this.id,
    required this.fullName,
    required this.birthday,
    required this.address,
    required this.phoneNumber,
  });

 
  @override
  String toString() {
    return 'ID: $id | Name: $fullName | '
        'Birthday: ${birthday.day}/${birthday.month}/${birthday.year} | '
        'Address: $address | Phone: $phoneNumber';
  }
}
