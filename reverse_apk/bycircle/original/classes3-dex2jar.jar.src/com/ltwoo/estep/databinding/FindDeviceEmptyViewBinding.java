package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class FindDeviceEmptyViewBinding implements ViewBinding {
  private final ConstraintLayout rootView;
  
  public final TextView textView8;
  
  private FindDeviceEmptyViewBinding(ConstraintLayout paramConstraintLayout, TextView paramTextView) {
    this.rootView = paramConstraintLayout;
    this.textView8 = paramTextView;
  }
  
  public static FindDeviceEmptyViewBinding bind(View paramView) {
    int i = R.id.textView8;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null)
      return new FindDeviceEmptyViewBinding((ConstraintLayout)paramView, textView); 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static FindDeviceEmptyViewBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static FindDeviceEmptyViewBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.find_device_empty_view, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\FindDeviceEmptyViewBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */