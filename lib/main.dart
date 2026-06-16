import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class Student {
  final String name;
  final String email;
  final String semester;
  final String contact;
  final String university;
  final String course;
  final String skill;

  Student({
    required this.name,
    required this.email,
    required this.semester,
    required this.contact,
    required this.university,
    required this.course,
    required this.skill,
  });
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Semester Project',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Semester Project"), centerTitle: true),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.school, size: 100, color: Colors.blue),
              const SizedBox(height: 20),
              const Text(
                "Mobile Application Development Project",
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 10),
              const Text("Total Students: 3", style: TextStyle(fontSize: 18)),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => StudentListScreen(),
                    ),
                  );
                },
                child: const Text("View Students"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class StudentListScreen extends StatelessWidget {
  StudentListScreen({super.key});

  final List<Student> students = [
    Student(
      name: "M Zaheer Khan",
      email: "zaheeraf965@gmail.com",
      semester: "4th",
      contact: "03334548653",
      university: "Fata University",
      course: "Mobile Application",
      skill: "Diploma in Information Technology",
    ),
    Student(
      name: "Zahoor Ahmad",
      email: "zahoorafridi6458580@gmail.com",
      semester: "4th",
      contact: "03366458580",
      university: "Fata University",
      course: "Mobile Application",
      skill: "Diploma in Information Technology",
    ),
    Student(
      name: "Zulqarnin",
      email: "tizbe00000@gmail.com",
      semester: "4th",
      contact: "+92 325 9087321",
      university: "Fata University",
      course: "Mobile Application",
      skill: "Not Provided",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Students List")),
      body: ListView.builder(
        itemCount: students.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            elevation: 5,
            child: ListTile(
              leading: const CircleAvatar(child: Icon(Icons.person)),
              title: Text(students[index].name),
              subtitle: Text(students[index].semester),
              trailing: const Icon(Icons.arrow_forward_ios),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        StudentDetailScreen(student: students[index]),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

class StudentDetailScreen extends StatelessWidget {
  final Student student;

  const StudentDetailScreen({super.key, required this.student});

  Widget detailTile(String title, String value) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(student.name)),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            const CircleAvatar(radius: 50, child: Icon(Icons.person, size: 60)),
            const SizedBox(height: 20),
            detailTile("Name", student.name),
            detailTile("Email", student.email),
            detailTile("Semester", student.semester),
            detailTile("Contact Number", student.contact),
            detailTile("University", student.university),
            detailTile("Course", student.course),
            detailTile("Skill", student.skill),
          ],
        ),
      ),
    );
  }
}
