package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActResetpassword2Binding implements ViewBinding {
  public final TextView btnConfirm;
  
  public final EditText etPassword;
  
  public final EditText etPassword2;
  
  public final TopBarBinding include3;
  
  private final LinearLayout rootView;
  
  public final TextView textView27;
  
  private ActResetpassword2Binding(LinearLayout paramLinearLayout, TextView paramTextView1, EditText paramEditText1, EditText paramEditText2, TopBarBinding paramTopBarBinding, TextView paramTextView2) {
    this.rootView = paramLinearLayout;
    this.btnConfirm = paramTextView1;
    this.etPassword = paramEditText1;
    this.etPassword2 = paramEditText2;
    this.include3 = paramTopBarBinding;
    this.textView27 = paramTextView2;
  }
  
  public static ActResetpassword2Binding bind(View paramView) {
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
            i = R.id.textView27;
            TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView1 != null)
              return new ActResetpassword2Binding((LinearLayout)paramView, textView, editText, editText1, topBarBinding, textView1); 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActResetpassword2Binding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActResetpassword2Binding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_resetpassword_2, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActResetpassword2Binding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */