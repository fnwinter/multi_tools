package com.blankj.utilcode.util;

import android.app.Activity;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Handler;
import android.os.ResultReceiver;
import android.os.SystemClock;
import android.util.Log;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import java.lang.reflect.Field;

public final class KeyboardUtils {
  private static final int TAG_ON_GLOBAL_LAYOUT_LISTENER = -8;
  
  private static long millis;
  
  private static int sDecorViewDelta;
  
  private KeyboardUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  public static void clickBlankArea2HideSoftInput() {
    Log.i("KeyboardUtils", "Please refer to the following code.");
  }
  
  public static void fixAndroidBug5497(Activity paramActivity) {
    fixAndroidBug5497(paramActivity.getWindow());
  }
  
  public static void fixAndroidBug5497(final Window window) {
    window.setSoftInputMode((window.getAttributes()).softInputMode & 0xFFFFFFEF);
    FrameLayout frameLayout = (FrameLayout)window.findViewById(16908290);
    final View contentViewChild = frameLayout.getChildAt(0);
    final int paddingBottom = view.getPaddingBottom();
    int i = getContentViewInvisibleHeight(window);
    frameLayout.getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() {
          final View val$contentViewChild;
          
          final int[] val$contentViewInvisibleHeightPre5497;
          
          final int val$paddingBottom;
          
          final Window val$window;
          
          public void onGlobalLayout() {
            int i = KeyboardUtils.getContentViewInvisibleHeight(window);
            if (contentViewInvisibleHeightPre5497[0] != i) {
              View view = contentViewChild;
              view.setPadding(view.getPaddingLeft(), contentViewChild.getPaddingTop(), contentViewChild.getPaddingRight(), paddingBottom + KeyboardUtils.getDecorViewInvisibleHeight(window));
              contentViewInvisibleHeightPre5497[0] = i;
            } 
          }
        });
  }
  
  public static void fixSoftInputLeaks(Activity paramActivity) {
    fixSoftInputLeaks(paramActivity.getWindow());
  }
  
  public static void fixSoftInputLeaks(Window paramWindow) {
    InputMethodManager inputMethodManager = (InputMethodManager)Utils.getApp().getSystemService("input_method");
    if (inputMethodManager == null)
      return; 
    byte b = 0;
    while (true) {
      if (b < 4) {
        (new String[4])[0] = "mLastSrvView";
        (new String[4])[1] = "mCurRootView";
        (new String[4])[2] = "mServedView";
        (new String[4])[3] = "mNextServedView";
        String str = (new String[4])[b];
        try {
          Field field = InputMethodManager.class.getDeclaredField(str);
          if (!field.isAccessible())
            field.setAccessible(true); 
          Object object = field.get(inputMethodManager);
          if (object instanceof View && ((View)object).getRootView() == paramWindow.getDecorView().getRootView())
            field.set(inputMethodManager, null); 
        } finally {}
        b++;
        continue;
      } 
      return;
    } 
  }
  
  private static int getContentViewInvisibleHeight(Window paramWindow) {
    View view = paramWindow.findViewById(16908290);
    if (view == null)
      return 0; 
    Rect rect = new Rect();
    view.getWindowVisibleDisplayFrame(rect);
    Log.d("KeyboardUtils", "getContentViewInvisibleHeight: " + (view.getBottom() - rect.bottom));
    int i = Math.abs(view.getBottom() - rect.bottom);
    return (i <= UtilsBridge.getStatusBarHeight() + UtilsBridge.getNavBarHeight()) ? 0 : i;
  }
  
  private static int getDecorViewInvisibleHeight(Window paramWindow) {
    View view = paramWindow.getDecorView();
    Rect rect = new Rect();
    view.getWindowVisibleDisplayFrame(rect);
    Log.d("KeyboardUtils", "getDecorViewInvisibleHeight: " + (view.getBottom() - rect.bottom));
    int i = Math.abs(view.getBottom() - rect.bottom);
    if (i <= UtilsBridge.getNavBarHeight() + UtilsBridge.getStatusBarHeight()) {
      sDecorViewDelta = i;
      return 0;
    } 
    return i - sDecorViewDelta;
  }
  
  public static void hideSoftInput(Activity paramActivity) {
    if (paramActivity == null)
      return; 
    hideSoftInput(paramActivity.getWindow());
  }
  
  public static void hideSoftInput(View paramView) {
    InputMethodManager inputMethodManager = (InputMethodManager)Utils.getApp().getSystemService("input_method");
    if (inputMethodManager == null)
      return; 
    inputMethodManager.hideSoftInputFromWindow(paramView.getWindowToken(), 0);
  }
  
  public static void hideSoftInput(Window paramWindow) {
    EditText editText;
    if (paramWindow == null)
      return; 
    View view2 = paramWindow.getCurrentFocus();
    View view1 = view2;
    if (view2 == null) {
      View view = paramWindow.getDecorView();
      view2 = view.findViewWithTag("keyboardTagView");
      view1 = view2;
      if (view2 == null) {
        editText = new EditText(paramWindow.getContext());
        editText.setTag("keyboardTagView");
        ((ViewGroup)view).addView((View)editText, 0, 0);
      } 
      editText.requestFocus();
    } 
    hideSoftInput((View)editText);
  }
  
  public static void hideSoftInputByToggle(Activity paramActivity) {
    if (paramActivity == null)
      return; 
    long l = SystemClock.elapsedRealtime();
    if (Math.abs(l - millis) > 500L && isSoftInputVisible(paramActivity))
      toggleSoftInput(); 
    millis = l;
  }
  
  public static boolean isSoftInputVisible(Activity paramActivity) {
    boolean bool;
    if (getDecorViewInvisibleHeight(paramActivity.getWindow()) > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public static void registerSoftInputChangedListener(Activity paramActivity, OnSoftInputChangedListener paramOnSoftInputChangedListener) {
    registerSoftInputChangedListener(paramActivity.getWindow(), paramOnSoftInputChangedListener);
  }
  
  public static void registerSoftInputChangedListener(final Window window, final OnSoftInputChangedListener listener) {
    if (((window.getAttributes()).flags & 0x200) != 0)
      window.clearFlags(512); 
    FrameLayout frameLayout = (FrameLayout)window.findViewById(16908290);
    ViewTreeObserver.OnGlobalLayoutListener onGlobalLayoutListener = new ViewTreeObserver.OnGlobalLayoutListener() {
        final int[] val$decorViewInvisibleHeightPre;
        
        final KeyboardUtils.OnSoftInputChangedListener val$listener;
        
        final Window val$window;
        
        public void onGlobalLayout() {
          int i = KeyboardUtils.getDecorViewInvisibleHeight(window);
          if (decorViewInvisibleHeightPre[0] != i) {
            listener.onSoftInputChanged(i);
            decorViewInvisibleHeightPre[0] = i;
          } 
        }
      };
    frameLayout.getViewTreeObserver().addOnGlobalLayoutListener(onGlobalLayoutListener);
    frameLayout.setTag(-8, onGlobalLayoutListener);
  }
  
  public static void showSoftInput() {
    InputMethodManager inputMethodManager = (InputMethodManager)Utils.getApp().getSystemService("input_method");
    if (inputMethodManager == null)
      return; 
    inputMethodManager.toggleSoftInput(2, 1);
  }
  
  public static void showSoftInput(Activity paramActivity) {
    if (paramActivity == null)
      return; 
    if (!isSoftInputVisible(paramActivity))
      toggleSoftInput(); 
  }
  
  public static void showSoftInput(View paramView) {
    showSoftInput(paramView, 0);
  }
  
  public static void showSoftInput(View paramView, int paramInt) {
    InputMethodManager inputMethodManager = (InputMethodManager)Utils.getApp().getSystemService("input_method");
    if (inputMethodManager == null)
      return; 
    paramView.setFocusable(true);
    paramView.setFocusableInTouchMode(true);
    paramView.requestFocus();
    inputMethodManager.showSoftInput(paramView, paramInt, new ResultReceiver(new Handler()) {
          protected void onReceiveResult(int param1Int, Bundle param1Bundle) {
            if (param1Int == 1 || param1Int == 3)
              KeyboardUtils.toggleSoftInput(); 
          }
        });
    inputMethodManager.toggleSoftInput(2, 1);
  }
  
  public static void toggleSoftInput() {
    InputMethodManager inputMethodManager = (InputMethodManager)Utils.getApp().getSystemService("input_method");
    if (inputMethodManager == null)
      return; 
    inputMethodManager.toggleSoftInput(0, 0);
  }
  
  public static void unregisterSoftInputChangedListener(Window paramWindow) {
    View view = paramWindow.findViewById(16908290);
    if (view == null)
      return; 
    Object object = view.getTag(-8);
    if (object instanceof ViewTreeObserver.OnGlobalLayoutListener) {
      view.getViewTreeObserver().removeOnGlobalLayoutListener((ViewTreeObserver.OnGlobalLayoutListener)object);
      view.setTag(-8, null);
    } 
  }
  
  public static interface OnSoftInputChangedListener {
    void onSoftInputChanged(int param1Int);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\KeyboardUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */