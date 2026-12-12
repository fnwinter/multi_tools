package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class Act2601AddDeviceInfoBinding implements ViewBinding {
  public final TopBarBinding include;
  
  private final LinearLayout rootView;
  
  public final RecyclerView rvMenu;
  
  public final TextView tvSave;
  
  private Act2601AddDeviceInfoBinding(LinearLayout paramLinearLayout, TopBarBinding paramTopBarBinding, RecyclerView paramRecyclerView, TextView paramTextView) {
    this.rootView = paramLinearLayout;
    this.include = paramTopBarBinding;
    this.rvMenu = paramRecyclerView;
    this.tvSave = paramTextView;
  }
  
  public static Act2601AddDeviceInfoBinding bind(View paramView) {
    int i = R.id.include;
    View view = ViewBindings.findChildViewById(paramView, i);
    if (view != null) {
      TopBarBinding topBarBinding = TopBarBinding.bind(view);
      i = R.id.rv_menu;
      RecyclerView recyclerView = (RecyclerView)ViewBindings.findChildViewById(paramView, i);
      if (recyclerView != null) {
        i = R.id.tv_save;
        TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView != null)
          return new Act2601AddDeviceInfoBinding((LinearLayout)paramView, topBarBinding, recyclerView, textView); 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static Act2601AddDeviceInfoBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static Act2601AddDeviceInfoBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_2601_add_device_info, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\Act2601AddDeviceInfoBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */