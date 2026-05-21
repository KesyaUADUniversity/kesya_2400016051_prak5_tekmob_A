class UserProfile {
  final String name;
  final String username;
  final String major;
  final String status;
  final String bio;
  final String photoPath;
  final int posts;
  final int followers;
  final int following;

  UserProfile({
    required this.name,
    required this.username,
    required this.major,
    required this.status,
    required this.bio,
    required this.photoPath,
    this.posts = 0,
    this.followers = 0,
    this.following = 0,
  });

  static UserProfile get currentUser => UserProfile(
    name: 'Kesya Alleta Arizona',
    username: '@cacadecaca018@gmail.com',
    major: 'information system',
    status: 'gajelas',
    bio: 'Computer Science Student | Mobile Dev Enthusiast',
    photoPath: 'assets/images/profile.jpg',
    posts: 12,
    followers: 156,
    following: 89,
  );
}