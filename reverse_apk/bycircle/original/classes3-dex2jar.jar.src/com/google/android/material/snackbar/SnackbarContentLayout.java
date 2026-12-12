package com.google.android.material.snackbar;

import android.animation.TimeInterpolator;
import android.content.Context;
import android.text.Layout;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewPropertyAnimator;
import android.widget.Button;
import android.widget.LinearLayout;
import android.widget.TextView;
import com.google.android.material.R;
import com.google.android.material.animation.AnimationUtils;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.motion.MotionUtils;

public class SnackbarContentLayout extends LinearLayout implements ContentViewCallback {
  private Button actionView;
  
  private final TimeInterpolator contentInterpolator;
  
  private int maxInlineActionWidth;
  
  private TextView messageView;
  
  public SnackbarContentLayout(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public SnackbarContentLayout(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    this.contentInterpolator = MotionUtils.resolveThemeInterpolator(paramContext, R.attr.motionEasingEmphasizedInterpolator, AnimationUtils.FAST_OUT_SLOW_IN_INTERPOLATOR);
  }
  
  private static void updateTopBottomPadding(View paramView, int paramInt1, int paramInt2) {
    if (paramView.isPaddingRelative()) {
      paramView.setPaddingRelative(paramView.getPaddingStart(), paramInt1, paramView.getPaddingEnd(), paramInt2);
    } else {
      paramView.setPadding(paramView.getPaddingLeft(), paramInt1, paramView.getPaddingRight(), paramInt2);
    } 
  }
  
  private boolean updateViewsWithinLayout(int paramInt1, int paramInt2, int paramInt3) {
    boolean bool1;
    int i = getOrientation();
    boolean bool2 = true;
    if (paramInt1 != i) {
      setOrientation(paramInt1);
      bool1 = true;
    } else {
      bool1 = false;
    } 
    if (this.messageView.getPaddingTop() != paramInt2 || this.messageView.getPaddingBottom() != paramInt3) {
      updateTopBottomPadding((View)this.messageView, paramInt2, paramInt3);
      bool1 = bool2;
    } 
    return bool1;
  }
  
  public void animateContentIn(int paramInt1, int paramInt2) {
    this.messageView.setAlpha(0.0F);
    ViewPropertyAnimator viewPropertyAnimator = this.messageView.animate().alpha(1.0F);
    long l1 = paramInt2;
    viewPropertyAnimator = viewPropertyAnimator.setDuration(l1).setInterpolator(this.contentInterpolator);
    long l2 = paramInt1;
    viewPropertyAnimator.setStartDelay(l2).start();
    if (this.actionView.getVisibility() == 0) {
      this.actionView.setAlpha(0.0F);
      this.actionView.animate().alpha(1.0F).setDuration(l1).setInterpolator(this.contentInterpolator).setStartDelay(l2).start();
    } 
  }
  
  public void animateContentOut(int paramInt1, int paramInt2) {
    this.messageView.setAlpha(1.0F);
    ViewPropertyAnimator viewPropertyAnimator = this.messageView.animate().alpha(0.0F);
    long l1 = paramInt2;
    viewPropertyAnimator = viewPropertyAnimator.setDuration(l1).setInterpolator(this.contentInterpolator);
    long l2 = paramInt1;
    viewPropertyAnimator.setStartDelay(l2).start();
    if (this.actionView.getVisibility() == 0) {
      this.actionView.setAlpha(1.0F);
      this.actionView.animate().alpha(0.0F).setDuration(l1).setInterpolator(this.contentInterpolator).setStartDelay(l2).start();
    } 
  }
  
  public Button getActionView() {
    return this.actionView;
  }
  
  public TextView getMessageView() {
    return this.messageView;
  }
  
  protected void onFinishInflate() {
    super.onFinishInflate();
    this.messageView = (TextView)findViewById(R.id.snackbar_text);
    this.actionView = (Button)findViewById(R.id.snackbar_action);
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int i;
    super.onMeasure(paramInt1, paramInt2);
    if (getOrientation() == 1)
      return; 
    int j = getResources().getDimensionPixelSize(R.dimen.design_snackbar_padding_vertical_2lines);
    int k = getResources().getDimensionPixelSize(R.dimen.design_snackbar_padding_vertical);
    Layout layout = this.messageView.getLayout();
    if (layout != null && layout.getLineCount() > 1) {
      i = 1;
    } else {
      i = 0;
    } 
    if (i && this.maxInlineActionWidth > 0 && this.actionView.getMeasuredWidth() > this.maxInlineActionWidth) {
      if (updateViewsWithinLayout(1, j, j - k)) {
        super.onMeasure(paramInt1, paramInt2);
        return;
      } 
    } else {
      if (i) {
        i = j;
      } else {
        i = k;
      } 
      if (updateViewsWithinLayout(0, i, i)) {
        super.onMeasure(paramInt1, paramInt2);
        return;
      } 
    } 
  }
  
  public void setMaxInlineActionWidth(int paramInt) {
    this.maxInlineActionWidth = paramInt;
  }
  
  void updateActionTextColorAlphaIfNeeded(float paramFloat) {
    if (paramFloat != 1.0F) {
      int i = this.actionView.getCurrentTextColor();
      i = MaterialColors.layer(MaterialColors.getColor((View)this, R.attr.colorSurface), i, paramFloat);
      this.actionView.setTextColor(i);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\snackbar\SnackbarContentLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */