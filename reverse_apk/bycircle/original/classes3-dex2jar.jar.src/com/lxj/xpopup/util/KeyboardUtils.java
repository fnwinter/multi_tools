package com.lxj.xpopup.util;

import android.content.Context;
import android.graphics.Rect;
import android.os.Bundle;
import android.os.Handler;
import android.os.ResultReceiver;
import android.util.Log;
import android.util.SparseArray;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewTreeObserver;
import android.view.Window;
import android.view.inputmethod.InputMethodManager;
import android.widget.EditText;
import android.widget.FrameLayout;
import com.lxj.xpopup.core.BasePopupView;

public final class KeyboardUtils {
  private static final SparseArray<ViewTreeObserver.OnGlobalLayoutListener> listenerArray = new SparseArray();
  
  private static int sDecorViewDelta = 0;
  
  public static int sDecorViewInvisibleHeightPre;
  
  private KeyboardUtils() {
    throw new UnsupportedOperationException("u can't instantiate me...");
  }
  
  private static int getDecorViewInvisibleHeight(Window paramWindow) {
    View view = paramWindow.getDecorView();
    Rect rect = new Rect();
    view.getWindowVisibleDisplayFrame(rect);
    Log.d("KeyboardUtils", "getDecorViewInvisibleHeight: " + (view.getBottom() - rect.bottom));
    int i = Math.abs(view.getBottom() - rect.bottom);
    if (i <= XPopupUtils.getNavBarHeight(paramWindow) + XPopupUtils.getStatusBarHeight(paramWindow)) {
      sDecorViewDelta = i;
      return 0;
    } 
    return i - sDecorViewDelta;
  }
  
  public static void hideSoftInput(View paramView) {
    ((InputMethodManager)paramView.getContext().getSystemService("input_method")).hideSoftInputFromWindow(paramView.getWindowToken(), 0);
  }
  
  public static void hideSoftInput(Window paramWindow) {
    EditText editText;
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
  
  public static void registerSoftInputChangedListener(final Window window, BasePopupView paramBasePopupView, final OnSoftInputChangedListener listener) {
    if (paramBasePopupView == null)
      return; 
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
    frameLayout.getViewTreeObserver().removeOnGlobalLayoutListener(onGlobalLayoutListener);
    frameLayout.getViewTreeObserver().addOnGlobalLayoutListener(onGlobalLayoutListener);
    listenerArray.append(paramBasePopupView.getId(), onGlobalLayoutListener);
  }
  
  public static void removeLayoutChangeListener(Window paramWindow, BasePopupView paramBasePopupView) {
    if (paramBasePopupView == null)
      return; 
    View view = paramWindow.findViewById(16908290);
    if (view == null)
      return; 
    SparseArray<ViewTreeObserver.OnGlobalLayoutListener> sparseArray = listenerArray;
    ViewTreeObserver.OnGlobalLayoutListener onGlobalLayoutListener = (ViewTreeObserver.OnGlobalLayoutListener)sparseArray.get(paramBasePopupView.getId());
    if (onGlobalLayoutListener != null) {
      view.getViewTreeObserver().removeOnGlobalLayoutListener(onGlobalLayoutListener);
      sparseArray.remove(paramBasePopupView.getId());
    } 
  }
  
  public static void showSoftInput(View paramView) {
    if (paramView == null)
      return; 
    InputMethodManager inputMethodManager = (InputMethodManager)paramView.getContext().getSystemService("input_method");
    if (inputMethodManager == null)
      return; 
    paramView.setFocusable(true);
    paramView.setFocusableInTouchMode(true);
    paramView.requestFocus();
    inputMethodManager.showSoftInput(paramView, 0, new SoftInputReceiver(paramView.getContext()));
    inputMethodManager.toggleSoftInput(2, 1);
  }
  
  public static void toggleSoftInput(Context paramContext) {
    if (paramContext == null)
      return; 
    InputMethodManager inputMethodManager = (InputMethodManager)paramContext.getSystemService("input_method");
    if (inputMethodManager == null)
      return; 
    inputMethodManager.toggleSoftInput(0, 0);
  }
  
  public static interface OnSoftInputChangedListener {
    void onSoftInputChanged(int param1Int);
  }
  
  private static class SoftInputReceiver extends ResultReceiver {
    private Context context;
    
    public SoftInputReceiver(Context param1Context) {
      super(new Handler());
      this.context = param1Context;
    }
    
    protected void onReceiveResult(int param1Int, Bundle param1Bundle) {
      super.onReceiveResult(param1Int, param1Bundle);
      if (param1Int == 1 || param1Int == 3)
        KeyboardUtils.toggleSoftInput(this.context); 
      this.context = null;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopu\\util\KeyboardUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */