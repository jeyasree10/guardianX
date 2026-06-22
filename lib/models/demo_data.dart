/// Lightweight demo models — swap these for real API/Firestore data later.
/// Kept deliberately simple since this is a frontend-only build.

class EmergencyContact {
  final String name;
  final String relationship;
  final String phone;
  const EmergencyContact({required this.name, required this.relationship, required this.phone});
}

class EvidenceItem {
  final String title;
  final String type; // audio, video, image
  final String date;
  final bool uploaded;
  const EvidenceItem({
    required this.title,
    required this.type,
    required this.date,
    required this.uploaded,
  });
}

class ActivityItem {
  final String title;
  final String subtitle;
  final String time;
  final String icon; // emoji used for quick visual variety
  const ActivityItem({required this.title, required this.subtitle, required this.time, required this.icon});
}

class TimelineStep {
  final String title;
  final String time;
  final bool done;
  const TimelineStep({required this.title, required this.time, required this.done});
}

class DemoData {
  DemoData._();

  static const userName = 'Priya';

  static const contacts = [
    EmergencyContact(name: 'Anita Sharma', relationship: 'Mother', phone: '+91 98765 43210'),
    EmergencyContact(name: 'Rahul Mehta', relationship: 'Brother', phone: '+91 91234 56780'),
    EmergencyContact(name: 'Mumbai Police Control', relationship: 'Authority', phone: '100'),
  ];

  static const evidence = [
    EvidenceItem(title: 'SOS Audio Clip', type: 'audio', date: 'Today, 9:42 PM', uploaded: true),
    EvidenceItem(title: 'Street Camera View', type: 'video', date: 'Today, 9:41 PM', uploaded: true),
    EvidenceItem(title: 'Incident Photo', type: 'image', date: 'Yesterday', uploaded: false),
    EvidenceItem(title: 'Walk Recording', type: 'audio', date: '2 days ago', uploaded: true),
    EvidenceItem(title: 'Cab Ride Video', type: 'video', date: '3 days ago', uploaded: true),
    EvidenceItem(title: 'Location Snapshot', type: 'image', date: '4 days ago', uploaded: true),
  ];

  static const activity = [
    ActivityItem(title: 'Latest SOS', subtitle: 'Resolved · Family notified', time: '2h ago', icon: '🛑'),
    ActivityItem(title: 'Journey Started', subtitle: 'Andheri → Bandra', time: '5h ago', icon: '🧭'),
    ActivityItem(title: 'Evidence Uploaded', subtitle: '3 files synced to cloud', time: 'Yesterday', icon: '☁️'),
  ];

  static const timeline = [
    TimelineStep(title: 'SOS Sent', time: '9:41 PM', done: true),
    TimelineStep(title: 'Police Notified', time: '9:42 PM', done: true),
    TimelineStep(title: 'Family Alerted', time: '9:42 PM', done: true),
    TimelineStep(title: 'Evidence Uploaded', time: '9:43 PM', done: true),
    TimelineStep(title: 'Police Arriving', time: '9:48 PM', done: false),
    TimelineStep(title: 'Case Closed', time: '—', done: false),
  ];
}
