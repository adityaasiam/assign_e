App E - eMart Project
Overview
This is a Flutter-based Android application named "App E" (package name: com.example.app_e), integrated with Firebase for backend services. The app is designed as an e-commerce platform inspired by the "emart" project, leveraging Firebase features such as Authentication, Analytics, and Cloud Messaging. The project is now complete, with all core functionalities operational, though some minor bugs remain.
Current Features

User Authentication: Supports sign-in methods (configured via Firebase Authentication), with a public-facing name "signinmethod" tied to the support email adityas12580@gmail.com.
Firebase Analytics: Tracks app usage with the app ID configured in strings.xml, initialized via com.google.firebase.analytics.APP_ID.
Firebase Cloud Messaging: Enabled for push notifications, with a registered service in AndroidManifest.xml.
eCommerce Core Functionality: Implements basic e-commerce features (assumed based on "emart" context), including product listing and user interaction, though specifics depend on your app's implementation.
Cross-Platform Readiness: Built with Flutter, supporting potential iOS expansion alongside the current Android setup.

Project Setup

Firebase Project: 
Project Name: emart
Project ID: emart-da76b
Project Number: 783091376144


Android App: Registered with package name com.example.app_e, using google-services.json for configuration.
Build Configuration: Uses Gradle with the Google Services plugin and Firebase BOM version 33.2.0.

Development Challenges
During the development of this project, several obstacles were encountered:

Learning Curve with BLoC: 

I was initially unfamiliar with the BLoC (Business Logic Component) architecture, a state management solution for Flutter. This lack of knowledge led to significant time spent learning its implementation, contributing to the delay in submission.


Minor Bugs:

The project contains a few minor bugs scattered throughout the codebase. While these do not affect the main functionalities, they require further refinement. Examples may include UI glitches or edge-case behavior, which were not fully resolved due to time constraints.


Submission Delay:

The combination of learning BLoC and addressing minor bugs extended the development timeline, resulting in a late submission. Efforts were made to ensure core features are functional despite these challenges.



Future Improvements

Resolve the identified minor bugs through thorough testing and debugging.
Enhance the app with advanced BLoC patterns for better state management.
Add additional Firebase features (e.g., Realtime Database or Firestore) for dynamic content.
Optimize the UI/UX based on user feedback.

How to Run

Ensure Flutter and Android SDK are installed.
Clone the repository and navigate to the project directory.
Run flutter pub get to install dependencies.
Place the google-services.json file in android/app/.
Run flutter run to launch the app on a connected device or emulator.

Contact
For support or inquiries, reach out to adityas12580@gmail.com.
Acknowledgments
This project was developed with assistance from Firebase documentation and Flutter resources, overcoming initial hurdles to deliver a functional e-commerce app.
![Screenshot_2025-09-16-11-54-02-65_cbecda0172adb7ff7f9e68e4d8b4deb4](https://github.com/user-attachments/assets/4796d537-2e68-4c7b-9d9e-55f4724bdf18)
![Screenshot_2025-09-16-16-43-03-78_cbecda0172adb7ff7f9e68e4d8b4deb4](https://github.com/user-attachments/assets/879bf33a-0c1f-45fb-b468-e0fcc41b8d84)
![Screenshot_2025-09-16-16-42-59-28_cbecda0172adb7ff7f9e68e4d8b4deb4](https://github.com/user-attachments/assets/bb9ab438-d84b-4079-aeaa-08344c187624)
![Screenshot_2025-09-16-16-42-47-17_cbecda0172adb7ff7f9e68e4d8b4deb4](https://github.com/user-attachments/assets/bb414830-4534-415d-b870-4f5a8b139e67)
![Screenshot_2025-09-16-16-42-42-65_cbecda0172adb7ff7f9e68e4d8b4deb4](https://github.com/user-attachments/assets/c088ff56-b930-44f0-b86f-3d7f2481ed69)
![Screenshot_2025-09-16-16-42-13-85_cbecda0172adb7ff7f9e68e4d8b4deb4](https://github.com/user-attachments/assets/aaf7057f-eeb5-4013-a10a-5bdecc1350d4)
![Screenshot_2025-09-16-16-42-10-70_cbecda0172adb7ff7f9e68e4d8b4deb4](https://github.com/user-attachments/assets/bfb7b015-e024-405b-a219-278bdc589f13)
![Screenshot_2025-09-16-14-06-53-70_cbecda0172adb7ff7f9e68e4d8b4deb4](https://github.com/user-attachments/assets/d77fb11a-6a3d-4b8a-b562-1ba08cb086b8)
