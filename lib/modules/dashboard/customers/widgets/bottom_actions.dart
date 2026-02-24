import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../constant/app_theme.dart';

class BottomActions extends StatelessWidget {

  final String customerName;

  const BottomActions({super.key, required this.customerName});

  @override
  Widget build(BuildContext context){
    return Padding(
      padding: const EdgeInsets.fromLTRB(16,0,16,16),
      child: Column(
        children:[

          Row(
            children:[

              /// CONNECT BUTTON (GRADIENT)
              Expanded(
                child: _gradientButton(
                  text: "Connect Via Whatsapp",
                  onTap: () {},
                ),
              ),

              const SizedBox(width:11),

              /// REMOVE BUTTON
              Expanded(
                child: _greyButton(
                  text: "Remove Customer",
                  onTap: ()=>_removeSheet(context),
                ),
              ),
            ],
          ),

          const SizedBox(height:12),

          /// CLOSE DEAL
          SizedBox(
            width:double.infinity,
            child: _greyButton(
              text: "Close Deal",
              onTap: () {},
            ),
          )
        ],
      ),
    );
  }

  /// ---------- GRADIENT BUTTON ----------
  Widget _gradientButton({
    required String text,
    required VoidCallback onTap,
  }){
    return SizedBox(
      height:52,
      width: 175,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: EdgeInsets.zero,
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(5.8),
          ),
        ),
        onPressed: onTap,
        child: Ink(
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Container(
            alignment: Alignment.center,
            child:Text(
              text,
              textAlign: TextAlign.center,
              style: AppTextStyles.label.copyWith(
                fontSize: 14,
                fontWeight: FontWeight.w500,
                letterSpacing: 0,
                height: 1.0,
                color: Colors.white, // or black depending on button
              ),
            )
          ),
        ),
      ),
    );
  }

  /// ---------- GREY BUTTON ----------
  Widget _greyButton({
    required String text,
    required VoidCallback onTap,
  }){
    return SizedBox(
      height:52,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: const Color(0xffD9D9D9),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation:0,
        ),
        onPressed: onTap,
        child: Text(
          text,
          textAlign: TextAlign.center,
          style: AppTextStyles.label.copyWith(
            fontSize: 14,
            fontWeight: FontWeight.w500,
            letterSpacing: 0,
            height: 1.0,
            color: Colors.black, // or black depending on button
          ),
        )
      ),
    );
  }

  /// ---------- REMOVE SHEET ----------
  void _removeSheet(BuildContext context){
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder:(_){
        return Padding(
          padding: const EdgeInsets.fromLTRB(20,28,20,28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children:[

              Text(
                "Are you sure you want to remove the\n$customerName from property list ?",
                textAlign: TextAlign.center,
                style: AppTextStyles.body.copyWith(
                  fontSize:18,
                  fontWeight:FontWeight.w600,
                ),
              ),

              const SizedBox(height:24),

              Row(
                children:[

                  Expanded(
                    child: _gradientButton(
                      text: "No",
                      onTap: ()=>Get.back(),
                    ),
                  ),

                  const SizedBox(width:12),

                  Expanded(
                    child: _greyButton(
                      text: "Yes",
                      onTap: (){
                        Get.back();
                        Get.back();
                      },
                    ),
                  ),
                ],
              )
            ],
          ),
        );
      },
    );
  }
}