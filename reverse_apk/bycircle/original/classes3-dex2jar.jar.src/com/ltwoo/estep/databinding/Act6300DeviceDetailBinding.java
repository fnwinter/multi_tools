package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.Guideline;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class Act6300DeviceDetailBinding implements ViewBinding {
  public final TextView batteryTxt;
  
  public final TextView deviceName;
  
  public final TextView deviceVersion;
  
  public final Guideline guideline4;
  
  public final ImageView itemDeviceImg;
  
  public final ImageView ivBattery;
  
  public final ImageView ivManage;
  
  public final LinearLayout llGain;
  
  private final LinearLayout rootView;
  
  public final TextView textView7;
  
  public final TextView tvCalibration;
  
  public final TextView tvGain;
  
  public final TextView tvPower;
  
  public final TextView tvRpm;
  
  private Act6300DeviceDetailBinding(LinearLayout paramLinearLayout1, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, Guideline paramGuideline, ImageView paramImageView1, ImageView paramImageView2, ImageView paramImageView3, LinearLayout paramLinearLayout2, TextView paramTextView4, TextView paramTextView5, TextView paramTextView6, TextView paramTextView7, TextView paramTextView8) {
    this.rootView = paramLinearLayout1;
    this.batteryTxt = paramTextView1;
    this.deviceName = paramTextView2;
    this.deviceVersion = paramTextView3;
    this.guideline4 = paramGuideline;
    this.itemDeviceImg = paramImageView1;
    this.ivBattery = paramImageView2;
    this.ivManage = paramImageView3;
    this.llGain = paramLinearLayout2;
    this.textView7 = paramTextView4;
    this.tvCalibration = paramTextView5;
    this.tvGain = paramTextView6;
    this.tvPower = paramTextView7;
    this.tvRpm = paramTextView8;
  }
  
  public static Act6300DeviceDetailBinding bind(View paramView) {
    int i = R.id.battery_txt;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.device_name;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null) {
        i = R.id.device_version;
        TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView2 != null) {
          i = R.id.guideline4;
          Guideline guideline = (Guideline)ViewBindings.findChildViewById(paramView, i);
          if (guideline != null) {
            i = R.id.item_device_img;
            ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
            if (imageView != null) {
              i = R.id.iv_battery;
              ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
              if (imageView1 != null) {
                i = R.id.iv_manage;
                ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                if (imageView2 != null) {
                  i = R.id.ll_gain;
                  LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                  if (linearLayout != null) {
                    i = R.id.textView7;
                    TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                    if (textView3 != null) {
                      i = R.id.tv_calibration;
                      TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                      if (textView4 != null) {
                        i = R.id.tv_gain;
                        TextView textView5 = (TextView)ViewBindings.findChildViewById(paramView, i);
                        if (textView5 != null) {
                          i = R.id.tv_power;
                          TextView textView6 = (TextView)ViewBindings.findChildViewById(paramView, i);
                          if (textView6 != null) {
                            i = R.id.tv_rpm;
                            TextView textView7 = (TextView)ViewBindings.findChildViewById(paramView, i);
                            if (textView7 != null)
                              return new Act6300DeviceDetailBinding((LinearLayout)paramView, textView, textView1, textView2, guideline, imageView, imageView1, imageView2, linearLayout, textView3, textView4, textView5, textView6, textView7); 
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
  
  public static Act6300DeviceDetailBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Act6300DeviceDetailBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_6300_device_detail, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Act6300DeviceDetailBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */