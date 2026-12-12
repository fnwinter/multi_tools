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
import com.ltwoo.estep.view.GearView;

public final class Act7402DeviceDetailBinding implements ViewBinding {
  public final TextView batteryTxt;
  
  public final TextView deviceName;
  
  public final TextView deviceVersion;
  
  public final ImageView gearDown;
  
  public final ImageView gearUp;
  
  public final Guideline guideline4;
  
  public final GearView gvBack;
  
  public final TopBarBinding include;
  
  public final ImageView itemDeviceImg;
  
  public final ImageView ivBattery;
  
  public final ImageView ivManage;
  
  public final ImageView ivRevoke;
  
  private final LinearLayout rootView;
  
  public final TextView textView28;
  
  public final TextView textView29;
  
  public final TextView textView7;
  
  public final TextView tvBackGear;
  
  private Act7402DeviceDetailBinding(LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, ImageView paramImageView1, ImageView paramImageView2, Guideline paramGuideline, GearView paramGearView, TopBarBinding paramTopBarBinding, ImageView paramImageView3, ImageView paramImageView4, ImageView paramImageView5, ImageView paramImageView6, TextView paramTextView4, TextView paramTextView5, TextView paramTextView6, TextView paramTextView7) {
    this.rootView = paramLinearLayout;
    this.batteryTxt = paramTextView1;
    this.deviceName = paramTextView2;
    this.deviceVersion = paramTextView3;
    this.gearDown = paramImageView1;
    this.gearUp = paramImageView2;
    this.guideline4 = paramGuideline;
    this.gvBack = paramGearView;
    this.include = paramTopBarBinding;
    this.itemDeviceImg = paramImageView3;
    this.ivBattery = paramImageView4;
    this.ivManage = paramImageView5;
    this.ivRevoke = paramImageView6;
    this.textView28 = paramTextView4;
    this.textView29 = paramTextView5;
    this.textView7 = paramTextView6;
    this.tvBackGear = paramTextView7;
  }
  
  public static Act7402DeviceDetailBinding bind(View paramView) {
    int i = R.id.battery_txt;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.device_name;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null) {
        i = R.id.device_version;
        TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView2 != null) {
          i = R.id.gear_down;
          ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
          if (imageView != null) {
            i = R.id.gear_up;
            ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
            if (imageView1 != null) {
              i = R.id.guideline4;
              Guideline guideline = (Guideline)ViewBindings.findChildViewById(paramView, i);
              if (guideline != null) {
                i = R.id.gv_back;
                GearView gearView = (GearView)ViewBindings.findChildViewById(paramView, i);
                if (gearView != null) {
                  i = R.id.include;
                  View view = ViewBindings.findChildViewById(paramView, i);
                  if (view != null) {
                    TopBarBinding topBarBinding = TopBarBinding.bind(view);
                    i = R.id.item_device_img;
                    ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                    if (imageView2 != null) {
                      i = R.id.iv_battery;
                      ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                      if (imageView3 != null) {
                        i = R.id.iv_manage;
                        ImageView imageView4 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                        if (imageView4 != null) {
                          i = R.id.iv_revoke;
                          ImageView imageView5 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                          if (imageView5 != null) {
                            i = R.id.textView28;
                            TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                            if (textView3 != null) {
                              i = R.id.textView29;
                              TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                              if (textView4 != null) {
                                i = R.id.textView7;
                                TextView textView5 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                if (textView5 != null) {
                                  i = R.id.tv_back_gear;
                                  TextView textView6 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                  if (textView6 != null)
                                    return new Act7402DeviceDetailBinding((LinearLayout)paramView, textView, textView1, textView2, imageView, imageView1, guideline, gearView, topBarBinding, imageView2, imageView3, imageView4, imageView5, textView3, textView4, textView5, textView6); 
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
  
  public static Act7402DeviceDetailBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Act7402DeviceDetailBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_7402_device_detail, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Act7402DeviceDetailBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */