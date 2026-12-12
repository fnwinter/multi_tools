package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.scwang.smart.refresh.layout.SmartRefreshLayout;

public final class FragDeviceBinding implements ViewBinding {
  public final CardView cardView2;
  
  public final ConstraintLayout fragDeviceCl;
  
  public final MainTopBarBinding include9;
  
  public final ImageView ivAddDevice;
  
  public final ImageView ivUserImg;
  
  public final LinearLayout llUnLogin;
  
  public final SmartRefreshLayout refreshLayout;
  
  private final ConstraintLayout rootView;
  
  public final RecyclerView rvDevice;
  
  public final TextView tvUnLogin;
  
  private FragDeviceBinding(ConstraintLayout paramConstraintLayout1, CardView paramCardView, ConstraintLayout paramConstraintLayout2, MainTopBarBinding paramMainTopBarBinding, ImageView paramImageView1, ImageView paramImageView2, LinearLayout paramLinearLayout, SmartRefreshLayout paramSmartRefreshLayout, RecyclerView paramRecyclerView, TextView paramTextView) {
    this.rootView = paramConstraintLayout1;
    this.cardView2 = paramCardView;
    this.fragDeviceCl = paramConstraintLayout2;
    this.include9 = paramMainTopBarBinding;
    this.ivAddDevice = paramImageView1;
    this.ivUserImg = paramImageView2;
    this.llUnLogin = paramLinearLayout;
    this.refreshLayout = paramSmartRefreshLayout;
    this.rvDevice = paramRecyclerView;
    this.tvUnLogin = paramTextView;
  }
  
  public static FragDeviceBinding bind(View paramView) {
    int i = R.id.cardView2;
    CardView cardView = (CardView)ViewBindings.findChildViewById(paramView, i);
    if (cardView != null) {
      ConstraintLayout constraintLayout = (ConstraintLayout)paramView;
      i = R.id.include9;
      View view = ViewBindings.findChildViewById(paramView, i);
      if (view != null) {
        MainTopBarBinding mainTopBarBinding = MainTopBarBinding.bind(view);
        i = R.id.iv_add_device;
        ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView != null) {
          i = R.id.iv_user_img;
          ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
          if (imageView1 != null) {
            i = R.id.ll_unLogin;
            LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
            if (linearLayout != null) {
              i = R.id.refreshLayout;
              SmartRefreshLayout smartRefreshLayout = (SmartRefreshLayout)ViewBindings.findChildViewById(paramView, i);
              if (smartRefreshLayout != null) {
                i = R.id.rv_device;
                RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
                if (recyclerView != null) {
                  i = R.id.tv_unLogin;
                  TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView != null)
                    return new FragDeviceBinding(constraintLayout, cardView, constraintLayout, mainTopBarBinding, imageView, imageView1, linearLayout, smartRefreshLayout, recyclerView, textView); 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static FragDeviceBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FragDeviceBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.frag_device, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FragDeviceBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */