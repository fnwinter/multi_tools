package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemFindDeviceBinding implements ViewBinding {
  public final ConstraintLayout constraintLayout2;
  
  public final FrameLayout frameLayout;
  
  public final ConstraintLayout itemDevice;
  
  public final ImageView itemDeviceImg;
  
  public final TextView itemDeviceName;
  
  public final TextView itemDeviceName2;
  
  public final TextView itemDeviceSn;
  
  public final ImageView ivIsBind;
  
  public final LinearLayout llRemark;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvNote;
  
  private ItemFindDeviceBinding(ConstraintLayout paramConstraintLayout1, ConstraintLayout paramConstraintLayout2, FrameLayout paramFrameLayout, ConstraintLayout paramConstraintLayout3, ImageView paramImageView1, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, ImageView paramImageView2, LinearLayout paramLinearLayout, TextView paramTextView4) {
    this.rootView = paramConstraintLayout1;
    this.constraintLayout2 = paramConstraintLayout2;
    this.frameLayout = paramFrameLayout;
    this.itemDevice = paramConstraintLayout3;
    this.itemDeviceImg = paramImageView1;
    this.itemDeviceName = paramTextView1;
    this.itemDeviceName2 = paramTextView2;
    this.itemDeviceSn = paramTextView3;
    this.ivIsBind = paramImageView2;
    this.llRemark = paramLinearLayout;
    this.tvNote = paramTextView4;
  }
  
  public static ItemFindDeviceBinding bind(View paramView) {
    int i = R.id.constraintLayout2;
    ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
    if (constraintLayout != null) {
      i = R.id.frameLayout;
      FrameLayout frameLayout = (FrameLayout)ViewBindings.findChildViewById(paramView, i);
      if (frameLayout != null) {
        ConstraintLayout constraintLayout1 = (ConstraintLayout)paramView;
        i = R.id.item_device_img;
        ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView != null) {
          i = R.id.item_device_name;
          TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView != null) {
            i = R.id.item_device_name2;
            TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView1 != null) {
              i = R.id.item_device_sn;
              TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView2 != null) {
                i = R.id.iv_isBind;
                ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                if (imageView1 != null) {
                  i = R.id.ll_remark;
                  LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                  if (linearLayout != null) {
                    i = R.id.tv_note;
                    TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                    if (textView3 != null)
                      return new ItemFindDeviceBinding(constraintLayout1, constraintLayout, frameLayout, constraintLayout1, imageView, textView, textView1, textView2, imageView1, linearLayout, textView3); 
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
  
  public static ItemFindDeviceBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemFindDeviceBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_find_device, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemFindDeviceBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */