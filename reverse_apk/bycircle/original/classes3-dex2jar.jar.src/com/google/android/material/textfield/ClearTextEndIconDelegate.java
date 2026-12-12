package com.google.android.material.textfield;

import android.animation.Animator;
import android.animation.AnimatorListenerAdapter;
import android.animation.AnimatorSet;
import android.animation.TimeInterpolator;
import android.animation.ValueAnimator;
import android.text.Editable;
import android.view.View;
import android.widget.EditText;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.motion.MotionUtils;

class ClearTextEndIconDelegate extends EndIconDelegate {
  private static final float ANIMATION_SCALE_FROM_VALUE = 0.8F;
  
  private static final int DEFAULT_ANIMATION_FADE_DURATION = 100;
  
  private static final int DEFAULT_ANIMATION_SCALE_DURATION = 150;
  
  private final int animationFadeDuration;
  
  private final TimeInterpolator animationFadeInterpolator;
  
  private final int animationScaleDuration;
  
  private final TimeInterpolator animationScaleInterpolator;
  
  private EditText editText;
  
  private AnimatorSet iconInAnim;
  
  private ValueAnimator iconOutAnim;
  
  private final View.OnFocusChangeListener onFocusChangeListener = new ClearTextEndIconDelegate$$ExternalSyntheticLambda1(this);
  
  private final View.OnClickListener onIconClickListener = new ClearTextEndIconDelegate$$ExternalSyntheticLambda0(this);
  
  ClearTextEndIconDelegate(EndCompoundLayout paramEndCompoundLayout) {
    super(paramEndCompoundLayout);
    this.animationFadeDuration = MotionUtils.resolveThemeDuration(paramEndCompoundLayout.getContext(), R.attr.motionDurationShort3, 100);
    this.animationScaleDuration = MotionUtils.resolveThemeDuration(paramEndCompoundLayout.getContext(), R.attr.motionDurationShort3, 150);
    this.animationFadeInterpolator = MotionUtils.resolveThemeInterpolator(paramEndCompoundLayout.getContext(), R.attr.motionEasingLinearInterpolator, AnimationUtils.LINEAR_INTERPOLATOR);
    this.animationScaleInterpolator = MotionUtils.resolveThemeInterpolator(paramEndCompoundLayout.getContext(), R.attr.motionEasingEmphasizedInterpolator, AnimationUtils.LINEAR_OUT_SLOW_IN_INTERPOLATOR);
  }
  
  private void animateIcon(boolean paramBoolean) {
    boolean bool;
    if (this.endLayout.isEndIconVisible() == paramBoolean) {
      bool = true;
    } else {
      bool = false;
    } 
    if (paramBoolean && !this.iconInAnim.isRunning()) {
      this.iconOutAnim.cancel();
      this.iconInAnim.start();
      if (bool)
        this.iconInAnim.end(); 
    } else if (!paramBoolean) {
      this.iconInAnim.cancel();
      this.iconOutAnim.start();
      if (bool)
        this.iconOutAnim.end(); 
    } 
  }
  
  private ValueAnimator getAlphaAnimator(float... paramVarArgs) {
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(paramVarArgs);
    valueAnimator.setInterpolator(this.animationFadeInterpolator);
    valueAnimator.setDuration(this.animationFadeDuration);
    valueAnimator.addUpdateListener(new ClearTextEndIconDelegate$$ExternalSyntheticLambda2(this));
    return valueAnimator;
  }
  
  private ValueAnimator getScaleAnimator() {
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.8F, 1.0F });
    valueAnimator.setInterpolator(this.animationScaleInterpolator);
    valueAnimator.setDuration(this.animationScaleDuration);
    valueAnimator.addUpdateListener(new ClearTextEndIconDelegate$$ExternalSyntheticLambda4(this));
    return valueAnimator;
  }
  
  private void initAnimators() {
    ValueAnimator valueAnimator1 = getScaleAnimator();
    ValueAnimator valueAnimator2 = getAlphaAnimator(new float[] { 0.0F, 1.0F });
    AnimatorSet animatorSet = new AnimatorSet();
    this.iconInAnim = animatorSet;
    animatorSet.playTogether(new Animator[] { (Animator)valueAnimator1, (Animator)valueAnimator2 });
    this.iconInAnim.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final ClearTextEndIconDelegate this$0;
          
          public void onAnimationStart(Animator param1Animator) {
            ClearTextEndIconDelegate.this.endLayout.setEndIconVisible(true);
          }
        });
    valueAnimator1 = getAlphaAnimator(new float[] { 1.0F, 0.0F });
    this.iconOutAnim = valueAnimator1;
    valueAnimator1.addListener((Animator.AnimatorListener)new AnimatorListenerAdapter() {
          final ClearTextEndIconDelegate this$0;
          
          public void onAnimationEnd(Animator param1Animator) {
            ClearTextEndIconDelegate.this.endLayout.setEndIconVisible(false);
          }
        });
  }
  
  private boolean shouldBeVisible() {
    boolean bool;
    EditText editText = this.editText;
    if (editText != null && (editText.hasFocus() || this.endIconView.hasFocus()) && this.editText.getText().length() > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  void afterEditTextChanged(Editable paramEditable) {
    if (this.endLayout.getSuffixText() != null)
      return; 
    animateIcon(shouldBeVisible());
  }
  
  int getIconContentDescriptionResId() {
    return R.string.clear_text_end_icon_content_description;
  }
  
  int getIconDrawableResId() {
    return R.drawable.mtrl_ic_cancel;
  }
  
  View.OnFocusChangeListener getOnEditTextFocusChangeListener() {
    return this.onFocusChangeListener;
  }
  
  View.OnClickListener getOnIconClickListener() {
    return this.onIconClickListener;
  }
  
  View.OnFocusChangeListener getOnIconViewFocusChangeListener() {
    return this.onFocusChangeListener;
  }
  
  public void onEditTextAttached(EditText paramEditText) {
    this.editText = paramEditText;
    this.textInputLayout.setEndIconVisible(shouldBeVisible());
  }
  
  void onSuffixVisibilityChanged(boolean paramBoolean) {
    if (this.endLayout.getSuffixText() == null)
      return; 
    animateIcon(paramBoolean);
  }
  
  void setUp() {
    initAnimators();
  }
  
  void tearDown() {
    EditText editText = this.editText;
    if (editText != null)
      editText.post(new ClearTextEndIconDelegate$$ExternalSyntheticLambda3(this)); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\textfield\ClearTextEndIconDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */