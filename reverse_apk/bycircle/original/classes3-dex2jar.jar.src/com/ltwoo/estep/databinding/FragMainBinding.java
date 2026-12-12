package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.angcyo.tablayout.DslTabLayout;
import com.ltwoo.estep.R;

public final class FragMainBinding implements ViewBinding {
  public final CardView cardView2;
  
  public final ConstraintLayout clChoiceBar;
  
  public final DslTabLayout dslTabLayout;
  
  public final FrameLayout flMain;
  
  public final ConstraintLayout fragDeviceCl;
  
  public final MainTopBarBinding include;
  
  public final ImageView ivClose;
  
  public final ImageView ivUserImg;
  
  public final LinearLayout llUnLogin;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvSelectNum;
  
  public final TextView tvUnLogin;
  
  private FragMainBinding(ConstraintLayout paramConstraintLayout1, CardView paramCardView, ConstraintLayout paramConstraintLayout2, DslTabLayout paramDslTabLayout, FrameLayout paramFrameLayout, ConstraintLayout paramConstraintLayout3, MainTopBarBinding paramMainTopBarBinding, ImageView paramImageView1, ImageView paramImageView2, LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2) {
    this.rootView = paramConstraintLayout1;
    this.cardView2 = paramCardView;
    this.clChoiceBar = paramConstraintLayout2;
    this.dslTabLayout = paramDslTabLayout;
    this.flMain = paramFrameLayout;
    this.fragDeviceCl = paramConstraintLayout3;
    this.include = paramMainTopBarBinding;
    this.ivClose = paramImageView1;
    this.ivUserImg = paramImageView2;
    this.llUnLogin = paramLinearLayout;
    this.tvSelectNum = paramTextView1;
    this.tvUnLogin = paramTextView2;
  }
  
  public static FragMainBinding bind(View paramView) {
    int i = R.id.cardView2;
    CardView cardView = (CardView)ViewBindings.findChildViewById(paramView, i);
    if (cardView != null) {
      i = R.id.cl_choice_bar;
      ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
      if (constraintLayout != null) {
        i = R.id.dslTabLayout;
        DslTabLayout dslTabLayout = (DslTabLayout)ViewBindings.findChildViewById(paramView, i);
        if (dslTabLayout != null) {
          i = R.id.fl_main;
          FrameLayout frameLayout = (FrameLayout)ViewBindings.findChildViewById(paramView, i);
          if (frameLayout != null) {
            ConstraintLayout constraintLayout1 = (ConstraintLayout)paramView;
            i = R.id.include;
            View view = ViewBindings.findChildViewById(paramView, i);
            if (view != null) {
              MainTopBarBinding mainTopBarBinding = MainTopBarBinding.bind(view);
              i = R.id.iv_close;
              ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
              if (imageView != null) {
                i = R.id.iv_user_img;
                ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                if (imageView1 != null) {
                  i = R.id.ll_unLogin;
                  LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                  if (linearLayout != null) {
                    i = R.id.tv_selectNum;
                    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                    if (textView != null) {
                      i = R.id.tv_unLogin;
                      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                      if (textView1 != null)
                        return new FragMainBinding(constraintLayout1, cardView, constraintLayout, dslTabLayout, frameLayout, constraintLayout1, mainTopBarBinding, imageView, imageView1, linearLayout, textView, textView1); 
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
  
  public static FragMainBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FragMainBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_main, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FragMainBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */