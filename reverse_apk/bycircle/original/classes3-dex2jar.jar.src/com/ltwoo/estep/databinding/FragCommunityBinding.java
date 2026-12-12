package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.angcyo.tablayout.DslTabLayout;
import com.ltwoo.estep.R;

public final class FragCommunityBinding implements ViewBinding {
  public final DslTabLayout dslTabLayout;
  
  public final FrameLayout flCommContent;
  
  public final ImageView ivCommMenu;
  
  public final ImageView ivCommPost;
  
  private final LinearLayout rootView;
  
  private FragCommunityBinding(LinearLayout paramLinearLayout, DslTabLayout paramDslTabLayout, FrameLayout paramFrameLayout, ImageView paramImageView1, ImageView paramImageView2) {
    this.rootView = paramLinearLayout;
    this.dslTabLayout = paramDslTabLayout;
    this.flCommContent = paramFrameLayout;
    this.ivCommMenu = paramImageView1;
    this.ivCommPost = paramImageView2;
  }
  
  public static FragCommunityBinding bind(View paramView) {
    int i = R.id.dslTabLayout;
    DslTabLayout dslTabLayout = (DslTabLayout)ViewBindings.findChildViewById(paramView, i);
    if (dslTabLayout != null) {
      i = R.id.fl_comm_content;
      FrameLayout frameLayout = (FrameLayout)ViewBindings.findChildViewById(paramView, i);
      if (frameLayout != null) {
        i = R.id.iv_comm_menu;
        ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView != null) {
          i = R.id.iv_comm_post;
          ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
          if (imageView1 != null)
            return new FragCommunityBinding((LinearLayout)paramView, dslTabLayout, frameLayout, imageView, imageView1); 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static FragCommunityBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FragCommunityBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_community, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FragCommunityBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */