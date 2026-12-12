package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.Group;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.angcyo.tablayout.DslTabLayout;
import com.ltwoo.estep.R;

public final class FragMyBikeBinding implements ViewBinding {
  public final Group clGroup;
  
  public final ImageView ivBike;
  
  public final ImageView ivDel;
  
  public final ImageView ivEdit;
  
  public final ImageView ivMore;
  
  private final ConstraintLayout rootView;
  
  public final DslTabLayout tabLayout;
  
  public final TextView textView36;
  
  public final TextView tvBikeName;
  
  private FragMyBikeBinding(ConstraintLayout paramConstraintLayout, Group paramGroup, ImageView paramImageView1, ImageView paramImageView2, ImageView paramImageView3, ImageView paramImageView4, DslTabLayout paramDslTabLayout, TextView paramTextView1, TextView paramTextView2) {
    this.rootView = paramConstraintLayout;
    this.clGroup = paramGroup;
    this.ivBike = paramImageView1;
    this.ivDel = paramImageView2;
    this.ivEdit = paramImageView3;
    this.ivMore = paramImageView4;
    this.tabLayout = paramDslTabLayout;
    this.textView36 = paramTextView1;
    this.tvBikeName = paramTextView2;
  }
  
  public static FragMyBikeBinding bind(View paramView) {
    int i = R.id.cl_group;
    Group group = (Group)ViewBindings.findChildViewById(paramView, i);
    if (group != null) {
      i = R.id.iv_bike;
      ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView != null) {
        i = R.id.iv_del;
        ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView1 != null) {
          i = R.id.iv_edit;
          ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
          if (imageView2 != null) {
            i = R.id.iv_more;
            ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
            if (imageView3 != null) {
              i = R.id.tabLayout;
              DslTabLayout dslTabLayout = (DslTabLayout)ViewBindings.findChildViewById(paramView, i);
              if (dslTabLayout != null) {
                i = R.id.textView36;
                TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView != null) {
                  i = R.id.tv_bike_name;
                  TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView1 != null)
                    return new FragMyBikeBinding((ConstraintLayout)paramView, group, imageView, imageView1, imageView2, imageView3, dslTabLayout, textView, textView1); 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static FragMyBikeBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FragMyBikeBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_my_bike, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FragMyBikeBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */