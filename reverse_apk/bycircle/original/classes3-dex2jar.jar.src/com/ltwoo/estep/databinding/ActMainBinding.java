package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.LinearLayout;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActMainBinding implements ViewBinding {
  public final LinearLayout LLTab1;
  
  public final LinearLayout LLTab2;
  
  public final LinearLayout LLTab3;
  
  public final LinearLayout LLTab4;
  
  public final LinearLayout LLTabAdd;
  
  public final LinearLayout bottomNavigationBar;
  
  public final ConstraintLayout clRoot;
  
  public final ImageView ivMainTab1;
  
  public final ImageView ivMainTab2;
  
  public final ImageView ivMainTab3;
  
  public final ImageView ivMainTab4;
  
  public final ImageView ivMainTabAdd;
  
  private final ConstraintLayout rootView;
  
  public final FrameLayout viewStubMain;
  
  private ActMainBinding(ConstraintLayout paramConstraintLayout1, LinearLayout paramLinearLayout1, LinearLayout paramLinearLayout2, LinearLayout paramLinearLayout3, LinearLayout paramLinearLayout4, LinearLayout paramLinearLayout5, LinearLayout paramLinearLayout6, ConstraintLayout paramConstraintLayout2, ImageView paramImageView1, ImageView paramImageView2, ImageView paramImageView3, ImageView paramImageView4, ImageView paramImageView5, FrameLayout paramFrameLayout) {
    this.rootView = paramConstraintLayout1;
    this.LLTab1 = paramLinearLayout1;
    this.LLTab2 = paramLinearLayout2;
    this.LLTab3 = paramLinearLayout3;
    this.LLTab4 = paramLinearLayout4;
    this.LLTabAdd = paramLinearLayout5;
    this.bottomNavigationBar = paramLinearLayout6;
    this.clRoot = paramConstraintLayout2;
    this.ivMainTab1 = paramImageView1;
    this.ivMainTab2 = paramImageView2;
    this.ivMainTab3 = paramImageView3;
    this.ivMainTab4 = paramImageView4;
    this.ivMainTabAdd = paramImageView5;
    this.viewStubMain = paramFrameLayout;
  }
  
  public static ActMainBinding bind(View paramView) {
    int i = R.id.LL_tab_1;
    LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
    if (linearLayout != null) {
      i = R.id.LL_tab_2;
      LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
      if (linearLayout1 != null) {
        i = R.id.LL_tab_3;
        LinearLayout linearLayout2 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
        if (linearLayout2 != null) {
          i = R.id.LL_tab_4;
          LinearLayout linearLayout3 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
          if (linearLayout3 != null) {
            i = R.id.LL_tab_add;
            LinearLayout linearLayout4 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
            if (linearLayout4 != null) {
              i = R.id.bottomNavigationBar;
              LinearLayout linearLayout5 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
              if (linearLayout5 != null) {
                ConstraintLayout constraintLayout = (ConstraintLayout)paramView;
                i = R.id.iv_main_tab_1;
                ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
                if (imageView != null) {
                  i = R.id.iv_main_tab_2;
                  ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                  if (imageView1 != null) {
                    i = R.id.iv_main_tab_3;
                    ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                    if (imageView2 != null) {
                      i = R.id.iv_main_tab_4;
                      ImageView imageView3 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                      if (imageView3 != null) {
                        i = R.id.iv_main_tab_add;
                        ImageView imageView4 = (ImageView)ViewBindings.findChildViewById(paramView, i);
                        if (imageView4 != null) {
                          i = R.id.view_stub_main;
                          FrameLayout frameLayout = (FrameLayout)ViewBindings.findChildViewById(paramView, i);
                          if (frameLayout != null)
                            return new ActMainBinding(constraintLayout, linearLayout, linearLayout1, linearLayout2, linearLayout3, linearLayout4, linearLayout5, constraintLayout, imageView, imageView1, imageView2, imageView3, imageView4, frameLayout); 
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
  
  public static ActMainBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActMainBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_main, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActMainBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */