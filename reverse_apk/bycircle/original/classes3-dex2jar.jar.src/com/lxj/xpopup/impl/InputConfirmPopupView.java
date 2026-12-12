package com.lxj.xpopup.impl;

import android.content.Context;
import android.graphics.Color;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.View;
import android.widget.EditText;
import com.lxj.xpopup.XPopup;
import com.lxj.xpopup.interfaces.OnCancelListener;
import com.lxj.xpopup.interfaces.OnInputConfirmListener;
import com.lxj.xpopup.util.XPopupUtils;

public class InputConfirmPopupView extends ConfirmPopupView implements View.OnClickListener {
  OnCancelListener cancelListener;
  
  OnInputConfirmListener inputConfirmListener;
  
  public CharSequence inputContent;
  
  public InputConfirmPopupView(Context paramContext, int paramInt) {
    super(paramContext, paramInt);
  }
  
  protected void applyDarkTheme() {
    super.applyDarkTheme();
    this.et_input.setHintTextColor(Color.parseColor("#888888"));
    this.et_input.setTextColor(Color.parseColor("#dddddd"));
  }
  
  protected void applyLightTheme() {
    super.applyLightTheme();
    this.et_input.setHintTextColor(Color.parseColor("#888888"));
    this.et_input.setTextColor(Color.parseColor("#333333"));
  }
  
  public EditText getEditText() {
    return this.et_input;
  }
  
  public void onClick(View paramView) {
    OnCancelListener onCancelListener;
    if (paramView == this.tv_cancel) {
      onCancelListener = this.cancelListener;
      if (onCancelListener != null)
        onCancelListener.onCancel(); 
      dismiss();
    } else if (onCancelListener == this.tv_confirm) {
      OnInputConfirmListener onInputConfirmListener = this.inputConfirmListener;
      if (onInputConfirmListener != null)
        onInputConfirmListener.onConfirm(this.et_input.getText().toString().trim()); 
      if (this.popupInfo.autoDismiss.booleanValue())
        dismiss(); 
    } 
  }
  
  protected void onCreate() {
    super.onCreate();
    XPopupUtils.setVisible((View)this.et_input, true);
    if (!TextUtils.isEmpty(this.hint))
      this.et_input.setHint(this.hint); 
    if (!TextUtils.isEmpty(this.inputContent)) {
      this.et_input.setText(this.inputContent);
      this.et_input.setSelection(this.inputContent.length());
    } 
    XPopupUtils.setCursorDrawableColor(this.et_input, XPopup.getPrimaryColor());
    if (this.bindLayoutId == 0)
      this.et_input.post(new InputConfirmPopupView$$ExternalSyntheticLambda0(this)); 
  }
  
  public void setListener(OnInputConfirmListener paramOnInputConfirmListener, OnCancelListener paramOnCancelListener) {
    this.cancelListener = paramOnCancelListener;
    this.inputConfirmListener = paramOnInputConfirmListener;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\impl\InputConfirmPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */