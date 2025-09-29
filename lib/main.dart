import 'package:flutter/material.dart';
import 'package:animated_text_kit/animated_text_kit.dart';

void main() => runApp(MyApp());

AppBar buildRedAppBar(String title) {
  return AppBar(
    title: Text(title),
    centerTitle: true,
    backgroundColor: const Color(0xFFCD1C18),
    elevation: 0,
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'My Profile App',
      theme: ThemeData(primarySwatch: Colors.red),
      home: ProfilePage(),
    );
  }
}

// Main Profile Page
class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: buildRedAppBar("Profile"),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 20),
              // Profile Picture
              Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: const Color(0xFFCD1C18), width: 4),
                  boxShadow: [
                    BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 5)),
                  ],
                ),
                child: ClipOval(
                  child: Image.network(
                    'https://th.bing.com/th/id/R.1f68eff5f99f9f7cf0c7c9ac1b6efca0?rik=KgsC%2bMDY%2fTJCVw&riu=http%3a%2f%2ferovoutika.ph%2fassets%2fimages%2flogo%2funiversities-logo%2funiv-logo36.webp&ehk=t8KibctG9xW9WaOOCyoMdfGBCByZFCiw4DB8pOR%2bxDY%3d&risl=&pid=ImgRaw&r=0',
                    width: 200,
                    height: 200,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: Text(
                  'GLOBAL RECIPROCAL COLLEGES',
                  style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87),
                  textAlign: TextAlign.center,
                ),
              ),
              const SizedBox(height: 8),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: AnimatedTextKit(
                  animatedTexts: [
                    TyperAnimatedText(
                      'TOUCHING HEARTS, RENEWING MINDS, TRANSFORMING LIVES',
                      textStyle: TextStyle(
                          fontSize: 18,
                          color: const Color(0xFFB31B1B),
                          fontWeight: FontWeight.w800),
                      speed: Duration(milliseconds: 80),
                    ),
                  ],
                  totalRepeatCount: 1,
                ),
              ),
              const SizedBox(height: 20),
              Wrap(
                spacing: 10,
                runSpacing: 10,
                alignment: WrapAlignment.center,
                children: [
                  _buildCollegeButton(
                    context,
                    "CCS",
                    GenericCollegePage(
                      title: "College of Computer Studies",
                      bannerUrl:
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcS2X31ziiW4cV79jGgeNFdhoofitkZv7QLMvw&s",
                      mission:
                      "The College of Computer Studies (CCS) develops a society for competitive IT professionals through values-based quality education guided by the principles and best practices of the IT Program in order to promote nation building.",
                      vision:
                      "GRC-College of Computer Studies envisions producing quality IT professionals with values.",
                      program:
                      "The BS Information Technology program includes the study of the utilization of both hardware and software technologies involving planning, installing, customizing, operating, managing and administering; and maintaining information technology infrastructure that provides computing solutions to address the needs of an organization.\n\nThe program prepares graduates to address various user needs involving the selection, development, application, integration and management of computing technologies within an organization.",
                    ),
                  ),
                  _buildCollegeButton(
                    context,
                    "COA",
                    GenericCollegePage(
                      title: "College of Accountancy",
                      bannerUrl:
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTNBhxnLT27HweK3w4arV5tcf_fzczioyOkUQ&s",
                      mission:
                      "GRC-College of Accountancy will instill in minds and hearts of future certified public accountants that there is reliance in reaching their goals and to make home for them to be nurtured, motivated, encouraged to be competent and God-fearing individuals.",
                      vision:
                      "GRC-College of Accountancy envisions to be recognized as one of the producers of highly competent and responsive professionals in the field of Accountancy.",
                      program:
                      "The Bachelor of Science in Accountancy (BSA) is a four-year program which provides general accounting education to learners who wish to pursue a professional career as accountants, particularly as public accountants for the civil service. The program develops accounting professionals who are steeped in the core values, namely: Fortitude, Excellence, and Uprightness. The program of study is a balanced mix of general education, business and professional courses aimed at developing not only a competent professional but a morally upright citizen of the Philippines and of the world.\n\nAs a field of study, accountancy involves providing assurance and audit services for statutory financial reporting, tax-related services, and management advisory services. Accounting professionals assist various stakeholders in making economic decisions.",
                    ),
                  ),
                  _buildCollegeButton(
                    context,
                    "CBAE",
                    GenericCollegePage(
                      title: "College of Business Administration and Entrepreneurship",
                      bannerUrl:
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQtJw_A6dXJQYUk2ToY57XgEs7RvqS6GocRAw&s",
                      mission:
                      "GRC-College of Business Administration prepares and supports its students with functional knowledge, practical skills with suitable values, and work ethics that can compete locally and globally.",
                      vision:
                      "GRC-College of Business Administration envisions producing quality business professionals with values.",
                      program:
                      "The Bachelor of Science in Business Administration Major in Marketing Management is a four-year program designed to produce graduates with values. The program will equip its graduates with both technical skills and competencies of performing careers in marketing, market research, advertising and public relations that meet the needs of the fast-paced global market.",
                    ),
                  ),
                  _buildCollegeButton(
                    context,
                    "COED",
                    GenericCollegePage(
                      title: "College of Education",
                      bannerUrl:
                      "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcT16Kh0YA6o5hlV-DNUVThkjpleH2A-IpX96g&s",
                      mission:
                      "GRC-College of Education provides training for future professional teachers to be reliable facilitators of learning equipped with specialized skills anchored on moral and global standards.",
                      vision:
                      "GRC-College of Education will be a distinguished tertiary institution specializing in the degree of Education through meaningful collaborations, commitment to public scholarship and integration of research, practice, and policy abreast to the challenges of globalization.",
                      program:
                      "GRC-College of Education offers Bachelor of Secondary Education (BSEd) and Bachelor of Elementary Education (BEEd). Each is a four-year program that prepares future educators in the pedagogical field. It is based on the essential components of the teaching profession as reflected in the Professional Education courses required by the Commission on Higher Education, including but not limited to the following: philosophical foundations of education, principles of teaching, curriculum development, child and adolescent psychology, facilitating learner-centered teaching, assessment of learning, educational technology, preparation of instructional materials, and classroom management, as well as expertise in the respective fields of specialization. The areas of specialization offered by the BSEd program are: English, Filipino, and Social Studies while the BEEd focuses on the Generalist Program. Both BSEd and BEEd culminate with an intensive 108 hours of field study and 600 hours of practice teaching at the cooperating/affiliated public/private schools.",
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildCollegeButton(
      BuildContext context, String label, Widget page) {
    return TextButton(
      onPressed: () {
        Navigator.push(context, MaterialPageRoute(builder: (_) => page));
      },
      child: Text(label, style: const TextStyle(fontSize: 16)),
    );
  }
}

// =================== GENERIC COLLEGE PAGE ===================
class GenericCollegePage extends StatelessWidget {
  final String title;
  final String bannerUrl;
  final String mission;
  final String vision;
  final String program;

  const GenericCollegePage({
    required this.title,
    required this.bannerUrl,
    required this.mission,
    required this.vision,
    required this.program,
    Key? key,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: buildRedAppBar(title),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.network(bannerUrl, height: 180, fit: BoxFit.cover),
            ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                title.toUpperCase(),
                style: const TextStyle(
                    fontSize: 22, fontWeight: FontWeight.bold),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 20),
            _buildSection("MISSION", mission),
            const SizedBox(height: 20),
            _buildSection("VISION", vision),
            const SizedBox(height: 20),
            _buildSection("PROGRAM DESCRIPTION", program),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(String heading, String body) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          heading,
          style: const TextStyle(
              fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFFB31B1B)),
        ),
        const SizedBox(height: 8),
        Text(
          body,
          style: const TextStyle(fontSize: 16),
          textAlign: TextAlign.justify,
        ),
      ],
    );
  }
}
