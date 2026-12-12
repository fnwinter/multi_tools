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

public final class ActDeviceUpdateInfoBinding implements ViewBinding {
  public final ImageView firmwareUpdateIcon;
  
  public final TopBarBinding include4;
  
  public final LinearLayout llContent;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvNewVersion;
  
  public final TextView tvOldVersion;
  
  public final TextView tvUpdate;
  
  public final TextView tvUpdateContent;
  
  public final TextView tvVersionTitle;
  
  private ActDeviceUpdateInfoBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView, TopBarBinding paramTopBarBinding, LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5) {
    this.rootView = paramConstraintLayout;
    this.firmwareUpdateIcon = paramImageView;
    this.include4 = paramTopBarBinding;
    this.llContent = paramLinearLayout;
    this.tvNewVersion = paramTextView1;
    this.tvOldVersion = paramTextView2;
    this.tvUpdate = paramTextView3;
    this.tvUpdateContent = paramTextView4;
    this.tvVersionTitle = paramTextView5;
  }
  
  public static ActDeviceUpdateInfoBinding bind(View paramView) {
    int i = R.id.firmware_update_icon;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.include4;
      View view = ViewBindings.findChildViewById(paramView, i);
      if (view != null) {
        TopBarBinding topBarBinding = TopBarBinding.bind(view);
        i = R.id.ll_content;
        LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
        if (linearLayout != null) {
          i = R.id.tv_new_version;
          TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView != null) {
            i = R.id.tv_old_version;
            TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView1 != null) {
              i = R.id.tv_update;
              TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView2 != null) {
                i = R.id.tv_update_content;
                TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView3 != null) {
                  i = R.id.tv_version_title;
                  TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView4 != null)
                    return new ActDeviceUpdateInfoBinding((ConstraintLayout)paramView, imageView, topBarBinding, linearLayout, textView, textView1, textView2, textView3, textView4); 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActDeviceUpdateInfoBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActDeviceUpdateInfoBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_device_update_info, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActDeviceUpdateInfoBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */