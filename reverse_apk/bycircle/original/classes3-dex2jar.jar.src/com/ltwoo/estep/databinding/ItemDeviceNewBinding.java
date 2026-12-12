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

public final class ItemDeviceNewBinding implements ViewBinding {
  public final ConstraintLayout itemDevice;
  
  public final ImageView itemDeviceImg;
  
  public final TextView itemDeviceName;
  
  public final TextView itemDeviceSn;
  
  public final ImageView ivCheck;
  
  public final ImageView ivNew;
  
  public final LinearLayout linearLayout15;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvVersion;
  
  private ItemDeviceNewBinding(ConstraintLayout paramConstraintLayout1, ConstraintLayout paramConstraintLayout2, ImageView paramImageView1, TextView paramTextView1, TextView paramTextView2, ImageView paramImageView2, ImageView paramImageView3, LinearLayout paramLinearLayout, TextView paramTextView3) {
    this.rootView = paramConstraintLayout1;
    this.itemDevice = paramConstraintLayout2;
    this.itemDeviceImg = paramImageView1;
    this.itemDeviceName = paramTextView1;
    this.itemDeviceSn = paramTextView2;
    this.ivCheck = paramImageView2;
    this.ivNew = paramImageView3;
    this.linearLayout15 = paramLinearLayout;
    this.tvVersion = paramTextView3;
  }
  
  public static ItemDeviceNewBinding bind(View paramView) {
    ConstraintLayout constraintLayout = (ConstraintLayout)paramView;
    int i = R.id.item_device_img;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.item_device_name;
      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView != null) {
        i = R.id.item_device_sn;
        TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView1 != null) {
          i = R.id.iv_check;
          ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
          if (imageView1 != null) {
            i = R.id.iv_new;
            ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
            if (imageView2 != null) {
              i = R.id.linearLayout15;
              LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
              if (linearLayout != null) {
                i = R.id.tv_version;
                TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView2 != null)
                  return new ItemDeviceNewBinding(constraintLayout, constraintLayout, imageView, textView, textView1, imageView1, imageView2, linearLayout, textView2); 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemDeviceNewBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemDeviceNewBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_device_new, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemDeviceNewBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */