package com.luck.picture.lib.dialog;

import android.app.Dialog;
import android.content.Context;
import android.view.View;
import android.view.WindowManager;
import android.widget.TextView;
import com.luck.picture.lib.R;

public class RemindDialog extends Dialog implements View.OnClickListener {
  private final TextView btnOk;
  
  private OnDialogClickListener listener;
  
  private final TextView tvContent;
  
  public RemindDialog(Context paramContext, String paramString) {
    super(paramContext, R.style.Picture_Theme_Dialog);
    setContentView(R.layout.ps_remind_dialog);
    TextView textView2 = (TextView)findViewById(R.id.btnOk);
    this.btnOk = textView2;
    TextView textView1 = (TextView)findViewById(R.id.tv_content);
    this.tvContent = textView1;
    textView1.setText(paramString);
    textView2.setOnClickListener(this);
    setDialogSize();
  }
  
  public static RemindDialog buildDialog(Context paramContext, String paramString) {
    return new RemindDialog(paramContext, paramString);
  }
  
  private void setDialogSize() {
    WindowManager.LayoutParams layoutParams = getWindow().getAttributes();
    layoutParams.width = -2;
    layoutParams.height = -2;
    layoutParams.gravity = 17;
    getWindow().setWindowAnimations(R.style.PictureThemeDialogWindowStyle);
    getWindow().setAttributes(layoutParams);
  }
  
  @Deprecated
  public static Dialog showTipsDialog(Context paramContext, String paramString) {
    return new RemindDialog(paramContext, paramString);
  }
  
  public void onClick(View paramView) {
    if (paramView.getId() == R.id.btnOk) {
      OnDialogClickListener onDialogClickListener = this.listener;
      if (onDialogClickListener != null) {
        onDialogClickListener.onClick(paramView);
      } else {
        dismiss();
      } 
    } 
  }
  
  public void setButtonText(String paramString) {
    this.btnOk.setText(paramString);
  }
  
  public void setButtonTextColor(int paramInt) {
    this.btnOk.setTextColor(paramInt);
  }
  
  public void setContent(String paramString) {
    this.tvContent.setText(paramString);
  }
  
  public void setContentTextColor(int paramInt) {
    this.tvContent.setTextColor(paramInt);
  }
  
  public void setOnDialogClickListener(OnDialogClickListener paramOnDialogClickListener) {
    this.listener = paramOnDialogClickListener;
  }
  
  public static interface OnDialogClickListener {
    void onClick(View param1View);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\dialog\RemindDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */