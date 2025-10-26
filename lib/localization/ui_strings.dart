enum Lang { en, es }

class UIStrings {
  final Lang lang;
  const UIStrings(this.lang);

  String get appTitle => lang == Lang.en ? 'Real Estate' : 'Bienes Raíces';
  String get navHome => lang == Lang.en ? 'Home' : 'Inicio';
  String get navAbout => lang == Lang.en ? 'About' : 'Sobre mí';
  String get navServices => lang == Lang.en ? 'Services' : 'Servicios';
  String get navProperties => lang == Lang.en ? 'Properties' : 'Propiedades';
  String get navContact => lang == Lang.en ? 'Contact' : 'Contacto';
  String get langToggle => lang == Lang.en ? 'ES' : 'EN';

  String get heroCta => lang == Lang.en ? 'Let’s talk' : 'Hablemos';
  String get aboutTitle => lang == Lang.en ? 'About Me' : 'Sobre mí';
  String get servicesTitle => lang == Lang.en ? 'Services' : 'Servicios';
  String get servicesBuy => lang == Lang.en ? 'Buy' : 'Compra';
  String get servicesSell => lang == Lang.en ? 'Sell' : 'Venta';
  String get servicesRent => lang == Lang.en ? 'Rent' : 'Alquiler';
  String get servicesAdvice => lang == Lang.en ? 'Advice' : 'Asesoría';

  String get featuredProperties =>
      lang == Lang.en ? 'Featured Properties' : 'Propiedades destacadas';
  String get bedrooms => lang == Lang.en ? 'Bedrooms' : 'Dorm.';
  String get bathrooms => lang == Lang.en ? 'Bathrooms' : 'Baños';
  String get area => lang == Lang.en ? 'Area' : 'Área';
  String get price => lang == Lang.en ? 'Price' : 'Precio';
  String get seeDetails => lang == Lang.en ? 'See details' : 'Ver detalles';
  String get close => lang == Lang.en ? 'Close' : 'Cerrar';
  String get location => lang == Lang.en ? 'Location' : 'Ubicación';

  String get contactTitle => lang == Lang.en ? 'Contact' : 'Contacto';
  String get contactSubtitle => lang == Lang.en
      ? 'I would love to help you with your next move.'
      : 'Me encantará ayudarte con tu próximo paso.';
  String get contactEmail => lang == Lang.en ? 'Email' : 'Correo';
  String get contactPhone => lang == Lang.en ? 'Phone' : 'Teléfono';
  String get contactWhatsApp => 'WhatsApp';
}

