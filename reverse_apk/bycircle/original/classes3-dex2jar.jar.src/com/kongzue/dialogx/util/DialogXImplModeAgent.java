package com.kongzue.dialogx.util;

import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.interfaces.BaseDialog;
import java.lang.ref.WeakReference;

public class DialogXImplModeAgent {
  private WeakReference<BaseDialog> dialogWeakReference;
  
  private DialogX.IMPL_MODE implMode;
  
  public DialogXImplModeAgent(DialogX.IMPL_MODE paramIMPL_MODE, BaseDialog paramBaseDialog) {
    this.implMode = paramIMPL_MODE;
    this.dialogWeakReference = new WeakReference<>(paramBaseDialog);
  }
  
  public BaseDialog getDialog() {
    WeakReference<BaseDialog> weakReference = this.dialogWeakReference;
    return (weakReference == null) ? null : weakReference.get();
  }
  
  public DialogX.IMPL_MODE getImplMode() {
    return this.implMode;
  }
  
  public void recycle() {
    WeakReference<BaseDialog> weakReference = this.dialogWeakReference;
    if (weakReference != null)
      weakReference.clear(); 
    this.dialogWeakReference = null;
    this.implMode = null;
  }
  
  public DialogXImplModeAgent setDialogWeakReference(BaseDialog paramBaseDialog) {
    this.dialogWeakReference = new WeakReference<>(paramBaseDialog);
    return this;
  }
  
  public DialogXImplModeAgent setImplMode(DialogX.IMPL_MODE paramIMPL_MODE) {
    this.implMode = paramIMPL_MODE;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\DialogXImplModeAgent.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */