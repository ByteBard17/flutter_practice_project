import 'package:flutter/material.dart';
import 'package:flutter_project/ui/utils/asset_paths.dart';
import 'package:flutter_svg/svg.dart';

class BackgroundScreen extends StatelessWidget {
  const BackgroundScreen({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      body: Stack(
        children: [
          SvgPicture.asset(AssetPaths.backgroundSvg,
          width: double.infinity,
          fit: BoxFit.fill,),
         SafeArea(child: child)
        ],
      ),
    );
  }
}