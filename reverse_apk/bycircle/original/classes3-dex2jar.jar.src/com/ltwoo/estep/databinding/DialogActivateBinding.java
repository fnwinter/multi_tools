package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class DialogActivateBinding implements ViewBinding {
  private final LinearLayout rootView;
  
  public final TextView tvCancel;
  
  public final TextView tvOk;
  
  private DialogActivateBinding(LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2) {
    this.rootView = paramLinearLayout;
    this.tvCancel = paramTextView1;
    this.tvOk = paramTextView2;
  }
  
  public static DialogActivateBinding bind(View paramView) {
    int i = R.id.tv_cancel;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.tv_ok;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null)
        return new DialogActivateBinding((LinearLayout)paramView, textView, textView1); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogActivateBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogActivateBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_activate, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogActivateBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */