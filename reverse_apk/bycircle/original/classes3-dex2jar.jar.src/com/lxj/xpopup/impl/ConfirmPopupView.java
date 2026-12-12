package com.lxj.xpopup.impl;

import android.content.Context;
import android.graphics.Color;
import android.text.TextUtils;
import android.text.method.LinkMovementMethod;
import android.view.View;
import android.widget.EditText;
import android.widget.TextView;
import com.lxj.xpopup.R;
import com.lxj.xpopup.XPopup;
import com.lxj.xpopup.core.CenterPopupView;
import com.lxj.xpopup.interfaces.OnCancelListener;
import com.lxj.xpopup.interfaces.OnConfirmListener;
import com.lxj.xpopup.util.XPopupUtils;

public class ConfirmPopupView extends CenterPopupView implements View.OnClickListener {
  OnCancelListener cancelListener;
  
  CharSequence cancelText;
  
  OnConfirmListener confirmListener;
  
  CharSequence confirmText;
  
  CharSequence content;
  
  View divider1;
  
  View divider2;
  
  EditText et_input;
  
  CharSequence hint;
  
  public boolean isHideCancel = false;
  
  CharSequence title;
  
  TextView tv_cancel;
  
  TextView tv_confirm;
  
  TextView tv_content;
  
  TextView tv_title;
  
  public ConfirmPopupView(Context paramContext, int paramInt) {
    super(paramContext);
    this.bindLayoutId = paramInt;
    addInnerContent();
  }
  
  protected void applyDarkTheme() {
    super.applyDarkTheme();
    this.tv_title.setTextColor(getResources().getColor(R.color._xpopup_white_color));
    this.tv_content.setTextColor(getResources().getColor(R.color._xpopup_white_color));
    this.tv_cancel.setTextColor(getResources().getColor(R.color._xpopup_white_color));
    this.tv_confirm.setTextColor(getResources().getColor(R.color._xpopup_white_color));
    View view = this.divider1;
    if (view != null)
      view.setBackgroundColor(getResources().getColor(R.color._xpopup_list_dark_divider)); 
    view = this.divider2;
    if (view != null)
      view.setBackgroundColor(getResources().getColor(R.color._xpopup_list_dark_divider)); 
  }
  
  protected void applyLightTheme() {
    super.applyLightTheme();
    this.tv_title.setTextColor(getResources().getColor(R.color._xpopup_content_color));
    this.tv_content.setTextColor(getResources().getColor(R.color._xpopup_content_color));
    this.tv_cancel.setTextColor(Color.parseColor("#666666"));
    this.tv_confirm.setTextColor(XPopup.getPrimaryColor());
    View view = this.divider1;
    if (view != null)
      view.setBackgroundColor(getResources().getColor(R.color._xpopup_list_divider)); 
    view = this.divider2;
    if (view != null)
      view.setBackgroundColor(getResources().getColor(R.color._xpopup_list_divider)); 
  }
  
  public TextView getCancelTextView() {
    return (TextView)findViewById(R.id.tv_cancel);
  }
  
  public TextView getConfirmTextView() {
    return (TextView)findViewById(R.id.tv_confirm);
  }
  
  public TextView getContentTextView() {
    return (TextView)findViewById(R.id.tv_content);
  }
  
  protected int getImplLayoutId() {
    int i;
    if (this.bindLayoutId != 0) {
      i = this.bindLayoutId;
    } else {
      i = R.layout._xpopup_center_impl_confirm;
    } 
    return i;
  }
  
  protected int getMaxHeight() {
    int i;
    if (this.popupInfo == null)
      return 0; 
    if (this.popupInfo.maxHeight == 0) {
      i = (int)(XPopupUtils.getAppHeight(getContext()) * 0.8D);
    } else {
      i = this.popupInfo.maxHeight;
    } 
    return i;
  }
  
  public TextView getTitleTextView() {
    return (TextView)findViewById(R.id.tv_title);
  }
  
  public void onClick(View paramView) {
    OnCancelListener onCancelListener;
    if (paramView == this.tv_cancel) {
      onCancelListener = this.cancelListener;
      if (onCancelListener != null)
        onCancelListener.onCancel(); 
      dismiss();
    } else if (onCancelListener == this.tv_confirm) {
      OnConfirmListener onConfirmListener = this.confirmListener;
      if (onConfirmListener != null)
        onConfirmListener.onConfirm(); 
      if (this.popupInfo.autoDismiss.booleanValue())
        dismiss(); 
    } 
  }
  
  protected void onCreate() {
    super.onCreate();
    this.tv_title = (TextView)findViewById(R.id.tv_title);
    this.tv_content = (TextView)findViewById(R.id.tv_content);
    this.tv_cancel = (TextView)findViewById(R.id.tv_cancel);
    this.tv_confirm = (TextView)findViewById(R.id.tv_confirm);
    this.tv_content.setMovementMethod(LinkMovementMethod.getInstance());
    this.et_input = (EditText)findViewById(R.id.et_input);
    this.divider1 = findViewById(R.id.xpopup_divider1);
    this.divider2 = findViewById(R.id.xpopup_divider2);
    this.tv_cancel.setOnClickListener(this);
    this.tv_confirm.setOnClickListener(this);
    if (!TextUtils.isEmpty(this.title)) {
      this.tv_title.setText(this.title);
    } else {
      XPopupUtils.setVisible((View)this.tv_title, false);
    } 
    if (!TextUtils.isEmpty(this.content)) {
      this.tv_content.setText(this.content);
    } else {
      XPopupUtils.setVisible((View)this.tv_content, false);
    } 
    if (!TextUtils.isEmpty(this.cancelText))
      this.tv_cancel.setText(this.cancelText); 
    if (!TextUtils.isEmpty(this.confirmText))
      this.tv_confirm.setText(this.confirmText); 
    if (this.isHideCancel) {
      XPopupUtils.setVisible((View)this.tv_cancel, false);
      XPopupUtils.setVisible(this.divider2, false);
    } 
    applyTheme();
  }
  
  public ConfirmPopupView setCancelText(CharSequence paramCharSequence) {
    this.cancelText = paramCharSequence;
    return this;
  }
  
  public ConfirmPopupView setConfirmText(CharSequence paramCharSequence) {
    this.confirmText = paramCharSequence;
    return this;
  }
  
  public ConfirmPopupView setListener(OnConfirmListener paramOnConfirmListener, OnCancelListener paramOnCancelListener) {
    this.cancelListener = paramOnCancelListener;
    this.confirmListener = paramOnConfirmListener;
    return this;
  }
  
  public ConfirmPopupView setTitleContent(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3) {
    this.title = paramCharSequence1;
    this.content = paramCharSequence2;
    this.hint = paramCharSequence3;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\impl\ConfirmPopupView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */