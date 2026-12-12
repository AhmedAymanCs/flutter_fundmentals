// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:flutter_assignment1/assignments/assignment1/core/constants/paths.dart';
import 'package:flutter_assignment1/assignments/assignment1/core/managers/string_manager.dart';
import 'package:flutter_assignment1/assignments/assignment1/movie_screen/shared_widgets.dart';

class MovieScreen extends StatelessWidget {
  final List<FilmCard> releasesFilms = [
    FilmCard(imagePath: Paths.film1ImagePath, isReleases: true),
    FilmCard(imagePath: Paths.coverImagePath, isSaved: true, isReleases: true),
    FilmCard(imagePath: Paths.film3ImagePath, isReleases: true),
    FilmCard(imagePath: Paths.film4ImagePath, isSaved: true, isReleases: true),
    FilmCard(imagePath: Paths.coverImagePath, isSaved: true, isReleases: true),
  ];
  final List<FilmCard> recomended = [
    FilmCard(
      imagePath: Paths.coverImagePath,
      isSaved: true,
      isReleases: false,
      movieName: 'Film 1',
      rate: 7.7,
      movieDiscription: '2020 1h20m',
    ),
    FilmCard(
      imagePath: Paths.film1ImagePath,
      isReleases: false,
      movieName: 'Flim 2',
      rate: 5.5,
      movieDiscription: '2018 1h50m',
    ),
    FilmCard(
      imagePath: Paths.film2ImagePath,
      isSaved: true,
      isReleases: false,
      movieName: 'Film 3',
      movieDiscription: '2017 2h10m',
      rate: 9.2,
    ),
    FilmCard(
      imagePath: Paths.film3ImagePath,
      isReleases: false,
      movieName: 'Film 4',
      movieDiscription: '2022  2h30m',
      rate: 7.2,
    ),
    FilmCard(
      imagePath: Paths.film4ImagePath,
      isSaved: true,
      isReleases: false,
      movieName: 'Film 5',
      movieDiscription: '2025 1h55m',
      rate: 6.7,
    ),
  ];
  MovieScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121312),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Image.asset(Paths.coverImagePath),
                  const Icon(
                    Icons.play_circle_fill_rounded,
                    size: 70,
                    color: Colors.white,
                  ),
                ],
              ),
              Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    Strings.filmName,
                    style: TextStyle(color: Colors.white, fontSize: 14),
                  ),
                  SizedBox(height: 10),
                  Text(
                    Strings.filmDate,
                    style: TextStyle(color: Colors.grey, fontSize: 10),
                  ),
                ],
              ),
              SizedBox(height: 50),
              FilmLayout(
                releasesFilms: releasesFilms,
                title: Strings.newReleases,
                isRelease: true,
              ),
              SizedBox(height: 15),
              FilmLayout(
                releasesFilms: recomended,
                title: Strings.recomended,
                isRelease: false,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
