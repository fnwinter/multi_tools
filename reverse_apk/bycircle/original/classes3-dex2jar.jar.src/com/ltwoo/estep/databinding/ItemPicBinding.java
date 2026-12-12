package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.viewbinding.ViewBinding;
import com.ltwoo.estep.R;
import com.ltwoo.estep.view.SquareImageView;

public final class ItemPicBinding implements ViewBinding {
  public final SquareImageView ivImage;
  
  private final SquareImageView rootView;
  
  private ItemPicBinding(SquareImageView paramSquareImageView1, SquareImageView paramSquareImageView2) {
    this.rootView = paramSquareImageView1;
    this.ivImage = paramSquareImageView2;
  }
  
  public static ItemPicBinding bind(View paramView) {
    if (paramView != null) {
      SquareImageView squareImageView = (SquareImageView)paramView;
      return new ItemPicBinding(squareImageView, squareImageView);
    } 
    throw new NullPointerException("rootView");
  }
  
  public static ItemPicBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemPicBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_pic, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public SquareImageView getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemPicBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */