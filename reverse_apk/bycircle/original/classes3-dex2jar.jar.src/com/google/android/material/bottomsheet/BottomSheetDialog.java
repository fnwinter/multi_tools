package com.google.android.material.bottomsheet;

import android.content.Context;
import android.content.DialogInterface;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Color;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import androidx.appcompat.app.AppCompatDialog;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.OnApplyWindowInsetsListener;
import androidx.core.view.ViewCompat;
import androidx.core.view.WindowCompat;
import androidx.core.view.WindowInsetsCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import com.google.android.material.R;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.internal.EdgeToEdgeUtils;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.motion.MaterialBackOrchestrator;
import com.google.android.material.shape.MaterialShapeDrawable;

public class BottomSheetDialog extends AppCompatDialog {
  private MaterialBackOrchestrator backOrchestrator;
  
  private BottomSheetBehavior<FrameLayout> behavior;
  
  private FrameLayout bottomSheet;
  
  private BottomSheetBehavior.BottomSheetCallback bottomSheetCallback = new BottomSheetBehavior.BottomSheetCallback() {
      final BottomSheetDialog this$0;
      
      public void onSlide(View param1View, float param1Float) {}
      
      public void onStateChanged(View param1View, int param1Int) {
        if (param1Int == 5)
          BottomSheetDialog.this.cancel(); 
      }
    };
  
  boolean cancelable = true;
  
  private boolean canceledOnTouchOutside = true;
  
  private boolean canceledOnTouchOutsideSet;
  
  private FrameLayout container;
  
  private CoordinatorLayout coordinator;
  
  boolean dismissWithAnimation;
  
  private EdgeToEdgeCallback edgeToEdgeCallback;
  
  private boolean edgeToEdgeEnabled;
  
  public BottomSheetDialog(Context paramContext) {
    this(paramContext, 0);
    initialize();
  }
  
  public BottomSheetDialog(Context paramContext, int paramInt) {
    super(paramContext, getThemeResId(paramContext, paramInt));
    supportRequestWindowFeature(1);
    initialize();
  }
  
  protected BottomSheetDialog(Context paramContext, boolean paramBoolean, DialogInterface.OnCancelListener paramOnCancelListener) {
    super(paramContext, paramBoolean, paramOnCancelListener);
    supportRequestWindowFeature(1);
    this.cancelable = paramBoolean;
    initialize();
  }
  
  private FrameLayout ensureContainerAndBehavior() {
    if (this.container == null) {
      FrameLayout frameLayout = (FrameLayout)View.inflate(getContext(), R.layout.design_bottom_sheet_dialog, null);
      this.container = frameLayout;
      this.coordinator = (CoordinatorLayout)frameLayout.findViewById(R.id.coordinator);
      frameLayout = (FrameLayout)this.container.findViewById(R.id.design_bottom_sheet);
      this.bottomSheet = frameLayout;
      BottomSheetBehavior<FrameLayout> bottomSheetBehavior = BottomSheetBehavior.from(frameLayout);
      this.behavior = bottomSheetBehavior;
      bottomSheetBehavior.addBottomSheetCallback(this.bottomSheetCallback);
      this.behavior.setHideable(this.cancelable);
      this.backOrchestrator = new MaterialBackOrchestrator(this.behavior, (View)this.bottomSheet);
    } 
    return this.container;
  }
  
  private static int getThemeResId(Context paramContext, int paramInt) {
    int i = paramInt;
    if (paramInt == 0) {
      TypedValue typedValue = new TypedValue();
      if (paramContext.getTheme().resolveAttribute(R.attr.bottomSheetDialogTheme, typedValue, true)) {
        i = typedValue.resourceId;
      } else {
        i = R.style.Theme_Design_Light_BottomSheetDialog;
      } 
    } 
    return i;
  }
  
  private void initialize() {
    TypedArray typedArray = getContext().getTheme().obtainStyledAttributes(new int[] { R.attr.enableEdgeToEdge });
    this.edgeToEdgeEnabled = typedArray.getBoolean(0, false);
    typedArray.recycle();
  }
  
  @Deprecated
  public static void setLightStatusBar(View paramView, boolean paramBoolean) {
    int i = paramView.getSystemUiVisibility();
    if (paramBoolean) {
      i |= 0x2000;
    } else {
      i &= 0xFFFFDFFF;
    } 
    paramView.setSystemUiVisibility(i);
  }
  
  private void updateListeningForBackCallbacks() {
    MaterialBackOrchestrator materialBackOrchestrator = this.backOrchestrator;
    if (materialBackOrchestrator == null)
      return; 
    if (this.cancelable) {
      materialBackOrchestrator.startListeningForBackCallbacks();
    } else {
      materialBackOrchestrator.stopListeningForBackCallbacks();
    } 
  }
  
  private View wrapInBottomSheet(int paramInt, View paramView, ViewGroup.LayoutParams paramLayoutParams) {
    ensureContainerAndBehavior();
    CoordinatorLayout coordinatorLayout = (CoordinatorLayout)this.container.findViewById(R.id.coordinator);
    View view = paramView;
    if (paramInt != 0) {
      view = paramView;
      if (paramView == null)
        view = getLayoutInflater().inflate(paramInt, (ViewGroup)coordinatorLayout, false); 
    } 
    if (this.edgeToEdgeEnabled)
      ViewCompat.setOnApplyWindowInsetsListener((View)this.container, new OnApplyWindowInsetsListener() {
            final BottomSheetDialog this$0;
            
            public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat) {
              if (BottomSheetDialog.this.edgeToEdgeCallback != null)
                BottomSheetDialog.this.behavior.removeBottomSheetCallback(BottomSheetDialog.this.edgeToEdgeCallback); 
              if (param1WindowInsetsCompat != null) {
                BottomSheetDialog.access$002(BottomSheetDialog.this, new BottomSheetDialog.EdgeToEdgeCallback((View)BottomSheetDialog.this.bottomSheet, param1WindowInsetsCompat));
                BottomSheetDialog.this.edgeToEdgeCallback.setWindow(BottomSheetDialog.this.getWindow());
                BottomSheetDialog.this.behavior.addBottomSheetCallback(BottomSheetDialog.this.edgeToEdgeCallback);
              } 
              return param1WindowInsetsCompat;
            }
          }); 
    this.bottomSheet.removeAllViews();
    if (paramLayoutParams == null) {
      this.bottomSheet.addView(view);
    } else {
      this.bottomSheet.addView(view, paramLayoutParams);
    } 
    coordinatorLayout.findViewById(R.id.touch_outside).setOnClickListener(new View.OnClickListener() {
          final BottomSheetDialog this$0;
          
          public void onClick(View param1View) {
            if (BottomSheetDialog.this.cancelable && BottomSheetDialog.this.isShowing() && BottomSheetDialog.this.shouldWindowCloseOnTouchOutside())
              BottomSheetDialog.this.cancel(); 
          }
        });
    ViewCompat.setAccessibilityDelegate((View)this.bottomSheet, new AccessibilityDelegateCompat() {
          final BottomSheetDialog this$0;
          
          public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
            if (BottomSheetDialog.this.cancelable) {
              param1AccessibilityNodeInfoCompat.addAction(1048576);
              param1AccessibilityNodeInfoCompat.setDismissable(true);
            } else {
              param1AccessibilityNodeInfoCompat.setDismissable(false);
            } 
          }
          
          public boolean performAccessibilityAction(View param1View, int param1Int, Bundle param1Bundle) {
            if (param1Int == 1048576 && BottomSheetDialog.this.cancelable) {
              BottomSheetDialog.this.cancel();
              return true;
            } 
            return super.performAccessibilityAction(param1View, param1Int, param1Bundle);
          }
        });
    this.bottomSheet.setOnTouchListener(new View.OnTouchListener() {
          final BottomSheetDialog this$0;
          
          public boolean onTouch(View param1View, MotionEvent param1MotionEvent) {
            return true;
          }
        });
    return (View)this.container;
  }
  
  public void cancel() {
    BottomSheetBehavior<FrameLayout> bottomSheetBehavior = getBehavior();
    if (!this.dismissWithAnimation || bottomSheetBehavior.getState() == 5) {
      super.cancel();
      return;
    } 
    bottomSheetBehavior.setState(5);
  }
  
  public BottomSheetBehavior<FrameLayout> getBehavior() {
    if (this.behavior == null)
      ensureContainerAndBehavior(); 
    return this.behavior;
  }
  
  public boolean getDismissWithAnimation() {
    return this.dismissWithAnimation;
  }
  
  public boolean getEdgeToEdgeEnabled() {
    return this.edgeToEdgeEnabled;
  }
  
  public void onAttachedToWindow() {
    super.onAttachedToWindow();
    Window window = getWindow();
    if (window != null) {
      boolean bool;
      if (this.edgeToEdgeEnabled && Color.alpha(window.getNavigationBarColor()) < 255) {
        bool = true;
      } else {
        bool = false;
      } 
      FrameLayout frameLayout = this.container;
      if (frameLayout != null)
        frameLayout.setFitsSystemWindows(bool ^ true); 
      CoordinatorLayout coordinatorLayout = this.coordinator;
      if (coordinatorLayout != null)
        coordinatorLayout.setFitsSystemWindows(bool ^ true); 
      WindowCompat.setDecorFitsSystemWindows(window, bool ^ true);
      EdgeToEdgeCallback edgeToEdgeCallback = this.edgeToEdgeCallback;
      if (edgeToEdgeCallback != null)
        edgeToEdgeCallback.setWindow(window); 
    } 
    updateListeningForBackCallbacks();
  }
  
  protected void onCreate(Bundle paramBundle) {
    super.onCreate(paramBundle);
    Window window = getWindow();
    if (window != null) {
      window.setStatusBarColor(0);
      window.addFlags(-2147483648);
      window.setLayout(-1, -1);
    } 
  }
  
  public void onDetachedFromWindow() {
    EdgeToEdgeCallback edgeToEdgeCallback = this.edgeToEdgeCallback;
    if (edgeToEdgeCallback != null)
      edgeToEdgeCallback.setWindow(null); 
    MaterialBackOrchestrator materialBackOrchestrator = this.backOrchestrator;
    if (materialBackOrchestrator != null)
      materialBackOrchestrator.stopListeningForBackCallbacks(); 
  }
  
  protected void onStart() {
    super.onStart();
    BottomSheetBehavior<FrameLayout> bottomSheetBehavior = this.behavior;
    if (bottomSheetBehavior != null && bottomSheetBehavior.getState() == 5)
      this.behavior.setState(4); 
  }
  
  void removeDefaultCallback() {
    this.behavior.removeBottomSheetCallback(this.bottomSheetCallback);
  }
  
  public void setCancelable(boolean paramBoolean) {
    super.setCancelable(paramBoolean);
    if (this.cancelable != paramBoolean) {
      this.cancelable = paramBoolean;
      BottomSheetBehavior<FrameLayout> bottomSheetBehavior = this.behavior;
      if (bottomSheetBehavior != null)
        bottomSheetBehavior.setHideable(paramBoolean); 
      if (getWindow() != null)
        updateListeningForBackCallbacks(); 
    } 
  }
  
  public void setCanceledOnTouchOutside(boolean paramBoolean) {
    super.setCanceledOnTouchOutside(paramBoolean);
    if (paramBoolean && !this.cancelable)
      this.cancelable = true; 
    this.canceledOnTouchOutside = paramBoolean;
    this.canceledOnTouchOutsideSet = true;
  }
  
  public void setContentView(int paramInt) {
    super.setContentView(wrapInBottomSheet(paramInt, (View)null, (ViewGroup.LayoutParams)null));
  }
  
  public void setContentView(View paramView) {
    super.setContentView(wrapInBottomSheet(0, paramView, (ViewGroup.LayoutParams)null));
  }
  
  public void setContentView(View paramView, ViewGroup.LayoutParams paramLayoutParams) {
    super.setContentView(wrapInBottomSheet(0, paramView, paramLayoutParams));
  }
  
  public void setDismissWithAnimation(boolean paramBoolean) {
    this.dismissWithAnimation = paramBoolean;
  }
  
  boolean shouldWindowCloseOnTouchOutside() {
    if (!this.canceledOnTouchOutsideSet) {
      TypedArray typedArray = getContext().obtainStyledAttributes(new int[] { 16843611 });
      this.canceledOnTouchOutside = typedArray.getBoolean(0, true);
      typedArray.recycle();
      this.canceledOnTouchOutsideSet = true;
    } 
    return this.canceledOnTouchOutside;
  }
  
  private static class EdgeToEdgeCallback extends BottomSheetBehavior.BottomSheetCallback {
    private final WindowInsetsCompat insetsCompat;
    
    private final Boolean lightBottomSheet;
    
    private boolean lightStatusBar;
    
    private Window window;
    
    private EdgeToEdgeCallback(View param1View, WindowInsetsCompat param1WindowInsetsCompat) {
      ColorStateList colorStateList;
      this.insetsCompat = param1WindowInsetsCompat;
      MaterialShapeDrawable materialShapeDrawable = BottomSheetBehavior.<View>from(param1View).getMaterialShapeDrawable();
      if (materialShapeDrawable != null) {
        colorStateList = materialShapeDrawable.getFillColor();
      } else {
        colorStateList = param1View.getBackgroundTintList();
      } 
      if (colorStateList != null) {
        this.lightBottomSheet = Boolean.valueOf(MaterialColors.isColorLight(colorStateList.getDefaultColor()));
      } else {
        Integer integer = ViewUtils.getBackgroundColor(param1View);
        if (integer != null) {
          this.lightBottomSheet = Boolean.valueOf(MaterialColors.isColorLight(integer.intValue()));
        } else {
          this.lightBottomSheet = null;
        } 
      } 
    }
    
    private void setPaddingForPosition(View param1View) {
      if (param1View.getTop() < this.insetsCompat.getSystemWindowInsetTop()) {
        Window window = this.window;
        if (window != null) {
          boolean bool;
          Boolean bool1 = this.lightBottomSheet;
          if (bool1 == null) {
            bool = this.lightStatusBar;
          } else {
            bool = bool1.booleanValue();
          } 
          EdgeToEdgeUtils.setLightStatusBar(window, bool);
        } 
        param1View.setPadding(param1View.getPaddingLeft(), this.insetsCompat.getSystemWindowInsetTop() - param1View.getTop(), param1View.getPaddingRight(), param1View.getPaddingBottom());
      } else if (param1View.getTop() != 0) {
        Window window = this.window;
        if (window != null)
          EdgeToEdgeUtils.setLightStatusBar(window, this.lightStatusBar); 
        param1View.setPadding(param1View.getPaddingLeft(), 0, param1View.getPaddingRight(), param1View.getPaddingBottom());
      } 
    }
    
    void onLayout(View param1View) {
      setPaddingForPosition(param1View);
    }
    
    public void onSlide(View param1View, float param1Float) {
      setPaddingForPosition(param1View);
    }
    
    public void onStateChanged(View param1View, int param1Int) {
      setPaddingForPosition(param1View);
    }
    
    void setWindow(Window param1Window) {
      if (this.window == param1Window)
        return; 
      this.window = param1Window;
      if (param1Window != null)
        this.lightStatusBar = WindowCompat.getInsetsController(param1Window, param1Window.getDecorView()).isAppearanceLightStatusBars(); 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\bottomsheet\BottomSheetDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */