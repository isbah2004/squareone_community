// import 'package:squareone_community/constants/app_exports.dart';

// class PayloadActions {
//   static void onNotificatioinOpened(Map<String, dynamic> payload, context) {
//     if (payload.containsKey('identifier') &&
//         auth.currentUser != null &&
//         auth.currentUser!.uid.isNotEmpty) {
//       switch (payload['identifier']) {
//         case 'jobCreation':
//           navigatorKey.currentState!.push(
//             MaterialPageRoute(
//               builder: (context) => EmployeeJobDetails(
//                 jobId: payload['jobId'],
//                 title: payload['title'],
//                 description: payload['description'],
//                 requirement: payload['requirement'],
//                 salary: payload['payRange'],
//                 time: payload['timing'],
//                 location: payload['location'],
//                 isActive: true,
//                 companyName: payload['companyName'],
//                 employerId: payload['employerId'],
//                 imagePath: payload['imagePath'],
//                 token: payload['token'],
//               ),
//             ),
//           );
//           break;
//         case 'newApplication':
//           navigatorKey.currentState!.push(
//             MaterialPageRoute(
//               builder: (context) => ApplicantDetail(
//                 name: payload['name'],
//                 cnic: payload['cnic'],
//                 education: payload['education'],
//                 experience: payload['experience'],
//                 email: payload['email'],
//                 imgPath: payload['imgPath'],
//                 phone: payload['phone'],
//                 id: payload['id'],
//                 isHired: false,
//                 jobId: payload['jobId'],
//                 token: payload['token'],
//                 companyName: '',
//                 jobDesc: '',
//                 jobReq: '',
//                 jobTitle: '',
//                 payRange: '',
//                 timing: '',
//                 employerId: '', path: '', locations: [],
//               ),
//             ),
//           );
//           break;
//         case 'acceptApplication':
//           navigatorKey.currentState!.push(
//             MaterialPageRoute(
//               builder: (context) => EmployeeHiredView(),
//             ),
//           );
//           break;
//         case 'declineApplication':
//           navigatorKey.currentState!.push(
//             MaterialPageRoute(
//               builder: (context) => JobDetail(
//                   companyName: payload['name'],
//                   jobDesc: payload['description'],
//                   jobReq: payload['requirement'],
//                   jobTitle: payload['jobTitle'],
//                   payRange: payload['payRange'],
//                   timing: payload['timing'],
//                   id: payload['id'],
//                   employerId: payload['employerId'],
//                   path: payload['imgPath'],
//                   locations: payload['location']),
//             ),
//           );
//           break;
//         case 'chat':
//           navigatorKey.currentState!.push(
//             MaterialPageRoute(
//               builder: (context) => ChatScreen(
//                 receiverId: payload['receiverId'],
//                 receiverName: payload['receiverName'],
//                 receiverProfileImage: payload['receiverProfileImage'],
//                 isCompany: payload['isCompany'], token: payload['token'],
//               ),
//             ),
//           );
//           break;
//         case 'approvalVerification':
//           Provider.of<AuthSetup>(context, listen: false).login(
//               email: payload['email'],
//               password: payload['password'],
//               context: context);
//           break;
//         case 'suspension':
//           Provider.of<AuthSetup>(context, listen: false).login(
//               email: payload['email'],
//               password: payload['password'],
//               context: context);
//           break;

//         default:
//           debugPrint('Unknown notification type received');
//       }
//     } else {
//       debugPrint('Invalid payload: type key is missing');
//     }
//   }
// }
