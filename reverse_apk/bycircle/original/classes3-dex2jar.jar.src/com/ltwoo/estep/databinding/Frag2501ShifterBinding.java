package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.Guideline;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class Frag2501ShifterBinding implements ViewBinding {
  public final Guideline guideline24;
  
  public final Guideline guideline25;
  
  public final ImageView imageView2;
  
  public final ImageView imageView5;
  
  public final ImageView ivExchange;
  
  public final ImageView ivLeft2501;
  
  public final ImageView ivRight2501;
  
  private final ConstraintLayout rootView;
  
  private Frag2501ShifterBinding(ConstraintLayout paramConstraintLayout, Guideline paramGuideline1, Guideline paramGuideline2, ImageView paramImageView1, ImageView paramImageView2, ImageView paramImageView3, ImageView paramImageView4, ImageView paramImageView5) {
    this.rootView = paramConstraintLayout;
    this.guideline24 = paramGuideline1;
    this.guideline25 = paramGuideline2;
    this.imageView2 = paramImageView1;
    this.imageView5 = paramImageView2;
    this.ivExchange = paramImageView3;
    this.ivLeft2501 = paramImageView4;
    this.ivRight2501 = paramImageView5;
  }
  
  public static Frag2501ShifterBinding bind(View paramView) {
    int i = R.id.guideline24;
    Guideline guideline = (Guideline)ViewBindings.findChildViewById(paramView, i);
    if (guideline != null) {
      i = R.id.guideline25;
      Guideline guideline1 = (Guideline)ViewBindings.findChildViewById(paramView, i);
      if (guideline1 != null) {
        i = R.id.imageView2;
        ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView != null) {
          i = R.id.imageView5;
          ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
          if (imageView1 != null) {
            i = R.id.iv_exchange;
            ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
            if (imageView2 != null) {
              i = R.id.iv_left_2501;
              ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
              if (imageView3 != null) {
                i = R.id.iv_right_2501;
                ImageView imageView4 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                if (imageView4 != null)
                  return new Frag2501ShifterBinding((ConstraintLayout)paramView, guideline, guideline1, imageView, imageView1, imageView2, imageView3, imageView4); 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static Frag2501ShifterBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Frag2501ShifterBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_2501_shifter, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Frag2501ShifterBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */