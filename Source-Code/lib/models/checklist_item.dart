class ChecklistItem {
  const ChecklistItem({
    required this.id,
    required this.category,
    required this.title,
    required this.subtitle,
  });

  final String id;
  final String category;
  final String title;
  final String subtitle;
}

const List<ChecklistItem> defaultChecklistItems = [
  ChecklistItem(
    id: 'brakes',
    category: 'Braking & Tires',
    title: 'Brake pads & fluid level',
    subtitle: 'Ensure firm pedal/lever feel for long descents',
  ),
  ChecklistItem(
    id: 'tires',
    category: 'Braking & Tires',
    title: 'Tire tread & spare wheel pressure',
    subtitle: 'Good grip is critical on wet ghat surfaces',
  ),
  ChecklistItem(
    id: 'lights',
    category: 'Visibility & Lights',
    title: 'Headlights, fog lamps & indicators',
    subtitle: 'Essential for blind bends and sudden hill fog',
  ),
  ChecklistItem(
    id: 'wipers',
    category: 'Visibility & Lights',
    title: 'Wipers & washer fluid',
    subtitle: 'Clear mist and mud splashes immediately',
  ),
  ChecklistItem(
    id: 'coolant',
    category: 'Fluids & Fuel',
    title: 'Engine coolant & oil level',
    subtitle: 'Prevents overheating during steep climbs',
  ),
  ChecklistItem(
    id: 'fuel',
    category: 'Fluids & Fuel',
    title: 'Fuel tank / EV charge above 60%',
    subtitle: 'Stations are scarce on remote ghat sections',
  ),
  ChecklistItem(
    id: 'first_aid',
    category: 'Emergency Kit',
    title: 'First-aid kit, torch & reflective triangle',
    subtitle: 'Keep accessible in case of breakdowns',
  ),
  ChecklistItem(
    id: 'offline_map',
    category: 'Emergency Kit',
    title: 'Emergency contacts & offline route ready',
    subtitle: 'Mobile signal drops frequently in valleys',
  ),
];
