class Destination {
  const Destination({
    required this.id,
    required this.name,
    required this.location,
    required this.description,
    required this.imageAsset,
  });

  final String id;
  final String name;
  final String location;
  final String description;
  final String imageAsset;
}

const List<Destination> destinations = [
  Destination(
    id: 'sigiriya',
    name: 'Sigiriya',
    location: 'Matale',
    description:
        'An ancient rock fortress with beautiful gardens and historic paintings.',
    imageAsset: 'assets/images/sigiriya.jpg',
  ),
  Destination(
    id: 'nine_arch_bridge',
    name: 'Nine Arch Bridge',
    location: 'Ella',
    description:
        'A historic railway bridge surrounded by green hills and tea plantations.',
    imageAsset: 'assets/images/nine_arch_bridge.jpg',
  ),
  Destination(
    id: 'galle_fort',
    name: 'Galle Fort',
    location: 'Galle',
    description:
        'A historic coastal fort with old buildings, streets and ocean views.',
    imageAsset: 'assets/images/galle_fort.jpg',
  ),
  Destination(
    id: 'mirissa_beach',
    name: 'Mirissa Beach',
    location: 'Mirissa',
    description:
        'A sandy beach on the southern coast popular for surfing and relaxing.',
    imageAsset: 'assets/images/mirissa_beach.jpg',
  ),
  Destination(
    id: 'temple_of_the_tooth',
    name: 'Temple of the Tooth',
    location: 'Kandy',
    description:
        'A Buddhist temple that houses the sacred tooth relic of the Buddha.',
    imageAsset: 'assets/images/temple_of_the_tooth.jpg',
  ),
  Destination(
    id: 'yala_national_park',
    name: 'Yala National Park',
    location: 'Southeastern Sri Lanka',
    description:
        'A national park known for leopards, elephants and many species of birds.',
    imageAsset: 'assets/images/yala_national_park.jpg',
  ),
  Destination(
    id: 'gregory_lake',
    name: 'Gregory Lake',
    location: 'Nuwara Eliya',
    description:
        'A scenic lake popular for boating and walking in the cool highlands.',
    imageAsset: 'assets/images/gregory_lake.jpg',
  ),
  Destination(
    id: 'dambulla_cave_temple',
    name: 'Dambulla Cave Temple',
    location: 'Dambulla',
    description:
        'An ancient cave temple with Buddha statues and historic wall paintings.',
    imageAsset: 'assets/images/dambulla_cave_temple.jpg',
  ),
];
