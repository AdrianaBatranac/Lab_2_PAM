import 'package:flutter/material.dart';

class CourseDisplay extends StatelessWidget {
  const CourseDisplay({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          // You can delete the Column if you like; it's not needed for a single child.
          Column(
            children: [
              Container(
                width: double.infinity, // fill screen width
                height: 844,
                clipBehavior: Clip.antiAlias,
                decoration: const BoxDecoration(color: Colors.white),
                child: Stack(
                  children: [
                    // bandă gri sub imagine — now full width
                    const Positioned(
                      left: 0,
                      right: 0,
                      top: 32,
                      child: SizedBox(
                        height: 177,
                        child: ColoredBox(color: Color(0xFFD9D9D9)),
                      ),
                    ),

                    // HERO IMAGE (asset) — full width
                    const Positioned(
                      left: 0,
                      right: 0,
                      top: 32,
                      child: SizedBox(
                        height: 177,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            image: DecorationImage(
                              image: AssetImage('assets/images/banner_hero.png'),
                              fit: BoxFit.cover, // cover full width
                              alignment: Alignment.topCenter,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // OVERLAY RADIAL RECTANGLE — full width
                    const Positioned(
                      left: 0,
                      right: 0,
                      top: 32,
                      child: SizedBox(
                        height: 177,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: RadialGradient(
                              radius: 0.84,
                              colors: [Color(0x61018697), Color(0xFF00434C)],
                              stops: [0.0, 1.0],
                            ),
                          ),
                        ),
                      ),
                    ),

                    // BUTON BACK
                    Positioned(
                      left: 10,
                      top: 42,
                      child: Material(
                        shape: const CircleBorder(),
                        color: Colors.transparent,
                        clipBehavior: Clip.antiAlias,
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => Navigator.of(context).maybePop(),
                          child: const SizedBox(
                            width: 36,
                            height: 36,
                            child: Icon(Icons.arrow_back, color: Colors.white, size: 24),
                          ),
                        ),
                      ),
                    ),

                    // BOOKMARK mic
                    Positioned(
                      right: 21,
                      top: 45,
                      child: Container(
                        width: 18,
                        height: 21,
                        decoration: BoxDecoration(
                          color: const Color(0xFFD9EFF2),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: const Icon(Icons.bookmark, color: Color(0xFF00434C), size: 18),
                      ),
                    ),

                    // titlu
                    const Positioned(
                      left: 23,
                      top: 230, // same styling
                      child: SizedBox(
                        width: 343,
                        child: Text(
                          'Typography and Layout Design',
                          style: TextStyle(
                            color: Color(0xFF00434C),
                            fontSize: 21,
                            fontFamily: 'Plus Jakarta Sans',
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.05,
                          ),
                        ),
                      ),
                    ),

                    // provider
                    const Positioned(
                      left: 25,
                      top: 261,
                      child: Text(
                        'Visual Communication College',
                        style: TextStyle(
                          color: Color(0xFF00707E),
                          fontSize: 14,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.28,
                        ),
                      ),
                    ),

                    // meta enrolled
                    const Positioned(
                      left: 25,
                      top: 284,
                      child: Text(
                        '3.4k students already enrolled',
                        style: TextStyle(
                          color: Color(0xFF00707E),
                          fontSize: 7.64,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w500,
                          letterSpacing: 0.15,
                        ),
                      ),
                    ),

                    // preț
                    const Positioned(
                      left: 321,
                      top: 271,
                      child: Text(
                        '35\$',
                        style: TextStyle(
                          color: Color(0xFF00434C),
                          fontSize: 21,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.05,
                        ),
                      ),
                    ),

                    // “Course Details”
                    const Positioned(
                      left: 21,
                      top: 315,
                      child: Text(
                        'Course Details',
                        style: TextStyle(
                          color: Color(0xFF00707E),
                          fontSize: 18,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.90,
                        ),
                      ),
                    ),

                    // descriere
                    const Positioned(
                      left: 23,
                      top: 346, // was 350 — tiny nudge
                      child: SizedBox(
                        width: 345,
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text:
                                'Visual Communication College\'s Typography and Layout Design course explores the art and science of typography and layout composition. Learn how to effectively use typefaces, hierarchy, alignment, and grid systems to create visually compelling designs. Gain hands-on experience in editorial design, branding, and digital layouts  ',
                                style: TextStyle(
                                  color: Color(0xFF6C6C6C),
                                  fontSize: 11,
                                  fontFamily: 'Plus Jakarta Sans',
                                  fontWeight: FontWeight.w400,
                                  letterSpacing: 0.17,
                                ),
                              ),
                              TextSpan(
                                text: 'Read More...',
                                style: TextStyle(
                                  color: Color(0xFF00434C),
                                  fontSize: 11,
                                  fontFamily: 'Plus Jakarta Sans',
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.17,
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      ),
                    ),

                    // bullets titluri
                    const Positioned(
                      left: 63,
                      top: 458, // was 462
                      child: Text(
                        'Lectures',
                        style: TextStyle(
                          color: Color(0xFF00434C),
                          fontSize: 14,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.70,
                        ),
                      ),
                    ),
                    const Positioned(
                      left: 63,
                      top: 489, // was 493
                      child: Text(
                        'Learning Time',
                        style: TextStyle(
                          color: Color(0xFF00434C),
                          fontSize: 14,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.70,
                        ),
                      ),
                    ),
                    const Positioned(
                      left: 63,
                      top: 520, // was 524
                      child: Text(
                        'Certification',
                        style: TextStyle(
                          color: Color(0xFF00434C),
                          fontSize: 14,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.70,
                        ),
                      ),
                    ),

                    // bullets valori
                    const Positioned(
                      left: 243,
                      top: 460, // was 464
                      child: Text(
                        '50+ Lectures',
                        style: TextStyle(
                          color: Color(0xFF6C6C6C),
                          fontSize: 12,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.60,
                        ),
                      ),
                    ),
                    const Positioned(
                      left: 243,
                      top: 491, // was 495
                      child: Text(
                        '4 Weeks',
                        style: TextStyle(
                          color: Color(0xFF6C6C6C),
                          fontSize: 12,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.60,
                        ),
                      ),
                    ),
                    const Positioned(
                      left: 243,
                      top: 522, // was 526
                      child: Text(
                        'Online Certificate',
                        style: TextStyle(
                          color: Color(0xFF6C6C6C),
                          fontSize: 12,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w600,
                          letterSpacing: 0.60,
                        ),
                      ),
                    ),

                    // icoane bullets
                    const Positioned(
                      left: 37,
                      top: 456, // was 460
                      child: Icon(Icons.playlist_play, color: Color(0xFF00434C), size: 18),
                    ),
                    const Positioned(
                      left: 37,
                      top: 487, // was 491
                      child: Icon(Icons.schedule, color: Color(0xFF00434C), size: 18),
                    ),
                    const Positioned(
                      left: 37,
                      top: 518, // was 522
                      child: Icon(Icons.workspace_premium, color: Color(0xFF00434C), size: 18),
                    ),

                    // “Skills” (slightly up so chips align nicer)
                    const Positioned(
                      left: 21,
                      top: 560,
                      child: Text(
                        'Skills',
                        style: TextStyle(
                          color: Color(0xFF00707E),
                          fontSize: 18,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.90,
                        ),
                      ),
                    ),

                    // tag-uri skills
                    Positioned(left: 20, top: 595, child: _skillChip('Typography')),
                    Positioned(left: 130, top: 595, child: _skillChip('Layout composition')),
                    Positioned(left: 283, top: 595, child: _skillChip('Branding')),
                    Positioned(left: 22, top: 637, child: _skillChip('Visual communication')),
                    Positioned(left: 190, top: 637, child: _skillChip('Editorial design')),


                    const Positioned(
                      left: 175,
                      top: 100,
                      child: SizedBox(
                        width: 41,
                        height: 41,
                        child: DecoratedBox(
                          decoration: ShapeDecoration(
                            color: Color(0xFFD9EFF2),
                            shape: OvalBorder(),
                          ),
                          child: Icon(Icons.play_arrow, color: Color(0xFF00434C), size: 34 ),
                        ),
                      ),
                    ),

                    // buton Enroll (slightly up)
                    Positioned(
                      left: 36,
                      top: 700, // was 705
                      child: SizedBox(
                        width: 320,
                        child: ElevatedButton.icon(
                          icon: const Icon(Icons.school, color: Color(0xFFD9EFF2)),
                          label: const Text(
                            'ENROLL NOW',
                            style: TextStyle(
                              color: Color(0xFFD9EFF2),
                              fontSize: 16,
                              fontFamily: 'Plus Jakarta Sans',
                              fontWeight: FontWeight.w600,
                              letterSpacing: 0.32,
                            ),
                          ),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF00707E),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(5),
                            ),
                            padding: const EdgeInsets.all(15),
                          ),
                          onPressed: () {},
                        ),
                      ),
                    ),

                    // trial text (slightly up)
                    const Positioned(
                      left: 121,
                      top: 770, // was 775
                      child: Text(
                        'Start your 7-day free Trial',
                        style: TextStyle(
                          color: Color(0xFF6C6C6C),
                          fontSize: 12,
                          fontFamily: 'Plus Jakarta Sans',
                          fontWeight: FontWeight.w400,
                          decoration: TextDecoration.underline,
                          letterSpacing: 0.24,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _skillChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: ShapeDecoration(
        shape: RoundedRectangleBorder(
          side: const BorderSide(width: 1, color: Color(0xFFDDDDDD)),
          borderRadius: BorderRadius.circular(20),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const SizedBox(width: 4),
          Text(
            label,
            style: const TextStyle(
              color: Color(0xFF00434C),
              fontSize: 12,
              fontFamily: 'Plus Jakarta Sans',
              fontWeight: FontWeight.w500,
              letterSpacing: 0.60,
            ),
          ),
        ],
      ),
    );
  }
}
