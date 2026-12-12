package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class DeviceBar2Binding implements ViewBinding {
  public final LinearLayout llDel;
  
  public final LinearLayout llMove;
  
  public final LinearLayout llReName;
  
  private final LinearLayout rootView;
  
  private DeviceBar2Binding(LinearLayout paramLinearLayout1, LinearLayout paramLinearLayout2, LinearLayout paramLinearLayout3, LinearLayout paramLinearLayout4) {
    this.rootView = paramLinearLayout1;
    this.llDel = paramLinearLayout2;
    this.llMove = paramLinearLayout3;
    this.llReName = paramLinearLayout4;
  }
  
  public static DeviceBar2Binding bind(View paramView) {
    int i = R.id.ll_del;
    LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
    if (linearLayout != null) {
      i = R.id.ll_move;
      LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
      if (linearLayout1 != null) {
        i = R.id.ll_reName;
        LinearLayout linearLayout2 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
        if (linearLayout2 != null)
          return new DeviceBar2Binding((LinearLayout)paramView, linearLayout, linearLayout1, linearLayout2); 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DeviceBar2Binding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DeviceBar2Binding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.device_bar_2, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DeviceBar2Binding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */