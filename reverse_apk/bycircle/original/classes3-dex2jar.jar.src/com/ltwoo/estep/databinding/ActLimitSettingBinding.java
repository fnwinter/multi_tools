package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActLimitSettingBinding implements ViewBinding {
  public final TopBarBinding include10;
  
  private final ConstraintLayout rootView;
  
  public final RecyclerView rvLimit;
  
  private ActLimitSettingBinding(ConstraintLayout paramConstraintLayout, TopBarBinding paramTopBarBinding, RecyclerView paramRecyclerView) {
    this.rootView = paramConstraintLayout;
    this.include10 = paramTopBarBinding;
    this.rvLimit = paramRecyclerView;
  }
  
  public static ActLimitSettingBinding bind(View paramView) {
    int i = R.id.include10;
    View view = ViewBindings.findChildViewById(paramView, i);
    if (view != null) {
      TopBarBinding topBarBinding = TopBarBinding.bind(view);
      i = R.id.rv_limit;
      RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
      if (recyclerView != null)
        return new ActLimitSettingBinding((ConstraintLayout)paramView, topBarBinding, recyclerView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActLimitSettingBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActLimitSettingBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_limit_setting, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActLimitSettingBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */