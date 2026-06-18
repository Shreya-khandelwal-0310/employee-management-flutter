import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: EmployeeScreen(),
    );
  }
}

class EmployeeScreen extends StatefulWidget {
  const EmployeeScreen({super.key});

  @override
  State<EmployeeScreen> createState() => _EmployeeScreenState();
}

class _EmployeeScreenState extends State<EmployeeScreen> {
  List employees = [];
List filteredEmployees = [];
 bool isLoading = true;
TextEditingController searchController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController departmentController = TextEditingController();
// Replace with your API URL
  String baseUrl = "http://192.168.137.99:5101/api/Employee";

  @override
  void initState() {
    super.initState();
    getEmployees();
  }

  Future<void> getEmployees() async {
  setState(() {
    isLoading = true;
  });

  final response = await http.get(Uri.parse(baseUrl));

  if (response.statusCode == 200) {
    setState(() {
      employees = jsonDecode(response.body);
      filteredEmployees = employees;
      isLoading = false;
    });
  }
}
    void searchEmployee(String query) {
  setState(() {
    filteredEmployees = employees.where((employee) {
      return employee["name"]
          .toString()
          .toLowerCase()
          .contains(query.toLowerCase());
    }).toList();
  });
}
  

  Future<void> addEmployee() async {
    final response = await http.post(
      Uri.parse(baseUrl),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": nameController.text,
        "department": departmentController.text,
      }),
    );

    if (response.statusCode == 200) {
      nameController.clear();
      departmentController.clear();

      getEmployees();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Employee Added")),
      );
    }
  }

  Future<void> deleteEmployee(int id) async {
    final response = await http.delete(
      Uri.parse("$baseUrl/$id"),
    );

    if (response.statusCode == 200) {
      getEmployees();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Employee Deleted")),
      );
    }
  }

  Future<void> updateEmployee(
      int id, String name, String department) async {
    final response = await http.put(
      Uri.parse("$baseUrl/$id"),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode({
        "name": name,
        "department": department,
      }),
    );

    if (response.statusCode == 200) {
      getEmployees();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Employee Updated")),
      );
    }
  }

  void showUpdateDialog(
      int id, String currentName, String currentDepartment) {
    TextEditingController updateNameController =
        TextEditingController(text: currentName);

    TextEditingController updateDepartmentController =
        TextEditingController(text: currentDepartment);

    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Update Employee"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: updateNameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                ),
              ),
              const SizedBox(height: 10),
              TextField(
                controller: updateDepartmentController,
                decoration: const InputDecoration(
                  labelText: "Department",
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text("Cancel"),
            ),
            ElevatedButton(
              onPressed: () async {
                await updateEmployee(
                  id,
                  updateNameController.text,
                  updateDepartmentController.text,
                );

                Navigator.pop(context);
              },
              child: const Text("Update"),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
  centerTitle: true,
  backgroundColor: Colors.indigo,
  title: const Text(
    "Employee Management",
    style: TextStyle(
      color: Colors.white,
      fontWeight: FontWeight.bold,
    ),
  ),
),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: "Employee Name",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: departmentController,
              decoration: const InputDecoration(
                labelText: "Department",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: addEmployee,
              child: const Text("Add Employee"),
            ),
            const SizedBox(height: 20),
            TextField(
  controller: searchController,
  decoration: const InputDecoration(
    labelText: "Search Employee",
    prefixIcon: Icon(Icons.search),
    border: OutlineInputBorder(),
  ),
  onChanged: searchEmployee,
),

const SizedBox(height: 10),
            Expanded(
  child: isLoading
      ? const Center(
          child: CircularProgressIndicator(),
        )
      : ListView.builder(
itemCount: filteredEmployees.length,
                itemBuilder: (context, index) {
                 return Card(
  elevation: 5,
  margin: const EdgeInsets.symmetric(
    vertical: 5,
    horizontal: 2,
  ),
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(12),
  ),
                    child: ListTile(
                      leading: CircleAvatar(
  backgroundColor: Colors.indigo,
  child: Text(
                         filteredEmployees[index]["id"].toString(),
                        ),
                      ),
                      title: Text(
                       filteredEmployees[index]["name"],
                      ),
                      subtitle: Text(
                        filteredEmployees[index]["department"],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(
                              Icons.edit,
                              color: Colors.blue,
                            ),
                            onPressed: () {
                              showUpdateDialog(
                              filteredEmployees[index]["id"],
                               filteredEmployees[index]["name"],
                                filteredEmployees[index]["department"],
                              );
                            },
                          ),
                          IconButton(
                            icon: const Icon(
                              Icons.delete,
                              color: Colors.red,
                            ),
                            onPressed: () {
                              deleteEmployee(
                               filteredEmployees[index]["id"],
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
          ),
          ],
        ),
      ),
    );
  }
}