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

public final class ItemShifterBinding implements ViewBinding {
  public final ImageView imageView15;
  
  public final ImageView ivDel;
  
  public final ImageView ivImg;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvDirection;
  
  public final TextView tvTitle;
  
  private ItemShifterBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView1, ImageView paramImageView2, ImageView paramImageView3, TextView paramTextView1, TextView paramTextView2) {
    this.rootView = paramConstraintLayout;
    this.imageView15 = paramImageView1;
    this.ivDel = paramImageView2;
    this.ivImg = paramImageView3;
    this.tvDirection = paramTextView1;
    this.tvTitle = paramTextView2;
  }
  
  public static ItemShifterBinding bind(View paramView) {
    int i = R.id.imageView15;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.iv_del;
      ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView1 != null) {
        i = R.id.iv_img;
        ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView2 != null) {
          i = R.id.tv_direction;
          TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView != null) {
            i = R.id.tv_title;
            TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView1 != null)
              return new ItemShifterBinding((ConstraintLayout)paramView, imageView, imageView1, imageView2, textView, textView1); 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemShifterBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemShifterBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_shifter, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemShifterBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */