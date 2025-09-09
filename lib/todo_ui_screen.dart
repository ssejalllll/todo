import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'todo_model.dart';   

class TodoAppUI extends StatefulWidget {
  const TodoAppUI({super.key});

  @override
  State<TodoAppUI> createState() => _TodoAppUIState();
}

class _TodoAppUIState extends State<TodoAppUI> {
  TextEditingController titleController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController dateController = TextEditingController();

  List<ToDoModel> todoCards = [];

  void clearController() {
    titleController.clear();
    descriptionController.clear();
    dateController.clear();
  }

  void submit(bool doEdit, [ToDoModel? obj]) {
    if (doEdit) {
      obj!.title = titleController.text;
      obj.description = descriptionController.text;
      obj.date = dateController.text;
    } else {
      todoCards.add(
        ToDoModel(
          title: titleController.text,
          description: descriptionController.text,
          date: dateController.text,
        ),
      );
    }
    clearController();
    setState(() {});
    Navigator.of(context).pop();
  }

  void showBottomSheet(bool doEdit, [ToDoModel? obj]) {
    showModalBottomSheet(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      backgroundColor: Colors.white,
      context: context,
      builder: (context) {
        return Padding(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  doEdit ? "Edit Task" : "Create To-Do Task",
                  style: GoogleFonts.poppins(
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF02A7B1),
                  ),
                ),
              ),
              SizedBox(height: 20),

              // Title
              Text("Title",
                  style: GoogleFonts.poppins(
                      fontSize: 16, color: Color(0xFF02A7B1))),
              SizedBox(height: 5),
              TextField(
                controller: titleController,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              SizedBox(height: 15),

              // Description
              Text("Description",
                  style: GoogleFonts.poppins(
                      fontSize: 16, color: Color(0xFF02A7B1))),
              SizedBox(height: 5),
              TextField(
                controller: descriptionController,
                maxLines: 2,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),
              SizedBox(height: 15),

              // Date
              Text("Date",
                  style: GoogleFonts.poppins(
                      fontSize: 16, color: Color(0xFF02A7B1))),
              SizedBox(height: 5),
              TextField(
                controller: dateController,
                readOnly: true,
                decoration: InputDecoration(
                  filled: true,
                  fillColor: Colors.grey[100],
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  suffixIcon: Icon(Icons.calendar_month_outlined,
                      color: Color(0xFF02A7B1)),
                ),
                onTap: () async {
                  DateTime? pickedDate = await showDatePicker(
                    context: context,
                    initialDate: DateTime.now(),
                    firstDate: DateTime(2025),
                    lastDate: DateTime(2026),
                    builder: (context, child) {
                      return Theme(
                        data: Theme.of(context).copyWith(
                          colorScheme: ColorScheme.light(
                            primary: Color(0xFF02A7B1),
                            onPrimary: Colors.white,
                            onSurface: Colors.black,
                          ),
                        ),
                        child: child!,
                      );
                    },
                  );
                  if (pickedDate != null) {
                    dateController.text =
                        DateFormat.yMMMd().format(pickedDate);
                  }
                },
              ),
              SizedBox(height: 20),

              // Submit Button
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (doEdit) {
                      submit(doEdit, obj);
                    } else {
                      submit(doEdit);
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF02A7B1),
                    padding:
                        EdgeInsets.symmetric(horizontal: 40, vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Text("Submit",
                      style: GoogleFonts.poppins(
                          fontSize: 16, color: Colors.white)),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 8,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF02A7B1), Color(0xFF74EBD5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
        ),
        title: Text(
          "✨ Fancy To-Do",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w700,
            fontSize: 26,
            color: Colors.white,
          ),
        ),
        centerTitle: true,
      ),
      body: todoCards.isEmpty
          ? Center(
              child: Text(
                "No tasks yet 📝",
                style: GoogleFonts.poppins(
                  fontSize: 18,
                  color: Colors.grey,
                ),
              ),
            )
          : ListView.builder(
              itemCount: todoCards.length,
              itemBuilder: (context, index) {
                return Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: [
                          Color(0xFF74EBD5),
                          Color(0xFF9FACE6)
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black26,
                          blurRadius: 8,
                          offset: Offset(2, 5),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: EdgeInsets.all(20),
                      leading: CircleAvatar(
                        radius: 30,
                        backgroundColor: Colors.white,
                        child: Icon(Icons.checklist,
                            size: 30, color: Color(0xFF02A7B1)),
                      ),
                      title: Text(
                        todoCards[index].title,
                        style: GoogleFonts.poppins(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      subtitle: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 5),
                          Text(
                            todoCards[index].description,
                            style: GoogleFonts.poppins(fontSize: 16),
                          ),
                          SizedBox(height: 8),
                          Text(
                            "📅 ${todoCards[index].date}",
                            style: GoogleFonts.poppins(
                                fontSize: 14, color: Colors.black54),
                          ),
                        ],
                      ),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () {
                              titleController.text =
                                  todoCards[index].title;
                              descriptionController.text =
                                  todoCards[index].description;
                              dateController.text =
                                  todoCards[index].date;
                              showBottomSheet(true, todoCards[index]);
                            },
                            child: Icon(Icons.edit_outlined,
                                color: Colors.white),
                          ),
                          SizedBox(width: 12),
                          GestureDetector(
                            onTap: () {
                              todoCards.remove(todoCards[index]);
                              setState(() {});
                            },
                            child: Icon(Icons.delete_outline_rounded,
                                color: Colors.white),
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          clearController();
          showBottomSheet(false);
        },
        backgroundColor: Color(0xFF02A7B1),
        child: Icon(Icons.add, size: 28, color: Colors.white),
      ),
    );
  }
}
