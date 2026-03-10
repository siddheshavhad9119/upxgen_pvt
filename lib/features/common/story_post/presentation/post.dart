import 'package:flutter/material.dart';

class PostScreen extends StatelessWidget {
  const PostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Post"),
        backgroundColor: Colors.blue,
        leading: const Icon(Icons.menu),
        actions: const [
          Padding(padding: EdgeInsets.all(10), child: Icon(Icons.edit)),
        ],
      ),
      body: ListView(children: const [PostCard()]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 1,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.work), label: ""),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
        ],
      ),
    );
  }
}

class PostCard extends StatelessWidget {
  const PostCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.all(10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          /// Profile Section
          ListTile(
            leading: const CircleAvatar(
              backgroundImage: NetworkImage(
                "https://randomuser.me/api/portraits/men/1.jpg",
              ),
            ),
            title: const Text(
              "Siddhesh Avhad",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("Diploma in Computer Engineering"),
                Text("06:42 PM"),
              ],
            ),
            trailing: const Icon(Icons.more_vert),
          ),

          /// Caption
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Text("🔥", style: TextStyle(fontSize: 20)),
          ),

          const SizedBox(height: 10),

          /// Post Image
          Image.network(
            "https://images.unsplash.com/photo-1521737604893-d14cc237f11d",
            width: double.infinity,
            height: 220,
            fit: BoxFit.cover,
          ),

          const SizedBox(height: 10),

          /// Like and Comment Count
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                Icon(Icons.thumb_up, size: 18, color: Colors.blue),
                SizedBox(width: 5),
                Text("1"),
                Spacer(),
                Text("0 Comments"),
              ],
            ),
          ),

          const Divider(),

          /// Action Buttons
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              actionButton(Icons.thumb_up_alt_outlined, "Like"),
              actionButton(Icons.mode_comment_outlined, "Comment"),
              actionButton(Icons.repeat, "Repost"),
              actionButton(Icons.send, "Send"),
            ],
          ),

          const SizedBox(height: 10),
        ],
      ),
    );
  }

  static Widget actionButton(IconData icon, String label) {
    return TextButton.icon(
      onPressed: () {},
      icon: Icon(icon, color: Colors.grey),
      label: Text(label, style: const TextStyle(color: Colors.grey)),
    );
  }
}
