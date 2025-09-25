import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(title: const Text('Lab 5 Homework')),
        body: const SingleChildScrollView(
          padding: EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('1. Container Tasks', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              TaskContainer1(),
              SizedBox(height: 10),
              TaskContainer2(),
              SizedBox(height: 10),
              TaskContainer3(),
              SizedBox(height: 10),
              TaskContainer4(),
              Divider(),

              Text('2. Column & Row', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              TaskColumn1(),
              SizedBox(height: 10),
              TaskRow1(),
              SizedBox(height: 10),
              TaskRowEvenly(),
              SizedBox(height: 10),
              TaskColumnStart(),
              Divider(),

              Text('3. TextField Tasks', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              TaskTextField1(),
              SizedBox(height: 10),
              TaskTextField2(),
              SizedBox(height: 10),
              TaskTextField3(),
              SizedBox(height: 10),
              TaskTextField4(),
              Divider(),

              Text('4. Advanced Layout', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              TaskExpanded1(),
              SizedBox(height: 10),
              TaskExpandedFlex(),
              SizedBox(height: 150, child: TaskExpandedColumn()),
              SizedBox(height: 10),
              TaskSpacer(),
              Divider(),

              Text('5. Widget Tree Challenges', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              SizedBox(height: 10),
              UserProfileCard(),
              SizedBox(height: 20),
              ProductListItem(),
            ],
          ),
        ),
      ),
    );
  }
}

//
// 1. Container Tasks
//
class TaskContainer1 extends StatelessWidget {
  const TaskContainer1({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      color: Colors.redAccent,
      height: 150,
      width: 100,
      child: const Text('Hello!'),
    );
  }
}

class TaskContainer2 extends StatelessWidget {
  const TaskContainer2({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      color: Colors.blue,
      height: 100,
      width: 100,
      child: const Icon(Icons.home, size: 40),
    );
  }
}

class TaskContainer3 extends StatelessWidget {
  const TaskContainer3({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      height: 100,
      width: 100,
      decoration: BoxDecoration(
        color: Colors.blue,
        borderRadius: BorderRadius.circular(16.0),
      ),
      child: const Icon(Icons.star),
    );
  }
}

class TaskContainer4 extends StatelessWidget {
  const TaskContainer4({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(20.0),
      padding: const EdgeInsets.all(16.0),
      color: Colors.green,
      height: 100,
      width: 100,
      child: const Text('With margin'),
    );
  }
}

//
// 2. Column & Row
//
class TaskColumn1 extends StatelessWidget {
  const TaskColumn1({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: const [
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
      ],
    );
  }
}

class TaskRow1 extends StatelessWidget {
  const TaskRow1({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
      ],
    );
  }
}

class TaskRowEvenly extends StatelessWidget {
  const TaskRowEvenly({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: const [
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
      ],
    );
  }
}

class TaskColumnStart extends StatelessWidget {
  const TaskColumnStart({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
        Icon(Icons.star, size: 50),
      ],
    );
  }
}

//
// 3. TextField Tasks
//
class TaskTextField1 extends StatelessWidget {
  const TaskTextField1({super.key});
  @override
  Widget build(BuildContext context) {
    return const TextField(
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter your password',
      ),
    );
  }
}

class TaskTextField2 extends StatelessWidget {
  const TaskTextField2({super.key});
  @override
  Widget build(BuildContext context) {
    return const TextField(
      obscureText: true,
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter your password',
      ),
    );
  }
}

class TaskTextField3 extends StatelessWidget {
  const TaskTextField3({super.key});
  @override
  Widget build(BuildContext context) {
    return const TextField(
      decoration: InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter your name',
        icon: Icon(Icons.person),
      ),
    );
  }
}

class TaskTextField4 extends StatefulWidget {
  const TaskTextField4({super.key});
  @override
  State<TaskTextField4> createState() => _TaskTextField4State();
}

class _TaskTextField4State extends State<TaskTextField4> {
  final TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return TextField(
      controller: controller,
      decoration: const InputDecoration(
        border: OutlineInputBorder(),
        labelText: 'Enter your name',
      ),
    );
  }
}

//
// 4. Advanced Layout
//
class TaskExpanded1 extends StatelessWidget {
  const TaskExpanded1({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(height: 100, color: Colors.red)),
        Expanded(child: Container(height: 100, color: Colors.green)),
      ],
    );
  }
}

class TaskExpandedFlex extends StatelessWidget {
  const TaskExpandedFlex({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(flex: 1, child: Container(height: 100, color: Colors.red)),
        Expanded(flex: 2, child: Container(height: 100, color: Colors.green)),
      ],
    );
  }
}

class TaskExpandedColumn extends StatelessWidget {
  const TaskExpandedColumn({super.key});
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(flex: 1, child: Container(color: Colors.red)),
        Expanded(flex: 2, child: Container(color: Colors.green)),
      ],
    );
  }
}

class TaskSpacer extends StatelessWidget {
  const TaskSpacer({super.key});
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(width: 100, height: 100, color: Colors.red),
        const Spacer(),
        Container(width: 100, height: 100, color: Colors.green),
      ],
    );
  }
}

//
// 5. Widget Tree Challenges
//
class UserProfileCard extends StatelessWidget {
  const UserProfileCard({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(12.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const CircleAvatar(child: Text('A')),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text('User Name', style: TextStyle(fontWeight: FontWeight.bold)),
                    Text('@username', style: TextStyle(color: Colors.grey)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          const Text('A short bio about the user goes here...'),
          const SizedBox(height: 10),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ElevatedButton(onPressed: null, child: Text('Follow')),
              ElevatedButton(onPressed: null, child: Text('Message')),
            ],
          ),
        ],
      ),
    );
  }
}

class ProductListItem extends StatelessWidget {
  const ProductListItem({super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16.0),
      child: Row(
        children: [
          SizedBox(
            width: 100,
            height: 100,
            child: Image.network('https://via.placeholder.com/100'),
          ),
          const SizedBox(width: 10),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Product Title',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                Text('A brief description of the item...'),
                Text('\$99.99',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
