package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActInputPasswordBinding implements ViewBinding {
  public final TextView btnConfirm;
  
  public final EditText etPassword;
  
  public final EditText etPassword2;
  
  public final TopBarBinding include3;
  
  private final ConstraintLayout rootView;
  
  public final TextView textView18;
  
  public final TextView textView27;
  
  private ActInputPasswordBinding(ConstraintLayout paramConstraintLayout, TextView paramTextView1, EditText paramEditText1, EditText paramEditText2, TopBarBinding paramTopBarBinding, TextView paramTextView2, TextView paramTextView3) {
    this.rootView = paramConstraintLayout;
    this.btnConfirm = paramTextView1;
    this.etPassword = paramEditText1;
    this.etPassword2 = paramEditText2;
    this.include3 = paramTopBarBinding;
    this.textView18 = paramTextView2;
    this.textView27 = paramTextView3;
  }
  
  public static ActInputPasswordBinding bind(View paramView) {
    int i = R.id.btn_confirm;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.et_password;
      EditText editText = (EditText)ViewBindings.findChildViewById(paramView, i);
      if (editText != null) {
        i = R.id.et_password2;
        EditText editText1 = (EditText)ViewBindings.findChildViewById(paramView, i);
        if (editText1 != null) {
          i = R.id.include3;
          View view = ViewBindings.findChildViewById(paramView, i);
          if (view != null) {
            TopBarBinding topBarBinding = TopBarBinding.bind(view);
            i = R.id.textView18;
            TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView1 != null) {
              i = R.id.textView27;
              TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView2 != null)
                return new ActInputPasswordBinding((ConstraintLayout)paramView, textView, editText, editText1, topBarBinding, textView1, textView2); 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActInputPasswordBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActInputPasswordBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_input_password, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActInputPasswordBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */