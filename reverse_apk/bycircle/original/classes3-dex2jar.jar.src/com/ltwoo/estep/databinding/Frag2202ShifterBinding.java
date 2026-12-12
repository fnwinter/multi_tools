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

public final class Frag2202ShifterBinding implements ViewBinding {
  public final Guideline guideline24;
  
  public final Guideline guideline25;
  
  public final ImageView iv2601Anim;
  
  public final ImageView ivArrow1;
  
  public final ImageView ivArrow2;
  
  public final ImageView ivExchange;
  
  public final ImageView ivShifter;
  
  private final ConstraintLayout rootView;
  
  private Frag2202ShifterBinding(ConstraintLayout paramConstraintLayout, Guideline paramGuideline1, Guideline paramGuideline2, ImageView paramImageView1, ImageView paramImageView2, ImageView paramImageView3, ImageView paramImageView4, ImageView paramImageView5) {
    this.rootView = paramConstraintLayout;
    this.guideline24 = paramGuideline1;
    this.guideline25 = paramGuideline2;
    this.iv2601Anim = paramImageView1;
    this.ivArrow1 = paramImageView2;
    this.ivArrow2 = paramImageView3;
    this.ivExchange = paramImageView4;
    this.ivShifter = paramImageView5;
  }
  
  public static Frag2202ShifterBinding bind(View paramView) {
    int i = R.id.guideline24;
    Guideline guideline = (Guideline)ViewBindings.findChildViewById(paramView, i);
    if (guideline != null) {
      i = R.id.guideline25;
      Guideline guideline1 = (Guideline)ViewBindings.findChildViewById(paramView, i);
      if (guideline1 != null) {
        i = R.id.iv_2601_anim;
        ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView != null) {
          i = R.id.iv_arrow_1;
          ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
          if (imageView1 != null) {
            i = R.id.iv_arrow_2;
            ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
            if (imageView2 != null) {
              i = R.id.iv_exchange;
              ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
              if (imageView3 != null) {
                i = R.id.iv_shifter;
                ImageView imageView4 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                if (imageView4 != null)
                  return new Frag2202ShifterBinding((ConstraintLayout)paramView, guideline, guideline1, imageView, imageView1, imageView2, imageView3, imageView4); 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static Frag2202ShifterBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Frag2202ShifterBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_2202_shifter, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Frag2202ShifterBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */