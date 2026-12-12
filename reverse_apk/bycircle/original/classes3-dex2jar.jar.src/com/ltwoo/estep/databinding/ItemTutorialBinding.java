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

public final class ItemTutorialBinding implements ViewBinding {
  public final TextView itemTitle;
  
  public final ImageView ivPlay;
  
  private final ConstraintLayout rootView;
  
  private ItemTutorialBinding(ConstraintLayout paramConstraintLayout, TextView paramTextView, ImageView paramImageView) {
    this.rootView = paramConstraintLayout;
    this.itemTitle = paramTextView;
    this.ivPlay = paramImageView;
  }
  
  public static ItemTutorialBinding bind(View paramView) {
    int i = R.id.item_title;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.iv_play;
      ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView != null)
        return new ItemTutorialBinding((ConstraintLayout)paramView, textView, imageView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemTutorialBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemTutorialBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_tutorial, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemTutorialBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */