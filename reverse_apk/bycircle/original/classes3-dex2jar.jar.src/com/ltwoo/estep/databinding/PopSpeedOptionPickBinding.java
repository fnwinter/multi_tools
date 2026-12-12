package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.ltwoo.estep.view.CusWheelViewPicker;

public final class PopSpeedOptionPickBinding implements ViewBinding {
  public final LinearLayout LLViewSpeed;
  
  public final ConstraintLayout optionspicker;
  
  private final LinearLayout rootView;
  
  public final TextView textView6;
  
  public final TextView tvCancel;
  
  public final TextView tvConfirm;
  
  public final TextView tvSetWireDistance;
  
  public final CusWheelViewPicker wheelViewSpeed;
  
  private PopSpeedOptionPickBinding(LinearLayout paramLinearLayout1, LinearLayout paramLinearLayout2, ConstraintLayout paramConstraintLayout, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, CusWheelViewPicker paramCusWheelViewPicker) {
    this.rootView = paramLinearLayout1;
    this.LLViewSpeed = paramLinearLayout2;
    this.optionspicker = paramConstraintLayout;
    this.textView6 = paramTextView1;
    this.tvCancel = paramTextView2;
    this.tvConfirm = paramTextView3;
    this.tvSetWireDistance = paramTextView4;
    this.wheelViewSpeed = paramCusWheelViewPicker;
  }
  
  public static PopSpeedOptionPickBinding bind(View paramView) {
    int i = R.id.LL_view_speed;
    LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
    if (linearLayout != null) {
      i = R.id.optionspicker;
      ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
      if (constraintLayout != null) {
        i = R.id.textView6;
        TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView != null) {
          i = R.id.tv_cancel;
          TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView1 != null) {
            i = R.id.tv_confirm;
            TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView2 != null) {
              i = R.id.tv_set_wire_distance;
              TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView3 != null) {
                i = R.id.wheel_view_speed;
                CusWheelViewPicker cusWheelViewPicker = (CusWheelViewPicker)ViewBindings.findChildViewById(paramView, i);
                if (cusWheelViewPicker != null)
                  return new PopSpeedOptionPickBinding((LinearLayout)paramView, linearLayout, constraintLayout, textView, textView1, textView2, textView3, cusWheelViewPicker); 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static PopSpeedOptionPickBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static PopSpeedOptionPickBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.pop_speed_option_pick, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\PopSpeedOptionPickBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */