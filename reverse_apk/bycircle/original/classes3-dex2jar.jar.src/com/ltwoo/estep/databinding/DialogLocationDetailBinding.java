package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class DialogLocationDetailBinding implements ViewBinding {
  public final ImageView ivGo;
  
  public final TextView locBusinessHours;
  
  public final TextView locDesc;
  
  public final TextView locName;
  
  private final ConstraintLayout rootView;
  
  private DialogLocationDetailBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3) {
    this.rootView = paramConstraintLayout;
    this.ivGo = paramImageView;
    this.locBusinessHours = paramTextView1;
    this.locDesc = paramTextView2;
    this.locName = paramTextView3;
  }
  
  public static DialogLocationDetailBinding bind(View paramView) {
    int i = R.id.iv_go;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.loc_business_hours;
      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView != null) {
        i = R.id.loc_desc;
        TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView1 != null) {
          i = R.id.loc_name;
          TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView2 != null)
            return new DialogLocationDetailBinding((ConstraintLayout)paramView, imageView, textView, textView1, textView2); 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogLocationDetailBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogLocationDetailBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_location_detail, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogLocationDetailBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */