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
import com.ltwoo.estep.R;

public final class Act2201DeviceManageBinding implements ViewBinding {
  public final ConstraintLayout clAlterDevicePwd;
  
  public final ConstraintLayout clDeviceUpdate;
  
  public final ConstraintLayout clReset;
  
  public final ConstraintLayout clShifterDeviceUpdate;
  
  public final ConstraintLayout clSpeed;
  
  public final ConstraintLayout deviceInstructions;
  
  public final ConstraintLayout deviceShiftSpeed;
  
  public final TopBarBinding include2;
  
  public final ImageView ivRefreshTimes;
  
  public final LinearLayout linearLayout10;
  
  public final LinearLayout linearLayout12;
  
  public final LinearLayout linearLayout15;
  
  public final LinearLayout linearLayout17;
  
  public final LinearLayout linearLayout5;
  
  public final LinearLayout linearLayout6;
  
  public final LinearLayout linearLayout7;
  
  public final LinearLayout linearLayout8;
  
  public final LinearLayout linearLayout9;
  
  public final ImageView menuIcon1;
  
  public final ImageView menuIcon11;
  
  public final ImageView menuIcon13;
  
  public final ImageView menuIcon2;
  
  public final ImageView menuIcon3;
  
  public final ImageView menuIcon4;
  
  public final ImageView menuIcon5;
  
  public final ImageView menuIcon6;
  
  public final ImageView menuIcon8;
  
  private final ConstraintLayout rootView;
  
  public final ImageView speedArrow;
  
  public final ConstraintLayout triggerShifterSwitch;
  
  public final TextView tv2201ShiftTimes;
  
  public final TextView tv2201Speed;
  
  public final TextView tvNew;
  
  public final TextView tvShiftSpeed;
  
  private Act2201DeviceManageBinding(ConstraintLayout paramConstraintLayout1, ConstraintLayout paramConstraintLayout2, ConstraintLayout paramConstraintLayout3, ConstraintLayout paramConstraintLayout4, ConstraintLayout paramConstraintLayout5, ConstraintLayout paramConstraintLayout6, ConstraintLayout paramConstraintLayout7, ConstraintLayout paramConstraintLayout8, TopBarBinding paramTopBarBinding, ImageView paramImageView1, LinearLayout paramLinearLayout1, LinearLayout paramLinearLayout2, LinearLayout paramLinearLayout3, LinearLayout paramLinearLayout4, LinearLayout paramLinearLayout5, LinearLayout paramLinearLayout6, LinearLayout paramLinearLayout7, LinearLayout paramLinearLayout8, LinearLayout paramLinearLayout9, ImageView paramImageView2, ImageView paramImageView3, ImageView paramImageView4, ImageView paramImageView5, ImageView paramImageView6, ImageView paramImageView7, ImageView paramImageView8, ImageView paramImageView9, ImageView paramImageView10, ImageView paramImageView11, ConstraintLayout paramConstraintLayout9, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4) {
    this.rootView = paramConstraintLayout1;
    this.clAlterDevicePwd = paramConstraintLayout2;
    this.clDeviceUpdate = paramConstraintLayout3;
    this.clReset = paramConstraintLayout4;
    this.clShifterDeviceUpdate = paramConstraintLayout5;
    this.clSpeed = paramConstraintLayout6;
    this.deviceInstructions = paramConstraintLayout7;
    this.deviceShiftSpeed = paramConstraintLayout8;
    this.include2 = paramTopBarBinding;
    this.ivRefreshTimes = paramImageView1;
    this.linearLayout10 = paramLinearLayout1;
    this.linearLayout12 = paramLinearLayout2;
    this.linearLayout15 = paramLinearLayout3;
    this.linearLayout17 = paramLinearLayout4;
    this.linearLayout5 = paramLinearLayout5;
    this.linearLayout6 = paramLinearLayout6;
    this.linearLayout7 = paramLinearLayout7;
    this.linearLayout8 = paramLinearLayout8;
    this.linearLayout9 = paramLinearLayout9;
    this.menuIcon1 = paramImageView2;
    this.menuIcon11 = paramImageView3;
    this.menuIcon13 = paramImageView4;
    this.menuIcon2 = paramImageView5;
    this.menuIcon3 = paramImageView6;
    this.menuIcon4 = paramImageView7;
    this.menuIcon5 = paramImageView8;
    this.menuIcon6 = paramImageView9;
    this.menuIcon8 = paramImageView10;
    this.speedArrow = paramImageView11;
    this.triggerShifterSwitch = paramConstraintLayout9;
    this.tv2201ShiftTimes = paramTextView1;
    this.tv2201Speed = paramTextView2;
    this.tvNew = paramTextView3;
    this.tvShiftSpeed = paramTextView4;
  }
  
  public static Act2201DeviceManageBinding bind(View paramView) {
    int i = R.id.cl_alter_device_pwd;
    ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
    if (constraintLayout != null) {
      i = R.id.cl_device_update;
      ConstraintLayout constraintLayout1 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
      if (constraintLayout1 != null) {
        i = R.id.cl_reset;
        ConstraintLayout constraintLayout2 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
        if (constraintLayout2 != null) {
          i = R.id.cl_shifter_device_update;
          ConstraintLayout constraintLayout3 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
          if (constraintLayout3 != null) {
            i = R.id.cl_speed;
            ConstraintLayout constraintLayout4 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
            if (constraintLayout4 != null) {
              i = R.id.device_instructions;
              ConstraintLayout constraintLayout5 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
              if (constraintLayout5 != null) {
                i = R.id.device_shift_speed;
                ConstraintLayout constraintLayout6 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
                if (constraintLayout6 != null) {
                  i = R.id.include2;
                  View view = ViewBindings.findChildViewById(paramView, i);
                  if (view != null) {
                    TopBarBinding topBarBinding = TopBarBinding.bind(view);
                    i = R.id.iv_refresh_times;
                    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
                    if (imageView != null) {
                      i = R.id.linearLayout10;
                      LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                      if (linearLayout != null) {
                        i = R.id.linearLayout12;
                        LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                        if (linearLayout1 != null) {
                          i = R.id.linearLayout15;
                          LinearLayout linearLayout2 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                          if (linearLayout2 != null) {
                            i = R.id.linearLayout17;
                            LinearLayout linearLayout3 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                            if (linearLayout3 != null) {
                              i = R.id.linearLayout5;
                              LinearLayout linearLayout4 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                              if (linearLayout4 != null) {
                                i = R.id.linearLayout6;
                                LinearLayout linearLayout5 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                if (linearLayout5 != null) {
                                  i = R.id.linearLayout7;
                                  LinearLayout linearLayout6 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                  if (linearLayout6 != null) {
                                    i = R.id.linearLayout8;
                                    LinearLayout linearLayout7 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                    if (linearLayout7 != null) {
                                      i = R.id.linearLayout9;
                                      LinearLayout linearLayout8 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                                      if (linearLayout8 != null) {
                                        i = R.id.menu_icon_1;
                                        ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                        if (imageView1 != null) {
                                          i = R.id.menu_icon_11;
                                          ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                          if (imageView2 != null) {
                                            i = R.id.menu_icon_13;
                                            ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                            if (imageView3 != null) {
                                              i = R.id.menu_icon_2;
                                              ImageView imageView4 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                              if (imageView4 != null) {
                                                i = R.id.menu_icon_3;
                                                ImageView imageView5 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                if (imageView5 != null) {
                                                  i = R.id.menu_icon_4;
                                                  ImageView imageView6 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                  if (imageView6 != null) {
                                                    i = R.id.menu_icon_5;
                                                    ImageView imageView7 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                    if (imageView7 != null) {
                                                      i = R.id.menu_icon_6;
                                                      ImageView imageView8 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                      if (imageView8 != null) {
                                                        i = R.id.menu_icon_8;
                                                        ImageView imageView9 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                        if (imageView9 != null) {
                                                          i = R.id.speed_arrow;
                                                          ImageView imageView10 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                                          if (imageView10 != null) {
                                                            i = R.id.trigger_shifter_switch;
                                                            ConstraintLayout constraintLayout7 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
                                                            if (constraintLayout7 != null) {
                                                              i = R.id.tv_2201_shift_times;
                                                              TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                                                              if (textView != null) {
                                                                i = R.id.tv_2201_speed;
                                                                TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                                                if (textView1 != null) {
                                                                  i = R.id.tv_new;
                                                                  TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                                                  if (textView2 != null) {
                                                                    i = R.id.tv_shift_speed;
                                                                    TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                                                    if (textView3 != null)
                                                                      return new Act2201DeviceManageBinding((ConstraintLayout)paramView, constraintLayout, constraintLayout1, constraintLayout2, constraintLayout3, constraintLayout4, constraintLayout5, constraintLayout6, topBarBinding, imageView, linearLayout, linearLayout1, linearLayout2, linearLayout3, linearLayout4, linearLayout5, linearLayout6, linearLayout7, linearLayout8, imageView1, imageView2, imageView3, imageView4, imageView5, imageView6, imageView7, imageView8, imageView9, imageView10, constraintLayout7, textView, textView1, textView2, textView3); 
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
  
  public static Act2201DeviceManageBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Act2201DeviceManageBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_2201_device_manage, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Act2201DeviceManageBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */