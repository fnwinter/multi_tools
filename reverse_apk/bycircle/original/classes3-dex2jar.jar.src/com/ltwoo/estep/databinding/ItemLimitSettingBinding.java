package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemLimitSettingBinding implements ViewBinding {
  public final ImageView imageView14;
  
  public final ImageView limitImg;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvFront;
  
  public final TextView tvRear;
  
  public final TextView tvTitle;
  
  private ItemLimitSettingBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView1, ImageView paramImageView2, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3) {
    this.rootView = paramConstraintLayout;
    this.imageView14 = paramImageView1;
    this.limitImg = paramImageView2;
    this.tvFront = paramTextView1;
    this.tvRear = paramTextView2;
    this.tvTitle = paramTextView3;
  }
  
  public static ItemLimitSettingBinding bind(View paramView) {
    int i = R.id.imageView14;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.limit_img;
      ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView1 != null) {
        i = R.id.tv_front;
        TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView != null) {
          i = R.id.tv_rear;
          TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView1 != null) {
            i = R.id.tv_title;
            TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView2 != null)
              return new ItemLimitSettingBinding((ConstraintLayout)paramView, imageView, imageView1, textView, textView1, textView2); 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemLimitSettingBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemLimitSettingBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_limit_setting, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemLimitSettingBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */