package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemHomeBikeBinding implements ViewBinding {
  public final ImageView ivContent;
  
  public final LinearLayout ll;
  
  private final LinearLayout rootView;
  
  private ItemHomeBikeBinding(LinearLayout paramLinearLayout1, ImageView paramImageView, LinearLayout paramLinearLayout2) {
    this.rootView = paramLinearLayout1;
    this.ivContent = paramImageView;
    this.ll = paramLinearLayout2;
  }
  
  public static ItemHomeBikeBinding bind(View paramView) {
    LinearLayout linearLayout;
    int i = R.id.iv_content;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      linearLayout = (LinearLayout)paramView;
      return new ItemHomeBikeBinding(linearLayout, imageView, linearLayout);
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(linearLayout.getResources().getResourceName(i)));
  }
  
  public static ItemHomeBikeBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemHomeBikeBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_home_bike, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemHomeBikeBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */