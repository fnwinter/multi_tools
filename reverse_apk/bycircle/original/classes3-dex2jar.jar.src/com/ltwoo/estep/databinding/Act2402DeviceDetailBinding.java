package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.Guideline;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class Act2402DeviceDetailBinding implements ViewBinding {
  public final TextView batteryTxt;
  
  public final TextView deviceName;
  
  public final TextView deviceVersion;
  
  public final FrameLayout flCtrl;
  
  public final Guideline guideline4;
  
  public final TopBarBinding include;
  
  public final ImageView itemDeviceImg;
  
  public final ImageView ivBattery;
  
  public final ImageView ivManage;
  
  private final LinearLayout rootView;
  
  public final TextView textView7;
  
  private Act2402DeviceDetailBinding(LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, FrameLayout paramFrameLayout, Guideline paramGuideline, TopBarBinding paramTopBarBinding, ImageView paramImageView1, ImageView paramImageView2, ImageView paramImageView3, TextView paramTextView4) {
    this.rootView = paramLinearLayout;
    this.batteryTxt = paramTextView1;
    this.deviceName = paramTextView2;
    this.deviceVersion = paramTextView3;
    this.flCtrl = paramFrameLayout;
    this.guideline4 = paramGuideline;
    this.include = paramTopBarBinding;
    this.itemDeviceImg = paramImageView1;
    this.ivBattery = paramImageView2;
    this.ivManage = paramImageView3;
    this.textView7 = paramTextView4;
  }
  
  public static Act2402DeviceDetailBinding bind(View paramView) {
    int i = R.id.battery_txt;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.device_name;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null) {
        i = R.id.device_version;
        TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView2 != null) {
          i = R.id.fl_ctrl;
          FrameLayout frameLayout = (FrameLayout)ViewBindings.findChildViewById(paramView, i);
          if (frameLayout != null) {
            i = R.id.guideline4;
            Guideline guideline = (Guideline)ViewBindings.findChildViewById(paramView, i);
            if (guideline != null) {
              i = R.id.include;
              View view = ViewBindings.findChildViewById(paramView, i);
              if (view != null) {
                TopBarBinding topBarBinding = TopBarBinding.bind(view);
                i = R.id.item_device_img;
                ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
                if (imageView != null) {
                  i = R.id.iv_battery;
                  ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                  if (imageView1 != null) {
                    i = R.id.iv_manage;
                    ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                    if (imageView2 != null) {
                      i = R.id.textView7;
                      TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                      if (textView3 != null)
                        return new Act2402DeviceDetailBinding((LinearLayout)paramView, textView, textView1, textView2, frameLayout, guideline, topBarBinding, imageView, imageView1, imageView2, textView3); 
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
  
  public static Act2402DeviceDetailBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Act2402DeviceDetailBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_2402_device_detail, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Act2402DeviceDetailBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */