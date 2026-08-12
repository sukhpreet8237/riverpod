import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../core/theme/app_colors.dart';

class AppStepIndicator extends StatelessWidget {

  final int currentStep;

  const AppStepIndicator({
    super.key,
    required this.currentStep,
  });

  static const titles = [

    "Basic",

    "Media",

    "Details",

    "Organiser",

    "Preview",

  ];

  @override
  Widget build(BuildContext context) {

    final theme = context.appTheme;

    return Row(

      children: List.generate(

        titles.length,

            (index){

          final completed=index<currentStep;

          final active=index==currentStep;

          return Expanded(

            child: Row(

              children:[

                Expanded(

                  child: Column(

                    children:[

                      AnimatedContainer(

                        duration:
                        const Duration(milliseconds:350),

                        curve: Curves.easeOutCubic,

                        width:active ? 46.w : 40.w,

                        height:active ? 46.w : 40.w,

                        decoration:BoxDecoration(

                          shape:BoxShape.circle,

                          gradient:active
                              ?theme.goldGradient
                              :null,

                          color:completed
                              ?theme.sage
                              :theme.surface,

                          border:Border.all(

                            color:active
                                ?Colors.transparent
                                :completed
                                ?theme.sage
                                :theme.border,

                            width: completed ? 1 : 1.2,

                          ),

                          boxShadow:active
                              ?[
                            BoxShadow(

                              color:theme.accentGold
                                  .withOpacity(.40),

                              blurRadius:22,

                              spreadRadius: 1,

                            ),
                          ]
                              :[],

                        ),

                        child:Center(

                          child:completed

                              ?const Icon(

                            Icons.check,

                            color:Colors.white,

                            size:18,

                          )

                              :Text(

                            "${index+1}",

                            style:TextStyle(

                              color:active
                                  ?theme.primary
                                  :theme.textSecondary,

                              fontWeight:FontWeight.w800,

                              fontSize: active ? 16.sp : 14.sp,

                            ),

                          ),

                        ),

                      ),

                      SizedBox(height:8.h),

                      Text(

                        titles[index],

                        textAlign:TextAlign.center,

                        style:TextStyle(

                          fontSize:11.sp,

                          fontWeight:active
                              ?FontWeight.bold
                              :FontWeight.w500,

                          letterSpacing: active ? 0.3 : 0.1,

                          color:active
                              ?theme.primaryAccent
                              :theme.textSecondary,

                        ),

                      ),

                    ],

                  ),

                ),

                if(index!=titles.length-1)

                  Expanded(

                    child:Container(

                      margin:EdgeInsets.only(bottom:28.h),

                      height:3,

                      color:index<currentStep
                          ?theme.sage
                          :theme.border,

                    ),

                  ),

              ],

            ),

          );

        },

      ),

    );

  }

}