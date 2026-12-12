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

public final class ItemProductCategoryBinding implements ViewBinding {
  public final ImageView ivCate;
  
  private final LinearLayout rootView;
  
  public final TextView tvCate;
  
  private ItemProductCategoryBinding(LinearLayout paramLinearLayout, ImageView paramImageView, TextView paramTextView) {
    this.rootView = paramLinearLayout;
    this.ivCate = paramImageView;
    this.tvCate = paramTextView;
  }
  
  public static ItemProductCategoryBinding bind(View paramView) {
    int i = R.id.iv_cate;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.tv_cate;
      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView != null)
        return new ItemProductCategoryBinding((LinearLayout)paramView, imageView, textView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemProductCategoryBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemProductCategoryBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_product_category, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemProductCategoryBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */