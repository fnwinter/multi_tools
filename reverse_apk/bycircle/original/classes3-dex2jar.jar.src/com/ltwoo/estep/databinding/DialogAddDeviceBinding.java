package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.aigestudio.wheelpicker.WheelPicker;
import com.ltwoo.estep.R;

public final class DialogAddDeviceBinding implements ViewBinding {
  public final ImageView check1;
  
  public final ImageView check2;
  
  public final ImageView check3;
  
  public final ConstraintLayout clAddExistBike;
  
  public final ConstraintLayout linearLayout18;
  
  public final LinearLayout linearLayout20;
  
  private final ConstraintLayout rootView;
  
  public final TextView textView32;
  
  public final TextView textView33;
  
  public final TextView textView34;
  
  public final TextView tvCancel;
  
  public final TextView tvOk;
  
  public final WheelPicker wpBike;
  
  private DialogAddDeviceBinding(ConstraintLayout paramConstraintLayout1, ImageView paramImageView1, ImageView paramImageView2, ImageView paramImageView3, ConstraintLayout paramConstraintLayout2, ConstraintLayout paramConstraintLayout3, LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5, WheelPicker paramWheelPicker) {
    this.rootView = paramConstraintLayout1;
    this.check1 = paramImageView1;
    this.check2 = paramImageView2;
    this.check3 = paramImageView3;
    this.clAddExistBike = paramConstraintLayout2;
    this.linearLayout18 = paramConstraintLayout3;
    this.linearLayout20 = paramLinearLayout;
    this.textView32 = paramTextView1;
    this.textView33 = paramTextView2;
    this.textView34 = paramTextView3;
    this.tvCancel = paramTextView4;
    this.tvOk = paramTextView5;
    this.wpBike = paramWheelPicker;
  }
  
  public static DialogAddDeviceBinding bind(View paramView) {
    int i = R.id.check_1;
    ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
    if (imageView != null) {
      i = R.id.check_2;
      ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
      if (imageView1 != null) {
        i = R.id.check_3;
        ImageView imageView2 = (ImageView)ViewBindings.findChildViewById(paramView, i);
        if (imageView2 != null) {
          i = R.id.cl_add_exist_bike;
          ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
          if (constraintLayout != null) {
            i = R.id.linearLayout18;
            ConstraintLayout constraintLayout1 = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
            if (constraintLayout1 != null) {
              i = R.id.linearLayout20;
              LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
              if (linearLayout != null) {
                i = R.id.textView32;
                TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
                if (textView != null) {
                  i = R.id.textView33;
                  TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView1 != null) {
                    i = R.id.textView34;
                    TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                    if (textView2 != null) {
                      i = R.id.tv_cancel;
                      TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                      if (textView3 != null) {
                        i = R.id.tv_ok;
                        TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                        if (textView4 != null) {
                          i = R.id.wp_bike;
                          WheelPicker wheelPicker = (WheelPicker)ViewBindings.findChildViewById(paramView, i);
                          if (wheelPicker != null)
                            return new DialogAddDeviceBinding((ConstraintLayout)paramView, imageView, imageView1, imageView2, constraintLayout, constraintLayout1, linearLayout, textView, textView1, textView2, textView3, textView4, wheelPicker); 
                        } 
                      } 
                    } 
                  } 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogAddDeviceBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogAddDeviceBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_add_device, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogAddDeviceBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */