package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.ltwoo.estep.view.SquareImageView;

public final class ItemSelectPicBinding implements ViewBinding {
  public final SquareImageView ivImage;
  
  public final ImageView ivPicDel;
  
  private final ConstraintLayout rootView;
  
  private ItemSelectPicBinding(ConstraintLayout paramConstraintLayout, SquareImageView paramSquareImageView, ImageView paramImageView) {
    this.rootView = paramConstraintLayout;
    this.ivImage = paramSquareImageView;
    this.ivPicDel = paramImageView;
  }
  
  public static ItemSelectPicBinding bind(View paramView) {
    int i = R.id.iv_image;
    SquareImageView squareImageView = (SquareImageView)ViewBindings.findChildViewById(paramView, i);
    if (squareImageView != null) {
      i = R.id.iv_pic_del;
      ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView != null)
        return new ItemSelectPicBinding((ConstraintLayout)paramView, squareImageView, imageView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemSelectPicBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemSelectPicBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_select_pic, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemSelectPicBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */