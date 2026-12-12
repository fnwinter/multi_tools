package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.aigestudio.wheelpicker.WheelPicker;
import com.ltwoo.estep.R;

public final class DialogFirstAidBinding implements ViewBinding {
  public final ImageView ivCancel;
  
  public final ImageView ivConfirm;
  
  public final TextView menuTitle;
  
  private final ConstraintLayout rootView;
  
  public final TextView textView35;
  
  public final View view5;
  
  public final WheelPicker wpMenu;
  
  private DialogFirstAidBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView1, ImageView paramImageView2, TextView paramTextView1, TextView paramTextView2, View paramView, WheelPicker paramWheelPicker) {
    this.rootView = paramConstraintLayout;
    this.ivCancel = paramImageView1;
    this.ivConfirm = paramImageView2;
    this.menuTitle = paramTextView1;
    this.textView35 = paramTextView2;
    this.view5 = paramView;
    this.wpMenu = paramWheelPicker;
  }
  
  public static DialogFirstAidBinding bind(View paramView) {
    int i = R.id.iv_cancel;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.iv_confirm;
      ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView1 != null) {
        i = R.id.menu_title;
        TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView != null) {
          i = R.id.textView35;
          TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView1 != null) {
            i = R.id.view5;
            View view = ViewBindings.findChildViewById(paramView, i);
            if (view != null) {
              i = R.id.wp_menu;
              WheelPicker wheelPicker = (WheelPicker)ViewBindings.findChildViewById(paramView, i);
              if (wheelPicker != null)
                return new DialogFirstAidBinding((ConstraintLayout)paramView, imageView, imageView1, textView, textView1, view, wheelPicker); 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogFirstAidBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogFirstAidBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_first_aid, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogFirstAidBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */