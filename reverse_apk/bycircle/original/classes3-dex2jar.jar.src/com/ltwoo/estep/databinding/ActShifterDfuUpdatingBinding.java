package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.Guideline;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActShifterDfuUpdatingBinding implements ViewBinding {
  public final Guideline guideline10;
  
  public final Guideline guideline12;
  
  public final Guideline guideline13;
  
  public final Guideline guideline7;
  
  public final TopBarBinding include5;
  
  public final ImageView ivDfuArrow;
  
  public final ImageView ivDfuBanner1;
  
  public final ImageView ivDfuBanner2;
  
  public final ImageView ivDfuBanner3;
  
  public final ImageView ivUpdating1;
  
  public final ImageView ivUpdating2;
  
  public final ImageView ivUpdating3;
  
  public final LinearLayout llUpdateBanner;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvFinish;
  
  public final TextView tvUpdateOther;
  
  public final TextView tvUpdateRd;
  
  public final TextView tvUpdating1;
  
  public final TextView tvUpdating2;
  
  public final TextView tvUpdating3;
  
  public final TextView tvUpdatingContent;
  
  private ActShifterDfuUpdatingBinding(ConstraintLayout paramConstraintLayout, Guideline paramGuideline1, Guideline paramGuideline2, Guideline paramGuideline3, Guideline paramGuideline4, TopBarBinding paramTopBarBinding, ImageView paramImageView1, ImageView paramImageView2, ImageView paramImageView3, ImageView paramImageView4, ImageView paramImageView5, ImageView paramImageView6, ImageView paramImageView7, LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5, TextView paramTextView6, TextView paramTextView7) {
    this.rootView = paramConstraintLayout;
    this.guideline10 = paramGuideline1;
    this.guideline12 = paramGuideline2;
    this.guideline13 = paramGuideline3;
    this.guideline7 = paramGuideline4;
    this.include5 = paramTopBarBinding;
    this.ivDfuArrow = paramImageView1;
    this.ivDfuBanner1 = paramImageView2;
    this.ivDfuBanner2 = paramImageView3;
    this.ivDfuBanner3 = paramImageView4;
    this.ivUpdating1 = paramImageView5;
    this.ivUpdating2 = paramImageView6;
    this.ivUpdating3 = paramImageView7;
    this.llUpdateBanner = paramLinearLayout;
    this.tvFinish = paramTextView1;
    this.tvUpdateOther = paramTextView2;
    this.tvUpdateRd = paramTextView3;
    this.tvUpdating1 = paramTextView4;
    this.tvUpdating2 = paramTextView5;
    this.tvUpdating3 = paramTextView6;
    this.tvUpdatingContent = paramTextView7;
  }
  
  public static ActShifterDfuUpdatingBinding bind(View paramView) {
    int i = R.id.guideline10;
    Guideline guideline = (Guideline)ViewBindings.findChildViewById(paramView, i);
    if (guideline != null) {
      i = R.id.guideline12;
      Guideline guideline1 = (Guideline)ViewBindings.findChildViewById(paramView, i);
      if (guideline1 != null) {
        i = R.id.guideline13;
        Guideline guideline2 = (Guideline)ViewBindings.findChildViewById(paramView, i);
        if (guideline2 != null) {
          i = R.id.guideline7;
          Guideline guideline3 = (Guideline)ViewBindings.findChildViewById(paramView, i);
          if (guideline3 != null) {
            i = R.id.include5;
            View view = ViewBindings.findChildViewById(paramView, i);
            if (view != null) {
              TopBarBinding topBarBinding = TopBarBinding.bind(view);
              i = R.id.iv_dfu_arrow;
              ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
              if (imageView != null) {
                i = R.id.iv_dfu_banner_1;
                ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                if (imageView1 != null) {
                  i = R.id.iv_dfu_banner_2;
                  ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                  if (imageView2 != null) {
                    i = R.id.iv_dfu_banner_3;
                    ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                    if (imageView3 != null) {
                      i = R.id.iv_updating_1;
                      ImageView imageView4 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                      if (imageView4 != null) {
                        i = R.id.iv_updating_2;
                        ImageView imageView5 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                        if (imageView5 != null) {
                          i = R.id.iv_updating_3;
                          ImageView imageView6 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                          if (imageView6 != null) {
                            i = R.id.ll_update_banner;
                            LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                            if (linearLayout != null) {
                              i = R.id.tv_finish;
                              TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                              if (textView != null) {
                                i = R.id.tv_update_other;
                                TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                if (textView1 != null) {
                                  i = R.id.tv_update_rd;
                                  TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                  if (textView2 != null) {
                                    i = R.id.tv_updating_1;
                                    TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                    if (textView3 != null) {
                                      i = R.id.tv_updating_2;
                                      TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                      if (textView4 != null) {
                                        i = R.id.tv_updating_3;
                                        TextView textView5 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                        if (textView5 != null) {
                                          i = R.id.tv_updating_content;
                                          TextView textView6 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                          if (textView6 != null)
                                            return new ActShifterDfuUpdatingBinding((ConstraintLayout)paramView, guideline, guideline1, guideline2, guideline3, topBarBinding, imageView, imageView1, imageView2, imageView3, imageView4, imageView5, imageView6, linearLayout, textView, textView1, textView2, textView3, textView4, textView5, textView6); 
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
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActShifterDfuUpdatingBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActShifterDfuUpdatingBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_shifter_dfu_updating, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActShifterDfuUpdatingBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */