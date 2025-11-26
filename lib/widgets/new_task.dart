import 'package:flutter/material.dart';

class NewTask extends StatefulWidget{
  const NewTask({super.key});
  @override
  State<NewTask> createState() {
    return _NewTaskState();
  }
}
class _NewTaskState extends State<NewTask>{
  final _titleController = TextEditingController();

  @override
  void dispose() {
    _titleController.dispose();
    super.dispose();
  }
  var _enteredTitle = '';
  void _saveTitleInput(String inputValue) {
    _enteredTitle = inputValue;
  }


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          // The text field you added before
          TextField(
            controller: _titleController,
            maxLength: 50,
            decoration: InputDecoration(
              label: Text('Title'),
            ),
          ),
          // vvv ADD THIS NEW PART vvv
          Row(
            children: [
              ElevatedButton(
                onPressed: () {
                  print(_titleController.text); // [cite: 304]
                },
                child: const Text('Save Task'), // [cite: 306]
              ),
            ],
          ),
        ],
      ),
    );
  }

}
