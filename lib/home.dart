import 'package:flutter/material.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  static const List<String> imageList = [
    'https://cdn.ostad.app/course/cover/2025-12-08T14-27-28.969Z-Flutter-Thumbnail.jpg',
    'https://cdn.ostad.app/course/photo/2024-12-23T06-07-44.087Z-Course%20Thumbnail%2016.jpg',
    'https://cdn.ostad.app/course/photo/2025-01-23T12-32-14.452Z-Untitled-1%20(1)%20(1).jpg',
    'https://cdn.ostad.app/course/photo/2025-12-08T14-25-01.527Z-Course-Thumbnail-12.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Assignment 3',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: GridView.builder(
          itemCount: imageList.length,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.60,
          ),
          itemBuilder: (context, index) {
            return courseCard(imageList[index]);
          },
        ),
      ),
    );
  }

  Widget courseCard(String imageUrl) {
    return Card(
      elevation: 6,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Image.network(
              imageUrl,
              height: 120,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),

          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('ব্যাচ ১২', style: TextStyle(fontSize: 11)),
                      Text('৬ সিট বাকি', style: TextStyle(fontSize: 11)),
                      Text('৬ দিন বাকি', style: TextStyle(fontSize: 11)),
                    ],
                  ),

                  const SizedBox(height: 10),

                  const Text(
                    'Full Stack Web Development',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),

                  const Spacer(),
                  SizedBox(
                    width: double.infinity,
                    height: 36,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.deepPurple,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onPressed: () {},
                      child: const Text(
                        'View Details',
                        style: TextStyle(fontSize: 12, color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}