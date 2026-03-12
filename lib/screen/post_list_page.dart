import 'package:flutter/material.dart';
import '../models/post_model.dart';
import 'login_page.dart';
import 'detail_post_page.dart';

enum VoteState { none, upvoted, downvoted }

class PostListPage extends StatefulWidget {
  final String username;
  const PostListPage({super.key, required this.username});

  @override
  State<PostListPage> createState() => _PostListPageState();
}

class _PostListPageState extends State<PostListPage> {
  // 2. Create a list to track the vote state for each post
  List<VoteState> userVotes = [];

  @override
  void initState() {
    super.initState();
    // Initialize all posts to have no votes from the user at first
    userVotes = List.generate(dummyPosts.length, (index) => VoteState.none);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFCF8FF),
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 88, 84, 86),
        foregroundColor: Colors.white,
        title: const Text("Post List"),
        actions: [
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 20.0),
            child: Text(
              "Halo, ${widget.username}!",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              itemCount: dummyPosts.length,
              itemBuilder: (context, index) {
                final post = dummyPosts[index];
                // Get the current user's vote state for this specific post
                final currentVoteState = userVotes[index];

                return Card(
                  elevation: 0,
                  margin: const EdgeInsets.only(bottom: 16.0),
                  shape: RoundedRectangleBorder(
                    side: const BorderSide(color: Colors.grey, width: 1),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          post.username,
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 13,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Container(
                          width: double.infinity,
                          height: 180,
                          decoration: BoxDecoration(
                            color: Colors.grey[400],
                            image: DecorationImage(
                              image: NetworkImage(post.imageUrl),
                              fit: BoxFit.cover,
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          post.title,
                          style: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          post.content,
                          style: TextStyle(
                            color: Colors.grey[700],
                            fontSize: 14,
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Action Buttons Row
                        Row(
                          children: [
                            // --- UPVOTE BUTTON ---
                            _buildPillButton(
                              icon: Icons.arrow_upward,
                              label: post.upvotes.toString(),
                              bgColor: currentVoteState == VoteState.upvoted
                                  ? Colors.blue
                                  : Colors.grey[400],
                              onTap: () {
                                setState(() {
                                  if (currentVoteState == VoteState.upvoted) {
                                    post.upvotes--;
                                    userVotes[index] = VoteState.none;
                                  } else {
                                    post.upvotes++;
                                    if (currentVoteState ==
                                        VoteState.downvoted) {
                                      post.downvotes--;
                                    }
                                    userVotes[index] = VoteState.upvoted;
                                  }
                                });
                              },
                            ),
                            const SizedBox(width: 8),

                            // --- DOWNVOTE BUTTON ---
                            _buildPillButton(
                              icon: Icons.arrow_downward,
                              label: post.downvotes.toString(),
                              bgColor: currentVoteState == VoteState.downvoted
                                  ? Colors.redAccent
                                  : Colors.grey[400],
                              onTap: () {
                                setState(() {
                                  if (currentVoteState == VoteState.downvoted) {
                                    post.downvotes--;
                                    userVotes[index] = VoteState.none;
                                  } else {
                                    post.downvotes++;
                                    if (currentVoteState == VoteState.upvoted) {
                                      post.upvotes--;
                                    }
                                    userVotes[index] = VoteState.downvoted;
                                  }
                                });
                              },
                            ),
                            const Spacer(),

                            // --- COMMENT BUTTON ---
                            _buildPillButton(
                              icon: Icons.comment,
                              label: null,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        DetailPostPage(post: post),
                                  ),
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // Updated helper widget using Material and InkWell for hover/ripple effects
  Widget _buildPillButton({
    required IconData icon,
    required String? label,
    Color? bgColor,
    required VoidCallback onTap,
  }) {
    return Material(
      color: bgColor ?? Colors.grey[400],
      borderRadius: BorderRadius.circular(20), // Pill shape
      // Clip the InkWell so the hover effect doesn't bleed outside the rounded corners
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        hoverColor: Colors.black.withOpacity(0.1), // Darkens slightly on hover
        splashColor: Colors.black.withOpacity(0.2), // Darkens more on tap
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 16, color: Colors.white),
              if (label != null) ...[
                const SizedBox(width: 4),
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
