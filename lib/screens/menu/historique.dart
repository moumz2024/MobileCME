import 'package:flutter/material.dart';

class ActivityHistoryScreen extends StatefulWidget {
  @override
  _ActivityHistoryScreenState createState() => _ActivityHistoryScreenState();
}

class _ActivityHistoryScreenState extends State<ActivityHistoryScreen> {
  final TextEditingController _searchController = TextEditingController();

  List<ActivityItem> allActivities = [
    ActivityItem("Created new project", DateTime.now().subtract(Duration(minutes: 15)), ActivityType.created),
    ActivityItem("Updated client info", DateTime.now().subtract(Duration(hours: 1)), ActivityType.updated),
    ActivityItem("Deleted user account", DateTime.now().subtract(Duration(days: 1)), ActivityType.deleted),
  ];

  String _searchQuery = '';
  ActivityType? _filterType;

  @override
  Widget build(BuildContext context) {
    final filteredActivities = allActivities.where((activity) {
      final matchesSearch = activity.description.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesType = _filterType == null || activity.type == _filterType;
      return matchesSearch && matchesType;
    }).toList();

    return Scaffold(
      backgroundColor: Color(0xFFF8F9FB),
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(kToolbarHeight),
        child: Material(
          elevation: 6,
          shadowColor: Colors.black.withOpacity(0.3),
          child: AppBar(
            elevation: 0,
            backgroundColor: Colors.white,
            title: Container(
              // width: screenSize.width * 0.9,
              child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                  hintText: 'Search history...',
                  hintStyle: TextStyle(color: Colors.grey[600]),
                  border: InputBorder.none,
                  prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
              ),
              onChanged: (value) {
                setState(() {
                  _searchQuery = value;
                });
              },
            ),
            ),
            actions: [
              
            ],
          ),
        ),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 4),
            child: 
            // Wrap(
            //   spacing: 4,
            //   children: [
            //     FilterChip(
            //       label: Text('All'),
            //       selected: _filterType == null,
            //       onSelected: (_) => setState(() => _filterType = null),
            //     ),
            //     FilterChip(
            //       label: Text('Created'),
            //       selected: _filterType == ActivityType.created,
            //       onSelected: (_) => setState(() => _filterType = ActivityType.created),
            //     ),
            //     FilterChip(
            //       label: Text('Updated'),
            //       selected: _filterType == ActivityType.updated,
            //       onSelected: (_) => setState(() => _filterType = ActivityType.updated),
            //     ),
            //     FilterChip(
            //       label: Text('Deleted'),
            //       selected: _filterType == ActivityType.deleted,
            //       onSelected: (_) => setState(() => _filterType = ActivityType.deleted),
            //     ),
            //   ],
            // ),
            Wrap(
  spacing: 5,
  children: [
    FilterChip(
      label: Text('All'),
      selected: _filterType == null,
      onSelected: (_) => setState(() => _filterType = null),
      selectedColor: Colors.green.shade100,
      backgroundColor: Colors.green.shade50,
      checkmarkColor: Colors.green.shade800,
      labelStyle: TextStyle(
        color: _filterType == null ? Colors.green.shade800 : Colors.black,
      ),
      side: BorderSide(color: Colors.green),
    ),
    FilterChip(
      label: Text('Created'),
      selected: _filterType == ActivityType.created,
      onSelected: (_) => setState(() => _filterType = ActivityType.created),
      selectedColor: Colors.green.shade100,
      backgroundColor: Colors.green.shade50,
      checkmarkColor: Colors.green.shade800,
      labelStyle: TextStyle(
        color: _filterType == ActivityType.created ? Colors.green.shade800 : Colors.black,
      ),
      side: BorderSide(color: Colors.green),
    ),
    FilterChip(
      label: Text('Updated'),
      selected: _filterType == ActivityType.updated,
      onSelected: (_) => setState(() => _filterType = ActivityType.updated),
      selectedColor: Colors.green.shade100,
      backgroundColor: Colors.green.shade50,
      checkmarkColor: Colors.green.shade800,
      labelStyle: TextStyle(
        color: _filterType == ActivityType.updated ? Colors.green.shade800 : Colors.black,
      ),
      side: BorderSide(color: Colors.green),
    ),
    FilterChip(
      label: Text('Deleted'),
      selected: _filterType == ActivityType.deleted,
      onSelected: (_) => setState(() => _filterType = ActivityType.deleted),
      selectedColor: Colors.green.shade100,
      backgroundColor: Colors.green.shade50,
      checkmarkColor: Colors.green.shade800,
      labelStyle: TextStyle(
        color: _filterType == ActivityType.deleted ? Colors.green.shade800 : Colors.black,
      ),
      side: BorderSide(color: Colors.green),
    ),
  ],
),

          ),
          // Inside body:
      // Activity List
          Expanded(
            child: ListView.builder(
              itemCount: filteredActivities.length,
              itemBuilder: (context, index) {
                final activity = filteredActivities[index];
                return ListTile(
                  leading: Icon(_iconForType(activity.type)),
                  title: Text(activity.description),
                  subtitle: Text(_formatTimestamp(activity.timestamp)),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  IconData _iconForType(ActivityType type) {
    switch (type) {
      case ActivityType.created:
        return Icons.add_circle_outline;
      case ActivityType.updated:
        return Icons.edit_outlined;
      case ActivityType.deleted:
        return Icons.delete_outline;
      default:
        return Icons.history;
    }
  }

  String _formatTimestamp(DateTime time) {
    final now = DateTime.now();
    final diff = now.difference(time);
    if (diff.inMinutes < 60) return '${diff.inMinutes} mins ago';
    if (diff.inHours < 24) return '${diff.inHours} hrs ago';
    return '${diff.inDays} days ago';
  }
}
enum ActivityType { created, updated, deleted }

class ActivityItem {
  final String description;
  final DateTime timestamp;
  final ActivityType type;

  ActivityItem(this.description, this.timestamp, this.type);
}


// Padding(
//   padding: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 12),
//   child: SingleChildScrollView(
//     scrollDirection: Axis.horizontal,
//     child: Row(
//       children: [
//         FilterChip(
//           label: Text('All'),//style: TextStyle(color: Colors.green), , style: TextStyle(color: _filterType == null ? Colors.green : Colors.white)
//           // selectedColor: Colors.green.shade300,
//           // disabledColor: Colors.green.shade100,
//           // backgroundColor: Colors.green.shade100,
//           selected: _filterType == null,
//           // checkmarkColor:Colors.white,
//           onSelected: (_) => setState(() => _filterType = null),
//   //         side: BorderSide(
//   //   color:  Colors.green ,
//   //   // width: 1.5,
//   // ),
//         ),
//         SizedBox(width: 8),
//         FilterChip(
//           label: Text('Created'),
//           selected: _filterType == ActivityType.created,
//           onSelected: (_) => setState(() => _filterType = ActivityType.created),
//         ),
//         SizedBox(width: 8),
//         FilterChip(
//           label: Text('Updated'),
//           selected: _filterType == ActivityType.updated,
//           onSelected: (_) => setState(() => _filterType = ActivityType.updated),
//         ),
//         SizedBox(width: 8),
//         FilterChip(
//           label: Text('Deleted'),
//           selected: _filterType == ActivityType.deleted,
//           onSelected: (_) => setState(() => _filterType = ActivityType.deleted),
//         ),
//       ],
//     ),
//   ),
// ),


    