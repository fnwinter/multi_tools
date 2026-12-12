package com.luck.picture.lib.dialog;

import android.app.Dialog;
import android.content.Context;
import android.os.Bundle;
import android.view.WindowManager;
import com.luck.picture.lib.R;

public class PictureLoadingDialog extends Dialog {
  public PictureLoadingDialog(Context paramContext) {
    super(paramContext, R.style.Picture_Theme_AlertDialog);
    setCancelable(true);
    setCanceledOnTouchOutside(false);
  }
  
  private void setDialogSize() {
    WindowManager.LayoutParams layoutParams = getWindow().getAttributes();
    layoutParams.width = -2;
    layoutParams.height = -2;
    layoutParams.gravity = 17;
    getWindow().setWindowAnimations(R.style.PictureThemeDialogWindowStyle);
    getWindow().setAttributes(layoutParams);
  }
  
  protected void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    setContentView(R.layout.ps_alert_dialog);
    setDialogSize();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\dialog\PictureLoadingDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */