
import 'package:flutter/material.dart';

class ListScreen extends StatelessWidget {
  final List<Map<String,String>> items = List.generate(12, (i) => {
    'title': 'Informasi ${i+1}',
    'subtitle': 'Deskripsi singkat informasi ${i+1}'
  });

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        SizedBox(height: 12),
        CarouselDemo(),
        Divider(),
        ...items.map((it)=> ListTile(
          leading: CircleAvatar(child: Text(it['title']!.split(' ').last)),
          title: Text(it['title']!),
          subtitle: Text(it['subtitle']!),
          onTap: () => showDialog(context: context, builder: (_) => AlertDialog(title: Text(it['title']!), content: Text(it['subtitle']!))),
        ))
      ],
    );
  }
}

class CarouselDemo extends StatelessWidget {
  final List<String> imgs = [
    'https://picsum.photos/800/300?image=10',
    'https://picsum.photos/800/300?image=20',
    'https://picsum.photos/800/300?image=30',
  ];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          CarouselSlider(
            items: imgs.map((u)=> ClipRRect(borderRadius: BorderRadius.circular(8), child: Image.network(u, fit: BoxFit.cover, width: double.infinity))).toList(),
            options: CarouselOptions(height: 180, autoPlay: true, viewportFraction: 0.9),
          ),
          SizedBox(height:8),
          Text('List Informasi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
