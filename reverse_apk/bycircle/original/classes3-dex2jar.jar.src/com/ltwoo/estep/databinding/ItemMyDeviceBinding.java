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

public final class ItemMyDeviceBinding implements ViewBinding {
  public final ConstraintLayout constraintLayout2;
  
  public final FrameLayout deleteLayout;
  
  public final FrameLayout frameLayout3;
  
  public final ConstraintLayout itemDevice;
  
  public final ImageView itemDeviceImg;
  
  public final TextView itemDeviceName2;
  
  public final TextView itemDevicePwd;
  
  public final TextView itemDeviceSn;
  
  public final ImageView ivEdit;
  
  private final ConstraintLayout rootView;
  
  public final SwipeRevealLayout swipeLayout;
  
  private ItemMyDeviceBinding(ConstraintLayout paramConstraintLayout1, ConstraintLayout paramConstraintLayout2, FrameLayout paramFrameLayout1, FrameLayout paramFrameLayout2, ConstraintLayout paramConstraintLayout3, ImageView paramImageView1, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, ImageView paramImageView2, SwipeRevealLayout paramSwipeRevealLayout) {
    this.rootView = paramConstraintLayout1;
    this.constraintLayout2 = paramConstraintLayout2;
    this.deleteLayout = paramFrameLayout1;
    this.frameLayout3 = paramFrameLayout2;
    this.itemDevice = paramConstraintLayout3;
    this.itemDeviceImg = paramImageView1;
    this.itemDeviceName2 = paramTextView1;
    this.itemDevicePwd = paramTextView2;
    this.itemDeviceSn = paramTextView3;
    this.ivEdit = paramImageView2;
    this.swipeLayout = paramSwipeRevealLayout;
  }
  
  public static ItemMyDeviceBinding bind(View paramView) {
    int i = R.id.constraintLayout2;
    ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
    if (constraintLayout != null) {
      i = R.id.delete_layout;
      FrameLayout frameLayout = (FrameLayout)ViewBindings.findChildViewById(paramView, i);
      if (frameLayout != null) {
        i = R.id.frameLayout3;
        FrameLayout frameLayout1 = (FrameLayout)ViewBindings.findChildViewById(paramView, i);
        if (frameLayout1 != null) {
          i = R.id.item_device;
          ConstraintLayout constraintLayout1 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
          if (constraintLayout1 != null) {
            i = R.id.item_device_img;
            ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
            if (imageView != null) {
              i = R.id.item_device_name2;
              TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView != null) {
                i = R.id.item_device_pwd;
                TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView1 != null) {
                  i = R.id.item_device_sn;
                  TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView2 != null) {
                    i = R.id.iv_edit;
                    ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                    if (imageView1 != null) {
                      i = R.id.swipe_layout;
                      SwipeRevealLayout swipeRevealLayout = (SwipeRevealLayout)ViewBindings.findChildViewById(paramView, i);
                      if (swipeRevealLayout != null)
                        return new ItemMyDeviceBinding((ConstraintLayout)paramView, constraintLayout, frameLayout, frameLayout1, constraintLayout1, imageView, textView, textView1, textView2, imageView1, swipeRevealLayout); 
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
  
  public static ItemMyDeviceBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemMyDeviceBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_my_device, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemMyDeviceBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */