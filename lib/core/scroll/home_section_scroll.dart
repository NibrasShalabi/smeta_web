import 'package:flutter/material.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'home_section_scroll.g.dart';

enum HomeSection { about, estimator, contact ,location  }

final homeSectionKeys = <HomeSection, GlobalKey>{
  HomeSection.about: GlobalKey(),
  HomeSection.estimator: GlobalKey(),
  HomeSection.contact: GlobalKey(),
  HomeSection.location : GlobalKey(),
};

@riverpod
class ScrollToHomeSection extends _$ScrollToHomeSection {
  @override
  HomeSection? build() => null;

  void request(HomeSection section) => state = section;
  void clear() => state = null;
}