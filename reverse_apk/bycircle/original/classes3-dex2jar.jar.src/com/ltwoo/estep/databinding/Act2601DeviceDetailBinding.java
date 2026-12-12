package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.angcyo.tablayout.DslTabLayout;
import com.ltwoo.estep.R;
import com.ltwoo.estep.view.ViewPagerForScrollView;

public final class Act2601DeviceDetailBinding implements ViewBinding {
  public final TextView batteryTxt;
  
  public final TextView deviceName;
  
  public final TextView deviceVersion;
  
  public final DslTabLayout dslTabLayout;
  
  public final TopBarBinding include;
  
  public final ImageView itemDeviceImg;
  
  public final ImageView ivBattery;
  
  public final ImageView ivManage;
  
  public final LinearLayout llDd;
  
  private final LinearLayout rootView;
  
  public final TextView textView7;
  
  public final ViewPagerForScrollView vpCtrl;
  
  private Act2601DeviceDetailBinding(LinearLayout paramLinearLayout1, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, DslTabLayout paramDslTabLayout, TopBarBinding paramTopBarBinding, ImageView paramImageView1, ImageView paramImageView2, ImageView paramImageView3, LinearLayout paramLinearLayout2, TextView paramTextView4, ViewPagerForScrollView paramViewPagerForScrollView) {
    this.rootView = paramLinearLayout1;
    this.batteryTxt = paramTextView1;
    this.deviceName = paramTextView2;
    this.deviceVersion = paramTextView3;
    this.dslTabLayout = paramDslTabLayout;
    this.include = paramTopBarBinding;
    this.itemDeviceImg = paramImageView1;
    this.ivBattery = paramImageView2;
    this.ivManage = paramImageView3;
    this.llDd = paramLinearLayout2;
    this.textView7 = paramTextView4;
    this.vpCtrl = paramViewPagerForScrollView;
  }
  
  public static Act2601DeviceDetailBinding bind(View paramView) {
    int i = R.id.battery_txt;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.device_name;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null) {
        i = R.id.device_version;
        TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView2 != null) {
          i = R.id.dslTabLayout;
          DslTabLayout dslTabLayout = (DslTabLayout)ViewBindings.findChildViewById(paramView, i);
          if (dslTabLayout != null) {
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
                    LinearLayout linearLayout = (LinearLayout)paramView;
                    i = R.id.textView7;
                    TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                    if (textView3 != null) {
                      i = R.id.vp_ctrl;
                      ViewPagerForScrollView viewPagerForScrollView = (ViewPagerForScrollView)ViewBindings.findChildViewById(paramView, i);
                      if (viewPagerForScrollView != null)
                        return new Act2601DeviceDetailBinding(linearLayout, textView, textView1, textView2, dslTabLayout, topBarBinding, imageView, imageView1, imageView2, linearLayout, textView3, viewPagerForScrollView); 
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
  
  public static Act2601DeviceDetailBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Act2601DeviceDetailBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_2601_device_detail, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Act2601DeviceDetailBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */