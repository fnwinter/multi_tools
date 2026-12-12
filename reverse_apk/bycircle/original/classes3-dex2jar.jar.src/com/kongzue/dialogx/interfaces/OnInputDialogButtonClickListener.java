package com.kongzue.dialogx.interfaces;

import android.view.View;

public interface OnInputDialogButtonClickListener<D extends BaseDialog> extends BaseOnDialogClickCallback {
  boolean onClick(D paramD, View paramView, String paramString);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\interfaces\OnInputDialogButtonClickListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */