package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class Act2501DeviceInfoBinding implements ViewBinding {
  public final ImageView imageView;
  
  public final TopBarBinding include;
  
  public final ImageView menuIcon;
  
  public final TextView menuTitle;
  
  private final LinearLayout rootView;
  
  public final TextView textView21;
  
  public final TextView tvChannel;
  
  public final TextView tvSpeed;
  
  public final View vMenuLine;
  
  public final View vMenuLine2;
  
  private Act2501DeviceInfoBinding(LinearLayout paramLinearLayout, ImageView paramImageView1, TopBarBinding paramTopBarBinding, ImageView paramImageView2, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, View paramView1, View paramView2) {
    this.rootView = paramLinearLayout;
    this.imageView = paramImageView1;
    this.include = paramTopBarBinding;
    this.menuIcon = paramImageView2;
    this.menuTitle = paramTextView1;
    this.textView21 = paramTextView2;
    this.tvChannel = paramTextView3;
    this.tvSpeed = paramTextView4;
    this.vMenuLine = paramView1;
    this.vMenuLine2 = paramView2;
  }
  
  public static Act2501DeviceInfoBinding bind(View paramView) {
    int i = R.id.imageView;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.include;
      View view = ViewBindings.findChildViewById(paramView, i);
      if (view != null) {
        TopBarBinding topBarBinding = TopBarBinding.bind(view);
        i = R.id.menu_icon;
        ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView1 != null) {
          i = R.id.menu_title;
          TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView != null) {
            i = R.id.textView21;
            TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView1 != null) {
              i = R.id.tv_channel;
              TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView2 != null) {
                i = R.id.tv_speed;
                TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView3 != null) {
                  i = R.id.v_menu_line;
                  View view1 = ViewBindings.findChildViewById(paramView, i);
                  if (view1 != null) {
                    i = R.id.v_menu_line2;
                    View view2 = ViewBindings.findChildViewById(paramView, i);
                    if (view2 != null)
                      return new Act2501DeviceInfoBinding((LinearLayout)paramView, imageView, topBarBinding, imageView1, textView, textView1, textView2, textView3, view1, view2); 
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
  
  public static Act2501DeviceInfoBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Act2501DeviceInfoBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_2501_device_info, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Act2501DeviceInfoBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */