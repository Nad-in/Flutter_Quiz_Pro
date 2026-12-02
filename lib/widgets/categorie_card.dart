import 'package:flutter/material.dart';
import '../models/categorie.dart';

const Map<String, String> _categorieImages = {
  'eco': 'assets/eco.png',
  'informatique': 'assets/informatique.png',
  'marketing': 'assets/marketing.png',
  'comptabilité': 'assets/comptabilite.png',
  'ressources humaines': 'assets/rh.png',
  'design ui/ux': 'assets/design.png',
  'cybersécurité': 'assets/cybersecurite.png',
  'gestion de projet': 'assets/gestion.png',
  'langues': 'assets/langues.png',
};

Widget buildCategorieCard(Categorie c, {VoidCallback? onTap}) {
  final imagePath = _categorieImages[c.nom.trim().toLowerCase()] ?? '';

  return Card(
    elevation: 4,
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 110,
            width: double.infinity,
            color: Colors.grey.shade100,
            child: imagePath.isEmpty
                ? const Center(
                    child: Icon(Icons.category, size: 50, color: Colors.grey),
                  )
                : Image.asset(
                    imagePath,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => const Center(
                      child: Icon(Icons.category, size: 50, color: Colors.grey),
                    ),
                  ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    c.nom,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Expanded(
                    child: Text(
                      c.description,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  const SizedBox(height: 6),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.indigo,
                        padding: const EdgeInsets.symmetric(
                          vertical: 6,
                          horizontal: 12,
                        ),
                        minimumSize: const Size(0, 32),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: onTap,
                      icon: const Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 18,
                      ),
                      label: const Text(
                        'Commencer',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    ),
  );
}