import 'package:flutter/material.dart';
import '../widgets/newsfeed_card.dart';

// The newsfeed: a list of 10 posts.
// Post 1 is YOUR post, post 2 is your classmate's, and 8 more were added.

class Post {
  Post({
    required this.authorName,
    required this.date,
    required this.text,
    required this.likes,
    // ENHANCEMENT 1: "number of values" are now set per post.
    this.comments = 0,
    this.shares = 0,
    this.imageAsset,
    // ENHANCEMENT 1: show a grey placeholder box when there is no image?
    this.showPlaceholder = false,
  });

  final String authorName;
  final String date; // ENHANCEMENT 1: every post has its own date.
  final String text;
  int likes;
  final int comments;
  final int shares;
  final String? imageAsset;
  final bool showPlaceholder;
}

class NewsFeedScreen extends StatefulWidget {
  const NewsFeedScreen({super.key});

  @override
  State<NewsFeedScreen> createState() => _NewsFeedScreenState();
}

class _NewsFeedScreenState extends State<NewsFeedScreen> {
  // GENERAL ENHANCEMENT: 10 posts.
  final List<Post> _posts = [
    // 1: your Lab 1A post (no image, no placeholder).
    Post(
      authorName: 'James Manuel',
      date: 'August 10, 1999',
      text: 'Top 1 yearner student :))',
      likes: 6767,
      comments: 120,
      shares: 15,
    ),
    // 2: your classmate's Lab 1A post. Now uses meme3.jpg.
    Post(
      authorName: 'Daniel Estabillo',
      date: 'January 99, 1834',
      text: 'argh! uhm! ako lang ba yung poging kulot na nakahiga.',
      likes: 13,
      comments: 4,
      shares: 1,
      imageAsset: 'assets/images/meme3.jpg',
    ),
    // 3: image post (meme.jpg).
    Post(
      authorName: 'Dave Contado',
      date: 'December 1, 2026',
      text: 'Explaining my feelings to my friends be like...',
      likes: 482,
      comments: 37,
      shares: 12,
      imageAsset: 'assets/images/meme.jpg',
    ),
    // 4: image post (meme2.jpg).
    Post(
      authorName: 'Jacho Aberin',
      date: 'November 30, 2026',
      text: 'Me after every group chat reply.',
      likes: 733,
      comments: 2,
      shares: 90,
      imageAsset: 'assets/images/meme2.jpg',
    ),
    // 5-10: text only. Post 7 shows the grey placeholder (no image yet).
    Post(
      authorName: 'Si Charley Lang',
      date: 'November 29, 2026',
      text: 'Finals week survival kit: coffee, playlist, and prayers.',
      likes: 210,
      comments: 18,
      shares: 3,
    ),
    Post(
      authorName: 'Daniel Dump',
      date: 'November 28, 2026',
      text: 'Photo dump coming soon. Stay tuned!',
      likes: 95,
      comments: 9,
      shares: 0,
      showPlaceholder: true, // placeholder box, but no real image.
    ),
    Post(
      authorName: 'Daniel Kulot Lang',
      date: 'November 27, 2026',
      text: 'Finally got my Flutter app to run without red screens.',
      likes: 305,
      comments: 41,
      shares: 6,
    ),
    Post(
      authorName: 'Daniel Trippings Lang',
      date: 'November 25, 2026',
      text: 'Who else is still awake at 3 AM debugging?',
      likes: 158,
      comments: 22,
      shares: 2,
    ),
    Post(
      authorName: 'Ex Ko',
      date: 'November 22, 2026',
      text: 'Reminder to drink water and touch grass.',
      likes: 421,
      comments: 15,
      shares: 28,
    ),
    Post(
      authorName: 'brrtbrrt patapim',
      date: 'November 20, 2026',
      text: 'Lab 2A done. Time to sleep for a week.',
      likes: 77,
      comments: 5,
      shares: 1,
    ),
  ];

  void _likePost(int index) {
    setState(() {
      _posts[index].likes += 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: _posts.length,
      itemBuilder: (context, index) {
        final post = _posts[index];
        return NewsFeedCard(
          authorName: post.authorName,
          date: post.date,
          text: post.text,
          likes: post.likes,
          comments: post.comments, // ENHANCEMENT 1
          shares: post.shares, // ENHANCEMENT 1
          imageAsset: post.imageAsset,
          showPlaceholder: post.showPlaceholder, // ENHANCEMENT 1
          onLike: () => _likePost(index),
        );
      },
    );
  }
}
