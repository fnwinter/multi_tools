package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;
import com.wynsbin.vciv.VerificationCodeInputView;

public final class DialogInputPasswordBinding implements ViewBinding {
  public final TextView dialogTitle;
  
  public final VerificationCodeInputView mCodeView;
  
  private final ConstraintLayout rootView;
  
  public final TextView tvOk;
  
  public final TextView tvPwdRemark;
  
  private DialogInputPasswordBinding(ConstraintLayout paramConstraintLayout, TextView paramTextView1, VerificationCodeInputView paramVerificationCodeInputView, TextView paramTextView2, TextView paramTextView3) {
    this.rootView = paramConstraintLayout;
    this.dialogTitle = paramTextView1;
    this.mCodeView = paramVerificationCodeInputView;
    this.tvOk = paramTextView2;
    this.tvPwdRemark = paramTextView3;
  }
  
  public static DialogInputPasswordBinding bind(View paramView) {
    int i = R.id.dialog_title;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.mCodeView;
      VerificationCodeInputView verificationCodeInputView = (VerificationCodeInputView)ViewBindings.findChildViewById(paramView, i);
      if (verificationCodeInputView != null) {
        i = R.id.tv_ok;
        TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
        if (textView1 != null) {
          i = R.id.tv_pwd_remark;
          TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView2 != null)
            return new DialogInputPasswordBinding((ConstraintLayout)paramView, textView, verificationCodeInputView, textView1, textView2); 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static DialogInputPasswordBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static DialogInputPasswordBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.dialog_input_password, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\DialogInputPasswordBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */