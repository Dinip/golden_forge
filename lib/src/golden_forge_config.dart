import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/painting.dart';

class GoldenForge {
  static const currentConfigKey = #goldenforge.config;

  static const GoldenForgeConfiguration config = GoldenForgeConfiguration();

  static T runWithConfig<T>({
    required GoldenForgeConfiguration config,
    required T Function() run,
  }) {
    return runZoned<T>(run, zoneValues: {currentConfigKey: config});
  }

  static GoldenForgeConfiguration get configuration => Zone.current[currentConfigKey] ?? config;
}

class GoldenForgeConfiguration extends Equatable {
  static String defaultGoldenFileNameFactory(String name) => 'goldens/$name.png';

  const GoldenForgeConfiguration({
    this.goldenFileNameFactory = defaultGoldenFileNameFactory,
    this.customization = const GoldenForgeCustomization(),
  });

  final String Function(String name) goldenFileNameFactory;
  final GoldenForgeCustomization customization;

  @override
  List<Object?> get props => [goldenFileNameFactory, customization];

  GoldenForgeConfiguration mergeCustomization(GoldenForgeCustomization customization) {
    return GoldenForgeConfiguration(
      goldenFileNameFactory: goldenFileNameFactory,
      customization: this.customization.merge(customization),
    );
  }
}

class GoldenForgeCustomization extends Equatable {
  const GoldenForgeCustomization({
    this.renderRealShadows,
    this.fontSize,
    this.color,
  });

  final bool? renderRealShadows;
  final double? fontSize;
  final Color? color;

  TextStyle get textStyle => TextStyle(fontSize: fontSize ?? 18, color: color);

  @override
  List<Object?> get props => [renderRealShadows, fontSize, color];

  GoldenForgeCustomization merge(GoldenForgeCustomization other) {
    return GoldenForgeCustomization(
      renderRealShadows: other.renderRealShadows ?? renderRealShadows,
      fontSize: other.fontSize ?? fontSize,
      color: other.color ?? color,
    );
  }
}
