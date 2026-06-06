import 'package:flutter/material.dart';
import 'answer_screen.dart';

class HelpPage extends StatelessWidget {
  HelpPage({super.key});

  final List<Map<String, String>> courseFaqs = [
    {
      'question': 'How do I access my course after purchase?',
      'answer':
          'After your payment is successfully processed. Once verified, your course will usually will be added instantly "course" section. \n⏳ if the payment is deducted but the course does not appear immediately, please wait for a few minutes and refresh the app. \n if you course is still not visible after that please contact support.',
    },
    {
      'question': 'What is included in the course?',
      'answer':
          'The course includes pre-recorded video lessons that you can watch at your own pace, anytime.',
    },
    {
      'question': 'How long will I have access to the course?',
      'answer':
          'You will have full access to the course for 1 year. During this period, you can watch the videos unlimited times.',
    },
    {
      'question': 'Is this course suitable for beginners?',
      'answer':
          '✅ Yes! This course is perfect for beginners. It covers everything from basic to advanced topics in a simple, step-by-step format.',
    },
  ];
  final List<Map<String, String>> paymentFaqs = [
    {
      'question': 'What payment methods do you accept?',
      'answer':
          'We accept payments securely via Google Play Billing. Depending on your Google play account and region, available payment methods may include UPI, debit cards, credit cards, net banking, wallets and other supported options.',
    },
    {
      'question': 'How do I complete the payment process?',
      'answer':
          "To complete your payment, open the course you want to purchase and tap the Buy Now button. you will then be taken to the Google play Billing screen, where you can chose an available payment method and confirm your purchase securely.\nOnce your payment is successful, your course will usually be added instantly to your 'course' section.",
    },

    {
      'question': 'Do you offer refunds for recorded courses?',
      'answer':
          "Since recorded courses are usually unlocked instantly after purchase, refunds are generally not available once course access has been granted. However, refund requests are reviewed based on Google Play’s refund policies and our platform’s applicable course access terms.\n If you believe a purchase was made by mistake or you are facing a billing issue, please contact support or check the refund options available in Google Play.",
    },
  ];
  final List<Map<String, String>> technicalFaqs = [
    {
      'question': 'Video Not Playing - How do I Fix It?',
      'answer':
          'Follow these simple steps:\n1.Check your internet connection strength.\n2.Update the app to latest version.\n3. Restart the app or your device.',
    },
    {
      'question': 'App crashing or freezing - what should I do?',
      'answer': 'Ensure Sufficient Storage space(minimum 1GB free).',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: Text(
          "FAQs",
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        toolbarHeight: 60,
        backgroundColor: Colors.grey.shade300,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(15.0),

          child: Column(
            children: [
              Text(
                "Course Related",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AnswerScreen(
                            valueBool: true,
                            valueListQuestion: courseFaqs[index]["question"]!,
                            valueListAnswer: courseFaqs[index]["answer"]!,
                          ),
                        ),
                      );
                    },
                    child: SizedBox(
                      height: 40,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            flex: 9,

                            child: Text(
                              courseFaqs[index]['question']!,
                              style: TextStyle(
                                fontSize: 15,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 1,
                            child: Center(
                              child: Icon(Icons.arrow_forward_ios, size: 17),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return Divider(color: Colors.grey.shade200);
                },
                itemCount: courseFaqs.length,
              ),
              SizedBox(height: 20),
              Text(
                "Payment Related",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AnswerScreen(
                            valueBool: true,
                            valueListQuestion: paymentFaqs[index]["question"]!,
                            valueListAnswer: paymentFaqs[index]["answer"]!,
                          ),
                        ),
                      );
                    },
                    child: SizedBox(
                      height: 40,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            paymentFaqs[index]['question']!,

                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios, size: 17),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return Divider(color: Colors.grey.shade200);
                },
                itemCount: paymentFaqs.length,
              ),

              SizedBox(height: 20),
              Text(
                "Technical issue",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 20),
              ListView.separated(
                physics: NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                itemBuilder: (context, index) {
                  return InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => AnswerScreen(
                            valueBool: false,
                            valueListQuestion:
                                technicalFaqs[index]["question"]!,
                            valueListAnswer: technicalFaqs[index]["answer"]!,
                          ),
                        ),
                      );
                    },
                    child: SizedBox(
                      height: 40,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            technicalFaqs[index]['question']!,

                            style: TextStyle(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Icon(Icons.arrow_forward_ios, size: 17),
                        ],
                      ),
                    ),
                  );
                },
                separatorBuilder: (context, index) {
                  return Divider(color: Colors.grey.shade200);
                },
                itemCount: technicalFaqs.length,
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}
