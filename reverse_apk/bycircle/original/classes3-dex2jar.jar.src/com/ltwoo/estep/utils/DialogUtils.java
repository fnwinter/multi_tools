package com.ltwoo.estep.utils;

import android.app.Activity;
import android.app.AlertDialog;
import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import android.widget.TextView;
import androidx.cardview.widget.CardView;
import com.ltwoo.estep.R;

public class DialogUtils {
  private Dialog mLoadingDialog;
  
  public static void cancelDialogForLoading(Dialog paramDialog, Context paramContext) {
    if (paramDialog != null)
      paramDialog.cancel(); 
  }
  
  public static AlertDialog showAlert(Context paramContext, String paramString1, String paramString2, String paramString3, DialogInterface.OnClickListener paramOnClickListener1, String paramString4, DialogInterface.OnClickListener paramOnClickListener2) {
    return showAlert(paramContext, paramString1, paramString2, paramString3, paramOnClickListener1, null, null, paramString4, paramOnClickListener2, null, true, null, null);
  }
  
  public static AlertDialog showAlert(Context paramContext, String paramString1, String paramString2, String paramString3, DialogInterface.OnClickListener paramOnClickListener1, String paramString4, DialogInterface.OnClickListener paramOnClickListener2, String paramString5, DialogInterface.OnClickListener paramOnClickListener3, DialogInterface.OnShowListener paramOnShowListener, boolean paramBoolean, DialogInterface.OnCancelListener paramOnCancelListener, DialogInterface.OnDismissListener paramOnDismissListener) {
    AlertDialog.Builder builder = new AlertDialog.Builder(paramContext);
    if (paramString1 != null)
      builder.setTitle(paramString1); 
    if (paramString2 != null)
      builder.setMessage(paramString2); 
    if (paramString3 != null)
      builder.setPositiveButton(paramString3, paramOnClickListener1); 
    if (paramString4 != null)
      builder.setNeutralButton(paramString4, paramOnClickListener2); 
    if (paramString5 != null)
      builder.setNegativeButton(paramString5, paramOnClickListener3); 
    builder.setCancelable(paramBoolean);
    if (paramOnCancelListener != null)
      builder.setOnCancelListener(paramOnCancelListener); 
    AlertDialog alertDialog = builder.create();
    if (!(paramContext instanceof Activity))
      alertDialog.getWindow().setType(1003); 
    alertDialog.setOnDismissListener(paramOnDismissListener);
    alertDialog.setOnShowListener(paramOnShowListener);
    alertDialog.show();
    return alertDialog;
  }
  
  public static Dialog showDialogForContent(Context paramContext, String paramString1, String paramString2, boolean paramBoolean) {
    CardView cardView = new CardView(paramContext);
    cardView.setCardBackgroundColor(paramContext.getResources().getColor(17170443));
    LinearLayout linearLayout = new LinearLayout(paramContext);
    linearLayout.setOrientation(1);
    linearLayout.setMinimumHeight(DisplayManager.INSTANCE.dip2px(R.dimen.dp_60).intValue());
    linearLayout.setMinimumWidth(DisplayManager.INSTANCE.dip2px(R.dimen.dp_200).intValue());
    TextView textView2 = new TextView(paramContext);
    TextView textView1 = new TextView(paramContext);
    textView2.setText(paramString1);
    textView1.setText(paramString2);
    linearLayout.addView((View)textView2);
    linearLayout.addView((View)textView1);
    cardView.addView((View)linearLayout);
    Dialog dialog = new Dialog(paramContext, R.style.CustomProgressDialog);
    dialog.setCancelable(paramBoolean);
    dialog.setCanceledOnTouchOutside(false);
    dialog.setContentView((View)cardView, (ViewGroup.LayoutParams)new LinearLayout.LayoutParams(-1, -1));
    dialog.show();
    return dialog;
  }
  
  public static Dialog showDialogForLoading(Activity paramActivity) {
    View view = LayoutInflater.from((Context)paramActivity).inflate(R.layout.base_dialog_loading, null);
    ((TextView)view.findViewById(R.id.id_tv_loading_dialog_text)).setText(R.string.loading);
    Dialog dialog = new Dialog((Context)paramActivity, R.style.CustomProgressDialog);
    dialog.setCancelable(true);
    dialog.setCanceledOnTouchOutside(false);
    dialog.setContentView(view, (ViewGroup.LayoutParams)new LinearLayout.LayoutParams(-1, -1));
    dialog.show();
    return dialog;
  }
  
  public static Dialog showDialogForLoading(Context paramContext, String paramString, boolean paramBoolean) {
    View view = LayoutInflater.from(paramContext).inflate(R.layout.base_dialog_loading, null);
    ((TextView)view.findViewById(R.id.id_tv_loading_dialog_text)).setText(paramString);
    Dialog dialog = new Dialog(paramContext, R.style.CustomProgressDialog);
    dialog.setCancelable(paramBoolean);
    dialog.setCanceledOnTouchOutside(false);
    dialog.setContentView(view, (ViewGroup.LayoutParams)new LinearLayout.LayoutParams(-1, -1));
    dialog.show();
    return dialog;
  }
  
  public static AlertDialog showPrompt(Context paramContext, String paramString) {
    return showAlert(paramContext, null, paramString, "OK", null, null, null, null, null, null, true, null, null);
  }
  
  public static AlertDialog showPrompt(Context paramContext, String paramString1, String paramString2) {
    return showAlert(paramContext, null, paramString1, paramString2, null, null, null, null, null, null, true, null, null);
  }
  
  public static AlertDialog showPrompt(Context paramContext, String paramString1, String paramString2, DialogInterface.OnClickListener paramOnClickListener) {
    return showAlert(paramContext, null, paramString1, paramString2, paramOnClickListener, null, null, null, null, null, true, null, null);
  }
  
  public static AlertDialog showPrompt(Context paramContext, String paramString1, String paramString2, DialogInterface.OnClickListener paramOnClickListener, boolean paramBoolean) {
    return showAlert(paramContext, null, paramString1, paramString2, paramOnClickListener, null, null, null, null, null, paramBoolean, null, null);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\este\\utils\DialogUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */