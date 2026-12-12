package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.aigestudio.wheelpicker.WheelPicker;
import com.ltwoo.estep.R;

public final class DialogSpeed2201Binding implements ViewBinding {
  public final ImageView ivCancel;
  
  public final ImageView ivConfirm;
  
  public final LinearLayout linearLayout14;
  
  public final TextView menuTitle;
  
  private final ConstraintLayout rootView;
  
  public final TextView textView26;
  
  public final TextView tvHigh;
  
  public final TextView tvLow;
  
  public final TextView tvMiddle;
  
  public final View view5;
  
  public final WheelPicker wpMenu;
  
  private DialogSpeed2201Binding(ConstraintLayout paramConstraintLayout, ImageView paramImageView1, ImageView paramImageView2, LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5, View paramView, WheelPicker paramWheelPicker) {
    this.rootView = paramConstraintLayout;
    this.ivCancel = paramImageView1;
    this.ivConfirm = paramImageView2;
    this.linearLayout14 = paramLinearLayout;
    this.menuTitle = paramTextView1;
    this.textView26 = paramTextView2;
    this.tvHigh = paramTextView3;
    this.tvLow = paramTextView4;
    this.tvMiddle = paramTextView5;
    this.view5 = paramView;
    this.wpMenu = paramWheelPicker;
  }
  
  public static DialogSpeed2201Binding bind(View paramView) {
    int i = R.id.iv_cancel;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.iv_confirm;
      ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView1 != null) {
        i = R.id.linearLayout14;
        LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
        if (linearLayout != null) {
          i = R.id.menu_title;
          TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView != null) {
            i = R.id.textView26;
            TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView1 != null) {
              i = R.id.tv_high;
              TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView2 != null) {
                i = R.id.tv_low;
                TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView3 != null) {
                  i = R.id.tv_middle;
                  TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView4 != null) {
                    i = R.id.view5;
                    View view = ViewBindings.findChildViewById(paramView, i);
                    if (view != null) {
                      i = R.id.wp_menu;
                      WheelPicker wheelPicker = (WheelPicker)ViewBindings.findChildViewById(paramView, i);
                      if (wheelPicker != null)
                        return new DialogSpeed2201Binding((ConstraintLayout)paramView, imageView, imageView1, linearLayout, textView, textView1, textView2, textView3, textView4, view, wheelPicker); 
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
  
  public static DialogSpeed2201Binding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogSpeed2201Binding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_speed_2201, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogSpeed2201Binding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */