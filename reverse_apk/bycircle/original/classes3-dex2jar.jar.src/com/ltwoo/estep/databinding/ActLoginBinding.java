package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.constraintlayout.widget.ConstraintLayout;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.hbb20.CountryCodePicker;
import com.ltwoo.estep.R;

public final class ActLoginBinding implements ViewBinding {
  public final TextView btnSendCode;
  
  public final CountryCodePicker countryPicker;
  
  public final EditText etAccount;
  
  public final ImageView imageView13;
  
  public final TopBarBinding include3;
  
  public final ImageView ivCheck;
  
  public final LinearLayout linearLayout;
  
  public final ConstraintLayout linearLayout4;
  
  public final LinearLayout llEmailLogin;
  
  public final LinearLayout llOtherLogin;
  
  public final LinearLayout llOtherLoginFun;
  
  public final LinearLayout llPwdLogin;
  
  private final ConstraintLayout rootView;
  
  public final LoginTermLayoutBinding term;
  
  public final TextView textView11;
  
  public final TextView textView14;
  
  public final TextView textView15;
  
  public final TextView textView16;
  
  public final TextView tvOtherLogin;
  
  public final TextView tvSkip;
  
  private ActLoginBinding(ConstraintLayout paramConstraintLayout1, TextView paramTextView1, CountryCodePicker paramCountryCodePicker, EditText paramEditText, ImageView paramImageView1, TopBarBinding paramTopBarBinding, ImageView paramImageView2, LinearLayout paramLinearLayout1, ConstraintLayout paramConstraintLayout2, LinearLayout paramLinearLayout2, LinearLayout paramLinearLayout3, LinearLayout paramLinearLayout4, LinearLayout paramLinearLayout5, LoginTermLayoutBinding paramLoginTermLayoutBinding, TextView paramTextView2, TextView paramTextView3, TextView paramTextView4, TextView paramTextView5, TextView paramTextView6, TextView paramTextView7) {
    this.rootView = paramConstraintLayout1;
    this.btnSendCode = paramTextView1;
    this.countryPicker = paramCountryCodePicker;
    this.etAccount = paramEditText;
    this.imageView13 = paramImageView1;
    this.include3 = paramTopBarBinding;
    this.ivCheck = paramImageView2;
    this.linearLayout = paramLinearLayout1;
    this.linearLayout4 = paramConstraintLayout2;
    this.llEmailLogin = paramLinearLayout2;
    this.llOtherLogin = paramLinearLayout3;
    this.llOtherLoginFun = paramLinearLayout4;
    this.llPwdLogin = paramLinearLayout5;
    this.term = paramLoginTermLayoutBinding;
    this.textView11 = paramTextView2;
    this.textView14 = paramTextView3;
    this.textView15 = paramTextView4;
    this.textView16 = paramTextView5;
    this.tvOtherLogin = paramTextView6;
    this.tvSkip = paramTextView7;
  }
  
  public static ActLoginBinding bind(View paramView) {
    int i = R.id.btn_send_code;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.country_picker;
      CountryCodePicker countryCodePicker = (CountryCodePicker)ViewBindings.findChildViewById(paramView, i);
      if (countryCodePicker != null) {
        i = R.id.et_account;
        EditText editText = (EditText)ViewBindings.findChildViewById(paramView, i);
        if (editText != null) {
          i = R.id.imageView13;
          ImageView imageView = (ImageView)ViewBindings.findChildViewById(paramView, i);
          if (imageView != null) {
            i = R.id.include3;
            View view = ViewBindings.findChildViewById(paramView, i);
            if (view != null) {
              TopBarBinding topBarBinding = TopBarBinding.bind(view);
              i = R.id.iv_check;
              ImageView imageView1 = (ImageView)ViewBindings.findChildViewById(paramView, i);
              if (imageView1 != null) {
                i = R.id.linearLayout;
                LinearLayout linearLayout = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                if (linearLayout != null) {
                  i = R.id.linearLayout4;
                  ConstraintLayout constraintLayout = (ConstraintLayout)ViewBindings.findChildViewById(paramView, i);
                  if (constraintLayout != null) {
                    i = R.id.ll_email_login;
                    LinearLayout linearLayout1 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                    if (linearLayout1 != null) {
                      i = R.id.ll_other_login;
                      LinearLayout linearLayout2 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                      if (linearLayout2 != null) {
                        i = R.id.ll_other_login_fun;
                        LinearLayout linearLayout3 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                        if (linearLayout3 != null) {
                          i = R.id.ll_pwd_login;
                          LinearLayout linearLayout4 = (LinearLayout)ViewBindings.findChildViewById(paramView, i);
                          if (linearLayout4 != null) {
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
                                  i = R.id.textView15;
                                  TextView textView3 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                  if (textView3 != null) {
                                    i = R.id.textView16;
                                    TextView textView4 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                    if (textView4 != null) {
                                      i = R.id.tv_other_login;
                                      TextView textView5 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                      if (textView5 != null) {
                                        i = R.id.tv_skip;
                                        TextView textView6 = (TextView)ViewBindings.findChildViewById(paramView, i);
                                        if (textView6 != null)
                                          return new ActLoginBinding((ConstraintLayout)paramView, textView, countryCodePicker, editText, imageView, topBarBinding, imageView1, linearLayout, constraintLayout, linearLayout1, linearLayout2, linearLayout3, linearLayout4, loginTermLayoutBinding, textView1, textView2, textView3, textView4, textView5, textView6); 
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
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActLoginBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActLoginBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_login, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public ConstraintLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActLoginBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */