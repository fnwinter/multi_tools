package com.kongzue.dialogx.util.views;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewGroup;
import android.widget.RelativeLayout;
import android.widget.ScrollView;
import com.kongzue.dialogx.DialogX;
import com.kongzue.dialogx.R;

public class MaxRelativeLayout extends RelativeLayout {
  private ScrollView childScrollView;
  
  private View contentView;
  
  private float endAnimValue = 0.0F;
  
  private boolean interceptTouch = true;
  
  private boolean lockWidth;
  
  private int maxHeight;
  
  private int maxWidth;
  
  private int minHeight;
  
  private int minWidth;
  
  int navBarHeight;
  
  Paint navBarPaint;
  
  private View.OnTouchListener onTouchListener;
  
  private OnYChanged onYChangedListener;
  
  private int preWidth = -1;
  
  boolean reInterceptTouch;
  
  private float startAnimValue = 0.0F;
  
  public MaxRelativeLayout(Context paramContext) {
    super(paramContext);
    init(paramContext, (AttributeSet)null);
  }
  
  public MaxRelativeLayout(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init(paramContext, paramAttributeSet);
  }
  
  public MaxRelativeLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init(paramContext, paramAttributeSet);
  }
  
  private View findViewWithoutTag(String paramString) {
    for (byte b = 0; b < getChildCount(); b++) {
      if (!paramString.equals(getChildAt(b).getTag()))
        return getChildAt(b); 
    } 
    return null;
  }
  
  private void init(Context paramContext, AttributeSet paramAttributeSet) {
    if (paramAttributeSet != null) {
      TypedArray typedArray = paramContext.obtainStyledAttributes(paramAttributeSet, R.styleable.DialogXMaxLayout);
      this.maxWidth = typedArray.getDimensionPixelSize(R.styleable.DialogXMaxLayout_maxLayoutWidth, 0);
      this.maxHeight = typedArray.getDimensionPixelSize(R.styleable.DialogXMaxLayout_maxLayoutHeight, 0);
      this.minWidth = typedArray.getDimensionPixelSize(R.styleable.DialogXMaxLayout_minLayoutWidth, 0);
      this.minHeight = typedArray.getDimensionPixelSize(R.styleable.DialogXMaxLayout_minLayoutHeight, 0);
      this.lockWidth = typedArray.getBoolean(R.styleable.DialogXMaxLayout_lockWidth, false);
      this.interceptTouch = typedArray.getBoolean(R.styleable.DialogXMaxLayout_interceptTouch, true);
      typedArray.recycle();
    } 
    int j = this.minWidth;
    int i = j;
    if (j == 0)
      i = getMinimumWidth(); 
    this.minWidth = i;
    j = this.minHeight;
    i = j;
    if (j == 0)
      i = getMinimumHeight(); 
    this.minHeight = i;
    if (!isInEditMode())
      animate().setUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            final MaxRelativeLayout this$0;
            
            public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
              float f = ((Float)param1ValueAnimator.getAnimatedValue()).floatValue();
              long l = (long)(MaxRelativeLayout.this.startAnimValue + (MaxRelativeLayout.this.endAnimValue - MaxRelativeLayout.this.startAnimValue) * f);
              if (MaxRelativeLayout.this.onYChangedListener != null)
                MaxRelativeLayout.this.onYChangedListener.y((float)l); 
            }
          }); 
  }
  
  public int dip2px(float paramFloat) {
    return (int)(paramFloat * (getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  public boolean dispatchTouchEvent(MotionEvent paramMotionEvent) {
    View.OnTouchListener onTouchListener = this.onTouchListener;
    if (onTouchListener != null)
      this.reInterceptTouch = onTouchListener.onTouch((View)this, paramMotionEvent); 
    return super.dispatchTouchEvent(paramMotionEvent);
  }
  
  public OnYChanged getOnYChanged() {
    return this.onYChangedListener;
  }
  
  @Deprecated
  public boolean isChildScrollViewCanScroll() {
    ScrollView scrollView = this.childScrollView;
    boolean bool2 = false;
    if (scrollView == null)
      return false; 
    if (!scrollView.isEnabled())
      return false; 
    View view = this.childScrollView.getChildAt(0);
    boolean bool1 = bool2;
    if (view != null) {
      int i = view.getHeight();
      bool1 = bool2;
      if (this.childScrollView.getHeight() < i)
        bool1 = true; 
    } 
    return bool1;
  }
  
  public boolean isLockWidth() {
    return this.lockWidth;
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    if (this.navBarHeight != 0 && DialogX.bottomDialogNavbarColor != 0) {
      if (this.navBarPaint == null) {
        Paint paint = new Paint();
        this.navBarPaint = paint;
        paint.setColor(DialogX.bottomDialogNavbarColor);
      } 
      paramCanvas.drawRect(0.0F, (getHeight() - this.navBarHeight), getWidth(), getHeight(), this.navBarPaint);
    } 
  }
  
  public boolean onInterceptTouchEvent(MotionEvent paramMotionEvent) {
    return this.reInterceptTouch;
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int m = View.MeasureSpec.getMode(paramInt2);
    int k = View.MeasureSpec.getMode(paramInt1);
    paramInt2 = View.MeasureSpec.getSize(paramInt2);
    int i = View.MeasureSpec.getSize(paramInt1);
    if (this.preWidth == -1 && i != 0)
      this.preWidth = i; 
    if (this.lockWidth)
      this.maxWidth = Math.min(this.maxWidth, Math.min(i, this.preWidth)); 
    int j = this.maxHeight;
    paramInt1 = paramInt2;
    if (paramInt2 > j) {
      paramInt1 = paramInt2;
      if (j != 0)
        paramInt1 = j; 
    } 
    j = this.maxWidth;
    paramInt2 = i;
    if (i > j) {
      paramInt2 = i;
      if (j != 0)
        paramInt2 = j; 
    } 
    View view3 = findViewWithTag("blurView");
    View view2 = this.contentView;
    View view1 = view2;
    if (view2 == null)
      view1 = findViewWithoutTag("blurView"); 
    if (view1 != null) {
      if (view1.getMeasuredWidth() == 0) {
        n = getMeasuredWidth();
      } else {
        n = view1.getMeasuredWidth();
      } 
      if (view1.getMeasuredHeight() == 0) {
        j = getMeasuredHeight();
      } else {
        j = view1.getMeasuredHeight();
      } 
      int i1 = this.minWidth;
      i = n;
      if (n < i1)
        i = i1; 
      i1 = this.minHeight;
      int n = j;
      if (j < i1)
        n = i1; 
      if (view3 != null) {
        if (m == 1073741824)
          n = paramInt1; 
        if (k == 1073741824)
          i = paramInt2; 
        RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams)view3.getLayoutParams();
        layoutParams.width = i;
        layoutParams.height = n;
        view3.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
      } 
    } else if (view3 != null) {
      RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams)view3.getLayoutParams();
      layoutParams.width = getMeasuredWidth();
      layoutParams.height = getMeasuredHeight();
      view3.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    } 
    paramInt1 = View.MeasureSpec.makeMeasureSpec(paramInt1, m);
    super.onMeasure(View.MeasureSpec.makeMeasureSpec(paramInt2, k), paramInt1);
    this.childScrollView = (ScrollView)findViewById(R.id.scrollView);
  }
  
  public void setContentView(View paramView) {
    this.contentView = paramView;
  }
  
  public MaxRelativeLayout setLockWidth(boolean paramBoolean) {
    this.lockWidth = paramBoolean;
    return this;
  }
  
  public MaxRelativeLayout setMaxHeight(int paramInt) {
    this.maxHeight = paramInt;
    return this;
  }
  
  public MaxRelativeLayout setMaxWidth(int paramInt) {
    if (paramInt > 0)
      this.maxWidth = paramInt; 
    return this;
  }
  
  public void setNavBarHeight(int paramInt) {
    this.navBarHeight = paramInt;
    invalidate();
  }
  
  public void setOnTouchListener(View.OnTouchListener paramOnTouchListener) {
    this.onTouchListener = paramOnTouchListener;
  }
  
  public MaxRelativeLayout setOnYChanged(OnYChanged paramOnYChanged) {
    this.onYChangedListener = paramOnYChanged;
    return this;
  }
  
  public void setTranslationY(float paramFloat) {
    super.setTranslationY(paramFloat);
    OnYChanged onYChanged = this.onYChangedListener;
    if (onYChanged != null)
      onYChanged.y(paramFloat); 
  }
  
  public void setY(float paramFloat) {
    super.setY(paramFloat);
  }
  
  public static interface OnYChanged {
    void y(float param1Float);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\views\MaxRelativeLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */