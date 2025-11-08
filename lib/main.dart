import 'package:flutter/material.dart';

void main() {
  runApp(MyCVApp());
}

class MyCVApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyCVPage(),
    );
  }
}

class MyCVPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            Container(
              color: Colors.deepPurple[300],
              width: double.infinity,
              padding: EdgeInsets.all(20),
              child: Center(
                child: Text(
                  'السيرة الذاتية',
                  style: TextStyle(
                    fontSize: 24,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Container(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 45,
                        backgroundImage: AssetImage('assets/s1.jpg'),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'سالي خالد محمد شرف الدين',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.deepPurple,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'مطور برمجيات',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.deepPurple[400],
                        ),
                      ),
                      SizedBox(height: 15),
                      Card(
                        elevation: 2,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Padding(
                          padding: EdgeInsets.all(12),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              infoRow('البريد الإلكتروني:', 'sallysharf329@gmail.com'),
                              SizedBox(height: 5),
                              infoRow('رقم الجوال:', '779857127'),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(height: 20),
                      sectionCard(
                        title: 'المؤهلات العلمية',
                        content: '''
• بكالوريوس تقنية معلومات – كلية الحاسبات  
• دبلوم لغة إنجليزية – معهد النايف، سيئون  
• دبلوم الرخصة الدولية للحاسب الآلي – المعهد الأمريكي  
• دبلوم سكرتارية  
• ثانوية عامة بمعدل 91.9%
''',
                      ),
                      SizedBox(height: 15),
                      sectionCard(
                        title: 'المهارات',
                        content: '''
• إجادة استخدام Microsoft Office  
• تصميم باستخدام Photoshop  
• قواعد البيانات (SQL, Oracle)  
• البرمجة بلغات: Python, Java, C#, HTML, Flutter  
• العمل الجماعي والتفكير الإبداعي  
• إدارة الوقت والتواصل الفعّال  
• إجادة اللغات: العربية، الإنجليزية، التركية
''',
                      ),
                      SizedBox(height: 25),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget infoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: TextStyle(
                color: Colors.deepPurple, fontWeight: FontWeight.bold)),
        Text(value, style: TextStyle(color: Colors.deepPurple[700])),
      ],
    );
  }

  Widget sectionCard({required String title, required String content}) {
    return Card(
      color: Colors.deepPurple[50],
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title,
                style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple)),
            SizedBox(height: 8),
            Text(
              content,
              style: TextStyle(color: Colors.deepPurple[700], height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
