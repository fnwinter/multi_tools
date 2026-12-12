package com.luck.picture.lib.dialog;

import android.app.Dialog;
import android.content.Context;
import android.view.View;
import android.view.WindowManager;
import android.widget.Button;
import android.widget.TextView;
import com.luck.picture.lib.R;

public class PictureCommonDialog extends Dialog implements View.OnClickListener {
  private OnDialogEventListener eventListener;
  
  public PictureCommonDialog(Context paramContext, String paramString1, String paramString2) {
    super(paramContext, R.style.Picture_Theme_Dialog);
    setContentView(R.layout.ps_common_dialog);
    Button button1 = (Button)findViewById(R.id.btn_cancel);
    Button button2 = (Button)findViewById(R.id.btn_commit);
    TextView textView1 = (TextView)findViewById(R.id.tvTitle);
    TextView textView2 = (TextView)findViewById(R.id.tv_content);
    textView1.setText(paramString1);
    textView2.setText(paramString2);
    button1.setOnClickListener(this);
    button2.setOnClickListener(this);
    setDialogSize();
  }
  
  private void setDialogSize() {
    WindowManager.LayoutParams layoutParams = getWindow().getAttributes();
    layoutParams.width = -2;
    layoutParams.height = -2;
    layoutParams.gravity = 17;
    getWindow().setWindowAnimations(R.style.PictureThemeDialogWindowStyle);
    getWindow().setAttributes(layoutParams);
  }
  
  public static PictureCommonDialog showDialog(Context paramContext, String paramString1, String paramString2) {
    PictureCommonDialog pictureCommonDialog = new PictureCommonDialog(paramContext, paramString1, paramString2);
    pictureCommonDialog.show();
    return pictureCommonDialog;
  }
  
  public void onClick(View paramView) {
    int i = paramView.getId();
    if (i == R.id.btn_cancel) {
      dismiss();
    } else if (i == R.id.btn_commit) {
      dismiss();
      OnDialogEventListener onDialogEventListener = this.eventListener;
      if (onDialogEventListener != null)
        onDialogEventListener.onConfirm(); 
    } 
  }
  
  public void setOnDialogEventListener(OnDialogEventListener paramOnDialogEventListener) {
    this.eventListener = paramOnDialogEventListener;
  }
  
  public static interface OnDialogEventListener {
    void onConfirm();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\dialog\PictureCommonDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */