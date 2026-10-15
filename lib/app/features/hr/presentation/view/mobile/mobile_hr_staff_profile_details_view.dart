import 'package:flutter/material.dart';

class StaffProfileDetailView extends StatelessWidget {
  final Map<String, dynamic> staff;

  const StaffProfileDetailView({
    Key? key,
    required this.staff,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: const Color(0xFF0E0E0E),
        body: Column(
          children: [
            // Header
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.arrow_back_ios,
                            color: Colors.white, size: 20),
                        onPressed: () {
                          Navigator.pop(context);
                        },
                      ),
                      Text(
                        '${staff['name']} ${staff['role']} profil',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Profile Card
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1a1a1a),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.grey[800]!,
                          width: 1,
                        ),
                      ),
                      child: Row(
                        children: [
                          // Avatar
                          CircleAvatar(
                            radius: 40,
                            backgroundColor: Colors.grey[700],
                            backgroundImage: AssetImage(staff['avatar']),
                          ),
                          const SizedBox(width: 16),
                          // Info
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text(
                                      staff['name'],
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      width: 8,
                                      height: 8,
                                      decoration: const BoxDecoration(
                                        color: Colors.green,
                                        shape: BoxShape.circle,
                                      ),
                                    ),
                                    const SizedBox(width: 4),
                                    Text(
                                      'Connected',
                                      style: TextStyle(
                                        color: Colors.grey[400],
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),
                                // Rating
                                Row(
                                  children: [
                                    ...List.generate(5, (index) {
                                      return Icon(
                                        Icons.star,
                                        color: index < staff['rating'].floor()
                                            ? const Color(0xFFFFC107)
                                            : Colors.grey[700],
                                        size: 20,
                                      );
                                    }),
                                    const SizedBox(width: 8),
                                    Text(
                                      '(${staff['rating'].toStringAsFixed(1)})',
                                      style: const TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '15 Avis',
                                  style: TextStyle(
                                    color: Colors.grey[400],
                                    fontSize: 14,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),

                    // Comments Section
                    const Text(
                      'Commentaires',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Comments List
                    _buildCommentCard(
                      name: 'Ahmed',
                      date: '22 JAN 2025',
                      comment:
                          'Le serveur était très professionnel, souriant et à l\'écoute. Il a su parfaitement nous conseiller sur les plats. Un vrai plaisir !',
                      rating: 4,
                      avatar: staff['avatar'],
                    ),
                    const SizedBox(height: 12),
                    _buildCommentCard(
                      name: 'Myriam',
                      date: '23 JAN 2025',
                      comment:
                          'Le serveur était froid et peu accueillant. On avait l\'impression de déranger à chaque question.',
                      rating: 1,
                      avatar: staff['avatar'],
                    ),
                    const SizedBox(height: 12),
                    _buildCommentCard(
                      name: 'Ahmed',
                      date: '22 JAN 2025',
                      comment:
                          'Le serveur était très professionnel, souriant et à l\'écoute. Il a su parfaitement nous conseiller sur les plats. Un vrai plaisir !',
                      rating: 5,
                      avatar: staff['avatar'],
                    ),
                    const SizedBox(height: 12),
                    _buildCommentCard(
                      name: 'Ahmed',
                      date: '22 JAN 2025',
                      comment:
                          'Le serveur était très professionnel, souriant et à l\'écoute. Il a su parfaitement nous conseiller sur les plats. Un vrai plaisir !',
                      rating: 4,
                      avatar: staff['avatar'],
                    ),
                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCommentCard({
    required String name,
    required String date,
    required String comment,
    required int rating,
    required String avatar,
  }) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1a1a1a),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: Colors.grey[800]!,
          width: 1,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 20,
                backgroundColor: Colors.grey[700],
                backgroundImage: AssetImage(avatar),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                date,
                style: TextStyle(
                  color: Colors.grey[400],
                  fontSize: 12,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            comment,
            style: TextStyle(
              color: Colors.grey[300],
              fontSize: 13,
              height: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(5, (index) {
              return Icon(
                Icons.star,
                color:
                    index < rating ? const Color(0xFFFFC107) : Colors.grey[700],
                size: 16,
              );
            }),
          ),
        ],
      ),
    );
  }
}
