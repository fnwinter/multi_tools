package com.blankj.utilcode.util;

import android.os.LocaleList;
import android.text.TextUtils;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;

public class ViewUtils {
  public static void fixScrollViewTopping(View paramView) {
    paramView.setFocusable(false);
    if (paramView instanceof ViewGroup) {
      ViewGroup viewGroup = (ViewGroup)paramView;
    } else {
      paramView = null;
    } 
    if (paramView == null)
      return; 
    int i = paramView.getChildCount();
    for (byte b = 0; b < i; b++) {
      View view = paramView.getChildAt(b);
      view.setFocusable(false);
      if (view instanceof ViewGroup)
        fixScrollViewTopping(view); 
    } 
  }
  
  public static boolean isLayoutRtl() {
    LocaleList localeList = Utils.getApp().getResources().getConfiguration().getLocales();
    boolean bool = false;
    if (TextUtils.getLayoutDirectionFromLocale(localeList.get(0)) == 1)
      bool = true; 
    return bool;
  }
  
  public static View layoutId2View(int paramInt) {
    return ((LayoutInflater)Utils.getApp().getSystemService("layout_inflater")).inflate(paramInt, null);
  }
  
  public static void runOnUiThread(Runnable paramRunnable) {
    UtilsBridge.runOnUiThread(paramRunnable);
  }
  
  public static void runOnUiThreadDelayed(Runnable paramRunnable, long paramLong) {
    UtilsBridge.runOnUiThreadDelayed(paramRunnable, paramLong);
  }
  
  public static void setViewEnabled(View paramView, boolean paramBoolean) {
    View view = (View)null;
    setViewEnabled(paramView, paramBoolean, new View[] { null });
  }
  
  public static void setViewEnabled(View paramView, boolean paramBoolean, View... paramVarArgs) {
    if (paramView == null)
      return; 
    byte b = 0;
    if (paramVarArgs != null) {
      int i = paramVarArgs.length;
      for (byte b1 = 0; b1 < i; b1++) {
        if (paramView == paramVarArgs[b1])
          return; 
      } 
    } 
    if (paramView instanceof ViewGroup) {
      ViewGroup viewGroup = (ViewGroup)paramView;
      int i = viewGroup.getChildCount();
      for (byte b1 = b; b1 < i; b1++)
        setViewEnabled(viewGroup.getChildAt(b1), paramBoolean, paramVarArgs); 
    } 
    paramView.setEnabled(paramBoolean);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\ViewUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */