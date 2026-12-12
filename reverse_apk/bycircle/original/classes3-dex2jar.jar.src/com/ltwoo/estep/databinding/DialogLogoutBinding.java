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

public final class DialogLogoutBinding implements ViewBinding {
  public final ImageView ivCancel;
  
  public final ImageView ivConfirm;
  
  private final ConstraintLayout rootView;
  
  public final TextView textView22;
  
  private DialogLogoutBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView1, ImageView paramImageView2, TextView paramTextView) {
    this.rootView = paramConstraintLayout;
    this.ivCancel = paramImageView1;
    this.ivConfirm = paramImageView2;
    this.textView22 = paramTextView;
  }
  
  public static DialogLogoutBinding bind(View paramView) {
    int i = R.id.iv_cancel;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.iv_confirm;
      ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView1 != null) {
        i = R.id.textView22;
        TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView != null)
          return new DialogLogoutBinding((ConstraintLayout)paramView, imageView, imageView1, textView); 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogLogoutBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogLogoutBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_logout, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogLogoutBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */