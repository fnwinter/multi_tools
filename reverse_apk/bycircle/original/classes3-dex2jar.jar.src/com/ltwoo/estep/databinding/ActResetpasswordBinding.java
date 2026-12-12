package com.ltwoo.estep.databinding;

import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.viewbinding.ViewBinding;
import androidx.viewbinding.ViewBindings;
import com.hbb20.CountryCodePicker;
import com.ltwoo.estep.R;
import com.wynsbin.vciv.VerificationCodeInputView;

public final class ActResetpasswordBinding implements ViewBinding {
  public final TextView btnConfirm;
  
  public final TextView btnSendCode;
  
  public final CountryCodePicker countryPicker;
  
  public final EditText etAccount;
  
  public final EditText etCode;
  
  public final EditText etPassword;
  
  public final TopBarBinding include3;
  
  public final VerificationCodeInputView mCodeView;
  
  private final LinearLayout rootView;
  
  private ActResetpasswordBinding(LinearLayout paramLinearLayout, TextView paramTextView1, TextView paramTextView2, CountryCodePicker paramCountryCodePicker, EditText paramEditText1, EditText paramEditText2, EditText paramEditText3, TopBarBinding paramTopBarBinding, VerificationCodeInputView paramVerificationCodeInputView) {
    this.rootView = paramLinearLayout;
    this.btnConfirm = paramTextView1;
    this.btnSendCode = paramTextView2;
    this.countryPicker = paramCountryCodePicker;
    this.etAccount = paramEditText1;
    this.etCode = paramEditText2;
    this.etPassword = paramEditText3;
    this.include3 = paramTopBarBinding;
    this.mCodeView = paramVerificationCodeInputView;
  }
  
  public static ActResetpasswordBinding bind(View paramView) {
    int i = R.id.btn_confirm;
    TextView textView = (TextView)ViewBindings.findChildViewById(paramView, i);
    if (textView != null) {
      i = R.id.btn_send_code;
      TextView textView1 = (TextView)ViewBindings.findChildViewById(paramView, i);
      if (textView1 != null) {
        i = R.id.country_picker;
        CountryCodePicker countryCodePicker = (CountryCodePicker)ViewBindings.findChildViewById(paramView, i);
        if (countryCodePicker != null) {
          i = R.id.et_account;
          EditText editText = (EditText)ViewBindings.findChildViewById(paramView, i);
          if (editText != null) {
            i = R.id.et_code;
            EditText editText1 = (EditText)ViewBindings.findChildViewById(paramView, i);
            if (editText1 != null) {
              i = R.id.et_password;
              EditText editText2 = (EditText)ViewBindings.findChildViewById(paramView, i);
              if (editText2 != null) {
                i = R.id.include3;
                View view = ViewBindings.findChildViewById(paramView, i);
                if (view != null) {
                  TopBarBinding topBarBinding = TopBarBinding.bind(view);
                  i = R.id.mCodeView;
                  VerificationCodeInputView verificationCodeInputView = (VerificationCodeInputView)ViewBindings.findChildViewById(paramView, i);
                  if (verificationCodeInputView != null)
                    return new ActResetpasswordBinding((LinearLayout)paramView, textView, textView1, countryCodePicker, editText, editText1, editText2, topBarBinding, verificationCodeInputView); 
                } 
              } 
            } 
          } 
        } 
      } 
    } 
    throw new NullPointerException("Missing required view with ID: ".concat(paramView.getResources().getResourceName(i)));
  }
  
  public static ActResetpasswordBinding inflate(LayoutInflater paramLayoutInflater) {
    return inflate(paramLayoutInflater, null, false);
  }
  
  public static ActResetpasswordBinding inflate(LayoutInflater paramLayoutInflater, ViewGroup paramViewGroup, boolean paramBoolean) {
    View view = paramLayoutInflater.inflate(R.layout.act_resetpassword, paramViewGroup, false);
    if (paramBoolean)
      paramViewGroup.addView(view); 
    return bind(view);
  }
  
  public LinearLayout getRoot() {
    return this.rootView;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\databinding\ActResetpasswordBinding.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */