class Property {
  final String id;
  final String location;
  final String priceText; // e.g., 'USD 120,000' or 'Consult'
  final int? bedrooms;
  final int? bathrooms;
  final int? areaM2;
  final List<String> images;
  final String titleEn;
  final String titleEs;
  final String descriptionEn;
  final String descriptionEs;
  final bool forSale; // if false -> for rent

  const Property({
    required this.id,
    required this.location,
    required this.priceText,
    required this.images,
    required this.titleEn,
    required this.titleEs,
    required this.descriptionEn,
    required this.descriptionEs,
    this.bedrooms,
    this.bathrooms,
    this.areaM2,
    this.forSale = true,
  });
}

// Update, add or remove properties from the list below.
// Use simple copy/paste blocks. Images must be under assets/ and declared in pubspec.yaml.
final List<Property> properties = [
  Property(
    id: 'lambare-1',
    location: 'Lambaré – Zona Canal 13',
    priceText: 'USD 139,000',
    bedrooms: 3,
    bathrooms: 2,
    areaM2: 180,
    images: const [
      'assets/properties/LambareZnaCnal13/22548a73-c175-4741-a476-851304b74d82.jpg',
      'assets/properties/LambareZnaCnal13/af30765c-aa77-45dd-a0f5-fe1a12ccff40.jpg',
      'assets/properties/LambareZnaCnal13/bb3a33e0-6ec1-459f-b973-53d5f356bc55.jpg',
      'assets/properties/LambareZnaCnal13/f5349b7d-e596-4e3e-8011-d5483d416e46.jpg',
    ],
    titleEn: 'Cozy Family House in Lambaré',
    titleEs: 'Acogedora casa familiar en Lambaré',
    descriptionEn:
        'Bright spaces, excellent location close to services. Ideal for families seeking comfort and accessibility.',
    descriptionEs:
        'Ambientes luminosos, excelente ubicación cerca de servicios. Ideal para familias que buscan comodidad y accesibilidad.',
  ),
  Property(
    id: 'fernando-norte-1',
    location: 'Fernando de la Mora – Zona Norte',
    priceText: 'USD 139,000',
    bedrooms: 3,
    bathrooms: 2,
    areaM2: 200,
    images: const [
      'assets/properties/FdoZnaNorte/propiedad_fernandoZnaNorte_139.jpg',
      'assets/properties/FdoZnaNorte/propiedad_fernandoZnaNorte_139_2.jpg',
      'assets/properties/FdoZnaNorte/c9c77381-2ff3-4efc-994d-4d45d7734a4f.jpg',
    ],
    titleEn: 'Modern House in Fernando – North',
    titleEs: 'Casa moderna en Fernando – Zona Norte',
    descriptionEn:
        'Modern finishes, functional layout and great natural light. Proximity to schools and main avenues.',
    descriptionEs:
        'Terminaciones modernas, distribución funcional y gran iluminación natural. Cercanía a colegios y avenidas principales.',
  ),
  Property(
    id: 'barrio-nazaret-1',
    location: 'Asunción – Barrio Nazaret',
    priceText: 'Consult',
    bedrooms: 4,
    bathrooms: 3,
    areaM2: 250,
    images: const [
      'assets/properties/BarrioNazaret/1eb1255d-f674-48b2-9c0b-fe3987fc189e.jpg',
      'assets/properties/BarrioNazaret/5bde620c-511e-4c21-8204-bad50ced876b.jpg',
      'assets/properties/BarrioNazaret/b8dab1c5-1e09-44f6-8d3c-a5e01813ff9d.jpg',
      'assets/properties/BarrioNazaret/d09fcdf8-6b9e-4285-a26e-005397825798.jpg',
      'assets/properties/BarrioNazaret/f00e4440-ae16-4dfe-b4f9-fa4146153832.jpg',
      'assets/properties/BarrioNazaret/f14e864a-53e4-4557-a7d3-7f25ca144c95.jpg',
    ],
    titleEn: 'Spacious House – Barrio Nazaret',
    titleEs: 'Amplia casa – Barrio Nazaret',
    descriptionEn:
        'Large social areas, greenery and privacy. A unique opportunity in a highly valued neighborhood.',
    descriptionEs:
        'Amplias áreas sociales, verde y privacidad. Una oportunidad única en un barrio de alta plusvalía.',
  ),
];

