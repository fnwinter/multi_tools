package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.scwang.smart.refresh.layout.SmartRefreshLayout;

public final class ActFindDeviceBinding implements ViewBinding {
  public final TopBarBinding include;
  
  private final LinearLayout rootView;
  
  public final RecyclerView rvDevice;
  
  public final SmartRefreshLayout smartLayout;
  
  private ActFindDeviceBinding(LinearLayout paramLinearLayout, TopBarBinding paramTopBarBinding, RecyclerView paramRecyclerView, SmartRefreshLayout paramSmartRefreshLayout) {
    this.rootView = paramLinearLayout;
    this.include = paramTopBarBinding;
    this.rvDevice = paramRecyclerView;
    this.smartLayout = paramSmartRefreshLayout;
  }
  
  public static ActFindDeviceBinding bind(View paramView) {
    int i = R.id.include;
    View view = ViewBindings.findChildViewById(paramView, i);
    if (view != null) {
      TopBarBinding topBarBinding = TopBarBinding.bind(view);
      i = R.id.rv_device;
      RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
      if (recyclerView != null) {
        i = R.id.smartLayout;
        SmartRefreshLayout smartRefreshLayout = (SmartRefreshLayout)ViewBindings.findChildViewById(paramView, i);
        if (smartRefreshLayout != null)
          return new ActFindDeviceBinding((LinearLayout)paramView, topBarBinding, recyclerView, smartRefreshLayout); 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActFindDeviceBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActFindDeviceBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_find_device, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActFindDeviceBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */