package com.google.android.material.sidesheet;

import android.content.Context;
import android.content.res.TypedArray;
import android.os.Bundle;
import android.util.TypedValue;
import android.view.Gravity;
import android.view.View;
import android.view.ViewGroup;
import android.view.Window;
import android.widget.FrameLayout;
import androidx.appcompat.app.AppCompatDialog;
import androidx.coordinatorlayout.widget.CoordinatorLayout;
import androidx.core.view.AccessibilityDelegateCompat;
import androidx.core.view.ViewCompat;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import com.google.android.material.R;
import com.google.android.material.motion.MaterialBackOrchestrator;

abstract class SheetDialog<C extends SheetCallback> extends AppCompatDialog {
  private static final int COORDINATOR_LAYOUT_ID = R.id.coordinator;
  
  private static final int TOUCH_OUTSIDE_ID = R.id.touch_outside;
  
  private MaterialBackOrchestrator backOrchestrator;
  
  private Sheet<C> behavior;
  
  boolean cancelable = true;
  
  private boolean canceledOnTouchOutside = true;
  
  private boolean canceledOnTouchOutsideSet;
  
  private FrameLayout container;
  
  boolean dismissWithAnimation;
  
  private FrameLayout sheet;
  
  SheetDialog(Context paramContext, int paramInt1, int paramInt2, int paramInt3) {
    super(paramContext, getThemeResId(paramContext, paramInt1, paramInt2, paramInt3));
    supportRequestWindowFeature(1);
  }
  
  private void ensureContainerAndBehavior() {
    if (this.container == null) {
      FrameLayout frameLayout = (FrameLayout)View.inflate(getContext(), getLayoutResId(), null);
      this.container = frameLayout;
      frameLayout = (FrameLayout)frameLayout.findViewById(getDialogId());
      this.sheet = frameLayout;
      Sheet<C> sheet = getBehaviorFromSheet(frameLayout);
      this.behavior = sheet;
      addSheetCancelOnHideCallback(sheet);
      this.backOrchestrator = new MaterialBackOrchestrator(this.behavior, (View)this.sheet);
    } 
  }
  
  private FrameLayout getContainer() {
    if (this.container == null)
      ensureContainerAndBehavior(); 
    return this.container;
  }
  
  private FrameLayout getSheet() {
    if (this.sheet == null)
      ensureContainerAndBehavior(); 
    return this.sheet;
  }
  
  private static int getThemeResId(Context paramContext, int paramInt1, int paramInt2, int paramInt3) {
    int i = paramInt1;
    if (paramInt1 == 0) {
      TypedValue typedValue = new TypedValue();
      if (paramContext.getTheme().resolveAttribute(paramInt2, typedValue, true)) {
        i = typedValue.resourceId;
      } else {
        i = paramInt3;
      } 
    } 
    return i;
  }
  
  private void maybeUpdateWindowAnimationsBasedOnLayoutDirection() {
    Window window = getWindow();
    if (window != null) {
      FrameLayout frameLayout = this.sheet;
      if (frameLayout != null && frameLayout.getLayoutParams() instanceof CoordinatorLayout.LayoutParams) {
        int i;
        if (Gravity.getAbsoluteGravity(((CoordinatorLayout.LayoutParams)this.sheet.getLayoutParams()).gravity, this.sheet.getLayoutDirection()) == 3) {
          i = R.style.Animation_Material3_SideSheetDialog_Left;
        } else {
          i = R.style.Animation_Material3_SideSheetDialog_Right;
        } 
        window.setWindowAnimations(i);
      } 
    } 
  }
  
  private boolean shouldWindowCloseOnTouchOutside() {
    if (!this.canceledOnTouchOutsideSet) {
      TypedArray typedArray = getContext().obtainStyledAttributes(new int[] { 16843611 });
      this.canceledOnTouchOutside = typedArray.getBoolean(0, true);
      typedArray.recycle();
      this.canceledOnTouchOutsideSet = true;
    } 
    return this.canceledOnTouchOutside;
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
  
  private View wrapInSheet(int paramInt, View paramView, ViewGroup.LayoutParams paramLayoutParams) {
    ensureContainerAndBehavior();
    CoordinatorLayout coordinatorLayout = (CoordinatorLayout)getContainer().findViewById(COORDINATOR_LAYOUT_ID);
    View view = paramView;
    if (paramInt != 0) {
      view = paramView;
      if (paramView == null)
        view = getLayoutInflater().inflate(paramInt, (ViewGroup)coordinatorLayout, false); 
    } 
    FrameLayout frameLayout = getSheet();
    frameLayout.removeAllViews();
    if (paramLayoutParams == null) {
      frameLayout.addView(view);
    } else {
      frameLayout.addView(view, paramLayoutParams);
    } 
    coordinatorLayout.findViewById(TOUCH_OUTSIDE_ID).setOnClickListener(new SheetDialog$$ExternalSyntheticLambda0(this));
    ViewCompat.setAccessibilityDelegate((View)getSheet(), new AccessibilityDelegateCompat() {
          final SheetDialog this$0;
          
          public void onInitializeAccessibilityNodeInfo(View param1View, AccessibilityNodeInfoCompat param1AccessibilityNodeInfoCompat) {
            super.onInitializeAccessibilityNodeInfo(param1View, param1AccessibilityNodeInfoCompat);
            if (SheetDialog.this.cancelable) {
              param1AccessibilityNodeInfoCompat.addAction(1048576);
              param1AccessibilityNodeInfoCompat.setDismissable(true);
            } else {
              param1AccessibilityNodeInfoCompat.setDismissable(false);
            } 
          }
          
          public boolean performAccessibilityAction(View param1View, int param1Int, Bundle param1Bundle) {
            if (param1Int == 1048576 && SheetDialog.this.cancelable) {
              SheetDialog.this.cancel();
              return true;
            } 
            return super.performAccessibilityAction(param1View, param1Int, param1Bundle);
          }
        });
    return (View)this.container;
  }
  
  abstract void addSheetCancelOnHideCallback(Sheet<C> paramSheet);
  
  public void cancel() {
    Sheet<C> sheet = getBehavior();
    if (!this.dismissWithAnimation || sheet.getState() == 5) {
      super.cancel();
      return;
    } 
    sheet.setState(5);
  }
  
  Sheet<C> getBehavior() {
    if (this.behavior == null)
      ensureContainerAndBehavior(); 
    return this.behavior;
  }
  
  abstract Sheet<C> getBehaviorFromSheet(FrameLayout paramFrameLayout);
  
  abstract int getDialogId();
  
  abstract int getLayoutResId();
  
  abstract int getStateOnStart();
  
  public boolean isDismissWithSheetAnimationEnabled() {
    return this.dismissWithAnimation;
  }
  
  public void onAttachedToWindow() {
    super.onAttachedToWindow();
    maybeUpdateWindowAnimationsBasedOnLayoutDirection();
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
    super.onDetachedFromWindow();
    MaterialBackOrchestrator materialBackOrchestrator = this.backOrchestrator;
    if (materialBackOrchestrator != null)
      materialBackOrchestrator.stopListeningForBackCallbacks(); 
  }
  
  protected void onStart() {
    super.onStart();
    Sheet<C> sheet = this.behavior;
    if (sheet != null && sheet.getState() == 5)
      this.behavior.setState(getStateOnStart()); 
  }
  
  public void setCancelable(boolean paramBoolean) {
    super.setCancelable(paramBoolean);
    if (this.cancelable != paramBoolean)
      this.cancelable = paramBoolean; 
    if (getWindow() != null)
      updateListeningForBackCallbacks(); 
  }
  
  public void setCanceledOnTouchOutside(boolean paramBoolean) {
    super.setCanceledOnTouchOutside(paramBoolean);
    if (paramBoolean && !this.cancelable)
      this.cancelable = true; 
    this.canceledOnTouchOutside = paramBoolean;
    this.canceledOnTouchOutsideSet = true;
  }
  
  public void setContentView(int paramInt) {
    super.setContentView(wrapInSheet(paramInt, (View)null, (ViewGroup.LayoutParams)null));
  }
  
  public void setContentView(View paramView) {
    super.setContentView(wrapInSheet(0, paramView, (ViewGroup.LayoutParams)null));
  }
  
  public void setContentView(View paramView, ViewGroup.LayoutParams paramLayoutParams) {
    super.setContentView(wrapInSheet(0, paramView, paramLayoutParams));
  }
  
  public void setDismissWithSheetAnimationEnabled(boolean paramBoolean) {
    this.dismissWithAnimation = paramBoolean;
  }
  
  public void setSheetEdge(int paramInt) {
    FrameLayout frameLayout = this.sheet;
    if (frameLayout != null) {
      if (!frameLayout.isLaidOut()) {
        ViewGroup.LayoutParams layoutParams = this.sheet.getLayoutParams();
        if (layoutParams instanceof CoordinatorLayout.LayoutParams) {
          ((CoordinatorLayout.LayoutParams)layoutParams).gravity = paramInt;
          maybeUpdateWindowAnimationsBasedOnLayoutDirection();
        } 
        return;
      } 
      throw new IllegalStateException("Sheet view has been laid out; sheet edge cannot be changed once the sheet has been laid out.");
    } 
    throw new IllegalStateException("Sheet view reference is null; sheet edge cannot be changed if the sheet view is null.");
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\sidesheet\SheetDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */