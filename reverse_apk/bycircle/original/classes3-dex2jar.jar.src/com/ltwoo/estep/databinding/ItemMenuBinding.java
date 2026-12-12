package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemMenuBinding implements ViewBinding {
  public final ImageView ivRightIcon;
  
  public final ImageView menuIcon;
  
  public final TextView menuTitle;
  
  public final TextView menuValue;
  
  private final LinearLayout rootView;
  
  public final View vMenuLine;
  
  private ItemMenuBinding(LinearLayout paramLinearLayout, ImageView paramImageView1, ImageView paramImageView2, TextView paramTextView1, TextView paramTextView2, View paramView) {
    this.rootView = paramLinearLayout;
    this.ivRightIcon = paramImageView1;
    this.menuIcon = paramImageView2;
    this.menuTitle = paramTextView1;
    this.menuValue = paramTextView2;
    this.vMenuLine = paramView;
  }
  
  public static ItemMenuBinding bind(View paramView) {
    int i = R.id.iv_right_icon;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.menu_icon;
      ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView1 != null) {
        i = R.id.menu_title;
        TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView != null) {
          i = R.id.menu_value;
          TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView1 != null) {
            i = R.id.v_menu_line;
            View view = ViewBindings.findChildViewById(paramView, i);
            if (view != null)
              return new ItemMenuBinding((LinearLayout)paramView, imageView, imageView1, textView, textView1, view); 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemMenuBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemMenuBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_menu, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemMenuBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */