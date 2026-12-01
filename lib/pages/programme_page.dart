import 'package:flutter/material.dart';

class ProgrammePage extends StatelessWidget {
  const ProgrammePage({super.key});

  static const Color primaryColor = Color(0xFF173B67);
  static const Color backgroundColor = Color(0xFFF5F7FB);

  final List<Map<String, dynamic>> programmes = const [
    {
      'name': 'Software Engineering',
      'code': 'SE',
      'icon': Icons.code_rounded,
      'description': 'Study software development, programming, system design and software testing.',
      'students': '120 Students',
      'subjects': [
        'Programming Fundamentals',
        'Object-Oriented Programming',
        'Software Design',
        'Web Application Development',
        'Software Testing',
      ],
      'color': Color(0xFF4568DC),
    },
    {
      'name': 'Data Management',
      'code': 'DM',
      'icon': Icons.storage_rounded,
      'description': 'Learn database systems, data analytics, information storage and management.',
      'students': '95 Students',
      'subjects': [
        'Database Management',
        'Data Structures',
        'Data Analytics',
        'Big Data',
        'Information Management',
      ],
      'color': Color(0xFF0D9488),
    },
    {
      'name': 'Artificial Intelligence',
      'code': 'AI',
      'icon': Icons.psychology_rounded,
      'description': 'Explore artificial intelligence, machine learning and intelligent systems.',
      'students': '85 Students',
      'subjects': [
        'Artificial Intelligence',
        'Machine Learning',
        'Deep Learning',
        'Neural Networks',
        'Data Mining',
      ],
      'color': Color(0xFF8B5CF6),
    },
    {
      'name': 'Computer Networking',
      'code': 'CN',
      'icon': Icons.lan_rounded,
      'description': 'Understand computer networks, network security and communication systems.',
      'students': '75 Students',
      'subjects': [
        'Computer Networks',
        'Network Security',
        'Cloud Computing',
        'Network Administration',
        'Cybersecurity',
      ],
      'color': Color(0xFFEA8B32),
    },
    {
      'name': 'Information Systems',
      'code': 'IS',
      'icon': Icons.computer_rounded,
      'description':
          'Combine business knowledge with technology and information systems.',
      'students': '90 Students',
      'subjects': [
        'Information Systems',
        'System Analysis',
        'Business Intelligence',
        'IT Project Management',
        'Human Computer Interaction',
      ],
      'color': Color(0xFFDB6B82),
    },
  ];

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: programmes.length,
      child: Scaffold(
        backgroundColor: backgroundColor,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // HEADER
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 15),
                child: Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: primaryColor,
                        borderRadius: BorderRadius.circular(13),
                      ),
                      child: const Icon(
                        Icons.school_rounded,
                        color: Colors.white,
                        size: 25,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'STUDENT HUB',
                            style: TextStyle(
                              color: primaryColor,
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 1.5,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Academic Programmes',
                            style: TextStyle(
                              color: Color(0xFF172B4D),
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(
                      Icons.notifications_none_rounded,
                      color: primaryColor,
                      size: 26,
                    ),
                  ],
                ),
              ),

              // INTRODUCTION
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF173B67), Color(0xFF315F91)],
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Explore Your Academic Journey',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Discover programmes, explore subjects and connect with your academic community.',
                        style: TextStyle(
                          color: Colors.white70,
                          fontSize: 13,
                          height: 1.5,
                        ),
                      ),
                      SizedBox(height: 15),
                      Row(
                        children: [
                          Icon(
                            Icons.menu_book_rounded,
                            color: Colors.white,
                            size: 18,
                          ),
                          SizedBox(width: 8),
                          Text(
                            'Academic Programme Directory',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // SECTION TITLE
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'Browse Programmes',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF172B4D),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              // PROGRAMME TABS
              TabBar(
                isScrollable: true,
                tabAlignment: TabAlignment.start,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                labelColor: primaryColor,
                unselectedLabelColor: Colors.grey,
                indicatorColor: primaryColor,
                indicatorWeight: 3,
                labelStyle: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 12,
                ),
                tabs: programmes.map((programme) {
                  return Tab(
                    text: programme['code'],
                    icon: Icon(programme['icon'], size: 19),
                  );
                }).toList(),
              ),

              const SizedBox(height: 10),

              // TAB CONTENT
              Expanded(
                child: TabBarView(
                  children: programmes.map((programme) {
                    return SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(20, 15, 20, 25),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // PROGRAMME CARD
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(18),
                              border: Border.all(
                                color: const Color(0xFFE8EDF4),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(15),
                                      decoration: BoxDecoration(
                                        color: (programme['color'] as Color)
                                            .withOpacity(0.12),
                                        borderRadius: BorderRadius.circular(15),
                                      ),
                                      child: Icon(
                                        programme['icon'],
                                        color: programme['color'],
                                        size: 32,
                                      ),
                                    ),
                                    const Spacer(),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 7,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFEAF0F8),
                                        borderRadius: BorderRadius.circular(20),
                                      ),
                                      child: Text(
                                        programme['code'],
                                        style: const TextStyle(
                                          color: primaryColor,
                                          fontWeight: FontWeight.bold,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 20),

                                Text(
                                  programme['name'],
                                  style: const TextStyle(
                                    fontSize: 21,
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xFF172B4D),
                                  ),
                                ),

                                const SizedBox(height: 10),

                                Text(
                                  programme['description'],
                                  style: const TextStyle(
                                    fontSize: 13,
                                    height: 1.6,
                                    color: Color(0xFF64748B),
                                  ),
                                ),

                                const SizedBox(height: 20),

                                const Divider(),

                                const SizedBox(height: 12),

                                Row(
                                  children: [
                                    const Icon(
                                      Icons.people_alt_outlined,
                                      color: primaryColor,
                                      size: 20,
                                    ),
                                    const SizedBox(width: 9),
                                    Text(
                                      programme['students'],
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: Color(0xFF334155),
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),

                          const SizedBox(height: 25),

                          // SUBJECTS SECTION
                          const Text(
                            'Core Subjects',
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF172B4D),
                            ),
                          ),

                          const SizedBox(height: 13),

                          ...((programme['subjects'] as List<String>)
                              .asMap()
                              .entries
                              .map((entry) {
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 10),
                                  padding: const EdgeInsets.all(15),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(13),
                                  ),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 35,
                                        height: 35,
                                        decoration: BoxDecoration(
                                          color: (programme['color'] as Color)
                                              .withOpacity(0.10),
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                        child: Center(
                                          child: Text(
                                            '${entry.key + 1}',
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: programme['color'],
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 13),
                                      Expanded(
                                        child: Text(
                                          entry.value,
                                          style: const TextStyle(
                                            fontSize: 13,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF334155),
                                          ),
                                        ),
                                      ),
                                      const Icon(
                                        Icons.arrow_forward_ios_rounded,
                                        size: 14,
                                        color: Colors.grey,
                                      ),
                                    ],
                                  ),
                                );
                              })),

                          const SizedBox(height: 15),

                          // INFORMATION FOOTER
                          Container(
                            padding: const EdgeInsets.all(15),
                            decoration: BoxDecoration(
                              color: const Color(0xFFEAF0F8),
                              borderRadius: BorderRadius.circular(13),
                            ),
                            child: const Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.info_outline_rounded,
                                  color: primaryColor,
                                ),
                                SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    'Subject information is provided as sample academic content. Please refer to your university for the official curriculum.',
                                    style: TextStyle(
                                      fontSize: 11,
                                      height: 1.5,
                                      color: primaryColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
