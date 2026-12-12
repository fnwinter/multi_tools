package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.ltwoo.estep.view.SwipeRevealLayout;

public final class ItemBicycleDeviceBinding implements ViewBinding {
  public final FrameLayout deleteLayout;
  
  public final ConstraintLayout itemDevice;
  
  public final ImageView itemImg;
  
  public final TextView itemName;
  
  public final TextView itemTip;
  
  public final ImageView ivNew;
  
  private final ConstraintLayout rootView;
  
  public final SwipeRevealLayout swipeLayout;
  
  public final TextView tvVersion;
  
  private ItemBicycleDeviceBinding(ConstraintLayout paramConstraintLayout1, FrameLayout paramFrameLayout, ConstraintLayout paramConstraintLayout2, ImageView paramImageView1, TextView paramTextView1, TextView paramTextView2, ImageView paramImageView2, SwipeRevealLayout paramSwipeRevealLayout, TextView paramTextView3) {
    this.rootView = paramConstraintLayout1;
    this.deleteLayout = paramFrameLayout;
    this.itemDevice = paramConstraintLayout2;
    this.itemImg = paramImageView1;
    this.itemName = paramTextView1;
    this.itemTip = paramTextView2;
    this.ivNew = paramImageView2;
    this.swipeLayout = paramSwipeRevealLayout;
    this.tvVersion = paramTextView3;
  }
  
  public static ItemBicycleDeviceBinding bind(View paramView) {
    int i = R.id.delete_layout;
    FrameLayout frameLayout = (FrameLayout)ViewBindings.findChildViewById(paramView, i);
    if (frameLayout != null) {
      i = R.id.item_device;
      ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
      if (constraintLayout != null) {
        i = R.id.item_img;
        ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView != null) {
          i = R.id.item_name;
          TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView != null) {
            i = R.id.item_tip;
            TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView1 != null) {
              i = R.id.iv_new;
              ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
              if (imageView1 != null) {
                i = R.id.swipe_layout;
                SwipeRevealLayout swipeRevealLayout = (SwipeRevealLayout)ViewBindings.findChildViewById(paramView, i);
                if (swipeRevealLayout != null) {
                  i = R.id.tv_version;
                  TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView2 != null)
                    return new ItemBicycleDeviceBinding((ConstraintLayout)paramView, frameLayout, constraintLayout, imageView, textView, textView1, imageView1, swipeRevealLayout, textView2); 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemBicycleDeviceBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemBicycleDeviceBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_bicycle_device, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemBicycleDeviceBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */