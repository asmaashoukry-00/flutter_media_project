import 'package:flutter_task_social_media/models/user_model.dart';
import 'package:flutter_task_social_media/models/post_model.dart';

// Mock posts for backward compatibility (will be replaced by API data)
final _post0 = Post(
  id: 1,
  title: 'Post 0',
  body: 'This is the body of post 0',
  userId: 1,
  tags: ['tag1', 'tag2'],
  reactions: 102,
);
final _post1 = Post(
  id: 2,
  title: 'Post 1',
  body: 'This is the body of post 1',
  userId: 2,
  tags: ['tag3', 'tag4'],
  reactions: 532,
);
final _post2 = Post(
  id: 3,
  title: 'Post 2',
  body: 'This is the body of post 2',
  userId: 3,
  tags: ['tag5', 'tag6'],
  reactions: 985,
);
final _post3 = Post(
  id: 4,
  title: 'Post 3',
  body: 'This is the body of post 3',
  userId: 4,
  tags: ['tag7', 'tag8'],
  reactions: 402,
);
final _post4 = Post(
  id: 5,
  title: 'Post 4',
  body: 'This is the body of post 4',
  userId: 5,
  tags: ['tag9', 'tag10'],
  reactions: 628,
);
final _post5 = Post(
  id: 6,
  title: 'Post 5',
  body: 'This is the body of post 5',
  userId: 6,
  tags: ['tag11', 'tag12'],
  reactions: 299,
);

final posts = [_post0, _post1, _post2, _post3, _post4, _post5];
final users = [
  User(image: 'assets/images/user0.jpg', username: 'user0'),
  User(image: 'assets/images/user1.jpg', username: 'user1'),
  User(image: 'assets/images/user2.jpg', username: 'user2'),
  User(image: 'assets/images/user3.jpg', username: 'user3'),
  User(image: 'assets/images/user4.jpg', username: 'user4'),
  User(image: 'assets/images/user5.jpg', username: 'user5'),
  User(image: 'assets/images/user6.jpg', username: 'user6'),
];


// Current User
final User currentUser = User(
  id: 1,
  firstName: 'Fahad',
  lastName: 'User',
  username: 'fahaduser',
  email: 'fahad@example.com',
  image: 'assets/images/user.jpg',
  age: 25,
  gender: 'male',
  phone: '+1234567890',
  birthDate: '1999-01-01',
  bloodGroup: 'A+',
  height: 175.0,
  weight: 70.0,
  eyeColor: 'brown',
  hairColor: 'black',
  hairType: 'straight',
  university: 'Example University',
  address: Address(
    address: '123 Main St',
    city: 'Example City',
    state: 'Example State',
    country: 'Example Country',
  ),
  company: Company(
    name: 'Example Company',
    title: 'Developer',
    department: 'IT',
  ),
  role: 'user',
);
