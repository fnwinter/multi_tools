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

public final class Act6300DeviceManageBinding implements ViewBinding {
  public final ConstraintLayout clDeviceUpdate;
  
  public final ConstraintLayout deviceInstructions;
  
  public final TopBarBinding include2;
  
  public final LinearLayout linearLayout8;
  
  public final LinearLayout linearLayout9;
  
  public final ImageView menuIcon4;
  
  public final ImageView menuIcon5;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvNew;
  
  private Act6300DeviceManageBinding(ConstraintLayout paramConstraintLayout1, ConstraintLayout paramConstraintLayout2, ConstraintLayout paramConstraintLayout3, TopBarBinding paramTopBarBinding, LinearLayout paramLinearLayout1, LinearLayout paramLinearLayout2, ImageView paramImageView1, ImageView paramImageView2, TextView paramTextView) {
    this.rootView = paramConstraintLayout1;
    this.clDeviceUpdate = paramConstraintLayout2;
    this.deviceInstructions = paramConstraintLayout3;
    this.include2 = paramTopBarBinding;
    this.linearLayout8 = paramLinearLayout1;
    this.linearLayout9 = paramLinearLayout2;
    this.menuIcon4 = paramImageView1;
    this.menuIcon5 = paramImageView2;
    this.tvNew = paramTextView;
  }
  
  public static Act6300DeviceManageBinding bind(View paramView) {
    int i = R.id.cl_device_update;
    ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
    if (constraintLayout != null) {
      i = R.id.device_instructions;
      ConstraintLayout constraintLayout1 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
      if (constraintLayout1 != null) {
        i = R.id.include2;
        View view = ViewBindings.findChildViewById(paramView, i);
        if (view != null) {
          TopBarBinding topBarBinding = TopBarBinding.bind(view);
          i = R.id.linearLayout8;
          LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
          if (linearLayout != null) {
            i = R.id.linearLayout9;
            LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
            if (linearLayout1 != null) {
              i = R.id.menu_icon_4;
              ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
              if (imageView != null) {
                i = R.id.menu_icon_5;
                ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                if (imageView1 != null) {
                  i = R.id.tv_new;
                  TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView != null)
                    return new Act6300DeviceManageBinding((ConstraintLayout)paramView, constraintLayout, constraintLayout1, topBarBinding, linearLayout, linearLayout1, imageView, imageView1, textView); 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static Act6300DeviceManageBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Act6300DeviceManageBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_6300_device_manage, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Act6300DeviceManageBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */