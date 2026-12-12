package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.viewbinding.ViewBinding;
import com.ltwoo.estep.R;

public final class ItemProductListBinding implements ViewBinding {
  public final ImageView ivIndexProduct;
  
  private final ImageView rootView;
  
  private ItemProductListBinding(ImageView paramImageView1, ImageView paramImageView2) {
    this.rootView = paramImageView1;
    this.ivIndexProduct = paramImageView2;
  }
  
  public static ItemProductListBinding bind(View paramView) {
    if (paramView != null) {
      ImageView imageView = (ImageView)paramView;
      return new ItemProductListBinding(imageView, imageView);
    } 
    throw new NullPointerException("rootView");
  }
  
  public static ItemProductListBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemProductListBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_product_list, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ImageView getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemProductListBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */