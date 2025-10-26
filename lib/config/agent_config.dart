class AgentConfig {
  final String agentName;
  final String titleEn;
  final String titleEs;
  final String aboutEn;
  final String aboutEs;
  final String email;
  final String phone;
  final String whatsapp;
  final String location;
  final String heroImage; // main image in hero section
  final List<String> gallery; // additional images
  final Map<String, String> social; // e.g. { 'instagram': '...', 'facebook': '...' }

  const AgentConfig({
    required this.agentName,
    required this.titleEn,
    required this.titleEs,
    required this.aboutEn,
    required this.aboutEs,
    required this.email,
    required this.phone,
    required this.whatsapp,
    required this.location,
    required this.heroImage,
    required this.gallery,
    required this.social,
  });
}

// Update only the values below to adapt this template for another agent.
// Image paths must exist under the `assets/` folder and be listed in pubspec.yaml.
const AgentConfig agentConfig = AgentConfig(
  agentName: 'Ana Karina',
  titleEn: 'Real Estate Agent',
  titleEs: 'Agente Inmobiliaria',
  aboutEn:
      'Personalized service for buying, selling and renting properties. Dedicated to transparency, agility and real results.',
  aboutEs:
      'Servicio personalizado para comprar, vender y alquilar propiedades. Enfoque en transparencia, agilidad y resultados reales.',
  email: 'contact@example.com',
  phone: '+595 000 000 000',
  whatsapp: 'https://wa.me/595000000000',
  location: 'Asunción, Paraguay',
  heroImage: 'assets/agent/image2.jpg',
  gallery: [
    'assets/agent/image1.jpg',
    'assets/agent/image2.jpg',
    'assets/agent/image3.jpg',
    'assets/agent/image4.jpg',
    'assets/agent/image5.jpg',
  ],
  social: {
    'instagram': 'https://instagram.com/',
    'facebook': 'https://facebook.com/',
    'linkedin': 'https://www.linkedin.com/',
  },
);

