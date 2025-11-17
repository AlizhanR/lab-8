import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'constants/colors.dart';
import 'constants/text_styles_value.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.PrimaryColor,
      body: Column(
        children: [
          Expanded(
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text("home.hello".tr(), style: AppTextStyles.px12blue),
                  const SizedBox(height: 8),
                  Text("home.edited".tr(), style: AppTextStyles.superSmall),
                ],
              ),
            ),
          ),

          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
            decoration: BoxDecoration(
              color: AppColors.CreamColor,
              borderRadius: const BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              ),
            ),
            child: Column(
              children: [
                Text("language.change".tr(), style: AppTextStyles.px10blue),
                const SizedBox(height: 12),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _langButton("RU", const Locale("ru")),
                    _langButton("EN", const Locale("en")),
                    _langButton("KZ", const Locale("kk")),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _langButton(String label, Locale locale) {
    return ElevatedButton(
      onPressed: () => context.setLocale(locale),
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.Azure,
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      child: Text(label),
    );
  }
}
