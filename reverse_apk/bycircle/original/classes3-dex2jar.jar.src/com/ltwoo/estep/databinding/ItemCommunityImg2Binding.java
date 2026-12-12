package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ItemCommunityImg2Binding implements ViewBinding {
  public final ImageView commContentImg;
  
  private final LinearLayout rootView;
  
  private ItemCommunityImg2Binding(LinearLayout paramLinearLayout, ImageView paramImageView) {
    this.rootView = paramLinearLayout;
    this.commContentImg = paramImageView;
  }
  
  public static ItemCommunityImg2Binding bind(View paramView) {
    int i = R.id.comm_content_img;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null)
      return new ItemCommunityImg2Binding((LinearLayout)paramView, imageView); 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ItemCommunityImg2Binding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ItemCommunityImg2Binding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.item_community_img_2, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ItemCommunityImg2Binding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */