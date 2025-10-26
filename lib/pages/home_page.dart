import 'package:flutter/material.dart';
import '../models/event.dart';
import '../services/storage_service.dart';
import '../tabs/event_list_tab.dart';
import '../tabs/add_event_tab.dart';
import '../tabs/media_tab.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Event> events = [];
  final StorageService _storageService = StorageService();

  @override
  void initState() {
    super.initState();
    _loadEvents();
  }

  Future<void> _loadEvents() async {
    final loadedEvents = await _storageService.loadEvents();
    setState(() {
      events = loadedEvents;
    });
  }

  Future<void> _saveEvents() async {
    await _storageService.saveEvents(events);
  }

  void _addEvent(Event event) {
    setState(() {
      events.add(event);
    });
    _saveEvents();
  }

  void _updateEvent(Event updatedEvent) {
    setState(() {
      final index = events.indexWhere((e) => e.id == updatedEvent.id);
      if (index != -1) {
        events[index] = updatedEvent;
      }
    });
    _saveEvents();
  }

  void _deleteEvent(String id) {
    setState(() {
      events.removeWhere((e) => e.id == id);
    });
    _saveEvents();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: Text('My Event Planner'),
          bottom: TabBar(
            tabs: [
              Tab(icon: Icon(Icons.list), text: 'Daftar Event'),
              Tab(icon: Icon(Icons.add_circle), text: 'Tambah Event'),
              Tab(icon: Icon(Icons.photo_library), text: 'Media'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            EventListTab(
              events: events,
              onDelete: _deleteEvent,
              onUpdate: _updateEvent,
            ),
            AddEventTab(onAddEvent: _addEvent),
            MediaTab(),
          ],
        ),
      ),
    );
  }
}