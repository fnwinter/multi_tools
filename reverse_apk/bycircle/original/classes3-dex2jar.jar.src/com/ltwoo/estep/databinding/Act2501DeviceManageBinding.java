package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.kyleduo.switchbutton.SwitchButton;
import com.ltwoo.estep.R;

public final class Act2501DeviceManageBinding implements ViewBinding {
  public final ConstraintLayout clAlterDevicePwd;
  
  public final ConstraintLayout clDeviceFrontUpdate;
  
  public final ConstraintLayout clDeviceUpdate;
  
  public final ConstraintLayout clGearProtect;
  
  public final ConstraintLayout clOneTouch;
  
  public final ConstraintLayout clReset;
  
  public final ConstraintLayout clShifterDeviceUpdate;
  
  public final ConstraintLayout clSpeed;
  
  public final ConstraintLayout deviceInstructions;
  
  public final ConstraintLayout deviceShiftSpeed;
  
  public final ConstraintLayout fdMechanicalHighPositionReset;
  
  public final ImageView imageview16;
  
  public final TopBarBinding include2;
  
  public final ImageView ivRefreshTimes;
  
  public final LinearLayout linearLayout10;
  
  public final LinearLayout linearLayout11;
  
  public final LinearLayout linearLayout12;
  
  public final LinearLayout linearLayout13;
  
  public final LinearLayout linearLayout14;
  
  public final LinearLayout linearLayout15;
  
  public final LinearLayout linearLayout16;
  
  public final LinearLayout linearLayout17;
  
  public final LinearLayout linearLayout5;
  
  public final LinearLayout linearLayout6;
  
  public final LinearLayout linearLayout7;
  
  public final LinearLayout linearLayout8;
  
  public final LinearLayout linearLayout9;
  
  public final ImageView menuIcon1;
  
  public final ImageView menuIcon10;
  
  public final ImageView menuIcon11;
  
  public final ImageView menuIcon12;
  
  public final ImageView menuIcon13;
  
  public final ImageView menuIcon2;
  
  public final ImageView menuIcon3;
  
  public final ImageView menuIcon4;
  
  public final ImageView menuIcon5;
  
  public final ImageView menuIcon6;
  
  public final ImageView menuIcon7;
  
  public final ImageView menuIcon8;
  
  public final ImageView menuIcon9;
  
  private final ConstraintLayout rootView;
  
  public final SwitchButton sbOneTouch;
  
  public final ImageView speedArrow;
  
  public final SwitchButton swGearProtect;
  
  public final ConstraintLayout toolBox;
  
  public final ConstraintLayout triggerShifterSwitch;
  
  public final TextView tv2501ShiftTimes;
  
  public final TextView tv2501Speed;
  
  public final TextView tvNew;
  
  public final TextView tvShiftSpeed;
  
  private Act2501DeviceManageBinding(ConstraintLayout paramConstraintLayout1, ConstraintLayout paramConstraintLayout2, ConstraintLayout paramConstraintLayout3, ConstraintLayout paramConstraintLayout4, ConstraintLayout paramConstraintLayout5, ConstraintLayout paramConstraintLayout6, ConstraintLayout paramConstraintLayout7, ConstraintLayout paramConstraintLayout8, ConstraintLayout paramConstraintLayout9, ConstraintLayout paramConstraintLayout10, ConstraintLayout paramConstraintLayout11, ConstraintLayout paramConstraintLayout12, ImageView paramImageView1, TopBarBinding paramTopBarBinding, ImageView paramImageView2, LinearLayout paramLinearLayout1, LinearLayout paramLinearLayout2, LinearLayout paramLinearLayout3, LinearLayout paramLinearLayout4, LinearLayout paramLinearLayout5, LinearLayout paramLinearLayout6, LinearLayout paramLinearLayout7, LinearLayout paramLinearLayout8, LinearLayout paramLinearLayout9, LinearLayout paramLinearLayout10, LinearLayout paramLinearLayout11, LinearLayout paramLinearLayout12, LinearLayout paramLinearLayout13, ImageView paramImageView3, ImageView paramImageView4, ImageView paramImageView5, ImageView paramImageView6, ImageView paramImageView7, ImageView paramImageView8, ImageView paramImageView9, ImageView paramImageView10, ImageView paramImageView11, ImageView paramImageView12, ImageView paramImageView13, ImageView paramImageView14, ImageView paramImageView15, SwitchButton paramSwitchButton1, ImageView paramImageView16, SwitchButton paramSwitchButton2, ConstraintLayout paramConstraintLayout13, ConstraintLayout paramConstraintLayout14, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4) {
    this.rootView = paramConstraintLayout1;
    this.clAlterDevicePwd = paramConstraintLayout2;
    this.clDeviceFrontUpdate = paramConstraintLayout3;
    this.clDeviceUpdate = paramConstraintLayout4;
    this.clGearProtect = paramConstraintLayout5;
    this.clOneTouch = paramConstraintLayout6;
    this.clReset = paramConstraintLayout7;
    this.clShifterDeviceUpdate = paramConstraintLayout8;
    this.clSpeed = paramConstraintLayout9;
    this.deviceInstructions = paramConstraintLayout10;
    this.deviceShiftSpeed = paramConstraintLayout11;
    this.fdMechanicalHighPositionReset = paramConstraintLayout12;
    this.imageview16 = paramImageView1;
    this.include2 = paramTopBarBinding;
    this.ivRefreshTimes = paramImageView2;
    this.linearLayout10 = paramLinearLayout1;
    this.linearLayout11 = paramLinearLayout2;
    this.linearLayout12 = paramLinearLayout3;
    this.linearLayout13 = paramLinearLayout4;
    this.linearLayout14 = paramLinearLayout5;
    this.linearLayout15 = paramLinearLayout6;
    this.linearLayout16 = paramLinearLayout7;
    this.linearLayout17 = paramLinearLayout8;
    this.linearLayout5 = paramLinearLayout9;
    this.linearLayout6 = paramLinearLayout10;
    this.linearLayout7 = paramLinearLayout11;
    this.linearLayout8 = paramLinearLayout12;
    this.linearLayout9 = paramLinearLayout13;
    this.menuIcon1 = paramImageView3;
    this.menuIcon10 = paramImageView4;
    this.menuIcon11 = paramImageView5;
    this.menuIcon12 = paramImageView6;
    this.menuIcon13 = paramImageView7;
    this.menuIcon2 = paramImageView8;
    this.menuIcon3 = paramImageView9;
    this.menuIcon4 = paramImageView10;
    this.menuIcon5 = paramImageView11;
    this.menuIcon6 = paramImageView12;
    this.menuIcon7 = paramImageView13;
    this.menuIcon8 = paramImageView14;
    this.menuIcon9 = paramImageView15;
    this.sbOneTouch = paramSwitchButton1;
    this.speedArrow = paramImageView16;
    this.swGearProtect = paramSwitchButton2;
    this.toolBox = paramConstraintLayout13;
    this.triggerShifterSwitch = paramConstraintLayout14;
    this.tv2501ShiftTimes = paramTextView1;
    this.tv2501Speed = paramTextView2;
    this.tvNew = paramTextView3;
    this.tvShiftSpeed = paramTextView4;
  }
  
  public static Act2501DeviceManageBinding bind(View paramView) {
    int i = R.id.cl_alter_device_pwd;
    ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
    if (constraintLayout != null) {
      i = R.id.cl_device_front_update;
      ConstraintLayout constraintLayout1 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
      if (constraintLayout1 != null) {
        i = R.id.cl_device_update;
        ConstraintLayout constraintLayout2 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
        if (constraintLayout2 != null) {
          i = R.id.cl_gear_protect;
          ConstraintLayout constraintLayout3 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
          if (constraintLayout3 != null) {
            i = R.id.cl_one_touch;
            ConstraintLayout constraintLayout4 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
            if (constraintLayout4 != null) {
              i = R.id.cl_reset;
              ConstraintLayout constraintLayout5 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
              if (constraintLayout5 != null) {
                i = R.id.cl_shifter_device_update;
                ConstraintLayout constraintLayout6 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
                if (constraintLayout6 != null) {
                  i = R.id.cl_speed;
                  ConstraintLayout constraintLayout7 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
                  if (constraintLayout7 != null) {
                    i = R.id.device_instructions;
                    ConstraintLayout constraintLayout8 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
                    if (constraintLayout8 != null) {
                      i = R.id.device_shift_speed;
                      ConstraintLayout constraintLayout9 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
                      if (constraintLayout9 != null) {
                        i = R.id.fd_mechanical_high_position_reset;
                        ConstraintLayout constraintLayout10 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
                        if (constraintLayout10 != null) {
                          i = R.id.imageview16;
                          ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
                          if (imageView != null) {
                            i = R.id.include2;
                            View view = ViewBindings.findChildViewById(paramView, i);
                            if (view != null) {
                              TopBarBinding topBarBinding = TopBarBinding.bind(view);
                              i = R.id.iv_refresh_times;
                              ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                              if (imageView1 != null) {
                                i = R.id.linearLayout10;
                                LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                if (linearLayout != null) {
                                  i = R.id.linearLayout11;
                                  LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                  if (linearLayout1 != null) {
                                    i = R.id.linearLayout12;
                                    LinearLayout linearLayout2 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                    if (linearLayout2 != null) {
                                      i = R.id.linearLayout13;
                                      LinearLayout linearLayout3 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                      if (linearLayout3 != null) {
                                        i = R.id.linearLayout14;
                                        LinearLayout linearLayout4 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                        if (linearLayout4 != null) {
                                          i = R.id.linearLayout15;
                                          LinearLayout linearLayout5 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                          if (linearLayout5 != null) {
                                            i = R.id.linearLayout16;
                                            LinearLayout linearLayout6 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                            if (linearLayout6 != null) {
                                              i = R.id.linearLayout17;
                                              LinearLayout linearLayout7 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                              if (linearLayout7 != null) {
                                                i = R.id.linearLayout5;
                                                LinearLayout linearLayout8 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                                if (linearLayout8 != null) {
                                                  i = R.id.linearLayout6;
                                                  LinearLayout linearLayout9 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                                  if (linearLayout9 != null) {
                                                    i = R.id.linearLayout7;
                                                    LinearLayout linearLayout10 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                                    if (linearLayout10 != null) {
                                                      i = R.id.linearLayout8;
                                                      LinearLayout linearLayout11 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                                      if (linearLayout11 != null) {
                                                        i = R.id.linearLayout9;
                                                        LinearLayout linearLayout12 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                                        if (linearLayout12 != null) {
                                                          i = R.id.menu_icon_1;
                                                          ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                          if (imageView2 != null) {
                                                            i = R.id.menu_icon_10;
                                                            ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                            if (imageView3 != null) {
                                                              i = R.id.menu_icon_11;
                                                              ImageView imageView4 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                              if (imageView4 != null) {
                                                                i = R.id.menu_icon_12;
                                                                ImageView imageView5 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                                if (imageView5 != null) {
                                                                  i = R.id.menu_icon_13;
                                                                  ImageView imageView6 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                                  if (imageView6 != null) {
                                                                    i = R.id.menu_icon_2;
                                                                    ImageView imageView7 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                                    if (imageView7 != null) {
                                                                      i = R.id.menu_icon_3;
                                                                      ImageView imageView8 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                                      if (imageView8 != null) {
                                                                        i = R.id.menu_icon_4;
                                                                        ImageView imageView9 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                                        if (imageView9 != null) {
                                                                          i = R.id.menu_icon_5;
                                                                          ImageView imageView10 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                                          if (imageView10 != null) {
                                                                            i = R.id.menu_icon_6;
                                                                            ImageView imageView11 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                                            if (imageView11 != null) {
                                                                              i = R.id.menu_icon_7;
                                                                              ImageView imageView12 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                                              if (imageView12 != null) {
                                                                                i = R.id.menu_icon_8;
                                                                                ImageView imageView13 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                                                if (imageView13 != null) {
                                                                                  i = R.id.menu_icon_9;
                                                                                  ImageView imageView14 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                                                  if (imageView14 != null) {
                                                                                    i = R.id.sb_one_touch;
                                                                                    SwitchButton switchButton = (SwitchButton)ViewBindings.findChildViewById(paramView, i);
                                                                                    if (switchButton != null) {
                                                                                      i = R.id.speed_arrow;
                                                                                      ImageView imageView15 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                                                      if (imageView15 != null) {
                                                                                        i = R.id.sw_gear_protect;
                                                                                        SwitchButton switchButton1 = (SwitchButton)ViewBindings.findChildViewById(paramView, i);
                                                                                        if (switchButton1 != null) {
                                                                                          i = R.id.tool_box;
                                                                                          ConstraintLayout constraintLayout11 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
                                                                                          if (constraintLayout11 != null) {
                                                                                            i = R.id.trigger_shifter_switch;
                                                                                            ConstraintLayout constraintLayout12 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
                                                                                            if (constraintLayout12 != null) {
                                                                                              i = R.id.tv_2501_shift_times;
                                                                                              TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                                                                                              if (textView != null) {
                                                                                                i = R.id.tv_2501_speed;
                                                                                                TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                                                                                if (textView1 != null) {
                                                                                                  i = R.id.tv_new;
                                                                                                  TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                                                                                  if (textView2 != null) {
                                                                                                    i = R.id.tv_shift_speed;
                                                                                                    TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                                                                                    if (textView3 != null)
                                                                                                      return new Act2501DeviceManageBinding((ConstraintLayout)paramView, constraintLayout, constraintLayout1, constraintLayout2, constraintLayout3, constraintLayout4, constraintLayout5, constraintLayout6, constraintLayout7, constraintLayout8, constraintLayout9, constraintLayout10, imageView, topBarBinding, imageView1, linearLayout, linearLayout1, linearLayout2, linearLayout3, linearLayout4, linearLayout5, linearLayout6, linearLayout7, linearLayout8, linearLayout9, linearLayout10, linearLayout11, linearLayout12, imageView2, imageView3, imageView4, imageView5, imageView6, imageView7, imageView8, imageView9, imageView10, imageView11, imageView12, imageView13, imageView14, switchButton, imageView15, switchButton1, constraintLayout11, constraintLayout12, textView, textView1, textView2, textView3); 
                                                                                                  } 
                                                                                                } 
                                                                                              } 
                                                                                            } 
                                                                                          } 
                                                                                        } 
                                                                                      } 
                                                                                    } 
                                                                                  } 
                                                                                } 
                                                                              } 
                                                                            } 
                                                                          } 
                                                                        } 
                                                                      } 
                                                                    } 
                                                                  } 
                                                                } 
                                                              } 
                                                            } 
                                                          } 
                                                        } 
                                                      } 
                                                    } 
                                                  } 
                                                } 
                                              } 
                                            } 
                                          } 
                                        } 
                                      } 
                                    } 
                                  } 
                                } 
                              } 
                            } 
                          } 
                        } 
                      } 
                    } 
                  } 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static Act2501DeviceManageBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Act2501DeviceManageBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_2501_device_manage, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Act2501DeviceManageBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */