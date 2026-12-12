package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.ltwoo.estep.R;

public final class ActPwdLoginBinding implements ViewBinding {
  public final TextView btnLogin;
  
  public final EditText etAccount;
  
  public final EditText etPassword;
  
  public final TopBarBinding include3;
  
  public final ImageView ivCheck;
  
  public final ConstraintLayout linearLayout4;
  
  private final ConstraintLayout rootView;
  
  public final LoginTermLayoutBinding term;
  
  public final TextView textView11;
  
  public final TextView textView14;
  
  public final TextView textView16;
  
  public final TextView tvSkip;
  
  private ActPwdLoginBinding(ConstraintLayout paramConstraintLayout1, TextView paramTextView1, EditText paramEditText1, EditText paramEditText2, TopBarBinding paramTopBarBinding, ImageView paramImageView, ConstraintLayout paramConstraintLayout2, LoginTermLayoutBinding paramLoginTermLayoutBinding, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5) {
    this.rootView = paramConstraintLayout1;
    this.btnLogin = paramTextView1;
    this.etAccount = paramEditText1;
    this.etPassword = paramEditText2;
    this.include3 = paramTopBarBinding;
    this.ivCheck = paramImageView;
    this.linearLayout4 = paramConstraintLayout2;
    this.term = paramLoginTermLayoutBinding;
    this.textView11 = paramTextView2;
    this.textView14 = paramTextView3;
    this.textView16 = paramTextView4;
    this.tvSkip = paramTextView5;
  }
  
  public static ActPwdLoginBinding bind(View paramView) {
    int i = R.id.btn_login;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.et_account;
      EditText editText = (EditText)ViewBindings.findChildViewById(paramView, i);
      if (editText != null) {
        i = R.id.et_password;
        EditText editText1 = (EditText)ViewBindings.findChildViewById(paramView, i);
        if (editText1 != null) {
          i = R.id.include3;
          View view = ViewBindings.findChildViewById(paramView, i);
          if (view != null) {
            TopBarBinding topBarBinding = TopBarBinding.bind(view);
            i = R.id.iv_check;
            ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
            if (imageView != null) {
              i = R.id.linearLayout4;
              ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
              if (constraintLayout != null) {
                i = R.id.term;
                View view1 = ViewBindings.findChildViewById(paramView, i);
                if (view1 != null) {
                  LoginTermLayoutBinding loginTermLayoutBinding = LoginTermLayoutBinding.bind(view1);
                  i = R.id.textView11;
                  TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
                  if (textView1 != null) {
                    i = R.id.textView14;
                    TextView textView2 = (TextView)ViewBindings.findChildViewById(paramView, i);
                    if (textView2 != null) {
                      i = R.id.textView16;
                      TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                      if (textView3 != null) {
                        i = R.id.tv_skip;
                        TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                        if (textView4 != null)
                          return new ActPwdLoginBinding((ConstraintLayout)paramView, textView, editText, editText1, topBarBinding, imageView, constraintLayout, loginTermLayoutBinding, textView1, textView2, textView3, textView4); 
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
  
  public static ActPwdLoginBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActPwdLoginBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_pwd_login, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActPwdLoginBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */