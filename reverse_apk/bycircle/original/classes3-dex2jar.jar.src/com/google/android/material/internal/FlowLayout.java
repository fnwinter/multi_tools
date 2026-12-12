package com.google.android.material.internal;

import android.content.Context;
import android.content.res.TypedArray;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import com.google.android.material.R;

public class FlowLayout extends ViewGroup {
  private int itemSpacing;
  
  private int lineSpacing;
  
  private int rowCount;
  
  private boolean singleLine = false;
  
  public FlowLayout(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public FlowLayout(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public FlowLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    loadFromAttributes(paramContext, paramAttributeSet);
  }
  
  public FlowLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
    loadFromAttributes(paramContext, paramAttributeSet);
  }
  
  private static int getMeasuredDimension(int paramInt1, int paramInt2, int paramInt3) {
    return (paramInt2 != Integer.MIN_VALUE) ? ((paramInt2 != 1073741824) ? paramInt3 : paramInt1) : Math.min(paramInt3, paramInt1);
  }
  
  private void loadFromAttributes(Context paramContext, AttributeSet paramAttributeSet) {
    TypedArray typedArray = paramContext.getTheme().obtainStyledAttributes(paramAttributeSet, R.styleable.FlowLayout, 0, 0);
    this.lineSpacing = typedArray.getDimensionPixelSize(R.styleable.FlowLayout_lineSpacing, 0);
    this.itemSpacing = typedArray.getDimensionPixelSize(R.styleable.FlowLayout_horizontalItemSpacing, 0);
    typedArray.recycle();
  }
  
  protected int getItemSpacing() {
    return this.itemSpacing;
  }
  
  protected int getLineSpacing() {
    return this.lineSpacing;
  }
  
  protected int getRowCount() {
    return this.rowCount;
  }
  
  public int getRowIndex(View paramView) {
    Object object = paramView.getTag(R.id.row_index_key);
    return !(object instanceof Integer) ? -1 : ((Integer)object).intValue();
  }
  
  public boolean isSingleLine() {
    return this.singleLine;
  }
  
  protected void onLayout(boolean paramBoolean, int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    boolean bool;
    int j;
    if (getChildCount() == 0) {
      this.rowCount = 0;
      return;
    } 
    this.rowCount = 1;
    if (getLayoutDirection() == 1) {
      bool = true;
    } else {
      bool = false;
    } 
    if (bool) {
      paramInt2 = getPaddingRight();
    } else {
      paramInt2 = getPaddingLeft();
    } 
    if (bool) {
      j = getPaddingLeft();
    } else {
      j = getPaddingRight();
    } 
    int k = getPaddingTop();
    byte b = 0;
    paramInt4 = paramInt2;
    int i = k;
    while (b < getChildCount()) {
      View view = getChildAt(b);
      if (view.getVisibility() == 8) {
        view.setTag(R.id.row_index_key, Integer.valueOf(-1));
      } else {
        byte b1;
        byte b2;
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
          ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)layoutParams;
          b1 = marginLayoutParams.getMarginStart();
          b2 = marginLayoutParams.getMarginEnd();
        } else {
          b2 = 0;
          b1 = 0;
        } 
        int i2 = paramInt4 + b1 + view.getMeasuredWidth();
        int i3 = paramInt3 - paramInt1;
        int m = i;
        int i1 = paramInt4;
        int n = i2;
        if (!this.singleLine) {
          m = i;
          i1 = paramInt4;
          n = i2;
          if (i2 > i3 - j) {
            n = paramInt2 + b1 + view.getMeasuredWidth();
            m = k + this.lineSpacing;
            this.rowCount++;
            i1 = paramInt2;
          } 
        } 
        view.setTag(R.id.row_index_key, Integer.valueOf(this.rowCount - 1));
        k = view.getMeasuredHeight() + m;
        if (bool) {
          view.layout(i3 - n, m, i3 - i1 - b1, k);
        } else {
          view.layout(i1 + b1, m, n, k);
        } 
        paramInt4 = i1 + b1 + b2 + view.getMeasuredWidth() + this.itemSpacing;
        i = m;
      } 
      b++;
    } 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int m;
    int i1 = View.MeasureSpec.getSize(paramInt1);
    int i4 = View.MeasureSpec.getMode(paramInt1);
    int i3 = View.MeasureSpec.getSize(paramInt2);
    int i2 = View.MeasureSpec.getMode(paramInt2);
    if (i4 == Integer.MIN_VALUE || i4 == 1073741824) {
      m = i1;
    } else {
      m = Integer.MAX_VALUE;
    } 
    int k = getPaddingLeft();
    int n = getPaddingTop();
    int i5 = getPaddingRight();
    int j = n;
    byte b = 0;
    int i = 0;
    while (b < getChildCount()) {
      View view = getChildAt(b);
      if (view.getVisibility() != 8) {
        byte b1;
        measureChild(view, paramInt1, paramInt2);
        ViewGroup.LayoutParams layoutParams = view.getLayoutParams();
        if (layoutParams instanceof ViewGroup.MarginLayoutParams) {
          ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)layoutParams;
          i6 = marginLayoutParams.leftMargin;
          b1 = marginLayoutParams.rightMargin;
        } else {
          i6 = 0;
          b1 = 0;
        } 
        if (k + i6 + view.getMeasuredWidth() > m - i5 && !isSingleLine()) {
          k = getPaddingLeft();
          j = this.lineSpacing + n;
          n = k;
        } else {
          n = k;
        } 
        int i7 = n + i6 + view.getMeasuredWidth();
        int i8 = view.getMeasuredHeight();
        k = i;
        if (i7 > i)
          k = i7; 
        int i6 = n + i6 + b1 + view.getMeasuredWidth() + this.itemSpacing;
        i = k;
        if (b == getChildCount() - 1)
          i = k + b1; 
        n = j + i8;
        k = i6;
      } 
      b++;
    } 
    paramInt1 = getPaddingRight();
    paramInt2 = getPaddingBottom();
    setMeasuredDimension(getMeasuredDimension(i1, i4, i + paramInt1), getMeasuredDimension(i3, i2, n + paramInt2));
  }
  
  protected void setItemSpacing(int paramInt) {
    this.itemSpacing = paramInt;
  }
  
  protected void setLineSpacing(int paramInt) {
    this.lineSpacing = paramInt;
  }
  
  public void setSingleLine(boolean paramBoolean) {
    this.singleLine = paramBoolean;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\FlowLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */