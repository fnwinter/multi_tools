package com.google.android.material.textfield;

import android.content.Context;
import android.text.Editable;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.widget.EditText;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import com.google.android.material.internal.CheckableImageButton;

abstract class EndIconDelegate {
  final Context context;
  
  final CheckableImageButton endIconView;
  
  final EndCompoundLayout endLayout;
  
  final TextInputLayout textInputLayout;
  
  EndIconDelegate(EndCompoundLayout paramEndCompoundLayout) {
    this.textInputLayout = paramEndCompoundLayout.textInputLayout;
    this.endLayout = paramEndCompoundLayout;
    this.context = paramEndCompoundLayout.getContext();
    this.endIconView = paramEndCompoundLayout.getEndIconView();
  }
  
  void afterEditTextChanged(Editable paramEditable) {}
  
  void beforeEditTextChanged(CharSequence paramCharSequence, int paramInt1, int paramInt2, int paramInt3) {}
  
  int getIconContentDescriptionResId() {
    return 0;
  }
  
  int getIconDrawableResId() {
    return 0;
  }
  
  View.OnFocusChangeListener getOnEditTextFocusChangeListener() {
    return null;
  }
  
  View.OnClickListener getOnIconClickListener() {
    return null;
  }
  
  View.OnFocusChangeListener getOnIconViewFocusChangeListener() {
    return null;
  }
  
  AccessibilityManager.TouchExplorationStateChangeListener getTouchExplorationStateChangeListener() {
    return null;
  }
  
  boolean isBoxBackgroundModeSupported(int paramInt) {
    return true;
  }
  
  boolean isIconActivable() {
    return false;
  }
  
  boolean isIconActivated() {
    return false;
  }
  
  boolean isIconCheckable() {
    return false;
  }
  
  boolean isIconChecked() {
    return false;
  }
  
  void onEditTextAttached(EditText paramEditText) {}
  
  void onInitializeAccessibilityNodeInfo(View paramView, AccessibilityNodeInfoCompat paramAccessibilityNodeInfoCompat) {}
  
  void onPopulateAccessibilityEvent(View paramView, AccessibilityEvent paramAccessibilityEvent) {}
  
  void onSuffixVisibilityChanged(boolean paramBoolean) {}
  
  final void refreshIconState() {
    this.endLayout.refreshIconState(false);
  }
  
  void setUp() {}
  
  boolean shouldTintIconOnError() {
    return false;
  }
  
  void tearDown() {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\textfield\EndIconDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */