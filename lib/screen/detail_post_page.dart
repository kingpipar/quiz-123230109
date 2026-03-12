import 'package:flutter/material.dart';
import 'package:quiz_123230109/models/post_model.dart';

class DetailPostPage extends StatelessWidget {
  final Post post;
  // final List<Post> comments;

  const DetailPostPage({super.key, required this.post});

@override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 88, 84, 86)
        ,foregroundColor: Colors.white,
        title: Text(post.title)),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Poster
            Stack(
              alignment: Alignment.bottomLeft,
              children: [
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 400),
                  child: Image.network(
                    post.imageUrl,
                    width: double.infinity,
                    fit: BoxFit.contain,
                  ),
                ),
                // Container(
                //   width: double.infinity,
                //   padding: const EdgeInsets.all(16),
                //   decoration: BoxDecoration(
                //     gradient: LinearGradient(
                //       begin: Alignment.bottomCenter,
                //       end: Alignment.topCenter,
                //       colors: [
                //         Colors.black.withOpacity(0.8),
                //         Colors.transparent,
                //       ],
                //     ),
                //   ),
                //   child: Column(
                //     crossAxisAlignment: CrossAxisAlignment.start,
                //     mainAxisSize: MainAxisSize.min,
                //     children: [
                //       Text(
                //         post.title,
                //         style: const TextStyle(
                //           fontSize: 24,
                //           fontWeight: FontWeight.bold,
                //           color: Colors.white,
                //         ),
                //       ),
                //       const SizedBox(height: 4),
                //       Row(
                //         children: [
                //           const Icon(Icons.person),
                //           const SizedBox(width: 4),
                //           Text(
                //             post.username,
                //             style: const TextStyle(color: Colors.white, fontSize: 14),
                //           ),
                //           const SizedBox(width: 16),
                //           // Text(
                //           //   "${post.year}",
                //           //   style: const TextStyle(color: Colors.white70, fontSize: 14),
                //           // ),
                //           const SizedBox(width: 16),
                //           Container(
                //             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                //             decoration: BoxDecoration(
                //               color: Colors.white24,
                //               borderRadius: BorderRadius.circular(4),
                //             ),
                //             // child: Text(
                //             //   post.genre,
                //             //   style: const TextStyle(color: Colors.white, fontSize: 12),
                //             // ),
                //           ),
                //         ],
                //       ),
                //     ],
                //   ),
                // ),
              ],
            ),

            // Info Section
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.person, size: 18, color: Colors.grey),
                      const SizedBox(width: 8),
                      Text(
                        "Written by: ${post.username}",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    post.title,
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    post.content,
                    style: const TextStyle(fontSize: 14, height: 1.5),
                  ),

                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 8),
                  // Comments
                  Row(
                    children: [
                      const Icon(Icons.comment, size: 18, color: Colors.grey),
                      const SizedBox(width: 8),
                      const Text(
                        "Comments",
                        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  Padding(
                    padding: const EdgeInsets.only(left: 26),
                    child: Text(
                      post.comments.join(", "),
                      style: const TextStyle(fontSize: 14),
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      )
    );
  }
}