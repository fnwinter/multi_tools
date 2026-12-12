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

public final class Act2402DeviceManageBinding implements ViewBinding {
  public final ConstraintLayout clAlterDevicePwd;
  
  public final ConstraintLayout clDeviceUpdate;
  
  public final ConstraintLayout clOneTouch;
  
  public final ConstraintLayout clReset;
  
  public final ConstraintLayout deviceInstructions;
  
  public final TopBarBinding include2;
  
  public final ImageView ivRefreshTimes;
  
  public final LinearLayout linearLayout10;
  
  public final LinearLayout linearLayout11;
  
  public final LinearLayout linearLayout5;
  
  public final LinearLayout linearLayout7;
  
  public final LinearLayout linearLayout8;
  
  public final LinearLayout linearLayout9;
  
  public final ImageView menuIcon1;
  
  public final ImageView menuIcon3;
  
  public final ImageView menuIcon4;
  
  public final ImageView menuIcon5;
  
  public final ImageView menuIcon6;
  
  public final ImageView menuIcon7;
  
  private final ConstraintLayout rootView;
  
  public final SwitchButton sbOneTouch;
  
  public final TextView tv2501ShiftTimes;
  
  public final TextView tvNew;
  
  private Act2402DeviceManageBinding(ConstraintLayout paramConstraintLayout1, ConstraintLayout paramConstraintLayout2, ConstraintLayout paramConstraintLayout3, ConstraintLayout paramConstraintLayout4, ConstraintLayout paramConstraintLayout5, ConstraintLayout paramConstraintLayout6, TopBarBinding paramTopBarBinding, ImageView paramImageView1, LinearLayout paramLinearLayout1, LinearLayout paramLinearLayout2, LinearLayout paramLinearLayout3, LinearLayout paramLinearLayout4, LinearLayout paramLinearLayout5, LinearLayout paramLinearLayout6, ImageView paramImageView2, ImageView paramImageView3, ImageView paramImageView4, ImageView paramImageView5, ImageView paramImageView6, ImageView paramImageView7, SwitchButton paramSwitchButton, TextView paramTextView1, TextView paramTextView2) {
    this.rootView = paramConstraintLayout1;
    this.clAlterDevicePwd = paramConstraintLayout2;
    this.clDeviceUpdate = paramConstraintLayout3;
    this.clOneTouch = paramConstraintLayout4;
    this.clReset = paramConstraintLayout5;
    this.deviceInstructions = paramConstraintLayout6;
    this.include2 = paramTopBarBinding;
    this.ivRefreshTimes = paramImageView1;
    this.linearLayout10 = paramLinearLayout1;
    this.linearLayout11 = paramLinearLayout2;
    this.linearLayout5 = paramLinearLayout3;
    this.linearLayout7 = paramLinearLayout4;
    this.linearLayout8 = paramLinearLayout5;
    this.linearLayout9 = paramLinearLayout6;
    this.menuIcon1 = paramImageView2;
    this.menuIcon3 = paramImageView3;
    this.menuIcon4 = paramImageView4;
    this.menuIcon5 = paramImageView5;
    this.menuIcon6 = paramImageView6;
    this.menuIcon7 = paramImageView7;
    this.sbOneTouch = paramSwitchButton;
    this.tv2501ShiftTimes = paramTextView1;
    this.tvNew = paramTextView2;
  }
  
  public static Act2402DeviceManageBinding bind(View paramView) {
    int i = R.id.cl_alter_device_pwd;
    ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
    if (constraintLayout != null) {
      i = R.id.cl_device_update;
      ConstraintLayout constraintLayout1 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
      if (constraintLayout1 != null) {
        i = R.id.cl_one_touch;
        ConstraintLayout constraintLayout2 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
        if (constraintLayout2 != null) {
          i = R.id.cl_reset;
          ConstraintLayout constraintLayout3 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
          if (constraintLayout3 != null) {
            i = R.id.device_instructions;
            ConstraintLayout constraintLayout4 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
            if (constraintLayout4 != null) {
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
                    i = R.id.linearLayout11;
                    LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                    if (linearLayout1 != null) {
                      i = R.id.linearLayout5;
                      LinearLayout linearLayout2 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                      if (linearLayout2 != null) {
                        i = R.id.linearLayout7;
                        LinearLayout linearLayout3 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                        if (linearLayout3 != null) {
                          i = R.id.linearLayout8;
                          LinearLayout linearLayout4 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                          if (linearLayout4 != null) {
                            i = R.id.linearLayout9;
                            LinearLayout linearLayout5 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                            if (linearLayout5 != null) {
                              i = R.id.menu_icon_1;
                              ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                              if (imageView1 != null) {
                                i = R.id.menu_icon_3;
                                ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                if (imageView2 != null) {
                                  i = R.id.menu_icon_4;
                                  ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                  if (imageView3 != null) {
                                    i = R.id.menu_icon_5;
                                    ImageView imageView4 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                    if (imageView4 != null) {
                                      i = R.id.menu_icon_6;
                                      ImageView imageView5 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                      if (imageView5 != null) {
                                        i = R.id.menu_icon_7;
                                        ImageView imageView6 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                        if (imageView6 != null) {
                                          i = R.id.sb_one_touch;
                                          SwitchButton switchButton = (SwitchButton)ViewBindings.findChildViewById(paramView, i);
                                          if (switchButton != null) {
                                            i = R.id.tv_2501_shift_times;
                                            TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                                            if (textView != null) {
                                              i = R.id.tv_new;
                                              TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                              if (textView1 != null)
                                                return new Act2402DeviceManageBinding((ConstraintLayout)paramView, constraintLayout, constraintLayout1, constraintLayout2, constraintLayout3, constraintLayout4, topBarBinding, imageView, linearLayout, linearLayout1, linearLayout2, linearLayout3, linearLayout4, linearLayout5, imageView1, imageView2, imageView3, imageView4, imageView5, imageView6, switchButton, textView, textView1); 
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
  
  public static Act2402DeviceManageBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Act2402DeviceManageBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_2402_device_manage, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Act2402DeviceManageBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */