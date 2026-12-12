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

public final class ProductTopBarBinding implements ViewBinding {
  public final ImageView ivBack;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvTitle;
  
  private ProductTopBarBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView, TextView paramTextView) {
    this.rootView = paramConstraintLayout;
    this.ivBack = paramImageView;
    this.tvTitle = paramTextView;
  }
  
  public static ProductTopBarBinding bind(View paramView) {
    int i = R.id.iv_back;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.tv_title;
      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView != null)
        return new ProductTopBarBinding((ConstraintLayout)paramView, imageView, textView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ProductTopBarBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ProductTopBarBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.product_top_bar, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ProductTopBarBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */