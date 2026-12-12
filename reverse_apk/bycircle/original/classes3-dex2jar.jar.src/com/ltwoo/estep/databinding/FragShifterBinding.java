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

public final class FragShifterBinding implements ViewBinding {
  public final ImageView arrowImg;
  
  public final Guideline guideline24;
  
  public final Guideline guideline25;
  
  public final ImageView imageView2;
  
  public final ImageView iv2601Anim;
  
  private final ConstraintLayout rootView;
  
  private FragShifterBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView1, Guideline paramGuideline1, Guideline paramGuideline2, ImageView paramImageView2, ImageView paramImageView3) {
    this.rootView = paramConstraintLayout;
    this.arrowImg = paramImageView1;
    this.guideline24 = paramGuideline1;
    this.guideline25 = paramGuideline2;
    this.imageView2 = paramImageView2;
    this.iv2601Anim = paramImageView3;
  }
  
  public static FragShifterBinding bind(View paramView) {
    int i = R.id.arrow_img;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.guideline24;
      Guideline guideline = (Guideline)ViewBindings.findChildViewById(paramView, i);
      if (guideline != null) {
        i = R.id.guideline25;
        Guideline guideline1 = (Guideline)ViewBindings.findChildViewById(paramView, i);
        if (guideline1 != null) {
          i = R.id.imageView2;
          ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
          if (imageView1 != null) {
            i = R.id.iv_2601_anim;
            ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
            if (imageView2 != null)
              return new FragShifterBinding((ConstraintLayout)paramView, imageView, guideline, guideline1, imageView1, imageView2); 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static FragShifterBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FragShifterBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_shifter, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FragShifterBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */