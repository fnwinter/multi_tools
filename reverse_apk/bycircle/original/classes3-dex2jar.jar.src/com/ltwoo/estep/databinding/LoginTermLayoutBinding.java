package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class LoginTermLayoutBinding implements ViewBinding {
  private final LinearLayout rootView;
  
  public final TextView tvTerm1;
  
  public final TextView tvTerm2;
  
  private LoginTermLayoutBinding(LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2) {
    this.rootView = paramLinearLayout;
    this.tvTerm1 = paramTextView1;
    this.tvTerm2 = paramTextView2;
  }
  
  public static LoginTermLayoutBinding bind(View paramView) {
    int i = R.id.tv_term_1;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.tv_term_2;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null)
        return new LoginTermLayoutBinding((LinearLayout)paramView, textView, textView1); 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static LoginTermLayoutBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static LoginTermLayoutBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.login_term_layout, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\LoginTermLayoutBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */