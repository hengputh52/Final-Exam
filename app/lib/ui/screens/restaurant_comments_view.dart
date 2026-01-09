import 'package:app/models/restaurant.dart';
import 'package:app/ui/screens/restaurant_comments_form.dart';
import 'package:flutter/material.dart';

class RestaurantCommentsView extends StatefulWidget{
  const RestaurantCommentsView({super.key, required this.restaurant, this.feedback});
  final Restaurant restaurant;
  final RestaurantFeedback? feedback;

  @override
  State<RestaurantCommentsView> createState() => _RestaurantCommentsViewState();
}

class _RestaurantCommentsViewState extends State<RestaurantCommentsView> {
  void createNewFeedback(RestaurantFeedback feedback)
  {
    setState(() {
      
    });
  }

  void onAdd(BuildContext context)
  {
    
    showModalBottomSheet(
      context: context,
      builder: (c) => Center(child: RestaurantCommentsForm(callback: createNewFeedback))
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Restaurant Feedback')
      ),
      body: Padding(padding: EdgeInsets.all(20),
      child:  Column(
        children: [
          RestaurantHeader(restaurant: widget.restaurant),
          Expanded(child: 
          RestaurantFeedback(restaurant: widget.restaurant)
          ),
          ElevatedButton(
            onPressed: () => onAdd(context),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.blue
            ),
            child: SizedBox(
              
              height: 50,
              width: 50,
              child: Icon(Icons.add),
            )
            )
        ],

      ),
      )
      
    );
  }
}

class RestaurantHeader extends StatelessWidget
{
  const RestaurantHeader({super.key, required, required this.restaurant });
  final Restaurant restaurant;

  @override
  Widget build(BuildContext context) {
 
    return SizedBox(
     
      child: Column(
        children: [
          Text(restaurant.name),
          Text(restaurant.address),
          Row(
            children: [
              Chip(
                backgroundColor: restaurant.type.color,
                label: Text(restaurant.type.name)
                ),
              Chip(
                label:Text('5')
                )
            ],
          )
        ],
      ),
    );
  }
}

class RestaurantFeedback extends StatelessWidget
{
  const RestaurantFeedback({super.key, required this.restaurant});
  final Restaurant restaurant;

  @override
  Widget build(BuildContext context) {

    return Center(
      child: 
    ListView.builder(
      itemCount: restaurant.comments.length,
      itemBuilder: (context, index) 
      {
        final comment = restaurant.comments[index];
        return ListTile(
          leading: Text(comment.stars.toString()),
          title: Text(comment.feedback),
        );
      }
    )
    );
  }
  
}