package com.chad.library.adapter4.viewholder;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import androidx.databinding.DataBindingUtil;
import androidx.databinding.ViewDataBinding;
import androidx.recyclerview.widget.RecyclerView;

public class DataBindingHolder<DB extends ViewDataBinding> extends RecyclerView.ViewHolder {
  private final DB binding;
  
  public DataBindingHolder(int paramInt, ViewGroup paramViewGroup) {
    this(LayoutInflater.from(paramViewGroup.getContext()).inflate(paramInt, paramViewGroup, false));
  }
  
  public DataBindingHolder(View paramView) {
    super(paramView);
    ViewDataBinding viewDataBinding = DataBindingUtil.bind(paramView);
    this.binding = (DB)viewDataBinding;
    if (viewDataBinding != null)
      return; 
    throw new NullPointerException("DataBinding is Null. Please check Layout resource or ItemView");
  }
  
  public DataBindingHolder(DB paramDB) {
    super(paramDB.getRoot());
    this.binding = paramDB;
  }
  
  public DB getBinding() {
    return this.binding;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\chad\library\adapter4\viewholder\DataBindingHolder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */