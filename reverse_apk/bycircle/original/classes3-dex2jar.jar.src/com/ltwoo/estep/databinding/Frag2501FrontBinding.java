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
import com.ltwoo.estep.view.GearView;
import com.ltwoo.estep.view.LongClickImageView;

public final class Frag2501FrontBinding implements ViewBinding {
  public final FrameLayout frameLayout2;
  
  public final ImageView frontIndicatorArrow;
  
  public final ImageView gearDown;
  
  public final ImageView gearUp;
  
  public final GearView gvFront;
  
  public final ImageView imageView12;
  
  public final LongClickImageView ivAdd;
  
  public final ImageView ivCalibration;
  
  public final LongClickImageView ivReduce;
  
  public final ImageView ivRevoke;
  
  public final TextView limitSetting;
  
  public final LinearLayout linearLayout3;
  
  public final LinearLayout ll2501Front;
  
  public final LinearLayout llFdFineTuning;
  
  private final ConstraintLayout rootView;
  
  public final AppCompatSeekBar sbFineTuning;
  
  public final TextView textView2;
  
  public final TextView tvFrontFineTuningValue;
  
  public final TextView tvFrontGear;
  
  public final TextView tvLianxianzhi;
  
  private Frag2501FrontBinding(ConstraintLayout paramConstraintLayout, FrameLayout paramFrameLayout, ImageView paramImageView1, ImageView paramImageView2, ImageView paramImageView3, GearView paramGearView, ImageView paramImageView4, LongClickImageView paramLongClickImageView1, ImageView paramImageView5, LongClickImageView paramLongClickImageView2, ImageView paramImageView6, TextView paramTextView1, LinearLayout paramLinearLayout1, LinearLayout paramLinearLayout2, LinearLayout paramLinearLayout3, AppCompatSeekBar paramAppCompatSeekBar, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5) {
    this.rootView = paramConstraintLayout;
    this.frameLayout2 = paramFrameLayout;
    this.frontIndicatorArrow = paramImageView1;
    this.gearDown = paramImageView2;
    this.gearUp = paramImageView3;
    this.gvFront = paramGearView;
    this.imageView12 = paramImageView4;
    this.ivAdd = paramLongClickImageView1;
    this.ivCalibration = paramImageView5;
    this.ivReduce = paramLongClickImageView2;
    this.ivRevoke = paramImageView6;
    this.limitSetting = paramTextView1;
    this.linearLayout3 = paramLinearLayout1;
    this.ll2501Front = paramLinearLayout2;
    this.llFdFineTuning = paramLinearLayout3;
    this.sbFineTuning = paramAppCompatSeekBar;
    this.textView2 = paramTextView2;
    this.tvFrontFineTuningValue = paramTextView3;
    this.tvFrontGear = paramTextView4;
    this.tvLianxianzhi = paramTextView5;
  }
  
  public static Frag2501FrontBinding bind(View paramView) {
    int i = R.id.frameLayout2;
    FrameLayout frameLayout = (FrameLayout)ViewBindings.findChildViewById(paramView, i);
    if (frameLayout != null) {
      i = R.id.front_indicator_arrow;
      ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView != null) {
        i = R.id.gear_down;
        ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView1 != null) {
          i = R.id.gear_up;
          ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
          if (imageView2 != null) {
            i = R.id.gv_front;
            GearView gearView = (GearView)ViewBindings.findChildViewById(paramView, i);
            if (gearView != null) {
              i = R.id.imageView12;
              ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
              if (imageView3 != null) {
                i = R.id.iv_add;
                LongClickImageView longClickImageView = (LongClickImageView)ViewBindings.findChildViewById(paramView, i);
                if (longClickImageView != null) {
                  i = R.id.iv_calibration;
                  ImageView imageView4 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                  if (imageView4 != null) {
                    i = R.id.iv_reduce;
                    LongClickImageView longClickImageView1 = (LongClickImageView)ViewBindings.findChildViewById(paramView, i);
                    if (longClickImageView1 != null) {
                      i = R.id.iv_revoke;
                      ImageView imageView5 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                      if (imageView5 != null) {
                        i = R.id.limit_setting;
                        TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                        if (textView != null) {
                          i = R.id.linearLayout3;
                          LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                          if (linearLayout != null) {
                            i = R.id.ll_2501_front;
                            LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                            if (linearLayout1 != null) {
                              i = R.id.ll_fd_fineTuning;
                              LinearLayout linearLayout2 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                              if (linearLayout2 != null) {
                                i = R.id.sb_fine_tuning;
                                AppCompatSeekBar appCompatSeekBar = (AppCompatSeekBar)ViewBindings.findChildViewById(paramView, i);
                                if (appCompatSeekBar != null) {
                                  i = R.id.textView2;
                                  TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                  if (textView1 != null) {
                                    i = R.id.tv_front_fine_tuning_value;
                                    TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                    if (textView2 != null) {
                                      i = R.id.tv_front_gear;
                                      TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                      if (textView3 != null) {
                                        i = R.id.tv_lianxianzhi;
                                        TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                        if (textView4 != null)
                                          return new Frag2501FrontBinding((ConstraintLayout)paramView, frameLayout, imageView, imageView1, imageView2, gearView, imageView3, longClickImageView, imageView4, longClickImageView1, imageView5, textView, linearLayout, linearLayout1, linearLayout2, appCompatSeekBar, textView1, textView2, textView3, textView4); 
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
  
  public static Frag2501FrontBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Frag2501FrontBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_2501_front, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Frag2501FrontBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */