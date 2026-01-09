import 'package:app/ui/screens/restaurant_comments_form.dart';
import 'package:app/ui/screens/restaurant_comments_view.dart';
import 'package:flutter/material.dart';

import '../../models/restaurant.dart';
import '../theme.dart';

class RestaurantsView extends StatefulWidget {
  final void Function(RestaurantFeedback feedback)? newFeedback;
  const RestaurantsView({super.key, required this.restaurants, this.newFeedback});

  final List<Restaurant> restaurants;
  

  @override
  State<RestaurantsView> createState() => _RestaurantsViewState();
}

class _RestaurantsViewState extends State<RestaurantsView> {
  


  void onTap(Restaurant restaurant)
  {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) =>  RestaurantCommentsView(restaurant: restaurant))
      );
  }

  @override
  Widget build(BuildContext context) {
    //Widget result = const Center(child: Text('Empty data'));
    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.main,
        title: const Text('Miam'),
      ),

      body: Padding(
        padding: EdgeInsets.all(10),
        child: ListView.builder(
          itemCount: widget.restaurants.length,
          itemBuilder: (context, index) => 
          MenuTile(
            restaurant: widget.restaurants[index],
            onTap: () => onTap(widget.restaurants[index]),
          ),
        ),
        ),      // YOUR CODE
    );
  }
}

class MenuTile extends StatelessWidget
{
  const MenuTile({super.key, required this.restaurant, this.onTap});
  final Restaurant restaurant;
  final VoidCallback? onTap;
  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: EdgeInsets.all(10),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: EdgeInsets.all(20),
          color: Colors.blue,
          child: Column(
            //mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(restaurant.name),
              SizedBox(height: 20),
              Row(
                
                children: [
                  Chip(
                    avatar: Icon(Icons.star),
                    backgroundColor: Colors.amber,
                    label: Text('5')
                  ),
                  SizedBox(width: 20),
                  Chip(
                    backgroundColor: restaurant.type.color,
                    label: Text(restaurant.type.name)
                    )
                ],
              )
            ],
          ),
          
        ),
      ),
      );
  }
}
 