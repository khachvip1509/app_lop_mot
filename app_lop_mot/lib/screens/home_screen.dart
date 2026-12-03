import 'package:flutter/material.dart';

import '../widgets/side_menu.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F7FB),
      body: Row(
        children: [
          const SideMenu(),

          Expanded(
            child: Column(
              children: [
                _buildHeader(),

                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        /// DASHBOARD
                        Row(
                          children: [
                            Expanded(
                              child: _dashboardCard(
                                "120",
                                "Sao",
                                Icons.star,
                                Colors.amber,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _dashboardCard(
                                "15",
                                "Huy hiệu",
                                Icons.workspace_premium,
                                Colors.blue,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _dashboardCard(
                                "7",
                                "Ngày học",
                                Icons.local_fire_department,
                                Colors.red,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: _dashboardCard(
                                "5",
                                "Cấp độ",
                                Icons.emoji_events,
                                Colors.green,
                              ),
                            ),
                          ],
                        ),

                        const SizedBox(height: 30),

                        const Text(
                          "Môn học & Hoạt động",
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 18),

                        GridView.count(
                          crossAxisCount: 4,
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1.8,
                          children: [
                            _menuCard(
                              "Toán",
                              Icons.calculate,
                              Colors.orange,
                            ),
                            _menuCard(
                              "Tiếng Việt",
                              Icons.menu_book,
                              Colors.green,
                            ),
                            _menuCard(
                              "Tiếng Anh",
                              Icons.language,
                              Colors.blue,
                            ),
                            _menuCard(
                              "IQ",
                              Icons.psychology,
                              Colors.purple,
                            ),
                            _menuCard(
                              "Quiz",
                              Icons.quiz,
                              Colors.deepOrange,
                            ),
                            _menuCard(
                              "Flash Card",
                              Icons.style,
                              Colors.teal,
                            ),
                            _menuCard(
                              "Tô màu",
                              Icons.color_lens,
                              Colors.pink,
                            ),
                            _menuCard(
                              "Xếp hình",
                              Icons.extension,
                              Colors.indigo,
                            ),
                          ],
                        ),

                        const SizedBox(height: 32),

                        const Text(
                          "Tiến độ học tập",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Card(
                          elevation: 2,
                          child: Padding(
                            padding: const EdgeInsets.all(24),
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Hoàn thành 65%",
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                LinearProgressIndicator(
                                  value: 0.65,
                                  minHeight: 12,
                                  borderRadius:
                                      BorderRadius.circular(10),
                                ),
                              ],
                            ),
                          ),
                        ),

                        const SizedBox(height: 30),

                        const Text(
                          "Bài học gần đây",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),

                        const SizedBox(height: 15),

                        Card(
                          child: Column(
                            children: [
                              _lessonItem(
                                "Toán cộng trong phạm vi 20",
                                "95%",
                                Colors.green,
                              ),
                              const Divider(height: 1),
                              _lessonItem(
                                "Luyện viết chữ A",
                                "85%",
                                Colors.orange,
                              ),
                              const Divider(height: 1),
                              _lessonItem(
                                "English Alphabet",
                                "90%",
                                Colors.blue,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 70,
      color: Colors.white,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          const Text(
            "Xin chào Bé 👋",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),

          const Spacer(),

          SizedBox(
            width: 260,
            child: TextField(
              decoration: InputDecoration(
                hintText: "Tìm bài học...",
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.grey.shade100,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),

          const SizedBox(width: 16),

          CircleAvatar(
            backgroundColor: Colors.blue.shade100,
            child: const Icon(Icons.person),
          )
        ],
      ),
    );
  }

  Widget _dashboardCard(
    String value,
    String title,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Row(
          children: [
            CircleAvatar(
              radius: 26,
              backgroundColor: color.withOpacity(0.15),
              child: Icon(icon, color: color),
            ),
            const SizedBox(width: 12),
            Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(title),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _menuCard(
    String title,
    IconData icon,
    Color color,
  ) {
    return Card(
      elevation: 3,
      child: InkWell(
        borderRadius: BorderRadius.circular(12),
        onTap: () {},
        child: Column(
          mainAxisAlignment:
              MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 24,
              backgroundColor:
                  color.withOpacity(0.15),
              child: Icon(
                icon,
                color: color,
                size: 26,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _lessonItem(
    String title,
    String score,
    Color color,
  ) {
    return ListTile(
      leading: CircleAvatar(
        backgroundColor:
            color.withOpacity(0.15),
        child: Icon(
          Icons.school,
          color: color,
        ),
      ),
      title: Text(title),
      trailing: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 12,
          vertical: 6,
        ),
        decoration: BoxDecoration(
          color: color.withOpacity(0.15),
          borderRadius:
              BorderRadius.circular(20),
        ),
        child: Text(
          score,
          style: TextStyle(
            color: color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}