package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatSeekBar;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.ltwoo.estep.view.LongClickImageView;

public final class ActLimitSettingSecondBinding implements ViewBinding {
  public final FrameLayout frameLayout2;
  
  public final ImageView imageView12;
  
  public final TopBarBinding include12;
  
  public final LongClickImageView ivAdd;
  
  public final ImageView ivLimitSettingImg;
  
  public final LongClickImageView ivReduce;
  
  public final ImageView limitLeftArrow;
  
  public final ImageView limitRightArrow;
  
  public final LinearLayout linearLayout3;
  
  private final ConstraintLayout rootView;
  
  public final AppCompatSeekBar sbLimit;
  
  public final TextView tvFinish;
  
  public final TextView tvFrontLimitValue;
  
  public final TextView tvLimitSettingTip;
  
  private ActLimitSettingSecondBinding(ConstraintLayout paramConstraintLayout, FrameLayout paramFrameLayout, ImageView paramImageView1, TopBarBinding paramTopBarBinding, LongClickImageView paramLongClickImageView1, ImageView paramImageView2, LongClickImageView paramLongClickImageView2, ImageView paramImageView3, ImageView paramImageView4, LinearLayout paramLinearLayout, AppCompatSeekBar paramAppCompatSeekBar, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3) {
    this.rootView = paramConstraintLayout;
    this.frameLayout2 = paramFrameLayout;
    this.imageView12 = paramImageView1;
    this.include12 = paramTopBarBinding;
    this.ivAdd = paramLongClickImageView1;
    this.ivLimitSettingImg = paramImageView2;
    this.ivReduce = paramLongClickImageView2;
    this.limitLeftArrow = paramImageView3;
    this.limitRightArrow = paramImageView4;
    this.linearLayout3 = paramLinearLayout;
    this.sbLimit = paramAppCompatSeekBar;
    this.tvFinish = paramTextView1;
    this.tvFrontLimitValue = paramTextView2;
    this.tvLimitSettingTip = paramTextView3;
  }
  
  public static ActLimitSettingSecondBinding bind(View paramView) {
    int i = R.id.frameLayout2;
    FrameLayout frameLayout = (FrameLayout)ViewBindings.findChildViewById(paramView, i);
    if (frameLayout != null) {
      i = R.id.imageView12;
      ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView != null) {
        i = R.id.include12;
        View view = ViewBindings.findChildViewById(paramView, i);
        if (view != null) {
          TopBarBinding topBarBinding = TopBarBinding.bind(view);
          i = R.id.iv_add;
          LongClickImageView longClickImageView = (LongClickImageView)ViewBindings.findChildViewById(paramView, i);
          if (longClickImageView != null) {
            i = R.id.iv_limit_setting_img;
            ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
            if (imageView1 != null) {
              i = R.id.iv_reduce;
              LongClickImageView longClickImageView1 = (LongClickImageView)ViewBindings.findChildViewById(paramView, i);
              if (longClickImageView1 != null) {
                i = R.id.limit_left_arrow;
                ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                if (imageView2 != null) {
                  i = R.id.limit_right_arrow;
                  ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                  if (imageView3 != null) {
                    i = R.id.linearLayout3;
                    LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                    if (linearLayout != null) {
                      i = R.id.sb_limit;
                      AppCompatSeekBar appCompatSeekBar = (AppCompatSeekBar)ViewBindings.findChildViewById(paramView, i);
                      if (appCompatSeekBar != null) {
                        i = R.id.tv_finish;
                        TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                        if (textView != null) {
                          i = R.id.tv_front_limit_value;
                          TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                          if (textView1 != null) {
                            i = R.id.tv_limit_setting_tip;
                            TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                            if (textView2 != null)
                              return new ActLimitSettingSecondBinding((ConstraintLayout)paramView, frameLayout, imageView, topBarBinding, longClickImageView, imageView1, longClickImageView1, imageView2, imageView3, linearLayout, appCompatSeekBar, textView, textView1, textView2); 
                          } 
                        } 
                      } 
                    } 
                  } 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActLimitSettingSecondBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActLimitSettingSecondBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_limit_setting_second, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActLimitSettingSecondBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */