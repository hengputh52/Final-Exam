import 'package:app/models/restaurant_comment.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsForm extends StatefulWidget{
  final void Function(RestaurantComment feedback) callback;
  const RestaurantCommentsForm({super.key, required this.callback});



  @override
  State<RestaurantCommentsForm> createState() => _RestaurantCommentsFormState();
}

class _RestaurantCommentsFormState extends State<RestaurantCommentsForm> {

  final _starController = TextEditingController();
  final _feedbackController = TextEditingController();
  List<int> rating = [0,1,2,3,4,5,6];

  @override
  void initState()
  {
    super.initState();
  }

  @override
  void dispose()
  {
    super.dispose();
  }

  void onCreate()
  {
    final rating = int.parse(_starController.text);
    widget.callback(
      RestaurantComment(stars: rating, feedback: _feedbackController.text)
    );
    Navigator.pop(context);
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.all(10),
      child: Column(
        children: [
          DropdownButtonFormField(
            items: rating.map((e) => 
            DropdownMenuItem(
              value: e,
              child: Row(
                children: [
                  SizedBox(
                    height: 30,
                    width: 30,
                  ),
                  Text(e.toString())

                ],
              )
              )
              ).toList(), 
            onChanged: (value) {
              if(value != null)
              {
                setState(() {
                  _starController.text = value.toString();
                });
              }
            },
          ),
                
          
          const SizedBox(height: 20),
          TextField(
            controller: _feedbackController,
            maxLength: 50,
            decoration: const InputDecoration(label: Text('Name')),
          ),

          TextButton(
            onPressed: () => {},
            child: Text('Create')
            )
        ],
      ),
    );
  }
}