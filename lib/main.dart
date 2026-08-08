import 'package:flutter/material.dart';

void main() {
  runApp(const AsicVlsiWorkshopApp());
}

class AsicVlsiWorkshopApp extends StatefulWidget {
  const AsicVlsiWorkshopApp({super.key});
  @override
  State<AsicVlsiWorkshopApp> createState() => _AsicVlsiWorkshopAppState();
}

class _AsicVlsiWorkshopAppState extends State<AsicVlsiWorkshopApp> {
  ThemeMode mode = ThemeMode.light;
  Locale locale = const Locale('en');

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ASIC VLSI Workshop',
      debugShowCheckedModeBanner: false,
      themeMode: mode,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      locale: locale,
      supportedLocales: const [Locale('en'), Locale('te'), Locale('hi')],
      home: WorkshopHome(
        onTheme: () => setState(() {
          mode = mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
        }),
        onLanguage: (l) => setState(() => locale = l),
      ),
    );
  }
}

class AppTheme {
  static ThemeData light = ThemeData(
    useMaterial3: true,
    fontFamily: 'Arial',
    scaffoldBackgroundColor: const Color(0xFFF7F8FC),
    colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF6747F5)),
    cardTheme: const CardThemeData(
      color: Colors.white,
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(14)),
        side: BorderSide(color: Color(0xFFE6E9F1)),
      ),
    ),
  );

  static ThemeData dark = ThemeData(
    useMaterial3: true,
    fontFamily: 'Arial',
    brightness: Brightness.dark,
    scaffoldBackgroundColor: const Color(0xFF07101F),
    colorScheme: ColorScheme.fromSeed(
      seedColor: const Color(0xFF8B6CFF),
      brightness: Brightness.dark,
    ),
    cardTheme: const CardThemeData(
      color: Color(0xFF0D1B32),
      elevation: 0,
      margin: EdgeInsets.zero,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.all(Radius.circular(14)),
        side: BorderSide(color: Color(0xFF21324F)),
      ),
    ),
  );
}

class Protocol {
  final String name, category, level, priority;
  const Protocol(this.name, this.category, this.level, this.priority);
}

const categories = <Map<String, String>>[
  {'name':'On-Chip / SoC Interconnect','count':'15','icon':'▣'},
  {'name':'Memory Protocols','count':'16','icon':'▤'},
  {'name':'Serial Communication','count':'8','icon':'⇄'},
  {'name':'High-Speed Serial','count':'10','icon':'◉'},
  {'name':'Networking / Ethernet','count':'17','icon':'⌘'},
  {'name':'Wireless Protocols','count':'12','icon':'⌁'},
  {'name':'Automotive Protocols','count':'9','icon':'▰'},
  {'name':'Industrial Protocols','count':'11','icon':'▥'},
  {'name':'Display / Multimedia','count':'10','icon':'▣'},
  {'name':'Camera / Sensor Interfaces','count':'9','icon':'◉'},
  {'name':'Audio Protocols','count':'7','icon':'♪'},
  {'name':'Debug / Trace Protocols','count':'9','icon':'⚙'},
  {'name':'Storage Protocols','count':'11','icon':'▤'},
  {'name':'Security / Trusted Interfaces','count':'8','icon':'◇'},
  {'name':'Chiplet / Die-to-Die','count':'7','icon':'▣'},
  {'name':'Clock / Reset / Power Mgmt','count':'7','icon':'◴'},
  {'name':'FPGA-Specific Interfaces','count':'10','icon':'▦'},
];

const protocols = <Protocol>[
  Protocol('AXI4','On-Chip / SoC Interconnect','Advanced','Very High'),
  Protocol('AXI4-Lite','On-Chip / SoC Interconnect','Intermediate','Very High'),
  Protocol('AXI4-Stream','On-Chip / SoC Interconnect','Advanced','Very High'),
  Protocol('AXI5','On-Chip / SoC Interconnect','Expert','High'),
  Protocol('ACE','On-Chip / SoC Interconnect','Expert','High'),
  Protocol('ACE-Lite','On-Chip / SoC Interconnect','Expert','High'),
  Protocol('CHI','On-Chip / SoC Interconnect','Expert','Very High'),
  Protocol('AHB','On-Chip / SoC Interconnect','Intermediate','High'),
  Protocol('APB','On-Chip / SoC Interconnect','Beginner','Very High'),
  Protocol('ATB','On-Chip / SoC Interconnect','Advanced','Medium'),
  Protocol('TileLink','On-Chip / SoC Interconnect','Advanced','High'),
  Protocol('Wishbone','On-Chip / SoC Interconnect','Intermediate','Medium'),
  Protocol('Avalon','On-Chip / SoC Interconnect','Intermediate','Medium'),
  Protocol('OCP','On-Chip / SoC Interconnect','Advanced','Medium'),
  Protocol('NoC','On-Chip / SoC Interconnect','Expert','High'),
  Protocol('DDR3','Memory Protocols','Advanced','High'),
  Protocol('DDR4','Memory Protocols','Advanced','Very High'),
  Protocol('DDR5','Memory Protocols','Expert','Very High'),
  Protocol('LPDDR4 / LPDDR4X','Memory Protocols','Advanced','High'),
  Protocol('LPDDR5 / LPDDR5X','Memory Protocols','Expert','Very High'),
  Protocol('HBM2 / HBM2E','Memory Protocols','Expert','Very High'),
  Protocol('HBM3 / HBM3E','Memory Protocols','Expert','Very High'),
  Protocol('GDDR6','Memory Protocols','Advanced','High'),
  Protocol('SRAM Interface','Memory Protocols','Beginner','Medium'),
  Protocol('NAND Flash','Memory Protocols','Intermediate','Medium'),
  Protocol('NOR Flash','Memory Protocols','Intermediate','Medium'),
  Protocol('eMMC','Memory Protocols','Intermediate','Medium'),
  Protocol('UFS','Memory Protocols','Advanced','High'),
  Protocol('SD / SDIO','Memory Protocols','Intermediate','Medium'),
  Protocol('UART','Serial Communication','Beginner','High'),
  Protocol('USART','Serial Communication','Beginner','Medium'),
  Protocol('SPI','Serial Communication','Beginner','High'),
  Protocol('QSPI','Serial Communication','Intermediate','High'),
  Protocol('I²C','Serial Communication','Beginner','High'),
  Protocol('I3C','Serial Communication','Intermediate','High'),
  Protocol('Microwire','Serial Communication','Beginner','Low'),
  Protocol('1-Wire','Serial Communication','Beginner','Low'),
  Protocol('PCIe','High-Speed Serial','Expert','Very High'),
  Protocol('USB 2.0','High-Speed Serial','Intermediate','High'),
  Protocol('USB 3.x','High-Speed Serial','Advanced','Very High'),
  Protocol('USB4','High-Speed Serial','Expert','Very High'),
  Protocol('Thunderbolt','High-Speed Serial','Expert','High'),
  Protocol('SATA','High-Speed Serial','Advanced','High'),
  Protocol('SAS','High-Speed Serial','Advanced','High'),
  Protocol('NVMe','High-Speed Serial','Expert','Very High'),
  Protocol('RapidIO','High-Speed Serial','Advanced','Medium'),
  Protocol('CXL','High-Speed Serial','Expert','Very High'),
  Protocol('Ethernet','Networking / Ethernet','Intermediate','High'),
  Protocol('10GbE','Networking / Ethernet','Advanced','Very High'),
  Protocol('25GbE','Networking / Ethernet','Advanced','High'),
  Protocol('100GbE','Networking / Ethernet','Expert','Very High'),
  Protocol('400GbE','Networking / Ethernet','Expert','Very High'),
  Protocol('800GbE','Networking / Ethernet','Expert','Very High'),
  Protocol('MII / RMII / GMII','Networking / Ethernet','Intermediate','Medium'),
  Protocol('RGMII / SGMII','Networking / Ethernet','Advanced','High'),
  Protocol('XGMII / XAUI','Networking / Ethernet','Advanced','High'),
  Protocol('Bluetooth / BLE','Wireless Protocols','Intermediate','Medium'),
  Protocol('Wi-Fi','Wireless Protocols','Advanced','High'),
  Protocol('Zigbee','Wireless Protocols','Intermediate','Medium'),
  Protocol('Thread','Wireless Protocols','Intermediate','Medium'),
  Protocol('NFC','Wireless Protocols','Intermediate','Medium'),
  Protocol('UWB','Wireless Protocols','Advanced','High'),
  Protocol('LoRa / LoRaWAN','Wireless Protocols','Intermediate','Medium'),
  Protocol('5G NR','Wireless Protocols','Expert','High'),
  Protocol('LTE','Wireless Protocols','Expert','High'),
  Protocol('NB-IoT','Wireless Protocols','Advanced','Medium'),
  Protocol('GNSS','Wireless Protocols','Advanced','Medium'),
  Protocol('CAN','Automotive Protocols','Intermediate','High'),
  Protocol('CAN FD','Automotive Protocols','Advanced','High'),
  Protocol('LIN','Automotive Protocols','Beginner','Medium'),
  Protocol('FlexRay','Automotive Protocols','Advanced','High'),
  Protocol('Automotive Ethernet','Automotive Protocols','Advanced','High'),
  Protocol('SOME/IP','Automotive Protocols','Advanced','High'),
  Protocol('DoIP','Automotive Protocols','Advanced','Medium'),
  Protocol('SENT','Automotive Protocols','Intermediate','Medium'),
  Protocol('PSI5','Automotive Protocols','Intermediate','Medium'),
  Protocol('Modbus','Industrial Protocols','Beginner','Medium'),
  Protocol('PROFIBUS','Industrial Protocols','Intermediate','Medium'),
  Protocol('PROFINET','Industrial Protocols','Advanced','High'),
  Protocol('EtherCAT','Industrial Protocols','Advanced','High'),
  Protocol('EtherNet/IP','Industrial Protocols','Advanced','High'),
  Protocol('OPC UA','Industrial Protocols','Advanced','Medium'),
  Protocol('HART','Industrial Protocols','Intermediate','Medium'),
  Protocol('RS-232','Industrial Protocols','Beginner','Medium'),
  Protocol('RS-422','Industrial Protocols','Beginner','Medium'),
  Protocol('RS-485','Industrial Protocols','Beginner','Medium'),
  Protocol('HDMI','Display / Multimedia','Advanced','High'),
  Protocol('DisplayPort','Display / Multimedia','Advanced','High'),
  Protocol('MIPI DSI','Display / Multimedia','Advanced','High'),
  Protocol('MIPI CSI-2','Display / Multimedia','Advanced','Very High'),
  Protocol('MIPI C-PHY','Display / Multimedia','Expert','High'),
  Protocol('MIPI D-PHY','Display / Multimedia','Advanced','High'),
  Protocol('LVDS','Display / Multimedia','Intermediate','Medium'),
  Protocol('eDP','Display / Multimedia','Advanced','High'),
  Protocol('VGA','Display / Multimedia','Beginner','Low'),
  Protocol('SDI','Display / Multimedia','Advanced','Medium'),
  Protocol('MIPI CSI-3','Camera / Sensor Interfaces','Advanced','High'),
  Protocol('Parallel Camera Interface','Camera / Sensor Interfaces','Intermediate','Medium'),
  Protocol('SLVS-EC','Camera / Sensor Interfaces','Expert','High'),
  Protocol('I²C / SPI / I3C Sensors','Camera / Sensor Interfaces','Intermediate','High'),
  Protocol('I²S','Audio Protocols','Beginner','Medium'),
  Protocol('TDM','Audio Protocols','Intermediate','Medium'),
  Protocol('PDM','Audio Protocols','Intermediate','Medium'),
  Protocol('PCM','Audio Protocols','Beginner','Medium'),
  Protocol('SoundWire','Audio Protocols','Advanced','High'),
  Protocol('SLIMbus','Audio Protocols','Advanced','High'),
  Protocol('JTAG','Debug / Trace Protocols','Intermediate','High'),
  Protocol('IEEE 1149.1','Debug / Trace Protocols','Intermediate','High'),
  Protocol('SWD','Debug / Trace Protocols','Intermediate','High'),
  Protocol('SWO','Debug / Trace Protocols','Intermediate','Medium'),
  Protocol('ARM CoreSight','Debug / Trace Protocols','Advanced','High'),
  Protocol('ETM','Debug / Trace Protocols','Advanced','High'),
  Protocol('STM','Debug / Trace Protocols','Advanced','Medium'),
  Protocol('Nexus','Debug / Trace Protocols','Advanced','Medium'),
  Protocol('RISC-V Debug Specification','Debug / Trace Protocols','Advanced','High'),
  Protocol('AHCI','Storage Protocols','Advanced','High'),
  Protocol('ONFI','Storage Protocols','Advanced','High'),
  Protocol('Toggle NAND','Storage Protocols','Advanced','High'),
  Protocol('TPM Interface','Security / Trusted Interfaces','Advanced','High'),
  Protocol('SPI TPM','Security / Trusted Interfaces','Intermediate','High'),
  Protocol('I²C TPM','Security / Trusted Interfaces','Intermediate','High'),
  Protocol('TCG Protocols','Security / Trusted Interfaces','Advanced','High'),
  Protocol('Secure Boot Interfaces','Security / Trusted Interfaces','Advanced','High'),
  Protocol('Arm TrustZone Interfaces','Security / Trusted Interfaces','Expert','High'),
  Protocol('RISC-V PMP','Security / Trusted Interfaces','Advanced','High'),
  Protocol('CXL Security','Security / Trusted Interfaces','Expert','High'),
  Protocol('UCIe','Chiplet / Die-to-Die','Expert','Very High'),
  Protocol('BoW','Chiplet / Die-to-Die','Expert','High'),
  Protocol('AIB','Chiplet / Die-to-Die','Expert','High'),
  Protocol('Die-to-Die PHY','Chiplet / Die-to-Die','Expert','High'),
  Protocol('CCIX','Chiplet / Die-to-Die','Expert','High'),
  Protocol('OpenHBI','Chiplet / Die-to-Die','Expert','High'),
  Protocol('PMBus','Clock / Reset / Power Mgmt','Intermediate','High'),
  Protocol('PSMI','Clock / Reset / Power Mgmt','Advanced','High'),
  Protocol('APB Power Control','Clock / Reset / Power Mgmt','Intermediate','High'),
  Protocol('Clock Control Interface','Clock / Reset / Power Mgmt','Advanced','High'),
  Protocol('Reset Control Interface','Clock / Reset / Power Mgmt','Intermediate','High'),
  Protocol('UPF Power Intent','Clock / Reset / Power Mgmt','Advanced','Very High'),
  Protocol('AXI DMA','FPGA-Specific Interfaces','Intermediate','High'),
  Protocol('AXI GPIO','FPGA-Specific Interfaces','Beginner','Medium'),
  Protocol('AXI UART','FPGA-Specific Interfaces','Beginner','High'),
  Protocol('AXI Ethernet','FPGA-Specific Interfaces','Advanced','High'),
  Protocol('Avalon-MM','FPGA-Specific Interfaces','Intermediate','Medium'),
  Protocol('Avalon-ST','FPGA-Specific Interfaces','Intermediate','Medium'),
];

const priorities = [
  ['AXI4 / AXI4-Lite / AXI-Stream','Very High'],['APB','Very High'],['AHB','High'],
  ['PCIe','Very High'],['DDR','Very High'],['I²C / I3C','High'],['SPI / QSPI','High'],
  ['UART','High'],['Ethernet','Very High'],['JTAG','High'],['MIPI','High'],
  ['CAN / CAN-FD','High'],['UCIe','Very High'],['CXL','Very High'],['TileLink','High'],['CHI / ACE','High']
];

const learningPath = ['APB','UART','SPI','I²C','AXI-Lite','AXI4','AXI-Stream','AHB','PCIe','DDR','Ethernet','USB','JTAG','CXL/UCIe'];

class WorkshopHome extends StatefulWidget {
  final VoidCallback onTheme;
  final ValueChanged<Locale> onLanguage;
  const WorkshopHome({super.key, required this.onTheme, required this.onLanguage});
  @override
  State<WorkshopHome> createState() => _WorkshopHomeState();
}

class _WorkshopHomeState extends State<WorkshopHome> {
  final search = TextEditingController();
  String filter = 'All';
  String? selectedCategory;

  List<Protocol> get filtered {
    final q = search.text.toLowerCase();
    return protocols.where((p) {
      final categoryOk = selectedCategory == null || p.category == selectedCategory;
      final qOk = q.isEmpty || p.name.toLowerCase().contains(q) || p.category.toLowerCase().contains(q);
      return categoryOk && qOk;
    }).toList();
  }

  void selectCategory(String category) {
    setState(() {
      selectedCategory = category;
      filter = category;
      search.clear();
    });
    _showProtocolList(category);
  }

  void _showProtocolList(String category) {
    final items = protocols.where((p) => p.category == category).toList();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => DraggableScrollableSheet(
        expand: false,
        initialChildSize: .72,
        maxChildSize: .95,
        builder: (_, controller) => ListView(
          controller: controller,
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 30),
          children: [
            Text(category, style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800)),
            const SizedBox(height: 6),
            Text('${items.length} protocols'),
            const SizedBox(height: 14),
            ...items.map((p) => ProtocolTile(protocol: p, onTap: () => _openDetail(p))),
          ],
        ),
      ),
    );
  }

  void _openDetail(Protocol p) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProtocolDetail(protocol: p)));
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final mobile = width < 850;
    return Scaffold(
      appBar: mobile ? MobileAppBar(onTheme: widget.onTheme, onLanguage: widget.onLanguage) : null,
      drawer: mobile ? const WorkshopDrawer() : null,
      body: Row(
        children: [
          if (!mobile) const WorkshopSidebar(),
          Expanded(
            child: CustomScrollView(
              slivers: [
                if (!mobile) SliverToBoxAdapter(child: DesktopTopBar(onTheme: widget.onTheme, onLanguage: widget.onLanguage)),
                SliverToBoxAdapter(child: _Hero(search: search, onChanged: (_) => setState(() {}))),
                SliverToBoxAdapter(child: _MainContent(
                  categories: categories,
                  selectedCategory: selectedCategory,
                  onCategory: selectCategory,
                  priorities: priorities,
                  learningPath: learningPath,
                )),
                SliverToBoxAdapter(child: _Explorer(
                  protocols: filtered,
                  onOpen: _openDetail,
                )),
                const SliverToBoxAdapter(child: WorkshopFooter()),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class DesktopTopBar extends StatelessWidget {
  final VoidCallback onTheme;
  final ValueChanged<Locale> onLanguage;
  const DesktopTopBar({super.key, required this.onTheme, required this.onLanguage});
  @override
  Widget build(BuildContext context) => Container(
    height: 70, color: const Color(0xFF050E21),
    padding: const EdgeInsets.symmetric(horizontal: 22),
    child: Row(children: [
      const Brand(),
      const SizedBox(width: 35),
      ...['Home','Protocols','Workshops','Learning Path','Verification Lab','Resources','About Us'].map((x) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10),
        child: Text(x, style: const TextStyle(color: Colors.white, fontSize: 12)),
      )),
      const Spacer(),
      DropdownButtonHideUnderline(child: DropdownButton<Locale>(
        value: Localizations.localeOf(context),
        dropdownColor: const Color(0xFF0D1B35),
        style: const TextStyle(color: Colors.white, fontSize: 12),
        items: const [DropdownMenuItem(value: Locale('en'), child: Text('EN')), DropdownMenuItem(value: Locale('te'), child: Text('తెలుగు')), DropdownMenuItem(value: Locale('hi'), child: Text('हिन्दी'))],
        onChanged: (v) { if (v != null) onLanguage(v); },
      )),
      IconButton(onPressed: onTheme, icon: const Icon(Icons.dark_mode_outlined, color: Colors.white)),
      FilledButton(onPressed: () => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Login can be connected to Firebase/Supabase later.'))), child: const Text('Login / Sign Up')),
    ]),
  );
}

class MobileAppBar extends StatelessWidget implements PreferredSizeWidget {
  final VoidCallback onTheme;
  final ValueChanged<Locale> onLanguage;
  const MobileAppBar({super.key, required this.onTheme, required this.onLanguage});
  @override
  Size get preferredSize => const Size.fromHeight(64);
  @override
  Widget build(BuildContext context) => AppBar(
    backgroundColor: const Color(0xFF050E21), foregroundColor: Colors.white,
    title: const Brand(), actions: [
      IconButton(onPressed: onTheme, icon: const Icon(Icons.dark_mode_outlined)),
      PopupMenuButton<String>(onSelected: (v) => onLanguage(Locale(v)), itemBuilder: (_) => const [
        PopupMenuItem(value:'en', child: Text('English')), PopupMenuItem(value:'te', child: Text('తెలుగు')), PopupMenuItem(value:'hi', child: Text('हिन्दी'))
      ])
    ],
  );
}

class Brand extends StatelessWidget {
  const Brand({super.key});
  @override
  Widget build(BuildContext context) => const Row(children: [
    Icon(Icons.memory_rounded, color: Colors.white, size: 30),
    SizedBox(width: 8),
    Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
      Text('ASIC VLSI', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 16)),
      Text('WORKSHOP', style: TextStyle(color: Color(0xFFD6DBEA), fontSize: 8, letterSpacing: 2)),
    ])
  ]);
}

class WorkshopSidebar extends StatelessWidget {
  const WorkshopSidebar({super.key});
  @override
  Widget build(BuildContext context) => Container(
    width: 225, color: const Color(0xFF091A36),
    child: SafeArea(child: ListView(padding: const EdgeInsets.fromLTRB(14, 25, 14, 20), children: [
      const Brand(),
      const SizedBox(height: 30),
      const SideLabel('BROWSE'),
      const SideLink(Icons.grid_view_rounded,'Protocol Library',active:true),
      const SideLink(Icons.apps,'All Protocols'),
      const SideLink(Icons.favorite_border,'My Learning'),
      const SideLink(Icons.bookmark_border,'Favorites'),
      const SideLink(Icons.route,'Roadmap'),
      const SideLabel('LAB & PRACTICE'),
      const SideLink(Icons.science_outlined,'Labs & Projects'),
      const SideLink(Icons.verified_outlined,'Verification Examples'),
      const SideLabel('RESOURCES'),
      const SideLink(Icons.quiz_outlined,'Interview Prep'),
      const SideLink(Icons.description_outlined,'Cheat Sheets'),
      const SideLink(Icons.menu_book_outlined,'Glossary'),
      SizedBox(height: 30, child: Container()),
      Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: const Color(0xFF0B1A35), border: Border.all(color: const Color(0xFF2B4166)), borderRadius: BorderRadius.circular(14)), child: const Column(children: [
        Text('Track Your Progress', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        SizedBox(height: 14), SizedBox(width: 70,height:70, child: Stack(alignment: Alignment.center, children: [CircularProgressIndicator(value:.68, strokeWidth:7, color: Color(0xFF18C58D), backgroundColor: Color(0xFF263D5D)), Text('68%', style: TextStyle(color: Colors.white,fontWeight: FontWeight.w800))])),
        SizedBox(height:8), Text('Keep Learning! 🚀', style: TextStyle(color: Color(0xFFCBD5E1),fontSize:11)),
      ])),
    ])),
  );
}

class WorkshopDrawer extends StatelessWidget {
  const WorkshopDrawer({super.key});
  @override
  Widget build(BuildContext context) => Drawer(
    backgroundColor: const Color(0xFF091A36),
    child: ListView(children: [
      const DrawerHeader(child: Brand()),
      for (final x in ['Protocol Library','All Protocols','My Learning','Favorites','Roadmap','Labs & Projects','Verification Examples','Interview Prep','Cheat Sheets','Glossary'])
        ListTile(leading: const Icon(Icons.chevron_right,color: Colors.white70), title: Text(x,style: const TextStyle(color: Colors.white)), onTap: ()=>Navigator.pop(context))
    ]),
  );
}

class SideLabel extends StatelessWidget {
  final String text; const SideLabel(this.text,{super.key});
  @override Widget build(BuildContext context)=>Padding(padding: const EdgeInsets.fromLTRB(9,12,9,5), child: Text(text,style: const TextStyle(color: Color(0xFF7483A0),fontSize:9,letterSpacing:1.4)));
}
class SideLink extends StatelessWidget {
  final IconData icon; final String text; final bool active;
  const SideLink(this.icon,this.text,{this.active=false,super.key});
  @override Widget build(BuildContext context)=>Container(
    margin: const EdgeInsets.symmetric(vertical:2), decoration: BoxDecoration(color: active?const Color(0xFF172A4C):Colors.transparent,borderRadius: BorderRadius.circular(8)),
    child: ListTile(dense:true, leading: Icon(icon,color: active?const Color(0xFFFFD02F):Colors.white70,size:18), title: Text(text,style: TextStyle(color: active?const Color(0xFFFFD02F):const Color(0xFFD9E3F2),fontSize:12)), onTap: (){}),
  );
}

class _Hero extends StatelessWidget {
  final TextEditingController search; final ValueChanged<String> onChanged;
  const _Hero({required this.search,required this.onChanged});
  @override
  Widget build(BuildContext context)=>Container(
    padding: const EdgeInsets.fromLTRB(40,45,40,35),
    decoration: const BoxDecoration(gradient: LinearGradient(colors:[Color(0xFFFFFFFF),Color(0xFFF0EEFF),Color(0xFFF7F8FC)])),
    child: LayoutBuilder(builder: (context,c)=>Row(children:[
      Expanded(flex:3, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
        const Text('ASIC / SOC / FPGA LEARNING PLATFORM',style: TextStyle(color:Color(0xFF6747F5),fontSize:10,fontWeight:FontWeight.w800,letterSpacing:1.4)),
        const SizedBox(height:8),
        RichText(text: const TextSpan(style: TextStyle(fontSize:48,fontWeight:FontWeight.w800,color:Color(0xFF10172B),height:1.05),children:[TextSpan(text:'Protocol '),TextSpan(text:'Library',style:TextStyle(color:Color(0xFF6747F5)))])),
        const SizedBox(height:10),
        const Text('Master industry-standard digital protocols.',style:TextStyle(fontSize:18,fontWeight:FontWeight.w700)),
        const SizedBox(height:8),
        const Text('Learn from fundamentals to advanced verification with architecture, signals, timing, RTL, SVA, UVM and interview preparation.',style:TextStyle(color:Color(0xFF59647A),fontSize:13)),
        const SizedBox(height:22),
        TextField(controller: search,onChanged:onChanged,decoration: InputDecoration(hintText:'Search protocols... e.g. AXI4, PCIe, UART',prefixIcon:const Icon(Icons.search),suffixIcon:IconButton(icon:const Icon(Icons.close),onPressed:()=>search.clear()),filled:true,fillColor:Colors.white,border:OutlineInputBorder(borderRadius:BorderRadius.circular(11),borderSide:const BorderSide(color:Color(0xFFDCE1EC))))),
      ])),
      if(c.maxWidth>700) Expanded(child: Center(child: Container(width:180,height:150,decoration:BoxDecoration(color:const Color(0xFF151D3A),borderRadius:BorderRadius.circular(18),boxShadow:[BoxShadow(color:const Color(0xFF7B5AF2).withOpacity(.3),blurRadius:35,spreadRadius:8)]),child: const Center(child:Text('ASIC',style:TextStyle(color:Colors.white,fontWeight:FontWeight.w800,fontSize:22)))))),
    ])),
  );
}

class _MainContent extends StatelessWidget {
  final List<Map<String,String>> categories; final String? selectedCategory; final ValueChanged<String> onCategory; final List<List<String>> priorities; final List<String> learningPath;
  const _MainContent({required this.categories,required this.selectedCategory,required this.onCategory,required this.priorities,required this.learningPath});
  @override
  Widget build(BuildContext context)=>Padding(
    padding: const EdgeInsets.all(28),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children:[
      const SectionTitle('EXPLORE','Protocol Categories'),
      LayoutBuilder(builder:(context,c){
        final count=c.maxWidth>1100?4:c.maxWidth>700?3:2;
        return GridView.builder(shrinkWrap:true,physics:const NeverScrollableScrollPhysics(),itemCount:categories.length,gridDelegate:SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount:count,crossAxisSpacing:10,mainAxisSpacing:10,childAspectRatio:2.5),itemBuilder:(context,i){
          final x=categories[i]; return InkWell(onTap:()=>onCategory(x['name']!),borderRadius:BorderRadius.circular(12),child: Card(child: Padding(padding:const EdgeInsets.all(12),child:Row(children:[
            Container(width:40,height:40,decoration:BoxDecoration(color:const Color(0xFFEEE9FF),borderRadius:BorderRadius.circular(10)),child:Center(child:Text(x['icon']!,style:const TextStyle(color:Color(0xFF6547EC),fontSize:20)))),
            const SizedBox(width:10),Expanded(child:Column(mainAxisAlignment:MainAxisAlignment.center,crossAxisAlignment:CrossAxisAlignment.start,children:[Text(x['name']!,style:const TextStyle(fontSize:12,fontWeight:FontWeight.w700),maxLines:2),Text('${x['count']} Protocols',style:const TextStyle(fontSize:10,color:Color(0xFF70798B)))]))
          ]))));
        });
      }),
      const SizedBox(height:20),
      Card(child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const SectionTitle('CAREER FOCUS','Most Important for ASIC Verification'),
        Wrap(spacing:8,runSpacing:8,children:priorities.map((p)=>Chip(label:Text('${p[0]} · ${p[1]}',style:const TextStyle(fontSize:10)),avatar:const Icon(Icons.bolt,size:14,color:Color(0xFF6747F5)))).toList())
      ]))),
      const SizedBox(height:20),
      Card(child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
        const SectionTitle('RECOMMENDED','Learning Path for ASIC Verification'),
        SingleChildScrollView(scrollDirection:Axis.horizontal,child:Row(children:learningPath.asMap().entries.map((e)=>Row(children:[
          Container(width:42,height:42,decoration:BoxDecoration(color:e.key<4?const Color(0xFF18A777):e.key<8?const Color(0xFFF4B51D):const Color(0xFF7952DC),shape:BoxShape.circle),child:Center(child:Text('${e.key+1}',style:const TextStyle(color:Colors.white,fontWeight:FontWeight.w800,fontSize:11)))),
          Padding(padding:const EdgeInsets.symmetric(horizontal:5),child:Text(e.value,style:const TextStyle(fontSize:9,fontWeight:FontWeight.w600))),
          if(e.key<learningPath.length-1) const Text('→',style:TextStyle(color:Colors.grey))
        ])).toList())),
        const SizedBox(height:12), const Text('Beginner → Intermediate → Advanced → Expert / Emerging',style:TextStyle(fontSize:10,color:Colors.grey))
      ]))),
      const SizedBox(height:20),
      LayoutBuilder(builder:(context,c)=>c.maxWidth>850?Row(children:[
        Expanded(child:Card(child:const Padding(padding:EdgeInsets.all(20),child:BenefitList()))),
        const SizedBox(width:18),Expanded(child:Card(child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Your Workshop Roadmap',style:TextStyle(fontSize:18,fontWeight:FontWeight.w800)),const SizedBox(height:15),Text('RTL → SystemVerilog → SVA → UVM → Protocol DV → SoC Verification',style:TextStyle(fontSize:13)),const SizedBox(height:15),LinearProgressIndicator(value:.68,minHeight:8,borderRadius:BorderRadius.circular(10))]))))
      ]):const Card(child:Padding(padding:EdgeInsets.all(20),child:BenefitList())))
    ]),
  );
}

class SectionTitle extends StatelessWidget {
  final String eyebrow,title; const SectionTitle(this.eyebrow,this.title,{super.key});
  @override Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.only(bottom:14),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(eyebrow,style:const TextStyle(color:Color(0xFF6747F5),fontSize:9,fontWeight:FontWeight.w800,letterSpacing:1.4)),const SizedBox(height:3),Text(title,style:const TextStyle(fontSize:19,fontWeight:FontWeight.w800))]));
}
class BenefitList extends StatelessWidget {
  const BenefitList({super.key});
  @override Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[const Text('Why Learn With Us?',style:TextStyle(fontSize:18,fontWeight:FontWeight.w800)),const SizedBox(height:10),...['Industry-standard protocol content','Hands-on RTL, SVA & UVM labs','Functional coverage & scoreboard examples','Protocol violation debugging','Interview questions & projects','Beginner-to-advanced roadmap'].map((x)=>Padding(padding:const EdgeInsets.symmetric(vertical:4),child:Row(children:[const Icon(Icons.check_circle,color:Color(0xFF18A777),size:16),const SizedBox(width:8),Expanded(child:Text(x,style:const TextStyle(fontSize:11)))])))]);
}

class _Explorer extends StatelessWidget {
  final List<Protocol> protocols; final ValueChanged<Protocol> onOpen;
  const _Explorer({required this.protocols,required this.onOpen});
  @override
  Widget build(BuildContext context)=>Padding(padding:const EdgeInsets.fromLTRB(28,0,28,28),child:Card(child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    const SectionTitle('PROTOCOL EXPLORER','Browse All Protocols'),
    Text('${protocols.length} protocols',style:const TextStyle(color:Colors.grey,fontSize:11)),
    const SizedBox(height:10),
    SizedBox(height:520,child:ListView.separated(itemCount:protocols.length,itemBuilder:(context,i)=>ProtocolTile(protocol:protocols[i],onTap:()=>onOpen(protocols[i])),separatorBuilder:(_,__)=>const Divider(height:1)))
  ])));
}

class ProtocolTile extends StatelessWidget {
  final Protocol protocol; final VoidCallback onTap;
  const ProtocolTile({super.key,required this.protocol,required this.onTap});
  @override
  Widget build(BuildContext context)=>ListTile(
    contentPadding:const EdgeInsets.symmetric(horizontal:6,vertical:2),
    leading:CircleAvatar(backgroundColor:const Color(0xFFEEE9FF),child:Text(protocol.name.substring(0,1),style:const TextStyle(color:Color(0xFF6747F5),fontWeight:FontWeight.w800))),
    title:Text(protocol.name,style:const TextStyle(fontSize:12,fontWeight:FontWeight.w700)),
    subtitle:Text('${protocol.category}  •  ${protocol.level}',style:const TextStyle(fontSize:10)),
    trailing:FilledButton.tonal(onPressed:onTap,child:const Text('Learn →',style:TextStyle(fontSize:10))),
  );
}

class ProtocolDetail extends StatelessWidget {
  final Protocol protocol;
  const ProtocolDetail({super.key,required this.protocol});
  @override
  Widget build(BuildContext context)=>Scaffold(
    appBar:AppBar(title:Text(protocol.name),actions:[IconButton(onPressed:()=>Navigator.pop(context),icon:const Icon(Icons.close))]),
    body:SingleChildScrollView(padding:const EdgeInsets.all(24),child:Center(child:ConstrainedBox(constraints:const BoxConstraints(maxWidth:1050),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
      Text(protocol.category,style:const TextStyle(color:Color(0xFF6747F5),fontSize:11,fontWeight:FontWeight.w800,letterSpacing:1.2)),
      const SizedBox(height:5),Text('${protocol.name} Protocol',style:const TextStyle(fontSize:34,fontWeight:FontWeight.w800)),
      const SizedBox(height:10),Text('Level: ${protocol.level}   •   DV Priority: ${protocol.priority}'),
      const SizedBox(height:20),
      Wrap(spacing:8,runSpacing:8,children:['Overview','Signals','Transactions','Timing','RTL Example','Assertions','Coverage','UVM','Interview Questions','Resources'].map((x)=>Chip(label:Text(x,style:const TextStyle(fontSize:10)))).toList()),
      const SizedBox(height:20),
      LayoutBuilder(builder:(context,c)=>c.maxWidth>750?Row(crossAxisAlignment:CrossAxisAlignment.start,children:[
        Expanded(child:_DetailText(name:protocol.name)),const SizedBox(width:20),const Expanded(child:_ArchitectureCard())
      ]):Column(children:[_DetailText(name:protocol.name),const SizedBox(height:20),const _ArchitectureCard()])),
    ]))));
}

class _DetailText extends StatelessWidget {
  final String name; const _DetailText({required this.name});
  @override
  Widget build(BuildContext context)=>Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    const Text('Overview',style:TextStyle(fontSize:20,fontWeight:FontWeight.w800)),
    const SizedBox(height:8),
    Text('$name is studied here from interface architecture through transactions, timing, protocol compliance and verification. Use this page as the starting point for RTL and Design Verification practice.'),
    const SizedBox(height:18),
    const Text('Verification Workflow',style:TextStyle(fontSize:20,fontWeight:FontWeight.w800)),
    const SizedBox(height:8),
    const Text('1. Understand signals and protocol rules.\n2. Build transaction-level stimulus.\n3. Add corner cases and negative tests.\n4. Write SVA protocol checks.\n5. Measure functional coverage.\n6. Integrate UVM driver, monitor, sequencer and scoreboard.'),
    const SizedBox(height:18),
    Container(width:double.infinity,padding:const EdgeInsets.all(16),decoration:BoxDecoration(color:const Color(0xFF0B1222),borderRadius:BorderRadius.circular(12)),child:const Text('property valid_stable_until_ready;\\n  @(posedge clk) valid && !ready |=> valid;\\nendproperty\\n\\nassert property(valid_stable_until_ready);',style:TextStyle(color:Color(0xFFD8E3FF),fontFamily:'monospace',fontSize:12,height:1.6))),
  ]);
}
class _ArchitectureCard extends StatelessWidget {
  const _ArchitectureCard();
  @override Widget build(BuildContext context)=>Card(color:const Color(0xFFFAF9FF),child:Padding(padding:const EdgeInsets.all(20),child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[
    const Text('Architecture',style:TextStyle(fontSize:20,fontWeight:FontWeight.w800)),const SizedBox(height:15),
    const Center(child:Column(children:[_Box('Master / Controller'),Icon(Icons.arrow_downward),_Box('Protocol Interface'),Icon(Icons.arrow_downward),_Box('Slave / Peripheral')])),
    const Divider(height:30),const Text('Interview Focus',style:TextStyle(fontWeight:FontWeight.w800)),const SizedBox(height:6),const Text('Signals • Timing • Transactions • Corner cases • SVA • UVM',style:TextStyle(fontSize:12))
  ])));
}
class _Box extends StatelessWidget {
  final String text; const _Box(this.text);
  @override Widget build(BuildContext context)=>Container(width:220,padding:const EdgeInsets.all(12),alignment:Alignment.center,decoration:BoxDecoration(color:Colors.white,border:Border.all(color:const Color(0xFFD9D2FF)),borderRadius:BorderRadius.circular(9)),child:Text(text,style:const TextStyle(fontWeight:FontWeight.w700,fontSize:12)));
}

class WorkshopFooter extends StatelessWidget {
  const WorkshopFooter({super.key});
  @override
  Widget build(BuildContext context)=>Container(color:const Color(0xFF050E21),padding:const EdgeInsets.fromLTRB(30,30,30,16),child:Column(children:[
    LayoutBuilder(builder:(context,c)=>Wrap(alignment:WrapAlignment.spaceBetween,spacing:35,runSpacing:25,children:[
      const SizedBox(width:230,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Brand(),SizedBox(height:12),Text('Empowering the next generation of ASIC, VLSI and verification engineers.',style:TextStyle(color:Color(0xFF8F9BB0),fontSize:11))])),
      _FooterCol('Quick Links',['Protocols','Workshops','Learning Path','Verification Lab']),
      _FooterCol('Resources',['Cheat Sheets','Interview Prep','Projects','Glossary']),
      _FooterCol('Support',['Help Center','Community','Contact Us','Report Issue']),
    ])),
    const Divider(color:Color(0xFF1C2B46),height:35),
    const Text('© 2026 ASIC VLSI Workshop • GitHub Pages Ready',style:TextStyle(color:Color(0xFF71809B),fontSize:10))
  ]));
}
class _FooterCol extends StatelessWidget {
  final String title;final List<String> items;const _FooterCol(this.title,this.items);
  @override Widget build(BuildContext context)=>SizedBox(width:150,child:Column(crossAxisAlignment:CrossAxisAlignment.start,children:[Text(title,style:const TextStyle(color:Colors.white,fontWeight:FontWeight.w800,fontSize:12)),const SizedBox(height:6),...items.map((x)=>Padding(padding:const EdgeInsets.symmetric(vertical:3),child:Text(x,style:const TextStyle(color:Color(0xFF9DA8BB),fontSize:10))))]));
}
