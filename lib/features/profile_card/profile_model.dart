class Profile {
  final String id;
  final String name;
  final String designation;
  final String avatarUrl;
  final String posts;
  final String followers;
  final String following;

  const Profile({
    required this.id,
    required this.name,
    required this.designation,
    required this.avatarUrl,
    required this.posts,
    required this.followers,
    required this.following,
  });

 // fields as per the task doc.
  List<({String label, String value})> get stats => [
        (label: 'Posts', value: posts),
        (label: 'Followers', value: followers),
        (label: 'Following', value: following),
      ];

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'designation': designation,
        'avatarUrl': avatarUrl,
        'posts': posts,
        'followers': followers,
        'following': following,
      };

  factory Profile.fromJson(Map<String, dynamic> j) => Profile(
        id: j['id'] as String,
        name: j['name'] as String,
        designation: j['designation'] as String,
        avatarUrl: j['avatarUrl'] as String,
        posts: j['posts'] as String,
        followers: j['followers'] as String,
        following: j['following'] as String,
      );
}
