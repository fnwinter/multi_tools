package com.kongzue.dialogx.dialogs;

import android.app.Activity;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.interfaces.DialogXAnimInterface;
import com.kongzue.dialogx.interfaces.OnBackPressedListener;
import com.kongzue.dialogx.interfaces.OnBackgroundMaskClickListener;

public class TipDialog extends WaitDialog {
  public static final int NO_AUTO_DISMISS = -1;
  
  public static WaitDialog show(int paramInt) {
    boolean bool = noInstance();
    if (bool)
      instanceBuild(); 
    me().setTip(paramInt, WaitDialog.TYPE.WARNING);
    showWithInstance(bool);
    return me();
  }
  
  public static WaitDialog show(int paramInt, WaitDialog.TYPE paramTYPE) {
    boolean bool = noInstance();
    if (bool)
      instanceBuild(); 
    me().setTip(paramInt, paramTYPE);
    showWithInstance(bool);
    return me();
  }
  
  public static WaitDialog show(int paramInt, WaitDialog.TYPE paramTYPE, long paramLong) {
    boolean bool = noInstance();
    if (bool)
      instanceBuild(); 
    me().setTip(paramInt, paramTYPE);
    me().setTipShowDuration(paramLong);
    showWithInstance(bool);
    return me();
  }
  
  public static WaitDialog show(Activity paramActivity, int paramInt) {
    boolean bool = noInstance(paramActivity);
    if (bool)
      instanceBuild(); 
    WaitDialog waitDialog = getInstanceNotNull(paramActivity);
    waitDialog.setTip(paramInt, WaitDialog.TYPE.WARNING);
    showWithInstance(bool, paramActivity);
    return waitDialog;
  }
  
  public static WaitDialog show(Activity paramActivity, int paramInt, WaitDialog.TYPE paramTYPE) {
    boolean bool = noInstance(paramActivity);
    if (bool)
      instanceBuild(); 
    WaitDialog waitDialog = getInstanceNotNull(paramActivity);
    waitDialog.setTip(paramInt, paramTYPE);
    if (bool)
      showWithInstance(bool, paramActivity); 
    return waitDialog;
  }
  
  public static WaitDialog show(Activity paramActivity, int paramInt, WaitDialog.TYPE paramTYPE, long paramLong) {
    boolean bool = noInstance(paramActivity);
    if (bool)
      instanceBuild(); 
    WaitDialog waitDialog = getInstanceNotNull(paramActivity);
    waitDialog.setTip(paramInt, paramTYPE);
    waitDialog.setTipShowDuration(paramLong);
    if (bool)
      showWithInstance(bool, paramActivity); 
    return waitDialog;
  }
  
  public static WaitDialog show(Activity paramActivity, CharSequence paramCharSequence) {
    boolean bool = noInstance(paramActivity);
    if (bool)
      instanceBuild(); 
    WaitDialog waitDialog = getInstanceNotNull(paramActivity);
    waitDialog.setTip(paramCharSequence, WaitDialog.TYPE.WARNING);
    if (bool)
      showWithInstance(bool, paramActivity); 
    return waitDialog;
  }
  
  public static WaitDialog show(Activity paramActivity, CharSequence paramCharSequence, WaitDialog.TYPE paramTYPE) {
    boolean bool = noInstance(paramActivity);
    if (bool)
      instanceBuild(); 
    WaitDialog waitDialog = getInstanceNotNull(paramActivity);
    waitDialog.setTip(paramCharSequence, paramTYPE);
    if (bool)
      showWithInstance(bool, paramActivity); 
    return waitDialog;
  }
  
  public static WaitDialog show(Activity paramActivity, CharSequence paramCharSequence, WaitDialog.TYPE paramTYPE, long paramLong) {
    boolean bool = noInstance(paramActivity);
    if (bool)
      instanceBuild(); 
    WaitDialog waitDialog = getInstanceNotNull(paramActivity);
    waitDialog.setTip(paramCharSequence, paramTYPE);
    waitDialog.setTipShowDuration(paramLong);
    if (bool)
      showWithInstance(bool, paramActivity); 
    return waitDialog;
  }
  
  public static WaitDialog show(CharSequence paramCharSequence) {
    boolean bool = noInstance();
    if (bool)
      instanceBuild(); 
    me().setTip(paramCharSequence, WaitDialog.TYPE.WARNING);
    showWithInstance(bool);
    return me();
  }
  
  public static WaitDialog show(CharSequence paramCharSequence, WaitDialog.TYPE paramTYPE) {
    boolean bool = noInstance();
    if (bool)
      instanceBuild(); 
    me().setTip(paramCharSequence, paramTYPE);
    showWithInstance(bool);
    return me();
  }
  
  public static WaitDialog show(CharSequence paramCharSequence, WaitDialog.TYPE paramTYPE, long paramLong) {
    boolean bool = noInstance();
    if (bool)
      instanceBuild(); 
    me().setTip(paramCharSequence, paramTYPE);
    me().setTipShowDuration(paramLong);
    showWithInstance(bool);
    return me();
  }
  
  protected static void showWithInstance(boolean paramBoolean) {
    if (paramBoolean) {
      me().show();
    } else {
      me().refreshUI();
      me().showTip((me()).readyTipType);
    } 
  }
  
  protected static void showWithInstance(boolean paramBoolean, Activity paramActivity) {
    if (paramBoolean) {
      me().show(paramActivity);
    } else {
      me().refreshUI();
      me().showTip((me()).readyTipType);
    } 
  }
  
  public String dialogKey() {
    return getClass().getSimpleName() + "(" + Integer.toHexString(hashCode()) + ")";
  }
  
  public OnBackgroundMaskClickListener<WaitDialog> getOnBackgroundMaskClickListener() {
    return this.onBackgroundMaskClickListener;
  }
  
  public float getRadius() {
    return this.backgroundRadius;
  }
  
  public boolean isBkgInterceptTouch() {
    return this.bkgInterceptTouch;
  }
  
  public TipDialog setBkgInterceptTouch(boolean paramBoolean) {
    this.bkgInterceptTouch = paramBoolean;
    return this;
  }
  
  public TipDialog setDialogImplMode(DialogX.IMPL_MODE paramIMPL_MODE) {
    this.dialogImplMode = paramIMPL_MODE;
    return this;
  }
  
  public TipDialog setDialogXAnimImpl(DialogXAnimInterface<WaitDialog> paramDialogXAnimInterface) {
    this.dialogXAnimImpl = paramDialogXAnimInterface;
    return this;
  }
  
  public TipDialog setMaxWidth(int paramInt) {
    this.maxWidth = paramInt;
    refreshUI();
    return this;
  }
  
  public TipDialog setOnBackPressedListener(OnBackPressedListener<WaitDialog> paramOnBackPressedListener) {
    this.onBackPressedListener = paramOnBackPressedListener;
    refreshUI();
    return this;
  }
  
  public TipDialog setOnBackgroundMaskClickListener(OnBackgroundMaskClickListener<WaitDialog> paramOnBackgroundMaskClickListener) {
    this.onBackgroundMaskClickListener = paramOnBackgroundMaskClickListener;
    return this;
  }
  
  public TipDialog setRadius(float paramFloat) {
    this.backgroundRadius = paramFloat;
    refreshUI();
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\dialogs\TipDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */