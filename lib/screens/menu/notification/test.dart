import 'package:flutter/material.dart'; 

class NotificationApp extends StatelessWidget { const NotificationApp({super.key}); 
@override Widget build(BuildContext context) { 
  return MaterialApp( 
  title: 'Notification', 
theme: ThemeData( fontFamily: 'Inter', scaffoldBackgroundColor: const Color(0xFFF5F5FA), 
primarySwatch: Colors.blue, ), home: const NotificationPage(), debugShowCheckedModeBanner: false, ); } } 
class NotificationPage extends StatelessWidget { const NotificationPage({super.key}); 
@override Widget build(BuildContext context) { 
  return Scaffold( 
    appBar: AppBar( elevation: 0, backgroundColor: const Color(0xFFF5F5FA), 
    leading: IconButton( icon: const Icon(Icons.arrow_back, color: Color(0xFF4B4B4B)), onPressed: () {}, ), 
    title: const Text( 'Notification', style: TextStyle( color: Color(0xFF1A1A1A), fontWeight: FontWeight.w600, fontSize: 18, ), ), 
    centerTitle: true, actions: [ IconButton( icon: const Icon(Icons.tune, color: Color(0xFF9CA3AF)), onPressed: () {}, ), ], ), 
    body: Padding( 
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12), 
    child: Column( crossAxisAlignment: CrossAxisAlignment.start, 
    children: [ Row( children: [ Container( padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6), 
    decoration: BoxDecoration( color: const Color(0xFFE3E5FF), borderRadius: BorderRadius.circular(20), ), 
    child: const Text( 'All', style: TextStyle( color: Color(0xFF4F5BD5), fontWeight: FontWeight.w600, fontSize: 14, ), ), ), 
    const SizedBox(width: 16), 
    const Text( 'Unread', style: TextStyle( color: Color(0xFF6B7280), fontWeight: FontWeight.w400, fontSize: 14, ), ), ], ), 
    const SizedBox(height: 16), 
    const Text( 'New', style: TextStyle( color: Color(0xFF1A1A1A), fontWeight: FontWeight.w600, fontSize: 14, ), ), 
    const SizedBox(height: 12), Expanded( child: ListView( children: 
    const [ NotificationItem( bgColor: Color(0xFFE9F5F0), iconBgColor: Color(0xFFD6EDE3), iconPath: 'https://placehold.co/20x20/png?text=%F0%9F%9A%80', 
    // placeholder for green paper plane 
    title: 'Donation Successful', description: 'Your donation to the the orpans in Libya is successful.', showDot: false, dotColor: Colors.transparent, ), 
    NotificationItem( bgColor: Color(0xFFE9F5F0), iconBgColor: Color(0xFFD6EDE3), iconPath: 'https://placehold.co/20x20/png?text=%F0%9F%92%B0', 
    // placeholder for wallet icon 
    title: 'USDT Deposit received', description: 'You received \$370 USDT from 0xDc9AE3AE3Ec8caA2768e1690D...', showDot: true, dotColor: Color(0xFF2B3B9F), ), 
    NotificationItem( bgColor: Color(0xFFF5E3E3), iconBgColor: Color(0xFFE6B7B7), iconPath: 'https://placehold.co/20x20/png?text=%E2%9A%A0%EF%B8%8F', 
    // placeholder for red warning icon 
    title: 'Donation Cancelled', description: 'Your donation to Wold Health Organization is cancelled.', showDot: false, dotColor: Colors.transparent, ), 
    NotificationItem( bgColor: Color(0xFFE9F5F0), iconBgColor: Color(0xFFD6EDE3), iconPath: 'https://placehold.co/20x20/png?text=%F0%9F%9A%80', 
    // green paper plane again 
    title: 'Donation Successful', description: 'QTS foundation completes \$57,000 education fundraise.', showDot: true, dotColor: Color(0xFF2B3B9F), ), 
    NotificationItem( bgColor: Color(0xFFE9F5F0), iconBgColor: Color(0xFFF3E6C9), iconPath: 'https://placehold.co/20x20/png?text=%E2%9C%85', 
    // orange checkmark 
    title: 'Campaign Completed', description: 'QTS foundation completes \$57,000 education fundraise.', showDot: true, dotColor: Color(0xFF2B3B9F), ), 
    NotificationItem( bgColor: Color(0xFFF9F1E6), iconBgColor: Color(0xFFF9F1E6), iconBorderColor: Color(0xFFF3E6C9), iconPath: 'https://placehold.co/20x20/png?text=%E2%9C%85', 
    // orange checkmark 
    title: 'Campaign Published: ', description: 'You have successfully created a campaign.', showDot: false, dotColor: Colors.transparent, ongoingTextColor: Color(0xFFD99E3F), ongoingText: 'ongoing', ), ], ), ), ], ), ), ); } } 
    class NotificationItem extends StatelessWidget { final Color bgColor; final Color iconBgColor; final Color? iconBorderColor; final String iconPath; final String title; final String description; final bool showDot; final Color dotColor; final Color? ongoingTextColor; final String? ongoingText; const NotificationItem({ super.key, required this.bgColor, required this.iconBgColor, this.iconBorderColor, required this.iconPath, required this.title, required this.description, required this.showDot, required this.dotColor, this.ongoingTextColor, this.ongoingText, }); @override Widget build(BuildContext context) { final titleWidgets = [ TextSpan( text: title, style: const TextStyle( fontWeight: FontWeight.w600, fontSize: 12, color: Color(0xFF1A1A1A), ), ), ]; if (ongoingText != null && ongoingTextColor != null) { titleWidgets.add( TextSpan( text: ongoingText, style: TextStyle( fontWeight: FontWeight.w600, fontSize: 12, color: ongoingTextColor, ), ), ); } return Container( margin: const EdgeInsets.only(bottom: 12), padding: const EdgeInsets.all(12), decoration: BoxDecoration( color: bgColor, borderRadius: BorderRadius.circular(12), ), child: Row( children: [ Container( width: 40, height: 40, decoration: BoxDecoration( color: iconBgColor, borderRadius: BorderRadius.circular(12), border: iconBorderColor != null ? Border.all(color: iconBorderColor!) : null, ), child: Center( child: Image.network( iconPath, width: 20, height: 20, errorBuilder: (context, error, stackTrace) { return const Icon(Icons.image_not_supported, size: 20); }, semanticLabel: 'Notification icon', ), ), ), const SizedBox(width: 12), Expanded( child: Column( crossAxisAlignment: CrossAxisAlignment.start, children: [ RichText(text: TextSpan(children: titleWidgets)), const SizedBox(height: 4), Text( description, style: const TextStyle( fontWeight: FontWeight.w400, fontSize: 12, color: Color(0xFF6B7280), ), ), ], ), ), if (showDot) Container( width: 10, height: 10, margin: const EdgeInsets.only(left: 8), decoration: BoxDecoration( color: dotColor, shape: BoxShape.circle, ), ), ], ), ); } } 