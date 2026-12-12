package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class DialogShifterTip2Binding implements ViewBinding {
  public final TextView dialogTip;
  
  public final TextView dialogTitle;
  
  private final LinearLayout rootView;
  
  public final TextView tvCancel;
  
  public final TextView tvOk;
  
  private DialogShifterTip2Binding(LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4) {
    this.rootView = paramLinearLayout;
    this.dialogTip = paramTextView1;
    this.dialogTitle = paramTextView2;
    this.tvCancel = paramTextView3;
    this.tvOk = paramTextView4;
  }
  
  public static DialogShifterTip2Binding bind(View paramView) {
    int i = R.id.dialog_tip;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.dialog_title;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null) {
        i = R.id.tv_cancel;
        TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView2 != null) {
          i = R.id.tv_ok;
          TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView3 != null)
            return new DialogShifterTip2Binding((LinearLayout)paramView, textView, textView1, textView2, textView3); 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogShifterTip2Binding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogShifterTip2Binding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_shifter_tip_2, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogShifterTip2Binding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */