package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActAboutBinding implements ViewBinding {
  public final ImageView imageView6;
  
  public final TopBarBinding include7;
  
  public final LinearLayout llPolicy;
  
  public final LinearLayout llVersion;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvVersion;
  
  public final View view;
  
  public final View view2;
  
  private ActAboutBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView, TopBarBinding paramTopBarBinding, LinearLayout paramLinearLayout1, LinearLayout paramLinearLayout2, TextView paramTextView, View paramView1, View paramView2) {
    this.rootView = paramConstraintLayout;
    this.imageView6 = paramImageView;
    this.include7 = paramTopBarBinding;
    this.llPolicy = paramLinearLayout1;
    this.llVersion = paramLinearLayout2;
    this.tvVersion = paramTextView;
    this.view = paramView1;
    this.view2 = paramView2;
  }
  
  public static ActAboutBinding bind(View paramView) {
    int i = R.id.imageView6;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.include7;
      View view = ViewBindings.findChildViewById(paramView, i);
      if (view != null) {
        TopBarBinding topBarBinding = TopBarBinding.bind(view);
        i = R.id.ll_policy;
        LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
        if (linearLayout != null) {
          i = R.id.ll_version;
          LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
          if (linearLayout1 != null) {
            i = R.id.tv_version;
            TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView != null) {
              i = R.id.view;
              View view1 = ViewBindings.findChildViewById(paramView, i);
              if (view1 != null) {
                i = R.id.view2;
                View view2 = ViewBindings.findChildViewById(paramView, i);
                if (view2 != null)
                  return new ActAboutBinding((ConstraintLayout)paramView, imageView, topBarBinding, linearLayout, linearLayout1, textView, view1, view2); 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActAboutBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActAboutBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_about, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActAboutBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */