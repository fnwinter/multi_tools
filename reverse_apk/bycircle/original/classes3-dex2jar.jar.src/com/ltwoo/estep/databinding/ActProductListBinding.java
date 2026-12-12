package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import androidx.viewpager.widget.ViewPager;
import com.angcyo.tablayout.DslTabLayout;
import com.ltwoo.estep.R;

public final class ActProductListBinding implements ViewBinding {
  public final ViewPager productVp;
  
  private final LinearLayout rootView;
  
  public final DslTabLayout tabLayout;
  
  public final ProductTopBarBinding top;
  
  private ActProductListBinding(LinearLayout paramLinearLayout, ViewPager paramViewPager, DslTabLayout paramDslTabLayout, ProductTopBarBinding paramProductTopBarBinding) {
    this.rootView = paramLinearLayout;
    this.productVp = paramViewPager;
    this.tabLayout = paramDslTabLayout;
    this.top = paramProductTopBarBinding;
  }
  
  public static ActProductListBinding bind(View paramView) {
    int i = R.id.product_vp;
    ViewPager viewPager = (ViewPager)ViewBindings.findChildViewById(paramView, i);
    if (viewPager != null) {
      i = R.id.tabLayout;
      DslTabLayout dslTabLayout = (DslTabLayout)ViewBindings.findChildViewById(paramView, i);
      if (dslTabLayout != null) {
        i = R.id.top;
        View view = ViewBindings.findChildViewById(paramView, i);
        if (view != null) {
          ProductTopBarBinding productTopBarBinding = ProductTopBarBinding.bind(view);
          return new ActProductListBinding((LinearLayout)paramView, viewPager, dslTabLayout, productTopBarBinding);
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActProductListBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActProductListBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_product_list, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActProductListBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */