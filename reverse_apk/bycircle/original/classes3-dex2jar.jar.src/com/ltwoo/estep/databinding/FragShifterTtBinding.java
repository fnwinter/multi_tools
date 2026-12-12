package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class FragShifterTtBinding implements ViewBinding {
  public final ImageView imageView17;
  
  private final ConstraintLayout rootView;
  
  private FragShifterTtBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView) {
    this.rootView = paramConstraintLayout;
    this.imageView17 = paramImageView;
  }
  
  public static FragShifterTtBinding bind(View paramView) {
    int i = R.id.imageView17;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null)
      return new FragShifterTtBinding((ConstraintLayout)paramView, imageView); 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static FragShifterTtBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FragShifterTtBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_shifter_tt, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FragShifterTtBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */