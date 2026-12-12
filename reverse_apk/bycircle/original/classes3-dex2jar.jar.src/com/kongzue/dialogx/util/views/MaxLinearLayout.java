package com.kongzue.dialogx.util.views;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.LinearLayout;
import com.kongzue.dialogx.R;

public class MaxLinearLayout extends LinearLayout {
  private int maxHeight;
  
  private int maxWidth;
  
  private int minHeight;
  
  private int minWidth;
  
  private int preWidth = -1;
  
  public MaxLinearLayout(Context paramContext) {
    super(paramContext);
    init(paramContext, (AttributeSet)null);
  }
  
  public MaxLinearLayout(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init(paramContext, paramAttributeSet);
  }
  
  public MaxLinearLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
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
  }
  
  public int dip2px(float paramFloat) {
    return (int)(paramFloat * (getResources().getDisplayMetrics()).density + 0.5F);
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int m = View.MeasureSpec.getMode(paramInt2);
    int k = View.MeasureSpec.getMode(paramInt1);
    paramInt2 = View.MeasureSpec.getSize(paramInt2);
    int i = View.MeasureSpec.getSize(paramInt1);
    if (this.preWidth == -1 && i != 0)
      this.preWidth = i; 
    int j = this.maxHeight;
    paramInt1 = paramInt2;
    if (j > 0)
      paramInt1 = Math.max(paramInt2, j); 
    j = this.maxWidth;
    paramInt2 = i;
    if (j > 0)
      paramInt2 = Math.max(i, j); 
    View view1 = findViewWithTag("blurView");
    View view2 = findViewWithoutTag("blurView");
    if (view2 != null) {
      if (view2.getMeasuredWidth() == 0) {
        n = getMeasuredWidth();
      } else {
        n = view2.getMeasuredWidth();
      } 
      if (view2.getMeasuredHeight() == 0) {
        j = getMeasuredHeight();
      } else {
        j = view2.getMeasuredHeight();
      } 
      int i1 = this.minWidth;
      i = n;
      if (n < i1)
        i = i1; 
      i1 = this.minHeight;
      int n = j;
      if (j < i1)
        n = i1; 
      if (view1 != null) {
        if (m == 1073741824)
          n = paramInt1; 
        if (k == 1073741824)
          i = paramInt2; 
        ViewGroup.LayoutParams layoutParams = view1.getLayoutParams();
        layoutParams.width = i;
        layoutParams.height = n;
        view1.setLayoutParams(layoutParams);
      } 
    } else if (view1 != null) {
      ViewGroup.LayoutParams layoutParams = view1.getLayoutParams();
      layoutParams.width = getMeasuredWidth();
      layoutParams.height = getMeasuredHeight();
      view1.setLayoutParams(layoutParams);
    } 
    paramInt1 = View.MeasureSpec.makeMeasureSpec(paramInt1, m);
    super.onMeasure(View.MeasureSpec.makeMeasureSpec(paramInt2, k), paramInt1);
  }
  
  public MaxLinearLayout setMaxHeight(int paramInt) {
    this.maxHeight = paramInt;
    return this;
  }
  
  public MaxLinearLayout setMaxWidth(int paramInt) {
    this.maxWidth = paramInt;
    return this;
  }
  
  public void setMinimumHeight(int paramInt) {
    this.minHeight = paramInt;
    super.setMinimumHeight(paramInt);
  }
  
  public void setMinimumWidth(int paramInt) {
    this.minWidth = paramInt;
    super.setMinimumWidth(paramInt);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\views\MaxLinearLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */