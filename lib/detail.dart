import 'package:flutter/material.dart';
import 'package:kuis_123230159_d/models/menu_model.dart';

class DetailPage extends StatefulWidget {
  final MenuModel menu;

  const DetailPage({super.key, required this.menu});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  final _reviewBaruController = TextEditingController();

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.menu.name),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(
              widget.menu.image,
              width: double.infinity,
              height: 250,
              fit: BoxFit.cover,
            ),

            Padding(
              padding: const EdgeInsets.all(15),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Card(
                    child: Column(
                      children: [
                        Padding(
                          padding: const EdgeInsets.all(10),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(
                                widget.menu.name,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),

                              SizedBox(height: 5),

                              Text("Disukai : "),
                              Text(
                                widget.menu.totalLike,
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.blueGrey),
                              ),

                              Divider(
                                color: Colors.grey,
                                thickness: 1,
                                height: 25,
                              ),

                              Text(
                                widget.menu.desc,
                                textAlign: TextAlign.justify,
                              ),

                              Divider(
                                color: Colors.grey,
                                thickness: 1,
                                height: 25,
                              ),

                              Text("Review Terakhir: ", style: TextStyle(fontWeight: FontWeight.bold),),

                              Text ( 
                                widget.menu.lastReview, 
                                textAlign: TextAlign.justify,
                              ),  

                              SizedBox(height: 15),

                              TextField(
                                controller: _reviewBaruController,
                                decoration: InputDecoration(
                                  label: Text("Riview Baru"),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(15),
                                  ),
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 15,
                                    vertical: 10,
                                  ),
                                ),
                              ),

                              SizedBox(height: 15),

                              ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.green,
                                  foregroundColor: Colors.white,
                                  minimumSize: Size(double.infinity, 45),
                                ),
                                child: Text("Upload Review"),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
