
class Post {
  final String username;
  final String userImage;
  final String timeStamp;
  final String contentText;
  final String contentImage;

  Post({
    required this.username,
    required this.userImage,
    required this.timeStamp,
    required this.contentImage,
    required this.contentText,
  });
}

List<Post> posts = [
Post(
  username: "Abioye", 
  userImage: "assets/images/tunde.jpg",
  timeStamp: "2d", 
   contentImage: "assets/images/bruno.jpg", 
  contentText: "Bruno Fanadez scored an amazing goal before the half time."
  ),

Post(
  username: "Abiboiz", 
  userImage: "assets/images/tunde.jpg", 
  timeStamp: "1h", 
  contentImage: "assets/images/rash.jpg", 
  contentText: "Rashford returns back to training for the first time under new manager"
  ),

  Post(
  username: "Abiboiy", 
  userImage: "assets/images/tunde.jpg", 
  timeStamp: "6h", 
  contentImage: "assets/images/poch.jpg", 
  contentText: "Manchester United manager, Poch got his first win as the club manager"
  ),

  Post(
  username: "Abiboy", 
  userImage: "assets/images/tunde.jpg", 
  timeStamp: "1h", 
  contentImage: "assets/images/signing.jpg", 
  contentText: "Manchester United youngster extends his contract at the club"
  ),

  Post(
  username: "Abiboz", 
  userImage: "assets/images/tunde.jpg", 
  timeStamp: "4h", 
  contentImage: "assets/images/full.jpg", 
  contentText: "It is Full Time at Manchester"
  ),
];