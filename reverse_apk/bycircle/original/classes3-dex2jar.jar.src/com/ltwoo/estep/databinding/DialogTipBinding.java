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

public final class DialogTipBinding implements ViewBinding {
  public final TextView dialogTip;
  
  public final ImageView ivCancel;
  
  public final ImageView ivConfirm;
  
  private final ConstraintLayout rootView;
  
  public final TextView textView13;
  
  private DialogTipBinding(ConstraintLayout paramConstraintLayout, TextView paramTextView1, ImageView paramImageView1, ImageView paramImageView2, TextView paramTextView2) {
    this.rootView = paramConstraintLayout;
    this.dialogTip = paramTextView1;
    this.ivCancel = paramImageView1;
    this.ivConfirm = paramImageView2;
    this.textView13 = paramTextView2;
  }
  
  public static DialogTipBinding bind(View paramView) {
    int i = R.id.dialog_tip;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.iv_cancel;
      ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView != null) {
        i = R.id.iv_confirm;
        ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView1 != null) {
          i = R.id.textView13;
          TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView1 != null)
            return new DialogTipBinding((ConstraintLayout)paramView, textView, imageView, imageView1, textView1); 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogTipBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogTipBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_tip, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogTipBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */