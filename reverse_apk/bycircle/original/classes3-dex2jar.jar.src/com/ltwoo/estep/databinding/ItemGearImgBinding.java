package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.cardview.widget.CardView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemGearImgBinding implements ViewBinding {
  public final CardView cdGearViewItem;
  
  public final ImageView ivGearViewItem;
  
  private final LinearLayout rootView;
  
  private ItemGearImgBinding(LinearLayout paramLinearLayout, CardView paramCardView, ImageView paramImageView) {
    this.rootView = paramLinearLayout;
    this.cdGearViewItem = paramCardView;
    this.ivGearViewItem = paramImageView;
  }
  
  public static ItemGearImgBinding bind(View paramView) {
    int i = R.id.cd_gear_view_item;
    CardView cardView = (CardView)ViewBindings.findChildViewById(paramView, i);
    if (cardView != null) {
      i = R.id.iv_gear_view_item;
      ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView != null)
        return new ItemGearImgBinding((LinearLayout)paramView, cardView, imageView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemGearImgBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemGearImgBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_gear_img, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemGearImgBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */