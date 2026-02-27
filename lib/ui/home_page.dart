import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lesson_4_4/api/todo_api.dart';
import 'package:lesson_4_4/bloc/todo_bloc.dart';
import 'package:lesson_4_4/ui/deteil_page.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final TodoBloc _todoBloc = TodoBloc(TodoApi());

  @override
  void initState() {
    super.initState();
    _todoBloc.add(GetAllTodosEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: BlocBuilder<TodoBloc, TodoState>(
          bloc: _todoBloc,
          builder: (context, state) {
            if (state is LoadedAllTodoState) {
              return ListView.builder(
                padding: EdgeInsets.symmetric(horizontal: 20),
                itemCount: state.listTodoModel.todos.length,
                itemBuilder: (context, index) {
                  final todo = state.listTodoModel.todos[index];

                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => DeteilPage(
                            id: todo.id,
                            todo: todo.todo,
                            completed: todo.completed,
                            userId: todo.userId,
                          ),
                        ),
                      );
                    },
                    onLongPress: () {
  _todoBloc.add(UpdateTodoEvent(
    id: todo.id, 
    completed: !todo.completed,
  ));},
                    child: Row(
                      children: [
                        Expanded(child: Text(todo.todo)),
                        Checkbox(value: todo.completed, onChanged: (value) {}),
                      ],
                    ),
                  );
                },
              );
            }
            if (state is ErrorTodoState) {
              return Center(child: Text('ERROR'));
            }

            return Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }

}
