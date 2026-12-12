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

public final class ItemHelpListItemBinding implements ViewBinding {
  public final ImageView ivImg;
  
  private final LinearLayout rootView;
  
  public final TextView tvTitle;
  
  private ItemHelpListItemBinding(LinearLayout paramLinearLayout, ImageView paramImageView, TextView paramTextView) {
    this.rootView = paramLinearLayout;
    this.ivImg = paramImageView;
    this.tvTitle = paramTextView;
  }
  
  public static ItemHelpListItemBinding bind(View paramView) {
    int i = R.id.iv_img;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.tv_title;
      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView != null)
        return new ItemHelpListItemBinding((LinearLayout)paramView, imageView, textView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemHelpListItemBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemHelpListItemBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_help_list_item, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemHelpListItemBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */