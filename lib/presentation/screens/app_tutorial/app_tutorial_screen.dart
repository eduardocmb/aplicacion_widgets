import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SlideInfo {
  final String title;
  final String caption;
  final String imageUrl;

  SlideInfo({
    required this.title,
    required this.caption,
    required this.imageUrl,
  });
}

final slides = <SlideInfo>[
  SlideInfo(
    title: 'Busca la comida',
    caption:
        'Ad est duis deserunt in pariatur anim nisi cillum eiusmod pariatur reprehenderit anim. Officia nostrud ipsum eu labore incididunt. Excepteur nisi est consequat nostrud qui amet excepteur aliqua ea qui non pariatur occaecat ad.',
    imageUrl: 'assets/images/1.png',
  ),
  SlideInfo(
    title: 'Entrega rapida',
    caption:
        'Adipisicing ex aute incididunt laborum labore ad exercitation cillum duis fugiat velit nisi duis. Occaecat excepteur ipsum proident sunt. Sit nisi sit nisi quis dolor elit exercitation eu.',
    imageUrl: 'assets/images/2.png',
  ),
  SlideInfo(
    title: 'disfruta la comida',
    caption:
        'Qui dolore aliqua do duis ex labore esse voluptate in. Lorem laborum occaecat ipsum laboris laboris occaecat non veniam cillum. Tempor ipsum in eu pariatur minim consectetur culpa aute exercitation dolore nisi cillum anim veniam. Adipisicing elit velit nostrud aliqua eu sit eu officia esse amet. Irure sunt voluptate amet dolore officia fugiat. Labore consectetur nulla consequat sunt nisi excepteur adipisicing laborum elit id cillum sit eiusmod.',
    imageUrl: 'assets/images/3.png',
  ),
];

class AppTutorialScreen extends StatefulWidget {
  static const String name = "apptutorial_screen";
  const AppTutorialScreen({super.key});

  @override
  State<AppTutorialScreen> createState() => _AppTutorialScreenState();
}

class _AppTutorialScreenState extends State<AppTutorialScreen> {
  late final PageController pageViewController = PageController();
  bool endReached = false;

  @override
  void initState() {
    super.initState();
    pageViewController.addListener(() {
      final page = pageViewController.page ?? 0;
      if (!endReached && page <= (slides.length - 1.5)) {
        setState(() {
          endReached = true;
        });
      }
    });
  }

  @override
  void dispose() {
    pageViewController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          PageView(
            controller: pageViewController,
            physics: BouncingScrollPhysics(),
            children: slides
                .map(
                  (slidesData) => _Slide(
                    title: slidesData.title,
                    caption: slidesData.caption,
                    imageUrl: slidesData.imageUrl,
                  ),
                )
                .toList(),
          ),
          Positioned(
            right: 20,
            top: 50,
            child: TextButton(
              onPressed: () => context.pop(),
              child: Text('salir'),
            ),
          ),
          endReached
              ? Positioned(
                  bottom: 50,
                  right: 30,
                  child: FadeInRight(
                    delay: const Duration(milliseconds: 120),
                    from: 15,
                    child: FilledButton(
                      onPressed: () => context.pop(),
                      child: Text('Comenzar'),
                    ),
                  ),
                )
              : SizedBox(),
        ],
      ),
    );
  }
}

class _Slide extends StatelessWidget {
  final String title;
  final String caption;
  final String imageUrl;

  const _Slide({
    required this.title,
    required this.caption,
    required this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    final titleStyle = Theme.of(context).textTheme.titleLarge;
    final captionStyle = Theme.of(context).textTheme.bodySmall;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 30),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image(image: AssetImage(imageUrl)),
            const SizedBox(height: 30),
            Text(title, style: titleStyle),
            const SizedBox(height: 10),
            Text(caption, style: captionStyle),
          ],
        ),
      ),
    );
  }
}
