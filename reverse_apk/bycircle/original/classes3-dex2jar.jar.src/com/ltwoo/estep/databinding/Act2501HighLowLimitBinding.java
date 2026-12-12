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
import androidx.constraintlayout.widget.Guideline;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.angcyo.tablayout.DslTabLayout;
import com.ltwoo.estep.R;
import com.ltwoo.estep.view.LongClickImageView;

public final class Act2501HighLowLimitBinding implements ViewBinding {
  public final ConstraintLayout clCtrl;
  
  public final ConstraintLayout constraintLayout;
  
  public final DslTabLayout dslTabLayout;
  
  public final FrameLayout frameLayout2;
  
  public final Guideline guideline2;
  
  public final Guideline guideline3;
  
  public final Guideline guideline8;
  
  public final ImageView imageView12;
  
  public final TopBarBinding include;
  
  public final LongClickImageView ivAdd;
  
  public final ImageView ivLimitPic;
  
  public final LongClickImageView ivReduce;
  
  public final ImageView limitIndicatorArrow;
  
  public final LinearLayout linearLayout3;
  
  private final LinearLayout rootView;
  
  public final AppCompatSeekBar sbLimit;
  
  public final TextView textView10;
  
  public final TextView textView3;
  
  public final TextView tvFrontFineTuningValue;
  
  public final View view7;
  
  private Act2501HighLowLimitBinding(LinearLayout paramLinearLayout1, ConstraintLayout paramConstraintLayout1, ConstraintLayout paramConstraintLayout2, DslTabLayout paramDslTabLayout, FrameLayout paramFrameLayout, Guideline paramGuideline1, Guideline paramGuideline2, Guideline paramGuideline3, ImageView paramImageView1, TopBarBinding paramTopBarBinding, LongClickImageView paramLongClickImageView1, ImageView paramImageView2, LongClickImageView paramLongClickImageView2, ImageView paramImageView3, LinearLayout paramLinearLayout2, AppCompatSeekBar paramAppCompatSeekBar, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, View paramView) {
    this.rootView = paramLinearLayout1;
    this.clCtrl = paramConstraintLayout1;
    this.constraintLayout = paramConstraintLayout2;
    this.dslTabLayout = paramDslTabLayout;
    this.frameLayout2 = paramFrameLayout;
    this.guideline2 = paramGuideline1;
    this.guideline3 = paramGuideline2;
    this.guideline8 = paramGuideline3;
    this.imageView12 = paramImageView1;
    this.include = paramTopBarBinding;
    this.ivAdd = paramLongClickImageView1;
    this.ivLimitPic = paramImageView2;
    this.ivReduce = paramLongClickImageView2;
    this.limitIndicatorArrow = paramImageView3;
    this.linearLayout3 = paramLinearLayout2;
    this.sbLimit = paramAppCompatSeekBar;
    this.textView10 = paramTextView1;
    this.textView3 = paramTextView2;
    this.tvFrontFineTuningValue = paramTextView3;
    this.view7 = paramView;
  }
  
  public static Act2501HighLowLimitBinding bind(View paramView) {
    int i = R.id.cl_ctrl;
    ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
    if (constraintLayout != null) {
      i = R.id.constraintLayout;
      ConstraintLayout constraintLayout1 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
      if (constraintLayout1 != null) {
        i = R.id.dslTabLayout;
        DslTabLayout dslTabLayout = (DslTabLayout)ViewBindings.findChildViewById(paramView, i);
        if (dslTabLayout != null) {
          i = R.id.frameLayout2;
          FrameLayout frameLayout = (FrameLayout)ViewBindings.findChildViewById(paramView, i);
          if (frameLayout != null) {
            i = R.id.guideline2;
            Guideline guideline = (Guideline)ViewBindings.findChildViewById(paramView, i);
            if (guideline != null) {
              i = R.id.guideline3;
              Guideline guideline1 = (Guideline)ViewBindings.findChildViewById(paramView, i);
              if (guideline1 != null) {
                i = R.id.guideline8;
                Guideline guideline2 = (Guideline)ViewBindings.findChildViewById(paramView, i);
                if (guideline2 != null) {
                  i = R.id.imageView12;
                  ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
                  if (imageView != null) {
                    i = R.id.include;
                    View view = ViewBindings.findChildViewById(paramView, i);
                    if (view != null) {
                      TopBarBinding topBarBinding = TopBarBinding.bind(view);
                      i = R.id.iv_add;
                      LongClickImageView longClickImageView = (LongClickImageView)ViewBindings.findChildViewById(paramView, i);
                      if (longClickImageView != null) {
                        i = R.id.iv_limit_pic;
                        ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                        if (imageView1 != null) {
                          i = R.id.iv_reduce;
                          LongClickImageView longClickImageView1 = (LongClickImageView)ViewBindings.findChildViewById(paramView, i);
                          if (longClickImageView1 != null) {
                            i = R.id.limit_indicator_arrow;
                            ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                            if (imageView2 != null) {
                              i = R.id.linearLayout3;
                              LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                              if (linearLayout != null) {
                                i = R.id.sb_limit;
                                AppCompatSeekBar appCompatSeekBar = (AppCompatSeekBar)ViewBindings.findChildViewById(paramView, i);
                                if (appCompatSeekBar != null) {
                                  i = R.id.textView10;
                                  TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                                  if (textView != null) {
                                    i = R.id.textView3;
                                    TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                    if (textView1 != null) {
                                      i = R.id.tv_front_fine_tuning_value;
                                      TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                      if (textView2 != null) {
                                        i = R.id.view7;
                                        View view1 = ViewBindings.findChildViewById(paramView, i);
                                        if (view1 != null)
                                          return new Act2501HighLowLimitBinding((LinearLayout)paramView, constraintLayout, constraintLayout1, dslTabLayout, frameLayout, guideline, guideline1, guideline2, imageView, topBarBinding, longClickImageView, imageView1, longClickImageView1, imageView2, linearLayout, appCompatSeekBar, textView, textView1, textView2, view1); 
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
  
  public static Act2501HighLowLimitBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Act2501HighLowLimitBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_2501_high_low_limit, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Act2501HighLowLimitBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */