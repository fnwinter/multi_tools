package com.kongzue.dialogx.util.views;

import android.content.Context;
import android.content.res.Configuration;
import android.content.res.TypedArray;
import android.graphics.Rect;
import android.graphics.drawable.ColorDrawable;
import android.graphics.drawable.Drawable;
import android.os.Build;
import android.util.AttributeSet;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewParent;
import android.view.ViewTreeObserver;
import android.view.WindowInsets;
import android.view.inputmethod.InputMethodManager;
import android.widget.RelativeLayout;
import androidx.core.view.ViewCompat;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.R;
import com.kongzue.dialogx.interfaces.BaseDialog;
import com.kongzue.dialogx.interfaces.OnSafeInsetsChangeListener;
import java.lang.ref.WeakReference;

public class DialogXBaseRelativeLayout extends RelativeLayout {
  private boolean autoUnsafePlacePadding = true;
  
  private ViewTreeObserver.OnGlobalLayoutListener decorViewLayoutListener = new ViewTreeObserver.OnGlobalLayoutListener() {
      final DialogXBaseRelativeLayout this$0;
      
      public void onGlobalLayout() {
        DialogXBaseRelativeLayout dialogXBaseRelativeLayout = DialogXBaseRelativeLayout.this;
        dialogXBaseRelativeLayout.paddingView(dialogXBaseRelativeLayout.getRootWindowInsets());
      }
    };
  
  private boolean focusable = true;
  
  private boolean interceptBack = true;
  
  private boolean isInited = false;
  
  boolean isLightMode = true;
  
  float nowBkgAlphaValue;
  
  private PrivateBackPressedListener onBackPressedListener;
  
  private OnLifecycleCallBack onLifecycleCallBack;
  
  private OnSafeInsetsChangeListener onSafeInsetsChangeListener;
  
  private BaseDialog parentDialog;
  
  private WeakReference<View> requestFocusView;
  
  protected Rect unsafePlace = new Rect();
  
  public DialogXBaseRelativeLayout(Context paramContext) {
    super(paramContext);
    init((AttributeSet)null);
  }
  
  public DialogXBaseRelativeLayout(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init(paramAttributeSet);
  }
  
  public DialogXBaseRelativeLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init(paramAttributeSet);
  }
  
  private void init(AttributeSet paramAttributeSet) {
    if (Build.VERSION.SDK_INT >= 29)
      setForceDarkAllowed(false); 
    if (!this.isInited) {
      if (paramAttributeSet != null) {
        TypedArray typedArray = getContext().obtainStyledAttributes(paramAttributeSet, R.styleable.DialogXBaseRelativeLayout);
        this.focusable = typedArray.getBoolean(R.styleable.DialogXBaseRelativeLayout_baseFocusable, true);
        this.autoUnsafePlacePadding = typedArray.getBoolean(R.styleable.DialogXBaseRelativeLayout_autoSafeArea, true);
        this.interceptBack = typedArray.getBoolean(R.styleable.DialogXBaseRelativeLayout_interceptBack, true);
        typedArray.recycle();
        this.isInited = true;
      } 
      if (this.focusable) {
        setFocusable(true);
        setFocusableInTouchMode(true);
        requestFocus();
      } 
      setBkgAlpha(0.0F);
      BaseDialog baseDialog = this.parentDialog;
      if (baseDialog != null && baseDialog.getDialogImplMode() != DialogX.IMPL_MODE.VIEW)
        setFitsSystemWindows(true); 
    } 
  }
  
  private void paddingView(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    Rect rect = new Rect(paramInt1, paramInt2, paramInt3, paramInt4);
    this.unsafePlace = rect;
    OnSafeInsetsChangeListener onSafeInsetsChangeListener = this.onSafeInsetsChangeListener;
    if (onSafeInsetsChangeListener != null)
      onSafeInsetsChangeListener.onChange(rect); 
    MaxRelativeLayout maxRelativeLayout = (MaxRelativeLayout)findViewById(R.id.bkg);
    if (maxRelativeLayout != null && maxRelativeLayout.getLayoutParams() instanceof RelativeLayout.LayoutParams && ((RelativeLayout.LayoutParams)maxRelativeLayout.getLayoutParams()).getRules()[12] == -1 && isAutoUnsafePlacePadding()) {
      maxRelativeLayout.setPadding(0, 0, 0, paramInt4);
      maxRelativeLayout.setNavBarHeight(paramInt4);
      setPadding(paramInt1, paramInt2, paramInt3, 0);
      return;
    } 
    if (isAutoUnsafePlacePadding())
      setPadding(paramInt1, paramInt2, paramInt3, paramInt4); 
  }
  
  public void bindFocusView(View paramView) {
    this.requestFocusView = new WeakReference<>(paramView);
  }
  
  public boolean callOnClick() {
    return !isEnabled() ? false : super.callOnClick();
  }
  
  public WindowInsets dispatchApplyWindowInsets(WindowInsets paramWindowInsets) {
    if (DialogX.useActivityLayoutTranslationNavigationBar || this.parentDialog.getDialogImplMode() != DialogX.IMPL_MODE.VIEW)
      paddingView(paramWindowInsets.getSystemWindowInsetLeft(), paramWindowInsets.getSystemWindowInsetTop(), paramWindowInsets.getSystemWindowInsetRight(), paramWindowInsets.getSystemWindowInsetBottom()); 
    return super.dispatchApplyWindowInsets(paramWindowInsets);
  }
  
  public boolean dispatchKeyEvent(KeyEvent paramKeyEvent) {
    if (isAttachedToWindow() && paramKeyEvent.getAction() == 1 && paramKeyEvent.getKeyCode() == 4 && this.interceptBack) {
      PrivateBackPressedListener privateBackPressedListener = this.onBackPressedListener;
      if (privateBackPressedListener != null)
        return privateBackPressedListener.onBackPressed(); 
    } 
    return super.dispatchKeyEvent(paramKeyEvent);
  }
  
  protected boolean fitSystemWindows(Rect paramRect) {
    if (DialogX.useActivityLayoutTranslationNavigationBar || this.parentDialog.getDialogImplMode() != DialogX.IMPL_MODE.VIEW)
      paddingView(paramRect.left, paramRect.top, paramRect.right, paramRect.bottom); 
    return super.fitSystemWindows(paramRect);
  }
  
  public OnSafeInsetsChangeListener getOnSafeInsetsChangeListener() {
    return this.onSafeInsetsChangeListener;
  }
  
  public BaseDialog getParentDialog() {
    return this.parentDialog;
  }
  
  public float getSafeHeight() {
    return (getMeasuredHeight() - this.unsafePlace.bottom - this.unsafePlace.top);
  }
  
  public Rect getUnsafePlace() {
    return this.unsafePlace;
  }
  
  public boolean isAutoUnsafePlacePadding() {
    return this.autoUnsafePlacePadding;
  }
  
  public boolean isBaseFocusable() {
    return this.focusable;
  }
  
  public boolean isInterceptBack() {
    return this.interceptBack;
  }
  
  protected void onAttachedToWindow() {
    super.onAttachedToWindow();
    if (!isInEditMode()) {
      boolean bool;
      ViewParent viewParent = getParent();
      if (viewParent instanceof View)
        ViewCompat.setFitsSystemWindows((View)this, ViewCompat.getFitsSystemWindows((View)viewParent)); 
      ViewCompat.requestApplyInsets((View)this);
      if (BaseDialog.getTopActivity() == null)
        return; 
      BaseDialog.getTopActivity().getWindow().getDecorView().getViewTreeObserver().addOnGlobalLayoutListener(this.decorViewLayoutListener);
      this.decorViewLayoutListener.onGlobalLayout();
      OnLifecycleCallBack onLifecycleCallBack = this.onLifecycleCallBack;
      if (onLifecycleCallBack != null)
        onLifecycleCallBack.onShow(); 
      if (((getResources().getConfiguration()).uiMode & 0x30) == 16) {
        bool = true;
      } else {
        bool = false;
      } 
      this.isLightMode = bool;
    } 
  }
  
  protected void onConfigurationChanged(Configuration paramConfiguration) {
    boolean bool;
    super.onConfigurationChanged(paramConfiguration);
    if ((paramConfiguration.uiMode & 0x30) == 16) {
      bool = true;
    } else {
      bool = false;
    } 
    if (this.isLightMode != bool && DialogX.globalTheme == DialogX.THEME.AUTO)
      getParentDialog().restartDialog(); 
  }
  
  protected void onDetachedFromWindow() {
    if (this.decorViewLayoutListener != null && BaseDialog.getTopActivity() != null)
      BaseDialog.getTopActivity().getWindow().getDecorView().getViewTreeObserver().removeOnGlobalLayoutListener(this.decorViewLayoutListener); 
    OnLifecycleCallBack onLifecycleCallBack = this.onLifecycleCallBack;
    if (onLifecycleCallBack != null)
      onLifecycleCallBack.onDismiss(); 
    this.onSafeInsetsChangeListener = null;
    super.onDetachedFromWindow();
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    ((InputMethodManager)getContext().getSystemService("input_method")).hideSoftInputFromWindow(getWindowToken(), 2);
    return super.onTouchEvent(paramMotionEvent);
  }
  
  public void paddingView(WindowInsets paramWindowInsets) {
    WindowInsets windowInsets = paramWindowInsets;
    if (paramWindowInsets == null)
      if (BaseDialog.publicWindowInsets() != null) {
        windowInsets = BaseDialog.publicWindowInsets();
      } else {
        return;
      }  
    paddingView(windowInsets.getSystemWindowInsetLeft(), windowInsets.getSystemWindowInsetTop(), windowInsets.getSystemWindowInsetRight(), windowInsets.getSystemWindowInsetBottom());
  }
  
  public boolean performClick() {
    return !isEnabled() ? false : super.performClick();
  }
  
  public boolean requestFocus(int paramInt, Rect paramRect) {
    if (paramInt == 130) {
      WeakReference<View> weakReference = this.requestFocusView;
      if (weakReference != null && weakReference.get() != null)
        return ((View)this.requestFocusView.get()).requestFocus(); 
    } 
    return super.requestFocus(paramInt, paramRect);
  }
  
  public DialogXBaseRelativeLayout setAutoUnsafePlacePadding(boolean paramBoolean) {
    this.autoUnsafePlacePadding = paramBoolean;
    if (!paramBoolean)
      setPadding(0, 0, 0, 0); 
    return this;
  }
  
  public void setBackground(Drawable paramDrawable) {
    paramDrawable.setAlpha((int)(this.nowBkgAlphaValue * 255.0F));
    super.setBackground(paramDrawable);
  }
  
  public void setBackgroundColor(int paramInt) {
    setBackground((Drawable)new ColorDrawable(paramInt));
  }
  
  public DialogXBaseRelativeLayout setBkgAlpha(float paramFloat) {
    this.nowBkgAlphaValue = paramFloat;
    if (getBackground() != null)
      getBackground().mutate().setAlpha((int)(paramFloat * 255.0F)); 
    return this;
  }
  
  public DialogXBaseRelativeLayout setInterceptBack(boolean paramBoolean) {
    this.interceptBack = paramBoolean;
    return this;
  }
  
  public DialogXBaseRelativeLayout setOnBackPressedListener(PrivateBackPressedListener paramPrivateBackPressedListener) {
    this.onBackPressedListener = paramPrivateBackPressedListener;
    return this;
  }
  
  public DialogXBaseRelativeLayout setOnLifecycleCallBack(OnLifecycleCallBack paramOnLifecycleCallBack) {
    this.onLifecycleCallBack = paramOnLifecycleCallBack;
    return this;
  }
  
  public DialogXBaseRelativeLayout setOnSafeInsetsChangeListener(OnSafeInsetsChangeListener paramOnSafeInsetsChangeListener) {
    this.onSafeInsetsChangeListener = paramOnSafeInsetsChangeListener;
    return this;
  }
  
  public DialogXBaseRelativeLayout setParentDialog(BaseDialog paramBaseDialog) {
    this.parentDialog = paramBaseDialog;
    if (paramBaseDialog.getDialogImplMode() != DialogX.IMPL_MODE.VIEW) {
      setFitsSystemWindows(true);
      paddingView(getRootWindowInsets());
    } 
    return this;
  }
  
  public void setVisibility(int paramInt) {
    if (paramInt == 8 && getAlpha() == 0.0F)
      setAlpha(0.01F); 
    super.setVisibility(paramInt);
  }
  
  public static abstract class OnLifecycleCallBack {
    public abstract void onDismiss();
    
    public void onShow() {}
  }
  
  public static interface PrivateBackPressedListener {
    boolean onBackPressed();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\views\DialogXBaseRelativeLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */