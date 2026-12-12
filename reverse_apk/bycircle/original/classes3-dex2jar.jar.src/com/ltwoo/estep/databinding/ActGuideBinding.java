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
import com.ltwoo.estep.view.JzvdStdAssert;

public final class ActGuideBinding implements ViewBinding {
  public final ImageView imageView10;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvGoLogin;
  
  public final TextView tvLang;
  
  public final JzvdStdAssert videoView;
  
  private ActGuideBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView, TextView paramTextView1, TextView paramTextView2, JzvdStdAssert paramJzvdStdAssert) {
    this.rootView = paramConstraintLayout;
    this.imageView10 = paramImageView;
    this.tvGoLogin = paramTextView1;
    this.tvLang = paramTextView2;
    this.videoView = paramJzvdStdAssert;
  }
  
  public static ActGuideBinding bind(View paramView) {
    int i = R.id.imageView10;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.tv_goLogin;
      TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView != null) {
        i = R.id.tv_lang;
        TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView1 != null) {
          i = R.id.videoView;
          JzvdStdAssert jzvdStdAssert = (JzvdStdAssert)ViewBindings.findChildViewById(paramView, i);
          if (jzvdStdAssert != null)
            return new ActGuideBinding((ConstraintLayout)paramView, imageView, textView, textView1, jzvdStdAssert); 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActGuideBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActGuideBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_guide, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActGuideBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */