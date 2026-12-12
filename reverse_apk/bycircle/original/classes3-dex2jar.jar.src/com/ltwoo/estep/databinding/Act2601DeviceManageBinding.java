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

public final class Act2601DeviceManageBinding implements ViewBinding {
  public final ConstraintLayout clReset;
  
  public final ConstraintLayout clSpeed;
  
  public final ConstraintLayout deviceInstructions;
  
  public final ConstraintLayout deviceUpdate;
  
  public final TopBarBinding include2;
  
  public final LinearLayout linearLayout10;
  
  public final LinearLayout linearLayout6;
  
  public final LinearLayout linearLayout7;
  
  public final LinearLayout linearLayout8;
  
  public final LinearLayout linearLayout9;
  
  public final ImageView menuIcon2;
  
  public final ImageView menuIcon3;
  
  public final ImageView menuIcon4;
  
  public final ImageView menuIcon5;
  
  public final ImageView menuIcon6;
  
  public final ImageView refreshShiftTimes;
  
  private final ConstraintLayout rootView;
  
  public final ImageView speedArrow;
  
  public final TextView tvNew;
  
  public final TextView tvShiftTimes;
  
  public final TextView tvSpeed;
  
  private Act2601DeviceManageBinding(ConstraintLayout paramConstraintLayout1, ConstraintLayout paramConstraintLayout2, ConstraintLayout paramConstraintLayout3, ConstraintLayout paramConstraintLayout4, ConstraintLayout paramConstraintLayout5, TopBarBinding paramTopBarBinding, LinearLayout paramLinearLayout1, LinearLayout paramLinearLayout2, LinearLayout paramLinearLayout3, LinearLayout paramLinearLayout4, LinearLayout paramLinearLayout5, ImageView paramImageView1, ImageView paramImageView2, ImageView paramImageView3, ImageView paramImageView4, ImageView paramImageView5, ImageView paramImageView6, ImageView paramImageView7, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3) {
    this.rootView = paramConstraintLayout1;
    this.clReset = paramConstraintLayout2;
    this.clSpeed = paramConstraintLayout3;
    this.deviceInstructions = paramConstraintLayout4;
    this.deviceUpdate = paramConstraintLayout5;
    this.include2 = paramTopBarBinding;
    this.linearLayout10 = paramLinearLayout1;
    this.linearLayout6 = paramLinearLayout2;
    this.linearLayout7 = paramLinearLayout3;
    this.linearLayout8 = paramLinearLayout4;
    this.linearLayout9 = paramLinearLayout5;
    this.menuIcon2 = paramImageView1;
    this.menuIcon3 = paramImageView2;
    this.menuIcon4 = paramImageView3;
    this.menuIcon5 = paramImageView4;
    this.menuIcon6 = paramImageView5;
    this.refreshShiftTimes = paramImageView6;
    this.speedArrow = paramImageView7;
    this.tvNew = paramTextView1;
    this.tvShiftTimes = paramTextView2;
    this.tvSpeed = paramTextView3;
  }
  
  public static Act2601DeviceManageBinding bind(View paramView) {
    int i = R.id.cl_reset;
    ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
    if (constraintLayout != null) {
      i = R.id.cl_speed;
      ConstraintLayout constraintLayout1 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
      if (constraintLayout1 != null) {
        i = R.id.device_instructions;
        ConstraintLayout constraintLayout2 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
        if (constraintLayout2 != null) {
          i = R.id.device_update;
          ConstraintLayout constraintLayout3 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
          if (constraintLayout3 != null) {
            i = R.id.include2;
            View view = ViewBindings.findChildViewById(paramView, i);
            if (view != null) {
              TopBarBinding topBarBinding = TopBarBinding.bind(view);
              i = R.id.linearLayout10;
              LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
              if (linearLayout != null) {
                i = R.id.linearLayout6;
                LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                if (linearLayout1 != null) {
                  i = R.id.linearLayout7;
                  LinearLayout linearLayout2 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                  if (linearLayout2 != null) {
                    i = R.id.linearLayout8;
                    LinearLayout linearLayout3 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                    if (linearLayout3 != null) {
                      i = R.id.linearLayout9;
                      LinearLayout linearLayout4 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                      if (linearLayout4 != null) {
                        i = R.id.menu_icon_2;
                        ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
                        if (imageView != null) {
                          i = R.id.menu_icon_3;
                          ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                          if (imageView1 != null) {
                            i = R.id.menu_icon_4;
                            ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                            if (imageView2 != null) {
                              i = R.id.menu_icon_5;
                              ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                              if (imageView3 != null) {
                                i = R.id.menu_icon_6;
                                ImageView imageView4 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                if (imageView4 != null) {
                                  i = R.id.refresh_shift_times;
                                  ImageView imageView5 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                  if (imageView5 != null) {
                                    i = R.id.speed_arrow;
                                    ImageView imageView6 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                                    if (imageView6 != null) {
                                      i = R.id.tv_new;
                                      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                                      if (textView != null) {
                                        i = R.id.tv_shift_times;
                                        TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                        if (textView1 != null) {
                                          i = R.id.tv_speed;
                                          TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                          if (textView2 != null)
                                            return new Act2601DeviceManageBinding((ConstraintLayout)paramView, constraintLayout, constraintLayout1, constraintLayout2, constraintLayout3, topBarBinding, linearLayout, linearLayout1, linearLayout2, linearLayout3, linearLayout4, imageView, imageView1, imageView2, imageView3, imageView4, imageView5, imageView6, textView, textView1, textView2); 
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
  
  public static Act2601DeviceManageBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Act2601DeviceManageBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_2601_device_manage, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Act2601DeviceManageBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */