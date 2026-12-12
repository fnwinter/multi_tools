package com.wynsbin.vciv;

import android.app.Activity;
import android.content.Context;
import android.view.View;
import android.view.inputmethod.InputMethodManager;

public class SoftInputUtils {
  public static void hideSoftInput(Activity paramActivity) {
    InputMethodManager inputMethodManager = (InputMethodManager)paramActivity.getSystemService("input_method");
    if (inputMethodManager != null)
      inputMethodManager.hideSoftInputFromWindow(paramActivity.getWindow().getDecorView().getWindowToken(), 0); 
  }
  
  public static void hideSoftInput(Context paramContext, View paramView) {
    ((InputMethodManager)paramContext.getSystemService("input_method")).hideSoftInputFromWindow(paramView.getWindowToken(), 0);
  }
  
  public static void showSoftInput(Context paramContext, View paramView) {
    ((InputMethodManager)paramContext.getSystemService("input_method")).showSoftInput(paramView, 2);
  }
  
  public static void toggleSoftInput(Context paramContext) {
    ((InputMethodManager)paramContext.getSystemService("input_method")).toggleSoftInput(0, 2);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\wynsbin\vciv\SoftInputUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */