import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import 'config/agent_config.dart';
import 'config/properties.dart';
import 'localization/ui_strings.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  Lang _lang = Lang.es; // Default Spanish
  final ScrollController _scroll = ScrollController();
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();

  final _homeKey = GlobalKey();
  final _aboutKey = GlobalKey();
  final _servicesKey = GlobalKey();
  final _propertiesKey = GlobalKey();
  final _contactKey = GlobalKey();

  void _scrollTo(GlobalKey key) {
    final ctx = key.currentContext;
    if (ctx != null) {
      Scrollable.ensureVisible(
        ctx,
        duration: const Duration(milliseconds: 500),
        curve: Curves.easeInOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final ui = UIStrings(_lang);
    return MaterialApp(
      title: 'Real Estate',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF005C97)),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(fontWeight: FontWeight.w700),
          headlineMedium: TextStyle(fontWeight: FontWeight.w700),
          titleLarge: TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
      home: Scaffold(
        key: _scaffoldKey,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(64),
          child: Builder(builder: (context) {
            final isSmall = MediaQuery.of(context).size.width < 900;
            return AppBar(
              titleSpacing: isSmall ? 16 : 32,
              title: Text('${agentConfig.agentName} · ${ui.appTitle}'),
              actions: [
                if (!isSmall) ...[
                  _NavButton(label: ui.navHome, onTap: () => _scrollTo(_homeKey)),
                  _NavButton(label: ui.navAbout, onTap: () => _scrollTo(_aboutKey)),
                  _NavButton(label: ui.navServices, onTap: () => _scrollTo(_servicesKey)),
                  _NavButton(label: ui.navProperties, onTap: () => _scrollTo(_propertiesKey)),
                  _NavButton(label: ui.navContact, onTap: () => _scrollTo(_contactKey)),
                ],
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: OutlinedButton(
                    onPressed: () => setState(() {
                      _lang = _lang == Lang.en ? Lang.es : Lang.en;
                    }),
                    child: Text(ui.langToggle),
                  ),
                ),
                if (isSmall)
                  IconButton(
                    icon: const Icon(Icons.menu),
                    onPressed: () => _scaffoldKey.currentState?.openEndDrawer(),
                  ),
              ],
            );
          }),
        ),
        endDrawer: _DrawerMenu(
          ui: ui,
          onSelect: (key) {
            Navigator.of(context).pop();
            _scrollTo(key);
          },
          keys: {
            'home': _homeKey,
            'about': _aboutKey,
            'services': _servicesKey,
            'properties': _propertiesKey,
            'contact': _contactKey,
          },
        ),
        body: SingleChildScrollView(
          controller: _scroll,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              _HeroSection(key: _homeKey, ui: ui),
              _AboutSection(key: _aboutKey, ui: ui),
              _ServicesSection(key: _servicesKey, ui: ui),
              _PropertiesSection(key: _propertiesKey, ui: ui),
              _ContactSection(key: _contactKey, ui: ui),
              const SizedBox(height: 24),
              _Footer2(ui: ui),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  final String label;
  final VoidCallback onTap;
  const _NavButton({required this.label, required this.onTap});
  @override
  Widget build(BuildContext context) {
    return TextButton(onPressed: onTap, child: Text(label));
  }
}

class _DrawerMenu extends StatelessWidget {
  final UIStrings ui;
  final void Function(GlobalKey) onSelect;
  final Map<String, GlobalKey> keys;
  const _DrawerMenu({required this.ui, required this.onSelect, required this.keys});
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: SafeArea(
        child: ListView(
          children: [
            ListTile(title: Text(ui.navHome), onTap: () => onSelect(keys['home']!)),
            ListTile(title: Text(ui.navAbout), onTap: () => onSelect(keys['about']!)),
            ListTile(title: Text(ui.navServices), onTap: () => onSelect(keys['services']!)),
            ListTile(title: Text(ui.navProperties), onTap: () => onSelect(keys['properties']!)),
            ListTile(title: Text(ui.navContact), onTap: () => onSelect(keys['contact']!)),
          ],
        ),
      ),
    );
  }
}

class _HeroSection extends StatelessWidget {
  final UIStrings ui;
  const _HeroSection({super.key, required this.ui});
  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 900;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isSmall ? 16 : 48, vertical: 48),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Center(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 32),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(agentConfig.agentName,
                          style: Theme.of(context)
                              .textTheme
                              .headlineLarge
                              ?.copyWith(color: Colors.white, fontSize: isSmall ? 36 : 48)),
                      const SizedBox(height: 12),
                      Text(
                        ui.langToggle == 'EN' ? agentConfig.titleEs : agentConfig.titleEn,
                        // If toggle shows EN, current is ES
                        style: Theme.of(context)
                            .textTheme
                            .titleLarge
                            ?.copyWith(color: Colors.white70),
                      ),
                      const SizedBox(height: 24),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          FilledButton(
                            onPressed: () => _openUrl(agentConfig.whatsapp),
                            child: Text(ui.heroCta),
                          ),
                          OutlinedButton(
                            onPressed: () => _openUrl('mailto:${agentConfig.email}') ,
                            child: const Text('Email'),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
              if (!isSmall)
                Expanded(
                  child: AspectRatio(
                    aspectRatio: 4 / 3,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: Image.asset(agentConfig.heroImage, fit: BoxFit.cover),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class _AboutSection extends StatelessWidget {
  final UIStrings ui;
  const _AboutSection({super.key, required this.ui});
  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 900;
    final about = ui.langToggle == 'EN' ? agentConfig.aboutEs : agentConfig.aboutEn;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: isSmall ? 16 : 48, vertical: 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(ui.aboutTitle, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 16),
              Wrap(
                spacing: 24,
                runSpacing: 24,
                children: [
                  SizedBox(
                    width: isSmall ? double.infinity : 480,
                    child: Text(
                      about,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  SizedBox(
                    width: isSmall ? double.infinity : 520,
                    child: _ImageMosaic(paths: agentConfig.gallery.take(3).toList()),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ServicesSection extends StatelessWidget {
  final UIStrings ui;
  const _ServicesSection({super.key, required this.ui});
  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 900;
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(.2),
      padding: EdgeInsets.symmetric(horizontal: isSmall ? 16 : 48, vertical: 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1100),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(ui.servicesTitle, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 16),
              Wrap(
                spacing: 16,
                runSpacing: 16,
                children: [
                  _ServiceCard(icon: Icons.home_work, title: ui.servicesBuy),
                  _ServiceCard(icon: Icons.sell_outlined, title: ui.servicesSell),
                  _ServiceCard(icon: Icons.key, title: ui.servicesRent),
                  _ServiceCard(icon: Icons.support_agent, title: ui.servicesAdvice),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  final IconData icon; final String title;
  const _ServiceCard({required this.icon, required this.title});
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SizedBox(
      width: 240,
      child: Card(
        elevation: 0,
        color: scheme.surfaceContainerHighest,
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(icon, size: 28, color: scheme.primary),
              const SizedBox(height: 12),
              Text(title, style: Theme.of(context).textTheme.titleLarge),
              const SizedBox(height: 8),
              Text(
                '—',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PropertiesSection extends StatelessWidget {
  final UIStrings ui;
  const _PropertiesSection({super.key, required this.ui});
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final crossAxisCount = width < 700 ? 1 : (width < 1100 ? 2 : 3);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: width < 900 ? 16 : 48, vertical: 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(ui.featuredProperties, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 16),
              GridView.builder(
                shrinkWrap: true,
                itemCount: properties.length,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: crossAxisCount,
                  mainAxisSpacing: 16,
                  crossAxisSpacing: 16,
                  childAspectRatio: 4 / 3,
                ),
                itemBuilder: (_, i) => _PropertyCard(item: properties[i], ui: ui),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _PropertyCard extends StatelessWidget {
  final Property item; final UIStrings ui;
  const _PropertyCard({required this.item, required this.ui});
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final title = ui.langToggle == 'EN' ? item.titleEs : item.titleEn;
    return InkWell(
      onTap: () => showDialog(
        context: context,
        builder: (_) => _PropertyDialog(item: item, ui: ui),
      ),
      child: Card(
        clipBehavior: Clip.hardEdge,
        elevation: 1,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Stack(
                children: [
                  Positioned.fill(
                    child: Image.asset(item.images.first, fit: BoxFit.cover),
                  ),
                  Positioned(
                    left: 12,
                    bottom: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(.6),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(item.priceText, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 6),
                  Text(item.location, style: TextStyle(color: scheme.onSurfaceVariant)),
                  const SizedBox(height: 8),
                  Row(children: [
                    if (item.bedrooms != null) _Chip(text: '${item.bedrooms} ${ui.bedrooms}'),
                    if (item.bathrooms != null) const SizedBox(width: 8),
                    if (item.bathrooms != null) _Chip(text: '${item.bathrooms} ${ui.bathrooms}'),
                    if (item.areaM2 != null) const SizedBox(width: 8),
                    if (item.areaM2 != null) _Chip(text: '${item.areaM2} m²'),
                  ]),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text; const _Chip({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(999),
        color: Theme.of(context).colorScheme.surfaceContainerHighest,
      ),
      child: Text(text),
    );
  }
}

class _PropertyDialog extends StatefulWidget {
  final Property item; final UIStrings ui;
  const _PropertyDialog({required this.item, required this.ui});
  @override
  State<_PropertyDialog> createState() => _PropertyDialogState();
}

class _PropertyDialogState extends State<_PropertyDialog> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final title = widget.ui.langToggle == 'EN' ? widget.item.titleEs : widget.item.titleEn;
    final desc = widget.ui.langToggle == 'EN' ? widget.item.descriptionEs : widget.item.descriptionEn;
    final isSmall = MediaQuery.of(context).size.width < 900;
    return Dialog(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: isSmall ? 700 : 1000, maxHeight: 700),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: Text(title, style: Theme.of(context).textTheme.titleLarge)),
                  IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close))
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Stack(
                        children: [
                          Positioned.fill(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: Image.asset(widget.item.images[index], fit: BoxFit.cover),
                            ),
                          ),
                          Positioned(
                            left: 8,
                            top: 8,
                            child: _Badge(text: widget.item.priceText),
                          ),
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 8,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(widget.item.images.length, (i) => Container(
                                width: 8, height: 8, margin: const EdgeInsets.symmetric(horizontal: 4),
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: i == index ? Colors.white : Colors.white54,
                                ),
                              )),
                            ),
                          ),
                          Positioned(
                            left: 8,
                            top: 0,
                            bottom: 0,
                            child: Center(
                              child: IconButton(
                                icon: const Icon(Icons.chevron_left, size: 32, color: Colors.white),
                                onPressed: () => setState(() {
                                  index = (index - 1 + widget.item.images.length) % widget.item.images.length;
                                }),
                              ),
                            ),
                          ),
                          Positioned(
                            right: 8,
                            top: 0,
                            bottom: 0,
                            child: Center(
                              child: IconButton(
                                icon: const Icon(Icons.chevron_right, size: 32, color: Colors.white),
                                onPressed: () => setState(() {
                                  index = (index + 1) % widget.item.images.length;
                                }),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      flex: 2,
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(children: [
                              const Icon(Icons.place, size: 18), const SizedBox(width: 6), Text(widget.item.location)
                            ]),
                            const SizedBox(height: 12),
                            Text(desc),
                            const SizedBox(height: 12),
                            Wrap(spacing: 8, runSpacing: 8, children: [
                              if (widget.item.bedrooms != null) _Chip(text: '${widget.item.bedrooms} ${widget.ui.bedrooms}'),
                              if (widget.item.bathrooms != null) _Chip(text: '${widget.item.bathrooms} ${widget.ui.bathrooms}'),
                              if (widget.item.areaM2 != null) _Chip(text: '${widget.item.areaM2} m²'),
                            ]),
                            const SizedBox(height: 16),
                            FilledButton(
                              onPressed: () => _openUrl(agentConfig.whatsapp),
                              child: Text(widget.ui.heroCta),
                            )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String text; const _Badge({required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(color: Colors.black87, borderRadius: BorderRadius.circular(8)),
      child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
    );
  }
}

class _ContactSection extends StatelessWidget {
  final UIStrings ui; const _ContactSection({super.key, required this.ui});
  @override
  Widget build(BuildContext context) {
    final isSmall = MediaQuery.of(context).size.width < 900;
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest.withOpacity(.2),
      padding: EdgeInsets.symmetric(horizontal: isSmall ? 16 : 48, vertical: 56),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 900),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(ui.contactTitle, style: Theme.of(context).textTheme.headlineMedium),
              const SizedBox(height: 8),
              Text(ui.contactSubtitle),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  FilledButton.icon(
                    onPressed: () => _openUrl(agentConfig.whatsapp),
                    icon: const Icon(Icons.chat_bubble),
                    label: Text(ui.contactWhatsApp),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _openUrl('tel:${agentConfig.phone}') ,
                    icon: const Icon(Icons.phone),
                    label: Text(ui.contactPhone),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _openUrl('mailto:${agentConfig.email}') ,
                    icon: const Icon(Icons.email_outlined),
                    label: Text(ui.contactEmail),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Footer extends StatelessWidget {
  final UIStrings ui; const _Footer({required this.ui});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Center(
        child: Text('© ${DateTime.now().year} ${agentConfig.agentName} · ${ui.appTitle}')
      ),
    );
  }
}

class _Footer2 extends StatelessWidget {
  final UIStrings ui;
  const _Footer2({required this.ui});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
      child: Center(child: Text('Copyright ${DateTime.now().year} ${agentConfig.agentName} - ${ui.appTitle}')),
    );
  }
}

class _ImageMosaic extends StatelessWidget {
  final List<String> paths; const _ImageMosaic({required this.paths});
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      children: [
        Expanded(
          child: AspectRatio(
            aspectRatio: 4/3,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(paths.first, fit: BoxFit.cover),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Image.asset(paths[1 % paths.length], fit: BoxFit.cover),
                ),
              ),
              const SizedBox(height: 12),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: DecoratedBox(
                    decoration: BoxDecoration(color: scheme.surfaceContainerHighest),
                    child: Image.asset(paths[2 % paths.length], fit: BoxFit.cover),
                  ),
                ),
              ),
            ],
          ),
        )
      ],
    );
  }
}

Future<void> _openUrl(String url) async {
  final uri = Uri.parse(url);
  if (!await launchUrl(uri, mode: LaunchMode.platformDefault)) {
    // ignore: avoid_print
    print('Could not open url: $url');
  }
}
