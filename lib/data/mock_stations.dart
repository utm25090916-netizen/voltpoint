final List<Map<String, dynamic>> mockStationMaps = [
  // ─── AGUASCALIENTES ───────────────────────────────────────────────────────
  {
    'id': 'ags-001',
    'name': 'VoltPoint Centro Aguascalientes',
    'address': 'Av. López Mateos 1204, Centro',
    'city': 'Aguascalientes',
    'lat': 21.8818,
    'lng': -102.2918,
    'status': 'available',
    'rating': 4.7,
    'reviewCount': 38,
    'hours': '06:00 – 23:00',
    'phone': '+52 449 123 4567',
    'imageUrl':
        'https://img.rocket.new/generatedImages/rocket_gen_img_1dc7c19c0-1772075977344.png',
    'semanticLabel':
        'Modern electric vehicle charging station with multiple CCS and Type 2 connectors under a canopy at night with blue LED lighting',
    'distanceKm': 1.2,
    'connectors': [
      {
        'type': 'ccs',
        'powerKw': 150.0,
        'priceMxn': 5.80,
        'available': 3,
        'total': 4,
      },
      {
        'type': 'type2',
        'powerKw': 22.0,
        'priceMxn': 4.20,
        'available': 2,
        'total': 2,
      },
      {
        'type': 'chademo',
        'powerKw': 50.0,
        'priceMxn': 5.20,
        'available': 1,
        'total': 1,
      },
    ],
    'reviews': [
      {
        'authorName': 'Rodrigo Espinoza',
        'rating': 5.0,
        'comment':
            'Excelente servicio, cargué mi Tesla en menos de 40 minutos. Zona muy segura y con buena iluminación.',
        'date': '15 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_114713e0c-1763295039795.png',
        'semanticLabel':
            'Professional headshot of Hispanic man in his 30s with short dark hair and friendly smile',
      },
      {
        'authorName': 'Valeria Morales',
        'rating': 4.0,
        'comment':
            'Buena estación aunque a veces hay fila los fines de semana. La app de pago funciona bien.',
        'date': '10 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_129249b07-1772098151028.png',
        'semanticLabel':
            'Young Mexican woman with long dark hair wearing casual clothing, smiling outdoors',
      },
    ],
  },
  {
    'id': 'ags-002',
    'name': 'Plaza Vendome EV Hub',
    'address': 'Blvd. Luis Donaldo Colosio 2800, Bosques del Prado',
    'city': 'Aguascalientes',
    'lat': 21.9085,
    'lng': -102.3214,
    'status': 'occupied',
    'rating': 4.2,
    'reviewCount': 21,
    'hours': '08:00 – 22:00',
    'phone': '+52 449 234 5678',
    'imageUrl': 'https://images.unsplash.com/photo-1696432373225-a4a5913d0118',
    'semanticLabel':
        'Electric car charging in a mall parking lot with a white charging station and green LED indicator showing active charge',
    'distanceKm': 3.8,
    'connectors': [
      {
        'type': 'ccs',
        'powerKw': 100.0,
        'priceMxn': 5.60,
        'available': 0,
        'total': 3,
      },
      {
        'type': 'type2',
        'powerKw': 22.0,
        'priceMxn': 4.00,
        'available': 0,
        'total': 4,
      },
    ],
    'reviews': [
      {
        'authorName': 'Miguel Ángel Torres',
        'rating': 4.0,
        'comment':
            'Conveniente por estar en el mall. Aprovecho para hacer compras mientras cargo el coche.',
        'date': '8 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_164b0864a-1772341864114.png',
        'semanticLabel':
            'Middle-aged Mexican man with mustache wearing a polo shirt, photographed indoors',
      },
    ],
  },
  {
    'id': 'ags-003',
    'name': 'Altaria Carga Rápida',
    'address': 'Av. Aguascalientes Norte 601, Altaria',
    'city': 'Aguascalientes',
    'lat': 21.9145,
    'lng': -102.3078,
    'status': 'available',
    'rating': 4.5,
    'reviewCount': 29,
    'hours': '07:00 – 22:00',
    'phone': '+52 449 345 6789',
    'imageUrl':
        'https://img.rocket.new/generatedImages/rocket_gen_img_16bbf71db-1765311501850.png',
    'semanticLabel':
        'Electric vehicle charging station in a modern commercial area with bright white canopy and multiple charging points',
    'distanceKm': 4.5,
    'connectors': [
      {
        'type': 'ccs',
        'powerKw': 120.0,
        'priceMxn': 5.60,
        'available': 2,
        'total': 3,
      },
      {
        'type': 'type2',
        'powerKw': 22.0,
        'priceMxn': 4.00,
        'available': 1,
        'total': 2,
      },
    ],
    'reviews': [
      {
        'authorName': 'Fernanda López',
        'rating': 5.0,
        'comment':
            'Muy buena estación, siempre limpia y con personal amable. Los cargadores rápidos son excelentes.',
        'date': '12 Mar 2026',
        'avatarUrl':
            'https://images.unsplash.com/photo-1670841062723-49d7a0692255',
        'semanticLabel':
            'Young woman with dark curly hair smiling in an outdoor setting with warm lighting',
      },
    ],
  },
  {
    'id': 'ags-004',
    'name': 'Nissan EV Station Aguascalientes',
    'address': 'Av. Convención de 1914 Sur 1001, Jardines de la Asunción',
    'city': 'Aguascalientes',
    'lat': 21.8764,
    'lng': -102.2635,
    'status': 'available',
    'rating': 4.3,
    'reviewCount': 17,
    'hours': '08:00 – 20:00',
    'phone': '+52 449 456 7890',
    'imageUrl':
        'https://images.unsplash.com/photo-1614159122701-c3559134536e',
    'semanticLabel':
        'Nissan dealership electric vehicle charging station with brand logo, two charging points and a Leaf model plugged in',
    'distanceKm': 5.1,
    'connectors': [
      {
        'type': 'chademo',
        'powerKw': 50.0,
        'priceMxn': 5.00,
        'available': 1,
        'total': 2,
      },
      {
        'type': 'type2',
        'powerKw': 7.4,
        'priceMxn': 3.50,
        'available': 2,
        'total': 2,
      },
    ],
    'reviews': [
      {
        'authorName': 'Héctor Muñoz',
        'rating': 4.0,
        'comment':
            'Buena opción si tienes un Nissan Leaf. El CHAdeMO funciona perfecto.',
        'date': '9 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_182cbb743-1763294559045.png',
        'semanticLabel':
            'Confident young professional man with trimmed beard in casual business attire smiling outdoors',
      },
    ],
  },
  {
    'id': 'ags-005',
    'name': 'VoltPoint Galerías Aguascalientes',
    'address': 'Av. López Mateos 3900, Galerías',
    'city': 'Aguascalientes',
    'lat': 21.8920,
    'lng': -102.3350,
    'status': 'available',
    'rating': 4.6,
    'reviewCount': 44,
    'hours': '09:00 – 22:00',
    'phone': '+52 449 567 8901',
    'imageUrl': 'https://images.unsplash.com/photo-1721145320316-8b648447cd17',
    'semanticLabel':
        'EV charging station at a shopping mall entrance with multiple fast chargers and a silver SUV plugged in under bright lighting',
    'distanceKm': 6.3,
    'connectors': [
      {
        'type': 'ccs',
        'powerKw': 150.0,
        'priceMxn': 5.80,
        'available': 3,
        'total': 4,
      },
      {
        'type': 'type2',
        'powerKw': 22.0,
        'priceMxn': 4.20,
        'available': 2,
        'total': 3,
      },
    ],
    'reviews': [
      {
        'authorName': 'Patricia Sánchez',
        'rating': 5.0,
        'comment':
            'Perfecta ubicación en Galerías. Cargo mientras hago mis compras. Muy recomendable.',
        'date': '17 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_17ccbe713-1763299395214.png',
        'semanticLabel':
            'Young professional woman with straight dark hair in a business casual outfit smiling at camera',
      },
    ],
  },
  // ─── ZACATECAS ────────────────────────────────────────────────────────────
  {
    'id': 'zac-001',
    'name': 'VoltPoint Zacatecas Centro',
    'address': 'Av. González Ortega 450, Centro Histórico',
    'city': 'Zacatecas',
    'lat': 22.7709,
    'lng': -102.5832,
    'status': 'available',
    'rating': 4.5,
    'reviewCount': 14,
    'hours': '07:00 – 22:00',
    'phone': '+52 492 345 6789',
    'imageUrl': 'https://images.unsplash.com/photo-1721145320316-8b648447cd17',
    'semanticLabel':
        'EV charging station in a colonial Mexican city setting with stone buildings in background and an electric SUV plugged in',
    'distanceKm': 128.4,
    'connectors': [
      {
        'type': 'ccs',
        'powerKw': 75.0,
        'priceMxn': 5.40,
        'available': 2,
        'total': 2,
      },
      {
        'type': 'type2',
        'powerKw': 11.0,
        'priceMxn': 3.80,
        'available': 1,
        'total': 2,
      },
    ],
    'reviews': [
      {
        'authorName': 'Alejandra Reyes',
        'rating': 5.0,
        'comment':
            'Perfecta para turistas que visitan Zacatecas. Cargué mientras recorrí el centro histórico.',
        'date': '12 Mar 2026',
        'avatarUrl':
            'https://images.unsplash.com/photo-1670841062723-49d7a0692255',
        'semanticLabel':
            'Young woman with dark curly hair smiling in an outdoor setting with warm lighting',
      },
    ],
  },
  {
    'id': 'zac-002',
    'name': 'Galerías Zacatecas EV Point',
    'address': 'Blvd. Adolfo López Mateos 302, Galerías',
    'city': 'Zacatecas',
    'lat': 22.7750,
    'lng': -102.5790,
    'status': 'available',
    'rating': 4.3,
    'reviewCount': 11,
    'hours': '09:00 – 21:00',
    'phone': '+52 492 456 7890',
    'imageUrl':
        'https://images.unsplash.com/photo-1732194576414-5aa61dd8a4e0',
    'semanticLabel':
        'Modern electric vehicle charging station in a shopping center parking lot with clear signage and two vehicles charging',
    'distanceKm': 129.1,
    'connectors': [
      {
        'type': 'ccs',
        'powerKw': 100.0,
        'priceMxn': 5.60,
        'available': 1,
        'total': 2,
      },
      {
        'type': 'type2',
        'powerKw': 22.0,
        'priceMxn': 4.00,
        'available': 2,
        'total': 3,
      },
    ],
    'reviews': [
      {
        'authorName': 'Roberto Castillo',
        'rating': 4.0,
        'comment':
            'Buena estación en el mall. Funciona bien y el precio es razonable.',
        'date': '7 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_1e1ff5142-1763296939756.png',
        'semanticLabel':
            'Professional photo of a Latino man in his 40s wearing glasses and a button-down shirt',
      },
    ],
  },
  {
    'id': 'zac-003',
    'name': 'Carga Verde Zacatecas Norte',
    'address': 'Av. Tránsito Pesado 1200, Zacatecas Norte',
    'city': 'Zacatecas',
    'lat': 22.7890,
    'lng': -102.5700,
    'status': 'available',
    'rating': 4.1,
    'reviewCount': 8,
    'hours': '06:00 – 23:00',
    'phone': '+52 492 567 8901',
    'imageUrl':
        'https://images.unsplash.com/photo-1728651608650-62801f8f72fc',
    'semanticLabel':
        'Electric vehicle charging station on a highway service area with green branding and solar panels on the canopy roof',
    'distanceKm': 131.5,
    'connectors': [
      {
        'type': 'ccs',
        'powerKw': 50.0,
        'priceMxn': 5.20,
        'available': 2,
        'total': 2,
      },
    ],
    'reviews': [
      {
        'authorName': 'Gabriela Flores',
        'rating': 4.0,
        'comment': 'Ideal para paradas en carretera. Rápido y conveniente.',
        'date': '3 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_129249b07-1772098151028.png',
        'semanticLabel':
            'Young Mexican woman with long dark hair wearing casual clothing, smiling outdoors',
      },
    ],
  },
  // ─── SAN LUIS POTOSÍ ──────────────────────────────────────────────────────
  {
    'id': 'slp-001',
    'name': 'Tesla Supercharger Tangamanga',
    'address': 'Av. Industrias 400, Parque Tangamanga',
    'city': 'San Luis Potosí',
    'lat': 22.1565,
    'lng': -100.9855,
    'status': 'available',
    'rating': 4.9,
    'reviewCount': 67,
    'hours': '00:00 – 24:00',
    'phone': '+52 444 456 7890',
    'imageUrl': 'https://images.unsplash.com/photo-1694266475815-19ded81303fd',
    'semanticLabel':
        'Row of Tesla Supercharger stations with red Tesla logo, multiple vehicles charging simultaneously in a well-lit outdoor facility',
    'distanceKm': 195.7,
    'connectors': [
      {
        'type': 'tesla',
        'powerKw': 250.0,
        'priceMxn': 6.20,
        'available': 6,
        'total': 8,
      },
      {
        'type': 'ccs',
        'powerKw': 250.0,
        'priceMxn': 6.20,
        'available': 2,
        'total': 4,
      },
    ],
    'reviews': [
      {
        'authorName': 'Carlos Hernández',
        'rating': 5.0,
        'comment':
            'El mejor Supercharger de la región. V3 rapidísimo, de 10% a 80% en 22 minutos con mi Model Y.',
        'date': '18 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_1e1ff5142-1763296939756.png',
        'semanticLabel':
            'Professional photo of a Latino man in his 40s wearing glasses and a button-down shirt',
      },
      {
        'authorName': 'Sofía Gutiérrez',
        'rating': 5.0,
        'comment':
            'Siempre disponible, nunca he tenido que esperar. Área limpia y bien iluminada.',
        'date': '14 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_17ccbe713-1763299395214.png',
        'semanticLabel':
            'Young professional woman with straight dark hair in a business casual outfit smiling at camera',
      },
    ],
  },
  {
    'id': 'slp-002',
    'name': 'Carga Rápida Plaza San Luis',
    'address': 'Av. Venustiano Carranza 2345, Lomas',
    'city': 'San Luis Potosí',
    'lat': 22.1340,
    'lng': -100.9668,
    'status': 'outOfService',
    'rating': 3.1,
    'reviewCount': 9,
    'hours': '09:00 – 21:00',
    'phone': '+52 444 567 8901',
    'imageUrl':
        'https://img.rocket.new/generatedImages/rocket_gen_img_1afe99b16-1773336528360.png',
    'semanticLabel':
        'Electric vehicle charging station with orange out-of-service cone in front and maintenance tape across the connector',
    'distanceKm': 198.3,
    'connectors': [
      {
        'type': 'type2',
        'powerKw': 22.0,
        'priceMxn': 4.50,
        'available': 0,
        'total': 3,
      },
    ],
    'reviews': [
      {
        'authorName': 'Ernesto Lozano',
        'rating': 2.0,
        'comment':
            'Llevo 3 visitas y siempre está fuera de servicio. Necesitan dar mantenimiento urgente.',
        'date': '5 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_1803997d1-1763296466773.png',
        'semanticLabel':
            'Frustrated middle-aged man with salt and pepper beard wearing casual shirt outdoors',
      },
    ],
  },
  {
    'id': 'slp-003',
    'name': 'VoltPoint Plaza Tangamanga SLP',
    'address': 'Av. Salvador Nava Martínez 3000, Tangamanga',
    'city': 'San Luis Potosí',
    'lat': 22.1510,
    'lng': -100.9800,
    'status': 'available',
    'rating': 4.6,
    'reviewCount': 33,
    'hours': '07:00 – 22:00',
    'phone': '+52 444 678 9012',
    'imageUrl':
        'https://images.unsplash.com/photo-1696432373225-a4a5913d0118',
    'semanticLabel':
        'Modern EV charging station near a park with green surroundings, two fast chargers and a white electric sedan plugged in',
    'distanceKm': 196.4,
    'connectors': [
      {
        'type': 'ccs',
        'powerKw': 100.0,
        'priceMxn': 5.60,
        'available': 2,
        'total': 3,
      },
      {
        'type': 'type2',
        'powerKw': 22.0,
        'priceMxn': 4.00,
        'available': 1,
        'total': 2,
      },
    ],
    'reviews': [
      {
        'authorName': 'Mariana Ortiz',
        'rating': 5.0,
        'comment':
            'Excelente estación junto al parque. Cargo mientras paseo. Muy recomendable.',
        'date': '13 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_15bec0fb7-1773128070973.png',
        'semanticLabel':
            'Woman in her 30s with a ponytail working on a laptop, looking slightly frustrated',
      },
    ],
  },
  {
    'id': 'slp-004',
    'name': 'Electrolinera Centro SLP',
    'address': 'Calle Zaragoza 520, Centro Histórico',
    'city': 'San Luis Potosí',
    'lat': 22.1490,
    'lng': -100.9760,
    'status': 'occupied',
    'rating': 4.0,
    'reviewCount': 19,
    'hours': '08:00 – 21:00',
    'phone': '+52 444 789 0123',
    'imageUrl':
        'https://img.rocket.new/generatedImages/rocket_gen_img_1ed01e7c9-1768474137441.png',
    'semanticLabel':
        'Electric vehicle charging station in a historic city center with colonial architecture in the background and a blue EV charging',
    'distanceKm': 197.0,
    'connectors': [
      {
        'type': 'type2',
        'powerKw': 22.0,
        'priceMxn': 4.20,
        'available': 0,
        'total': 4,
      },
      {
        'type': 'ccs',
        'powerKw': 50.0,
        'priceMxn': 5.00,
        'available': 0,
        'total': 2,
      },
    ],
    'reviews': [
      {
        'authorName': 'Luis Medina',
        'rating': 4.0,
        'comment':
            'Buena ubicación en el centro. Siempre ocupada en horas pico pero vale la pena esperar.',
        'date': '11 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_164b0864a-1772341864114.png',
        'semanticLabel':
            'Middle-aged Mexican man with mustache wearing a polo shirt, photographed indoors',
      },
    ],
  },
  // ─── GUADALAJARA ──────────────────────────────────────────────────────────
  {
    'id': 'gdl-001',
    'name': 'VoltPoint Andares Guadalajara',
    'address': 'Blvd. Puerta de Hierro 4965, Zapopan',
    'city': 'Guadalajara',
    'lat': 20.7295,
    'lng': -103.4380,
    'status': 'available',
    'rating': 4.8,
    'reviewCount': 112,
    'hours': '07:00 – 23:00',
    'phone': '+52 33 6789 0123',
    'imageUrl':
        'https://img.rocket.new/generatedImages/rocket_gen_img_16ea6f6a1-1774030112358.png',
    'semanticLabel':
        'Premium electric vehicle charging station at a luxury shopping center with bright LED lighting, multiple fast chargers and a modern architectural canopy',
    'distanceKm': 247.1,
    'connectors': [
      {
        'type': 'ccs',
        'powerKw': 350.0,
        'priceMxn': 6.50,
        'available': 4,
        'total': 6,
      },
      {
        'type': 'tesla',
        'powerKw': 250.0,
        'priceMxn': 6.20,
        'available': 3,
        'total': 4,
      },
      {
        'type': 'chademo',
        'powerKw': 50.0,
        'priceMxn': 5.00,
        'available': 1,
        'total': 2,
      },
      {
        'type': 'type2',
        'powerKw': 22.0,
        'priceMxn': 4.20,
        'available': 2,
        'total': 4,
      },
    ],
    'reviews': [
      {
        'authorName': 'Daniela Vázquez',
        'rating': 5.0,
        'comment':
            'La mejor estación de Guadalajara sin duda. 350kW es increíble, cargué mi Porsche Taycan en 18 minutos.',
        'date': '19 Mar 2026',
        'avatarUrl':
            'https://images.unsplash.com/photo-1711824031162-4e762150c38b',
        'semanticLabel':
            'Stylish young woman with highlighted hair wearing sunglasses on a sunny day in a city setting',
      },
      {
        'authorName': 'Javier Sandoval',
        'rating': 5.0,
        'comment':
            'Perfecta ubicación dentro de Andares. Personal muy atento y la app funciona excelente.',
        'date': '17 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_182cbb743-1763294559045.png',
        'semanticLabel':
            'Confident young professional man with trimmed beard in casual business attire smiling outdoors',
      },
    ],
  },
  {
    'id': 'gdl-002',
    'name': 'Electrolinera WalMart Patria',
    'address': 'Av. Patria 1010, Zapopan',
    'city': 'Guadalajara',
    'lat': 20.7018,
    'lng': -103.4102,
    'status': 'maintenance',
    'rating': 3.8,
    'reviewCount': 27,
    'hours': '08:00 – 22:00',
    'phone': '+52 33 7890 1234',
    'imageUrl':
        'https://img.rocket.new/generatedImages/rocket_gen_img_18a7fc4e5-1772428550791.png',
    'semanticLabel':
        'Commercial EV charging station in a retail parking lot with yellow maintenance barriers and a technician working on the unit',
    'distanceKm': 251.6,
    'connectors': [
      {
        'type': 'ccs',
        'powerKw': 50.0,
        'priceMxn': 5.00,
        'available': 0,
        'total': 2,
      },
      {
        'type': 'type2',
        'powerKw': 11.0,
        'priceMxn': 3.60,
        'available': 0,
        'total': 3,
      },
    ],
    'reviews': [
      {
        'authorName': 'Lucía Ramírez',
        'rating': 3.0,
        'comment':
            'En mantenimiento desde hace semanas. Esperemos que quede mejor que antes.',
        'date': '1 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_15bec0fb7-1773128070973.png',
        'semanticLabel':
            'Woman in her 30s with a ponytail working on a laptop, looking slightly frustrated',
      },
    ],
  },
  {
    'id': 'gdl-003',
    'name': 'Carga Eléctrica Galerías',
    'address': 'Av. Vallarta 3959, Vallarta Poniente',
    'city': 'Guadalajara',
    'lat': 20.6767,
    'lng': -103.4024,
    'status': 'available',
    'rating': 4.4,
    'reviewCount': 53,
    'hours': '09:00 – 22:00',
    'phone': '+52 33 8901 2345',
    'imageUrl': 'https://images.unsplash.com/photo-1696432863005-9850685b27cf',
    'semanticLabel':
        'Modern electric vehicle charging station at a shopping mall entrance with green available status indicator and a silver sedan charging',
    'distanceKm': 256.4,
    'connectors': [
      {
        'type': 'ccs',
        'powerKw': 150.0,
        'priceMxn': 5.80,
        'available': 2,
        'total': 4,
      },
      {
        'type': 'type2',
        'powerKw': 22.0,
        'priceMxn': 4.20,
        'available': 3,
        'total': 4,
      },
    ],
    'reviews': [
      {
        'authorName': 'Andrés Fuentes',
        'rating': 4.0,
        'comment':
            'Buena estación, bien mantenida. Los 150kW son suficientes para la mayoría de coches.',
        'date': '16 Mar 2026',
        'avatarUrl':
            'https://images.unsplash.com/photo-1655882752624-7c01aa90fa27',
        'semanticLabel':
            'Young man with casual style, dark hair and beard smiling outdoors in natural light',
      },
    ],
  },
  {
    'id': 'gdl-004',
    'name': 'VoltPoint GDL Centro Histórico',
    'address': 'Av. Hidalgo 1200, Centro',
    'city': 'Guadalajara',
    'lat': 20.6597,
    'lng': -103.3496,
    'status': 'available',
    'rating': 4.5,
    'reviewCount': 41,
    'hours': '06:00 – 23:00',
    'phone': '+52 33 9012 3456',
    'imageUrl':
        'https://img.rocket.new/generatedImages/rocket_gen_img_1ed01e7c9-1768474137441.png',
    'semanticLabel':
        'Electric vehicle charging station in downtown Guadalajara with historic buildings in the background and multiple charging points',
    'distanceKm': 258.2,
    'connectors': [
      {
        'type': 'ccs',
        'powerKw': 100.0,
        'priceMxn': 5.60,
        'available': 2,
        'total': 4,
      },
      {
        'type': 'type2',
        'powerKw': 22.0,
        'priceMxn': 4.00,
        'available': 2,
        'total': 3,
      },
      {
        'type': 'chademo',
        'powerKw': 50.0,
        'priceMxn': 5.00,
        'available': 1,
        'total': 1,
      },
    ],
    'reviews': [
      {
        'authorName': 'Isabel Contreras',
        'rating': 5.0,
        'comment':
            'Excelente ubicación en el centro de GDL. Muy conveniente para turistas y locales.',
        'date': '18 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_114713e0c-1763295039795.png',
        'semanticLabel':
            'Professional headshot of Hispanic man in his 30s with short dark hair and friendly smile',
      },
    ],
  },
  {
    'id': 'gdl-005',
    'name': 'Supercharger Tesla Guadalajara',
    'address': 'Av. López Mateos Sur 2375, Chapalita',
    'city': 'Guadalajara',
    'lat': 20.6480,
    'lng': -103.4200,
    'status': 'available',
    'rating': 4.9,
    'reviewCount': 88,
    'hours': '00:00 – 24:00',
    'phone': '+52 33 0123 4567',
    'imageUrl': 'https://images.unsplash.com/photo-1629056970742-eb810a6f2a4c',
    'semanticLabel':
        'Tesla Supercharger V3 station with multiple stalls in a well-lit parking area, several Tesla vehicles charging simultaneously',
    'distanceKm': 260.5,
    'connectors': [
      {
        'type': 'tesla',
        'powerKw': 250.0,
        'priceMxn': 6.20,
        'available': 8,
        'total': 12,
      },
      {
        'type': 'ccs',
        'powerKw': 250.0,
        'priceMxn': 6.20,
        'available': 3,
        'total': 4,
      },
    ],
    'reviews': [
      {
        'authorName': 'Ricardo Peña',
        'rating': 5.0,
        'comment':
            'El Supercharger más grande de Jalisco. Nunca hay espera y la velocidad es impresionante.',
        'date': '20 Mar 2026',
        'avatarUrl':
            'https://img.rocket.new/generatedImages/rocket_gen_img_1803997d1-1763296466773.png',
        'semanticLabel':
            'Frustrated middle-aged man with salt and pepper beard wearing casual shirt outdoors',
      },
    ],
  },
];
