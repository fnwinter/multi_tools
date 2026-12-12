package com.kongzue.dialogx.dialogs;

import android.graphics.Bitmap;
import android.graphics.drawable.BitmapDrawable;
import android.graphics.drawable.Drawable;
import android.view.View;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.R;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.BaseOnDialogClickCallback;
import com.kongzue.dialogx.interfaces.DialogXAnimInterface;
import com.kongzue.dialogx.interfaces.DialogXStyle;
import com.kongzue.dialogx.interfaces.OnBackPressedListener;
import com.kongzue.dialogx.interfaces.OnBackgroundMaskClickListener;
import com.kongzue.dialogx.interfaces.OnBindView;
import com.kongzue.dialogx.interfaces.OnInputDialogButtonClickListener;
import com.kongzue.dialogx.util.InputInfo;
import com.kongzue.dialogx.util.TextInfo;

public class InputDialog extends MessageDialog {
  protected InputDialog() {}
  
  public InputDialog(int paramInt1, int paramInt2, int paramInt3) {
    this.cancelable = DialogX.cancelable;
    this.title = getString(paramInt1);
    this.message = getString(paramInt2);
    this.okText = getString(paramInt3);
  }
  
  public InputDialog(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    this.cancelable = DialogX.cancelable;
    this.title = getString(paramInt1);
    this.message = getString(paramInt2);
    this.okText = getString(paramInt3);
    this.cancelText = getString(paramInt4);
  }
  
  public InputDialog(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    this.cancelable = DialogX.cancelable;
    this.title = getString(paramInt1);
    this.message = getString(paramInt2);
    this.okText = getString(paramInt3);
    this.cancelText = getString(paramInt4);
    this.otherText = getString(paramInt5);
  }
  
  public InputDialog(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6) {
    this.cancelable = DialogX.cancelable;
    this.title = getString(paramInt1);
    this.message = getString(paramInt2);
    this.okText = getString(paramInt3);
    this.cancelText = getString(paramInt4);
    this.otherText = getString(paramInt5);
    this.inputText = getString(paramInt6);
  }
  
  public InputDialog(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3) {
    this.cancelable = DialogX.cancelable;
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
    this.okText = paramCharSequence3;
  }
  
  public InputDialog(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, CharSequence paramCharSequence4) {
    this.cancelable = DialogX.cancelable;
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
    this.okText = paramCharSequence3;
    this.cancelText = paramCharSequence4;
  }
  
  public InputDialog(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, CharSequence paramCharSequence4, CharSequence paramCharSequence5) {
    this.cancelable = DialogX.cancelable;
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
    this.okText = paramCharSequence3;
    this.cancelText = paramCharSequence4;
    this.otherText = paramCharSequence5;
  }
  
  public InputDialog(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, CharSequence paramCharSequence4, CharSequence paramCharSequence5, String paramString) {
    this.cancelable = DialogX.cancelable;
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
    this.okText = paramCharSequence3;
    this.cancelText = paramCharSequence4;
    this.otherText = paramCharSequence5;
    this.inputText = paramString;
  }
  
  public InputDialog(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, CharSequence paramCharSequence4, String paramString) {
    this.cancelable = DialogX.cancelable;
    this.title = paramCharSequence1;
    this.message = paramCharSequence2;
    this.okText = paramCharSequence3;
    this.cancelText = paramCharSequence4;
    this.inputText = paramString;
  }
  
  public static InputDialog build() {
    return new InputDialog();
  }
  
  public static InputDialog build(DialogXStyle paramDialogXStyle) {
    InputDialog inputDialog = new InputDialog();
    inputDialog.setStyle(paramDialogXStyle);
    return inputDialog;
  }
  
  public static InputDialog build(OnBindView<MessageDialog> paramOnBindView) {
    return (new InputDialog()).setCustomView(paramOnBindView);
  }
  
  public static InputDialog show(int paramInt1, int paramInt2, int paramInt3) {
    InputDialog inputDialog = new InputDialog(paramInt1, paramInt2, paramInt3);
    inputDialog.show();
    return inputDialog;
  }
  
  public static InputDialog show(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    InputDialog inputDialog = new InputDialog(paramInt1, paramInt2, paramInt3, paramInt4);
    inputDialog.show();
    return inputDialog;
  }
  
  public static InputDialog show(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5) {
    InputDialog inputDialog = new InputDialog(paramInt1, paramInt2, paramInt3, paramInt4, paramInt5);
    inputDialog.show();
    return inputDialog;
  }
  
  public static InputDialog show(int paramInt1, int paramInt2, int paramInt3, int paramInt4, int paramInt5, int paramInt6) {
    InputDialog inputDialog = new InputDialog(paramInt1, paramInt2, paramInt3, paramInt4, paramInt5, paramInt6);
    inputDialog.show();
    return inputDialog;
  }
  
  public static InputDialog show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3) {
    InputDialog inputDialog = new InputDialog(paramCharSequence1, paramCharSequence2, paramCharSequence3);
    inputDialog.show();
    return inputDialog;
  }
  
  public static InputDialog show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, CharSequence paramCharSequence4) {
    InputDialog inputDialog = new InputDialog(paramCharSequence1, paramCharSequence2, paramCharSequence3, paramCharSequence4);
    inputDialog.show();
    return inputDialog;
  }
  
  public static InputDialog show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, CharSequence paramCharSequence4, CharSequence paramCharSequence5) {
    InputDialog inputDialog = new InputDialog(paramCharSequence1, paramCharSequence2, paramCharSequence3, paramCharSequence4, paramCharSequence5);
    inputDialog.show();
    return inputDialog;
  }
  
  public static InputDialog show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, CharSequence paramCharSequence4, CharSequence paramCharSequence5, String paramString) {
    InputDialog inputDialog = new InputDialog(paramCharSequence1, paramCharSequence2, paramCharSequence3, paramCharSequence4, paramCharSequence5, paramString);
    inputDialog.show();
    return inputDialog;
  }
  
  public static InputDialog show(CharSequence paramCharSequence1, CharSequence paramCharSequence2, CharSequence paramCharSequence3, CharSequence paramCharSequence4, String paramString) {
    InputDialog inputDialog = new InputDialog(paramCharSequence1, paramCharSequence2, paramCharSequence3, paramCharSequence4, paramString);
    inputDialog.show();
    return inputDialog;
  }
  
  public String dialogKey() {
    return getClass().getSimpleName() + "(" + Integer.toHexString(hashCode()) + ")";
  }
  
  public int getBackgroundColor() {
    return this.backgroundColor;
  }
  
  public int getButtonOrientation() {
    return this.buttonOrientation;
  }
  
  public CharSequence getCancelButton() {
    return this.cancelText;
  }
  
  public TextInfo getCancelTextInfo() {
    return this.cancelTextInfo;
  }
  
  public View getCustomView() {
    return (this.onBindView == null) ? null : this.onBindView.getCustomView();
  }
  
  public DialogXAnimInterface<MessageDialog> getDialogXAnimImpl() {
    return this.dialogXAnimImpl;
  }
  
  public long getEnterAnimDuration() {
    return this.enterAnimDuration;
  }
  
  public long getExitAnimDuration() {
    return this.exitAnimDuration;
  }
  
  public OnInputDialogButtonClickListener getInputCancelButtonClickListener() {
    return (OnInputDialogButtonClickListener)this.cancelButtonClickListener;
  }
  
  public String getInputHintText() {
    return this.inputHintText;
  }
  
  public InputInfo getInputInfo() {
    return this.inputInfo;
  }
  
  public OnInputDialogButtonClickListener<InputDialog> getInputOkButtonClickListener() {
    return (OnInputDialogButtonClickListener<InputDialog>)this.okButtonClickListener;
  }
  
  public OnInputDialogButtonClickListener getInputOtherButtonClickListener() {
    return (OnInputDialogButtonClickListener)this.otherButtonClickListener;
  }
  
  public String getInputText() {
    return (getDialogImpl() != null && (getDialogImpl()).txtInput != null) ? (getDialogImpl()).txtInput.getText().toString() : this.inputText;
  }
  
  public CharSequence getMessage() {
    return this.message;
  }
  
  public TextInfo getMessageTextInfo() {
    return this.messageTextInfo;
  }
  
  public CharSequence getOkButton() {
    return this.okText;
  }
  
  public TextInfo getOkTextInfo() {
    return this.okTextInfo;
  }
  
  public OnBackPressedListener<MessageDialog> getOnBackPressedListener() {
    return this.onBackPressedListener;
  }
  
  public OnBackgroundMaskClickListener<MessageDialog> getOnBackgroundMaskClickListener() {
    return this.onBackgroundMaskClickListener;
  }
  
  public CharSequence getOtherButton() {
    return this.otherText;
  }
  
  public TextInfo getOtherTextInfo() {
    return this.otherTextInfo;
  }
  
  public CharSequence getTitle() {
    return this.title;
  }
  
  public TextInfo getTitleTextInfo() {
    return this.titleTextInfo;
  }
  
  public boolean isAutoShowInputKeyboard() {
    return this.autoShowInputKeyboard;
  }
  
  public boolean isBkgInterceptTouch() {
    return this.bkgInterceptTouch;
  }
  
  public boolean isCancelable() {
    BaseDialog.BOOLEAN bOOLEAN = this.privateCancelable;
    boolean bool1 = true;
    boolean bool2 = true;
    if (bOOLEAN != null) {
      if (this.privateCancelable == BaseDialog.BOOLEAN.TRUE) {
        bool1 = bool2;
      } else {
        bool1 = false;
      } 
      return bool1;
    } 
    if (overrideCancelable != null) {
      if (overrideCancelable != BaseDialog.BOOLEAN.TRUE)
        bool1 = false; 
      return bool1;
    } 
    return this.cancelable;
  }
  
  public InputDialog removeCustomView() {
    this.onBindView.clean();
    refreshUI();
    return this;
  }
  
  public void restartDialog() {
    if (this.dialogView != null) {
      dismiss(this.dialogView);
      this.isShow = false;
    } 
    if ((getDialogImpl()).boxCustom != null)
      (getDialogImpl()).boxCustom.removeAllViews(); 
    int j = this.style.layout(isLightTheme());
    int i = j;
    if (j == 0)
      if (isLightTheme()) {
        i = R.layout.layout_dialogx_material;
      } else {
        i = R.layout.layout_dialogx_material_dark;
      }  
    String str = getInputText();
    this.enterAnimDuration = 0L;
    this.dialogView = createView(i);
    this.dialogImpl = new MessageDialog.DialogImpl(this, this.dialogView);
    if (this.dialogView != null)
      this.dialogView.setTag(this.me); 
    show(this.dialogView);
    setInputText(str);
  }
  
  public InputDialog setAnimResId(int paramInt1, int paramInt2) {
    this.customEnterAnimResId = paramInt1;
    this.customExitAnimResId = paramInt2;
    return this;
  }
  
  public InputDialog setAutoShowInputKeyboard(boolean paramBoolean) {
    this.autoShowInputKeyboard = paramBoolean;
    return this;
  }
  
  public InputDialog setBackgroundColor(int paramInt) {
    this.backgroundColor = paramInt;
    refreshUI();
    return this;
  }
  
  public InputDialog setBackgroundColorRes(int paramInt) {
    this.backgroundColor = getColor(paramInt);
    refreshUI();
    return this;
  }
  
  public InputDialog setBkgInterceptTouch(boolean paramBoolean) {
    this.bkgInterceptTouch = paramBoolean;
    return this;
  }
  
  public InputDialog setButtonOrientation(int paramInt) {
    this.buttonOrientation = paramInt;
    refreshUI();
    return this;
  }
  
  public InputDialog setCancelButton(int paramInt) {
    this.cancelText = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public InputDialog setCancelButton(int paramInt, OnInputDialogButtonClickListener<InputDialog> paramOnInputDialogButtonClickListener) {
    this.cancelText = getString(paramInt);
    this.cancelButtonClickListener = (BaseOnDialogClickCallback)paramOnInputDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public InputDialog setCancelButton(OnInputDialogButtonClickListener<InputDialog> paramOnInputDialogButtonClickListener) {
    this.cancelButtonClickListener = (BaseOnDialogClickCallback)paramOnInputDialogButtonClickListener;
    return this;
  }
  
  public InputDialog setCancelButton(CharSequence paramCharSequence) {
    this.cancelText = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public InputDialog setCancelButton(CharSequence paramCharSequence, OnInputDialogButtonClickListener<InputDialog> paramOnInputDialogButtonClickListener) {
    this.cancelText = paramCharSequence;
    this.cancelButtonClickListener = (BaseOnDialogClickCallback)paramOnInputDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public InputDialog setCancelButtonClickListener(OnInputDialogButtonClickListener<InputDialog> paramOnInputDialogButtonClickListener) {
    this.cancelButtonClickListener = (BaseOnDialogClickCallback)paramOnInputDialogButtonClickListener;
    return this;
  }
  
  public InputDialog setCancelTextInfo(TextInfo paramTextInfo) {
    this.cancelTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public InputDialog setCancelable(boolean paramBoolean) {
    BaseDialog.BOOLEAN bOOLEAN;
    if (paramBoolean) {
      bOOLEAN = BaseDialog.BOOLEAN.TRUE;
    } else {
      bOOLEAN = BaseDialog.BOOLEAN.FALSE;
    } 
    this.privateCancelable = bOOLEAN;
    refreshUI();
    return this;
  }
  
  public InputDialog setCustomView(OnBindView<MessageDialog> paramOnBindView) {
    this.onBindView = paramOnBindView;
    refreshUI();
    return this;
  }
  
  public InputDialog setDialogImplMode(DialogX.IMPL_MODE paramIMPL_MODE) {
    this.dialogImplMode = paramIMPL_MODE;
    return this;
  }
  
  public InputDialog setDialogXAnimImpl(DialogXAnimInterface<MessageDialog> paramDialogXAnimInterface) {
    this.dialogXAnimImpl = paramDialogXAnimInterface;
    return this;
  }
  
  public InputDialog setEnterAnimDuration(long paramLong) {
    this.enterAnimDuration = paramLong;
    return this;
  }
  
  public InputDialog setEnterAnimResId(int paramInt) {
    this.customEnterAnimResId = paramInt;
    return this;
  }
  
  public InputDialog setExitAnimDuration(long paramLong) {
    this.exitAnimDuration = paramLong;
    return this;
  }
  
  public InputDialog setExitAnimResId(int paramInt) {
    this.customExitAnimResId = paramInt;
    return this;
  }
  
  public InputDialog setInputHintText(int paramInt) {
    this.inputHintText = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public InputDialog setInputHintText(String paramString) {
    this.inputHintText = paramString;
    refreshUI();
    return this;
  }
  
  public InputDialog setInputInfo(InputInfo paramInputInfo) {
    this.inputInfo = paramInputInfo;
    refreshUI();
    return this;
  }
  
  public InputDialog setInputText(int paramInt) {
    this.inputText = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public InputDialog setInputText(String paramString) {
    this.inputText = paramString;
    refreshUI();
    return this;
  }
  
  public InputDialog setMaskColor(int paramInt) {
    this.maskColor = paramInt;
    refreshUI();
    return this;
  }
  
  public InputDialog setMaxWidth(int paramInt) {
    this.maxWidth = paramInt;
    refreshUI();
    return this;
  }
  
  public InputDialog setMessage(int paramInt) {
    this.message = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public InputDialog setMessage(CharSequence paramCharSequence) {
    this.message = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public InputDialog setMessageTextInfo(TextInfo paramTextInfo) {
    this.messageTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public InputDialog setOkButton(int paramInt) {
    this.okText = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public InputDialog setOkButton(int paramInt, OnInputDialogButtonClickListener<InputDialog> paramOnInputDialogButtonClickListener) {
    this.okText = getString(paramInt);
    this.okButtonClickListener = (BaseOnDialogClickCallback)paramOnInputDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public InputDialog setOkButton(OnInputDialogButtonClickListener<InputDialog> paramOnInputDialogButtonClickListener) {
    this.okButtonClickListener = (BaseOnDialogClickCallback)paramOnInputDialogButtonClickListener;
    return this;
  }
  
  public InputDialog setOkButton(CharSequence paramCharSequence) {
    this.okText = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public InputDialog setOkButton(CharSequence paramCharSequence, OnInputDialogButtonClickListener<InputDialog> paramOnInputDialogButtonClickListener) {
    this.okText = paramCharSequence;
    this.okButtonClickListener = (BaseOnDialogClickCallback)paramOnInputDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public InputDialog setOkButtonClickListener(OnInputDialogButtonClickListener<InputDialog> paramOnInputDialogButtonClickListener) {
    this.okButtonClickListener = (BaseOnDialogClickCallback)paramOnInputDialogButtonClickListener;
    return this;
  }
  
  public InputDialog setOkTextInfo(TextInfo paramTextInfo) {
    this.okTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public InputDialog setOnBackPressedListener(OnBackPressedListener<MessageDialog> paramOnBackPressedListener) {
    this.onBackPressedListener = paramOnBackPressedListener;
    return this;
  }
  
  public InputDialog setOnBackgroundMaskClickListener(OnBackgroundMaskClickListener<MessageDialog> paramOnBackgroundMaskClickListener) {
    this.onBackgroundMaskClickListener = paramOnBackgroundMaskClickListener;
    return this;
  }
  
  public InputDialog setOtherButton(int paramInt) {
    this.otherText = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public InputDialog setOtherButton(int paramInt, OnInputDialogButtonClickListener<InputDialog> paramOnInputDialogButtonClickListener) {
    this.otherText = getString(paramInt);
    this.otherButtonClickListener = (BaseOnDialogClickCallback)paramOnInputDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public InputDialog setOtherButton(OnInputDialogButtonClickListener<InputDialog> paramOnInputDialogButtonClickListener) {
    this.otherButtonClickListener = (BaseOnDialogClickCallback)paramOnInputDialogButtonClickListener;
    return this;
  }
  
  public InputDialog setOtherButton(CharSequence paramCharSequence) {
    this.otherText = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public InputDialog setOtherButton(CharSequence paramCharSequence, OnInputDialogButtonClickListener<InputDialog> paramOnInputDialogButtonClickListener) {
    this.otherText = paramCharSequence;
    this.otherButtonClickListener = (BaseOnDialogClickCallback)paramOnInputDialogButtonClickListener;
    refreshUI();
    return this;
  }
  
  public InputDialog setOtherButtonClickListener(OnInputDialogButtonClickListener<InputDialog> paramOnInputDialogButtonClickListener) {
    this.otherButtonClickListener = (BaseOnDialogClickCallback)paramOnInputDialogButtonClickListener;
    return this;
  }
  
  public InputDialog setOtherTextInfo(TextInfo paramTextInfo) {
    this.otherTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
  
  public InputDialog setRadius(float paramFloat) {
    this.backgroundRadius = paramFloat;
    refreshUI();
    return this;
  }
  
  public InputDialog setTitle(int paramInt) {
    this.title = getString(paramInt);
    refreshUI();
    return this;
  }
  
  public InputDialog setTitle(CharSequence paramCharSequence) {
    this.title = paramCharSequence;
    refreshUI();
    return this;
  }
  
  public InputDialog setTitleIcon(int paramInt) {
    this.titleIcon = getResources().getDrawable(paramInt);
    refreshUI();
    return this;
  }
  
  public InputDialog setTitleIcon(Bitmap paramBitmap) {
    this.titleIcon = (Drawable)new BitmapDrawable(getResources(), paramBitmap);
    refreshUI();
    return this;
  }
  
  public InputDialog setTitleIcon(Drawable paramDrawable) {
    this.titleIcon = paramDrawable;
    refreshUI();
    return this;
  }
  
  public InputDialog setTitleTextInfo(TextInfo paramTextInfo) {
    this.titleTextInfo = paramTextInfo;
    refreshUI();
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\dialogs\InputDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */