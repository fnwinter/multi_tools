package com.google.android.material.textfield;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.graphics.drawable.Drawable;
import android.os.SystemClock;
import android.text.Editable;
import android.view.MotionEvent;
import android.view.View;
import android.view.accessibility.AccessibilityEvent;
import android.view.accessibility.AccessibilityManager;
import android.widget.AutoCompleteTextView;
import android.widget.EditText;
import android.widget.Spinner;
import androidx.core.view.accessibility.AccessibilityNodeInfoCompat;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.internal.CheckableImageButton;
import com.google.android.material.motion.MotionUtils;

class DropdownMenuEndIconDelegate extends EndIconDelegate {
  private static final int DEFAULT_ANIMATION_FADE_IN_DURATION = 67;
  
  private static final int DEFAULT_ANIMATION_FADE_OUT_DURATION = 50;
  
  private AccessibilityManager accessibilityManager;
  
  private final int animationFadeInDuration;
  
  private final TimeInterpolator animationFadeInterpolator;
  
  private final int animationFadeOutDuration;
  
  private AutoCompleteTextView autoCompleteTextView;
  
  private long dropdownPopupActivatedAt = Long.MAX_VALUE;
  
  private boolean dropdownPopupDirty;
  
  private boolean editTextHasFocus;
  
  private ValueAnimator fadeInAnim;
  
  private ValueAnimator fadeOutAnim;
  
  private boolean isEndIconChecked;
  
  private final View.OnFocusChangeListener onEditTextFocusChangeListener = new DropdownMenuEndIconDelegate$$ExternalSyntheticLambda4(this);
  
  private final View.OnClickListener onIconClickListener = new DropdownMenuEndIconDelegate$$ExternalSyntheticLambda3(this);
  
  private final AccessibilityManager.TouchExplorationStateChangeListener touchExplorationStateChangeListener = new DropdownMenuEndIconDelegate$$ExternalSyntheticLambda5(this);
  
  DropdownMenuEndIconDelegate(EndCompoundLayout paramEndCompoundLayout) {
    super(paramEndCompoundLayout);
    this.animationFadeInDuration = MotionUtils.resolveThemeDuration(paramEndCompoundLayout.getContext(), R.attr.motionDurationShort3, 67);
    this.animationFadeOutDuration = MotionUtils.resolveThemeDuration(paramEndCompoundLayout.getContext(), R.attr.motionDurationShort3, 50);
    this.animationFadeInterpolator = MotionUtils.resolveThemeInterpolator(paramEndCompoundLayout.getContext(), R.attr.motionEasingLinearInterpolator, AnimationUtils.LINEAR_INTERPOLATOR);
  }
  
  private static AutoCompleteTextView castAutoCompleteTextViewOrThrow(EditText paramEditText) {
    if (paramEditText instanceof AutoCompleteTextView)
      return (AutoCompleteTextView)paramEditText; 
    throw new RuntimeException("EditText needs to be an AutoCompleteTextView if an Exposed Dropdown Menu is being used.");
  }
  
  private ValueAnimator getAlphaAnimator(int paramInt, float... paramVarArgs) {
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(paramVarArgs);
    valueAnimator.setInterpolator(this.animationFadeInterpolator);
    valueAnimator.setDuration(paramInt);
    valueAnimator.addUpdateListener(new DropdownMenuEndIconDelegate$$ExternalSyntheticLambda0(this));
    return valueAnimator;
  }
  
  private void initAnimators() {
    this.fadeInAnim = getAlphaAnimator(this.animationFadeInDuration, new float[] { 0.0F, 1.0F });
    ValueAnimator valueAnimator = getAlphaAnimator(this.animationFadeOutDuration, new float[] { 1.0F, 0.0F });
    this.fadeOutAnim = valueAnimator;
    valueAnimator.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final DropdownMenuEndIconDelegate this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            DropdownMenuEndIconDelegate.this.refreshIconState();
            DropdownMenuEndIconDelegate.this.fadeInAnim.start();
          }
        });
  }
  
  private boolean isDropdownPopupActive() {
    long l = SystemClock.uptimeMillis() - this.dropdownPopupActivatedAt;
    return (l < 0L || l > 300L);
  }
  
  private void setEndIconChecked(boolean paramBoolean) {
    if (this.isEndIconChecked != paramBoolean) {
      this.isEndIconChecked = paramBoolean;
      this.fadeInAnim.cancel();
      this.fadeOutAnim.start();
    } 
  }
  
  private void setUpDropdownShowHideBehavior() {
    this.autoCompleteTextView.setOnTouchListener(new DropdownMenuEndIconDelegate$$ExternalSyntheticLambda1(this));
    this.autoCompleteTextView.setOnDismissListener(new DropdownMenuEndIconDelegate$$ExternalSyntheticLambda2(this));
    this.autoCompleteTextView.setThreshold(0);
  }
  
  private void showHideDropdown() {
    if (this.autoCompleteTextView == null)
      return; 
    if (isDropdownPopupActive())
      this.dropdownPopupDirty = false; 
    if (!this.dropdownPopupDirty) {
      setEndIconChecked(this.isEndIconChecked ^ true);
      if (this.isEndIconChecked) {
        this.autoCompleteTextView.requestFocus();
        this.autoCompleteTextView.showDropDown();
      } else {
        this.autoCompleteTextView.dismissDropDown();
      } 
    } else {
      this.dropdownPopupDirty = false;
    } 
  }
  
  private void updateDropdownPopupDirty() {
    this.dropdownPopupDirty = true;
    this.dropdownPopupActivatedAt = SystemClock.uptimeMillis();
  }
  
  public void afterEditTextChanged(Editable paramEditable) {
    if (this.accessibilityManager.isTouchExplorationEnabled() && EditTextUtils.isEditable((EditText)this.autoCompleteTextView) && !this.endIconView.hasFocus())
      this.autoCompleteTextView.dismissDropDown(); 
    this.autoCompleteTextView.post(new DropdownMenuEndIconDelegate$$ExternalSyntheticLambda6(this));
  }
  
  int getIconContentDescriptionResId() {
    return R.string.exposed_dropdown_menu_content_description;
  }
  
  int getIconDrawableResId() {
    return R.drawable.mtrl_dropdown_arrow;
  }
  
  View.OnFocusChangeListener getOnEditTextFocusChangeListener() {
    return this.onEditTextFocusChangeListener;
  }
  
  View.OnClickListener getOnIconClickListener() {
    return this.onIconClickListener;
  }
  
  public AccessibilityManager.TouchExplorationStateChangeListener getTouchExplorationStateChangeListener() {
    return this.touchExplorationStateChangeListener;
  }
  
  boolean isBoxBackgroundModeSupported(int paramInt) {
    boolean bool;
    if (paramInt != 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  boolean isIconActivable() {
    return true;
  }
  
  boolean isIconActivated() {
    return this.editTextHasFocus;
  }
  
  boolean isIconCheckable() {
    return true;
  }
  
  boolean isIconChecked() {
    return this.isEndIconChecked;
  }
  
  public void onEditTextAttached(EditText paramEditText) {
    this.autoCompleteTextView = castAutoCompleteTextViewOrThrow(paramEditText);
    setUpDropdownShowHideBehavior();
    this.textInputLayout.setErrorIconDrawable((Drawable)null);
    if (!EditTextUtils.isEditable(paramEditText) && this.accessibilityManager.isTouchExplorationEnabled())
      this.endIconView.setImportantForAccessibility(2); 
    this.textInputLayout.setEndIconVisible(true);
  }
  
  public void onInitializeAccessibilityNodeInfo(View paramView, AccessibilityNodeInfoCompat paramAccessibilityNodeInfoCompat) {
    if (!EditTextUtils.isEditable((EditText)this.autoCompleteTextView))
      paramAccessibilityNodeInfoCompat.setClassName(Spinner.class.getName()); 
    if (paramAccessibilityNodeInfoCompat.isShowingHintText())
      paramAccessibilityNodeInfoCompat.setHintText(null); 
  }
  
  public void onPopulateAccessibilityEvent(View paramView, AccessibilityEvent paramAccessibilityEvent) {
    if (this.accessibilityManager.isEnabled() && !EditTextUtils.isEditable((EditText)this.autoCompleteTextView)) {
      boolean bool;
      if ((paramAccessibilityEvent.getEventType() == 32768 || paramAccessibilityEvent.getEventType() == 8) && this.isEndIconChecked && !this.autoCompleteTextView.isPopupShowing()) {
        bool = true;
      } else {
        bool = false;
      } 
      if (paramAccessibilityEvent.getEventType() == 1 || bool) {
        showHideDropdown();
        updateDropdownPopupDirty();
      } 
    } 
  }
  
  void setUp() {
    initAnimators();
    this.accessibilityManager = (AccessibilityManager)this.context.getSystemService("accessibility");
  }
  
  boolean shouldTintIconOnError() {
    return true;
  }
  
  void tearDown() {
    AutoCompleteTextView autoCompleteTextView = this.autoCompleteTextView;
    if (autoCompleteTextView != null) {
      autoCompleteTextView.setOnTouchListener(null);
      this.autoCompleteTextView.setOnDismissListener(null);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\textfield\DropdownMenuEndIconDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */