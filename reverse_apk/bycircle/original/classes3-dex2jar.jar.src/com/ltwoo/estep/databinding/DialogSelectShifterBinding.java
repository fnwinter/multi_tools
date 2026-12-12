package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.Guideline;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class DialogSelectShifterBinding implements ViewBinding {
  public final ImageView dialogImg1;
  
  public final ImageView dialogImg2;
  
  public final Guideline guideline6;
  
  public final ImageView ivCancel;
  
  public final ImageView ivConfirm;
  
  private final ConstraintLayout rootView;
  
  public final TextView textView13;
  
  public final TextView tvLeft;
  
  public final TextView tvRight;
  
  private DialogSelectShifterBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView1, ImageView paramImageView2, Guideline paramGuideline, ImageView paramImageView3, ImageView paramImageView4, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3) {
    this.rootView = paramConstraintLayout;
    this.dialogImg1 = paramImageView1;
    this.dialogImg2 = paramImageView2;
    this.guideline6 = paramGuideline;
    this.ivCancel = paramImageView3;
    this.ivConfirm = paramImageView4;
    this.textView13 = paramTextView1;
    this.tvLeft = paramTextView2;
    this.tvRight = paramTextView3;
  }
  
  public static DialogSelectShifterBinding bind(View paramView) {
    int i = R.id.dialog_img_1;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.dialog_img_2;
      ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView1 != null) {
        i = R.id.guideline6;
        Guideline guideline = (Guideline)ViewBindings.findChildViewById(paramView, i);
        if (guideline != null) {
          i = R.id.iv_cancel;
          ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
          if (imageView2 != null) {
            i = R.id.iv_confirm;
            ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
            if (imageView3 != null) {
              i = R.id.textView13;
              TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView != null) {
                i = R.id.tv_left;
                TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView1 != null) {
                  i = R.id.tv_right;
                  TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView2 != null)
                    return new DialogSelectShifterBinding((ConstraintLayout)paramView, imageView, imageView1, guideline, imageView2, imageView3, textView, textView1, textView2); 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogSelectShifterBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogSelectShifterBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_select_shifter, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogSelectShifterBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */