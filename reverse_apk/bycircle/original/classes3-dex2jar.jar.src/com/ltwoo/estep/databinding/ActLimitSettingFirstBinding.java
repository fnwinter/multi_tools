package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.constraintlayout.widget.Guideline;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.ltwoo.estep.view.GearView;

public final class ActLimitSettingFirstBinding implements ViewBinding {
  public final ImageView fdGearDown;
  
  public final ImageView fdGearUp;
  
  public final Guideline guideline9;
  
  public final GearView gvBack;
  
  public final GearView gvFront;
  
  public final TopBarBinding include11;
  
  public final ImageView ivFdBigArrow;
  
  public final ImageView ivFdSmallArrow;
  
  public final ImageView ivRdBigArrow;
  
  public final ImageView ivRdSmallArrow;
  
  public final ImageView rdGearDown;
  
  public final ImageView rdGearUp;
  
  private final ConstraintLayout rootView;
  
  public final TextView textView2;
  
  public final TextView textView3;
  
  public final TextView textView30;
  
  public final TextView tvBackGear;
  
  public final TextView tvFrontGear;
  
  public final TextView tvNext;
  
  private ActLimitSettingFirstBinding(ConstraintLayout paramConstraintLayout, ImageView paramImageView1, ImageView paramImageView2, Guideline paramGuideline, GearView paramGearView1, GearView paramGearView2, TopBarBinding paramTopBarBinding, ImageView paramImageView3, ImageView paramImageView4, ImageView paramImageView5, ImageView paramImageView6, ImageView paramImageView7, ImageView paramImageView8, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5, TextView paramTextView6) {
    this.rootView = paramConstraintLayout;
    this.fdGearDown = paramImageView1;
    this.fdGearUp = paramImageView2;
    this.guideline9 = paramGuideline;
    this.gvBack = paramGearView1;
    this.gvFront = paramGearView2;
    this.include11 = paramTopBarBinding;
    this.ivFdBigArrow = paramImageView3;
    this.ivFdSmallArrow = paramImageView4;
    this.ivRdBigArrow = paramImageView5;
    this.ivRdSmallArrow = paramImageView6;
    this.rdGearDown = paramImageView7;
    this.rdGearUp = paramImageView8;
    this.textView2 = paramTextView1;
    this.textView3 = paramTextView2;
    this.textView30 = paramTextView3;
    this.tvBackGear = paramTextView4;
    this.tvFrontGear = paramTextView5;
    this.tvNext = paramTextView6;
  }
  
  public static ActLimitSettingFirstBinding bind(View paramView) {
    int i = R.id.fd_gear_down;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.fd_gear_up;
      ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView1 != null) {
        i = R.id.guideline9;
        Guideline guideline = (Guideline)ViewBindings.findChildViewById(paramView, i);
        if (guideline != null) {
          i = R.id.gv_back;
          GearView gearView = (GearView)ViewBindings.findChildViewById(paramView, i);
          if (gearView != null) {
            i = R.id.gv_front;
            GearView gearView1 = (GearView)ViewBindings.findChildViewById(paramView, i);
            if (gearView1 != null) {
              i = R.id.include11;
              View view = ViewBindings.findChildViewById(paramView, i);
              if (view != null) {
                TopBarBinding topBarBinding = TopBarBinding.bind(view);
                i = R.id.iv_fd_big_arrow;
                ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                if (imageView2 != null) {
                  i = R.id.iv_fd_small_arrow;
                  ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                  if (imageView3 != null) {
                    i = R.id.iv_rd_big_arrow;
                    ImageView imageView4 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                    if (imageView4 != null) {
                      i = R.id.iv_rd_small_arrow;
                      ImageView imageView5 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                      if (imageView5 != null) {
                        i = R.id.rd_gear_down;
                        ImageView imageView6 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                        if (imageView6 != null) {
                          i = R.id.rd_gear_up;
                          ImageView imageView7 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                          if (imageView7 != null) {
                            i = R.id.textView2;
                            TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                            if (textView != null) {
                              i = R.id.textView3;
                              TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                              if (textView1 != null) {
                                i = R.id.textView30;
                                TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                if (textView2 != null) {
                                  i = R.id.tv_back_gear;
                                  TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                  if (textView3 != null) {
                                    i = R.id.tv_front_gear;
                                    TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                    if (textView4 != null) {
                                      i = R.id.tv_next;
                                      TextView textView5 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                      if (textView5 != null)
                                        return new ActLimitSettingFirstBinding((ConstraintLayout)paramView, imageView, imageView1, guideline, gearView, gearView1, topBarBinding, imageView2, imageView3, imageView4, imageView5, imageView6, imageView7, textView, textView1, textView2, textView3, textView4, textView5); 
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
  
  public static ActLimitSettingFirstBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActLimitSettingFirstBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_limit_setting_first, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActLimitSettingFirstBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */