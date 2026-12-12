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

public final class TopBarBinding implements ViewBinding {
  public final ImageView ivBack;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvTitle;
  
  private TopBarBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView, TextView paramTextView) {
    this.rootView = paramConstraintLayout;
    this.ivBack = paramImageView;
    this.tvTitle = paramTextView;
  }
  
  public static TopBarBinding bind(View paramView) {
    int i = R.id.iv_back;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.tv_title;
      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView != null)
        return new TopBarBinding((ConstraintLayout)paramView, imageView, textView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static TopBarBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static TopBarBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.top_bar, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\TopBarBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */