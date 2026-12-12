package com.blankj.utilcode.util;

import android.text.SpannableString;
import android.text.style.ForegroundColorSpan;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.ViewParent;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import com.google.android.material.snackbar.Snackbar;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.lang.ref.WeakReference;

public final class SnackbarUtils {
  private static final int COLOR_DEFAULT = -16777217;
  
  private static final int COLOR_ERROR = -65536;
  
  private static final int COLOR_MESSAGE = -1;
  
  private static final int COLOR_SUCCESS = -13912576;
  
  private static final int COLOR_WARNING = -16128;
  
  public static final int LENGTH_INDEFINITE = -2;
  
  public static final int LENGTH_LONG = 0;
  
  public static final int LENGTH_SHORT = -1;
  
  private static WeakReference<Snackbar> sWeakSnackbar;
  
  private View.OnClickListener actionListener;
  
  private CharSequence actionText;
  
  private int actionTextColor;
  
  private int bgColor;
  
  private int bgResource;
  
  private int bottomMargin;
  
  private int duration;
  
  private CharSequence message;
  
  private int messageColor;
  
  private View view;
  
  private SnackbarUtils(View paramView) {
    setDefault();
    this.view = paramView;
  }
  
  public static void addView(int paramInt, ViewGroup.LayoutParams paramLayoutParams) {
    View view = getView();
    if (view != null) {
      view.setPadding(0, 0, 0, 0);
      ((Snackbar.SnackbarLayout)view).addView(LayoutInflater.from(view.getContext()).inflate(paramInt, null), -1, paramLayoutParams);
    } 
  }
  
  public static void addView(View paramView, ViewGroup.LayoutParams paramLayoutParams) {
    View view = getView();
    if (view != null) {
      view.setPadding(0, 0, 0, 0);
      ((Snackbar.SnackbarLayout)view).addView(paramView, paramLayoutParams);
    } 
  }
  
  public static void dismiss() {
    WeakReference<Snackbar> weakReference = sWeakSnackbar;
    if (weakReference != null && weakReference.get() != null) {
      ((Snackbar)sWeakSnackbar.get()).dismiss();
      sWeakSnackbar = null;
    } 
  }
  
  private static ViewGroup findSuitableParentCopyFromSnackbar(View paramView) {
    ViewGroup viewGroup = null;
    View view = paramView;
    while (true) {
      ViewParent viewParent1;
      if (view instanceof CoordinatorLayout)
        return (ViewGroup)view; 
      ViewGroup viewGroup1 = viewGroup;
      if (view instanceof android.widget.FrameLayout) {
        if (view.getId() == 16908290)
          return (ViewGroup)view; 
        viewGroup1 = (ViewGroup)view;
      } 
      paramView = view;
      if (view != null) {
        viewParent1 = view.getParent();
        if (viewParent1 instanceof View) {
          View view1 = (View)viewParent1;
        } else {
          viewParent1 = null;
        } 
      } 
      viewGroup = viewGroup1;
      ViewParent viewParent2 = viewParent1;
      if (viewParent1 == null)
        return viewGroup1; 
    } 
  }
  
  public static View getView() {
    Snackbar snackbar = sWeakSnackbar.get();
    return (snackbar == null) ? null : snackbar.getView();
  }
  
  private void setDefault() {
    this.message = "";
    this.messageColor = -16777217;
    this.bgColor = -16777217;
    this.bgResource = -1;
    this.duration = -1;
    this.actionText = "";
    this.actionTextColor = -16777217;
    this.bottomMargin = 0;
  }
  
  public static SnackbarUtils with(View paramView) {
    return new SnackbarUtils(paramView);
  }
  
  public SnackbarUtils setAction(CharSequence paramCharSequence, int paramInt, View.OnClickListener paramOnClickListener) {
    this.actionText = paramCharSequence;
    this.actionTextColor = paramInt;
    this.actionListener = paramOnClickListener;
    return this;
  }
  
  public SnackbarUtils setAction(CharSequence paramCharSequence, View.OnClickListener paramOnClickListener) {
    return setAction(paramCharSequence, -16777217, paramOnClickListener);
  }
  
  public SnackbarUtils setBgColor(int paramInt) {
    this.bgColor = paramInt;
    return this;
  }
  
  public SnackbarUtils setBgResource(int paramInt) {
    this.bgResource = paramInt;
    return this;
  }
  
  public SnackbarUtils setBottomMargin(int paramInt) {
    this.bottomMargin = paramInt;
    return this;
  }
  
  public SnackbarUtils setDuration(int paramInt) {
    this.duration = paramInt;
    return this;
  }
  
  public SnackbarUtils setMessage(CharSequence paramCharSequence) {
    this.message = paramCharSequence;
    return this;
  }
  
  public SnackbarUtils setMessageColor(int paramInt) {
    this.messageColor = paramInt;
    return this;
  }
  
  public Snackbar show() {
    return show(false);
  }
  
  public Snackbar show(boolean paramBoolean) {
    CoordinatorLayout coordinatorLayout;
    View view2 = this.view;
    if (view2 == null)
      return null; 
    View view1 = view2;
    if (paramBoolean) {
      ViewGroup viewGroup = findSuitableParentCopyFromSnackbar(view2);
      View view = viewGroup.findViewWithTag("topSnackBarCoordinatorLayout");
      view1 = view;
      if (view == null) {
        coordinatorLayout = new CoordinatorLayout(view2.getContext());
        coordinatorLayout.setTag("topSnackBarCoordinatorLayout");
        coordinatorLayout.setRotation(180.0F);
        coordinatorLayout.setElevation(100.0F);
        viewGroup.addView((View)coordinatorLayout, -1, -1);
      } 
    } 
    int j = this.messageColor;
    int i = 0;
    if (j != -16777217) {
      SpannableString spannableString = new SpannableString(this.message);
      spannableString.setSpan(new ForegroundColorSpan(this.messageColor), 0, spannableString.length(), 33);
      sWeakSnackbar = new WeakReference<>(Snackbar.make((View)coordinatorLayout, (CharSequence)spannableString, this.duration));
    } else {
      sWeakSnackbar = new WeakReference<>(Snackbar.make((View)coordinatorLayout, this.message, this.duration));
    } 
    Snackbar snackbar = sWeakSnackbar.get();
    Snackbar.SnackbarLayout snackbarLayout = (Snackbar.SnackbarLayout)snackbar.getView();
    if (paramBoolean)
      while (i < snackbarLayout.getChildCount()) {
        snackbarLayout.getChildAt(i).setRotation(180.0F);
        i++;
      }  
    i = this.bgResource;
    if (i != -1) {
      snackbarLayout.setBackgroundResource(i);
    } else {
      i = this.bgColor;
      if (i != -16777217)
        snackbarLayout.setBackgroundColor(i); 
    } 
    if (this.bottomMargin != 0)
      ((ViewGroup.MarginLayoutParams)snackbarLayout.getLayoutParams()).bottomMargin = this.bottomMargin; 
    if (this.actionText.length() > 0 && this.actionListener != null) {
      i = this.actionTextColor;
      if (i != -16777217)
        snackbar.setActionTextColor(i); 
      snackbar.setAction(this.actionText, this.actionListener);
    } 
    snackbar.show();
    return snackbar;
  }
  
  public void showError() {
    showError(false);
  }
  
  public void showError(boolean paramBoolean) {
    this.bgColor = -65536;
    this.messageColor = -1;
    this.actionTextColor = -1;
    show(paramBoolean);
  }
  
  public void showSuccess() {
    showSuccess(false);
  }
  
  public void showSuccess(boolean paramBoolean) {
    this.bgColor = -13912576;
    this.messageColor = -1;
    this.actionTextColor = -1;
    show(paramBoolean);
  }
  
  public void showWarning() {
    showWarning(false);
  }
  
  public void showWarning(boolean paramBoolean) {
    this.bgColor = -16128;
    this.messageColor = -1;
    this.actionTextColor = -1;
    show(paramBoolean);
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface Duration {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\blank\\utilcod\\util\SnackbarUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */