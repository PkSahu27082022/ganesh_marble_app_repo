/// GENERATED CODE - DO NOT MODIFY BY HAND
/// *****************************************************
///  FlutterGen
/// *****************************************************

// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: directives_ordering,unnecessary_import,implicit_dynamic_list_literal,deprecated_member_use

import 'package:flutter/widgets.dart';

class Assets {
  Assets._();

  static const AssetGenImage cargo = AssetGenImage('assets/cargo.jpg');
  static const AssetGenImage construction =
      AssetGenImage('assets/construction.jpg');
  static const AssetGenImage dl = AssetGenImage('assets/dl.jpg');
  static const AssetGenImage dlea = AssetGenImage('assets/dlea.jpg');
  static const AssetGenImage dlll = AssetGenImage('assets/dlll.jpg');
  static const AssetGenImage floorTile2 =
      AssetGenImage('assets/floor_tile2.jpg');
  static const AssetGenImage floorTile3 =
      AssetGenImage('assets/floor_tile3.jpg');
  static const AssetGenImage floorTile4 =
      AssetGenImage('assets/floor_tile4.jpg');
  static const AssetGenImage ftone = AssetGenImage('assets/ftone.jpg');
  static const AssetGenImage tile1 = AssetGenImage('assets/tile1.jpg');
  static const AssetGenImage venom = AssetGenImage('assets/venom.png');

  /// List of all assets
  List<AssetGenImage> get values => [
        cargo,
        construction,
        dl,
        dlea,
        dlll,
        floorTile2,
        floorTile3,
        floorTile4,
        ftone,
        tile1,
        venom
      ];
}

class AssetGenImage {
  const AssetGenImage(this._assetName);

  final String _assetName;

  Image image({
    Key? key,
    AssetBundle? bundle,
    ImageFrameBuilder? frameBuilder,
    ImageErrorWidgetBuilder? errorBuilder,
    String? semanticLabel,
    bool excludeFromSemantics = false,
    double? scale,
    double? width,
    double? height,
    Color? color,
    Animation<double>? opacity,
    BlendMode? colorBlendMode,
    BoxFit? fit,
    AlignmentGeometry alignment = Alignment.center,
    ImageRepeat repeat = ImageRepeat.noRepeat,
    Rect? centerSlice,
    bool matchTextDirection = false,
    bool gaplessPlayback = false,
    bool isAntiAlias = false,
    String? package,
    FilterQuality filterQuality = FilterQuality.low,
    int? cacheWidth,
    int? cacheHeight,
  }) {
    return Image.asset(
      _assetName,
      key: key,
      bundle: bundle,
      frameBuilder: frameBuilder,
      errorBuilder: errorBuilder,
      semanticLabel: semanticLabel,
      excludeFromSemantics: excludeFromSemantics,
      scale: scale,
      width: width,
      height: height,
      color: color,
      opacity: opacity,
      colorBlendMode: colorBlendMode,
      fit: fit,
      alignment: alignment,
      repeat: repeat,
      centerSlice: centerSlice,
      matchTextDirection: matchTextDirection,
      gaplessPlayback: gaplessPlayback,
      isAntiAlias: isAntiAlias,
      package: package,
      filterQuality: filterQuality,
      cacheWidth: cacheWidth,
      cacheHeight: cacheHeight,
    );
  }

  ImageProvider provider({
    AssetBundle? bundle,
    String? package,
  }) {
    return AssetImage(
      _assetName,
      bundle: bundle,
      package: package,
    );
  }

  String get path => _assetName;

  String get keyName => _assetName;
}
