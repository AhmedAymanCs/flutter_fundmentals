// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class FilmCard extends StatelessWidget {
  final String imagePath;
  final bool isSaved;
  final bool isReleases;
  final double rate;
  final String movieName;
  final String movieDiscription;
  const FilmCard({
    super.key,
    required this.imagePath,
    this.isSaved = false,
    required this.isReleases,
    this.rate = 0,
    this.movieName = '',
    this.movieDiscription = '',
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Stack(
            children: [
              Image.asset(imagePath, fit: BoxFit.fill, height: 130, width: 95),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 5,
                  vertical: 10,
                ),
                color: isSaved ? Colors.amber : Colors.grey.withOpacity(.7),
                child: Icon(
                  isSaved ? Icons.check_outlined : Icons.add,
                  size: 20,
                  color: Colors.white,
                ),
              ),
            ],
          ),
          if (!isReleases) ...[
            Row(
              children: [
                const Icon(Icons.star, color: Colors.amber, size: 16),
                const SizedBox(width: 4),
                Text(
                  rate == 0 ? 'Unknown' : rate.toString(),
                  style: const TextStyle(color: Colors.white),
                ),
              ],
            ),
            Text(
              movieName.isEmpty ? 'Unknown' : movieName,
              style: TextStyle(color: Colors.white),
            ),
            Text(movieDiscription, style: TextStyle(color: Colors.grey)),
          ],
        ],
      ),
    );
  }
}

class FilmLayout extends StatelessWidget {
  final String title;
  final bool isRelease;
  const FilmLayout({
    super.key,
    required this.releasesFilms,
    required this.title,
    required this.isRelease,
  });

  final List<FilmCard> releasesFilms;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: isRelease ? 200 : 250,
      color: const Color(0xFF282A28),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Padding(
            padding: const EdgeInsets.only(bottom: 20, left: 10, top: 5),
            child: Text(
              title,
              style: const TextStyle(fontSize: 20, color: Colors.white),
            ),
          ),
          Expanded(
            child: ListView(
              shrinkWrap: true,
              scrollDirection: Axis.horizontal,
              children: releasesFilms,
            ),
          ),
        ],
      ),
    );
  }
}
