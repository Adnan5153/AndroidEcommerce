import 'package:androidpractice/utils/constants/colors.dart';
import 'package:androidpractice/utils/constants/image_strings.dart';
import 'package:androidpractice/utils/helpers/helper_functions.dart';
import 'package:flutter/material.dart';

import '../../../../common/styles/spacing_styles.dart';
import '../../../../utils/constants/sizes.dart';
import '../../../../utils/constants/text_strings.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final dark = THelperFunctions.isDarkMode(context);
    return Scaffold(
      body: SingleChildScrollView(
          child: Padding(
        padding: TSpacingStyle.paddingWithAppBarHeight,
        child: Column(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Image(
                  height: 60,
                  image: AssetImage(
                      dark ? TImages.appLogoDark : TImages.appLogoLight),
                ),
                const SizedBox(height: TSizes.spacingSm),
                Text(TTexts.loginTitle,
                    style: Theme.of(context).textTheme.headlineMedium),
                const SizedBox(height: TSizes.spacingMd),
                Text(TTexts.loginSubTitle,
                    style: Theme.of(context).textTheme.bodyMedium),

                // Form
                Form(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        vertical: TSizes.sectionSpacingLarge),
                    child: Column(
                      children: [
                        TextFormField(
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.arrow_forward),
                            labelText: TTexts.emailLabel,
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: TSizes.spacingMd),
                        TextFormField(
                          decoration: const InputDecoration(
                            prefixIcon: Icon(Icons.lock),
                            labelText: TTexts.passwordLabel,
                            border: OutlineInputBorder(),
                          ),
                          obscureText: true,
                        ),
                        const SizedBox(height: TSizes.spacingMd),

                        // Remember me and forgot password
                        Row(
                          children: [
                            Row(
                              children: [
                                Checkbox(value: false, onChanged: (value) {}),
                                const Text(TTexts.rememberMe),
                              ],
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: () {},
                              child: const Text(TTexts.forgotPassword),
                            ),
                          ],
                        ),
                        const SizedBox(height: TSizes.spacingSm),

                        // Login Button
                        SizedBox(
                          width: double.infinity,
                          child: ElevatedButton(
                              onPressed: () {},
                              child: const Text(TTexts.signIn)),
                        ),
                        const SizedBox(height: TSizes.sectionSpacingSmall),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                              onPressed: () {},
                              child: const Text(TTexts.createAccount)),
                        ),
                        const SizedBox(height: TSizes.sectionSpacingSmall),
                      ],
                    ),
                  ),
                ),

                // Divider with text
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Flexible(
                      child: Divider(
                        color: dark ? TColors.darkGrey : TColors.grey,
                        thickness: 0.5,
                        indent: 60,
                        endIndent: 5,
                      ),
                    ),
                    Text(
                      TTexts.orSignInWith[0].toUpperCase() + TTexts.orSignInWith.substring(1),
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    Flexible(
                      child: Divider(
                        color: dark ? TColors.darkGrey : TColors.grey,
                        thickness: 0.5,
                        indent: 5,
                        endIndent: 60,
                      ),
                    ),
                  ],
                ),
                // Footer with social media icons
                
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: dark ? TColors.darkGrey : TColors.grey),
                        borderRadius: BorderRadius.circular(TSizes.borderRadiusMedium),
                      ),
                      child: IconButton(
                        icon: const Icon(Icons.facebook),
                        onPressed: () {},
                      ),
                    )
                  ],
                ),
              ],
            )
          ],
        ),
      )),
    );
  }
}
