package com.kongzue.dialogx.util;

import com.kongzue.dialogx.interfaces.BaseDialog;
import java.util.ArrayList;

public class DialogListBuilder {
  ArrayList<BaseDialog> dialogs;
  
  public static DialogListBuilder create(BaseDialog... paramVarArgs) {
    DialogListBuilder dialogListBuilder = new DialogListBuilder();
    int i = paramVarArgs.length;
    for (byte b = 0; b < i; b++)
      dialogListBuilder.add(paramVarArgs[b]); 
    return dialogListBuilder;
  }
  
  public DialogListBuilder add(BaseDialog paramBaseDialog) {
    if (this.dialogs == null)
      this.dialogs = new ArrayList<>(); 
    if (!paramBaseDialog.isShow() && !paramBaseDialog.isPreShow()) {
      paramBaseDialog.setDialogListBuilder(this);
      this.dialogs.add(paramBaseDialog);
    } 
    return this;
  }
  
  public boolean isEmpty() {
    ArrayList<BaseDialog> arrayList = this.dialogs;
    return (arrayList == null) ? true : arrayList.isEmpty();
  }
  
  public DialogListBuilder show() {
    ArrayList<BaseDialog> arrayList = this.dialogs;
    if (arrayList != null && !arrayList.isEmpty())
      ((BaseDialog)this.dialogs.get(0)).show(); 
    return this;
  }
  
  public void showNext() {
    ArrayList<BaseDialog> arrayList = this.dialogs;
    if (arrayList != null && !arrayList.isEmpty()) {
      arrayList = this.dialogs;
      arrayList.remove(arrayList.get(0));
      if (!this.dialogs.isEmpty())
        ((BaseDialog)this.dialogs.get(0)).show(); 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\DialogListBuilder.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */