package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.scwang.smart.refresh.layout.SmartRefreshLayout;

public final class FragmentEquipmentListBinding implements ViewBinding {
  public final SmartRefreshLayout bikeSmart;
  
  private final ConstraintLayout rootView;
  
  public final RecyclerView rvDevice;
  
  private FragmentEquipmentListBinding(ConstraintLayout paramConstraintLayout, SmartRefreshLayout paramSmartRefreshLayout, RecyclerView paramRecyclerView) {
    this.rootView = paramConstraintLayout;
    this.bikeSmart = paramSmartRefreshLayout;
    this.rvDevice = paramRecyclerView;
  }
  
  public static FragmentEquipmentListBinding bind(View paramView) {
    int i = R.id.bike_smart;
    SmartRefreshLayout smartRefreshLayout = (SmartRefreshLayout)ViewBindings.findChildViewById(paramView, i);
    if (smartRefreshLayout != null) {
      i = R.id.rv_device;
      RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
      if (recyclerView != null)
        return new FragmentEquipmentListBinding((ConstraintLayout)paramView, smartRefreshLayout, recyclerView); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static FragmentEquipmentListBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FragmentEquipmentListBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.fragment_equipment_list, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FragmentEquipmentListBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */