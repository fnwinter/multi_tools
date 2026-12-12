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

public final class ActInputVertifyBinding implements ViewBinding {
  public final TextView btnLogin;
  
  public final TopBarBinding include3;
  
  public final VerificationCodeInputView mCodeView;
  
  private final ConstraintLayout rootView;
  
  public final TextView textView14;
  
  public final TextView textView24;
  
  public final TextView tvResend;
  
  private ActInputVertifyBinding(ConstraintLayout paramConstraintLayout, TextView paramTextView1, TopBarBinding paramTopBarBinding, VerificationCodeInputView paramVerificationCodeInputView, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4) {
    this.rootView = paramConstraintLayout;
    this.btnLogin = paramTextView1;
    this.include3 = paramTopBarBinding;
    this.mCodeView = paramVerificationCodeInputView;
    this.textView14 = paramTextView2;
    this.textView24 = paramTextView3;
    this.tvResend = paramTextView4;
  }
  
  public static ActInputVertifyBinding bind(View paramView) {
    int i = R.id.btn_login;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.include3;
      View view = ViewBindings.findChildViewById(paramView, i);
      if (view != null) {
        TopBarBinding topBarBinding = TopBarBinding.bind(view);
        i = R.id.mCodeView;
        VerificationCodeInputView verificationCodeInputView = (VerificationCodeInputView)ViewBindings.findChildViewById(paramView, i);
        if (verificationCodeInputView != null) {
          i = R.id.textView14;
          TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
          if (textView1 != null) {
            i = R.id.textView24;
            TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
            if (textView2 != null) {
              i = R.id.tv_resend;
              TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
              if (textView3 != null)
                return new ActInputVertifyBinding((ConstraintLayout)paramView, textView, topBarBinding, verificationCodeInputView, textView1, textView2, textView3); 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActInputVertifyBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActInputVertifyBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_input_vertify, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActInputVertifyBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */