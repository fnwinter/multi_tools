package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActProductDetailBinding implements ViewBinding {
  public final ImageView productDetailImg;
  
  public final TextView productDetailTitle;
  
  private final LinearLayout rootView;
  
  public final RecyclerView rvSpec;
  
  public final ProductTopBarBinding top;
  
  private ActProductDetailBinding(LinearLayout paramLinearLayout, ImageView paramImageView, TextView paramTextView, RecyclerView paramRecyclerView, ProductTopBarBinding paramProductTopBarBinding) {
    this.rootView = paramLinearLayout;
    this.productDetailImg = paramImageView;
    this.productDetailTitle = paramTextView;
    this.rvSpec = paramRecyclerView;
    this.top = paramProductTopBarBinding;
  }
  
  public static ActProductDetailBinding bind(View paramView) {
    int i = R.id.product_detail_img;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.product_detail_title;
      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView != null) {
        i = R.id.rv_spec;
        RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
        if (recyclerView != null) {
          i = R.id.top;
          View view = ViewBindings.findChildViewById(paramView, i);
          if (view != null) {
            ProductTopBarBinding productTopBarBinding = ProductTopBarBinding.bind(view);
            return new ActProductDetailBinding((LinearLayout)paramView, imageView, textView, recyclerView, productTopBarBinding);
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActProductDetailBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActProductDetailBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_product_detail, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActProductDetailBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */