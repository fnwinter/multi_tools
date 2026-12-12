package com.ashokvarma.bottomnavigation;

import android.content.Context;
import android.graphics.Canvas;
import android.util.AttributeSet;
import android.view.View;
import androidx.appcompat.widget.AppCompatTextView;

class BadgeTextView extends AppCompatTextView {
  private boolean mAreDimensOverridden;
  
  private int mDesiredHeight = 100;
  
  private int mDesiredWidth = 100;
  
  private ShapeBadgeItem mShapeBadgeItem;
  
  public BadgeTextView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public BadgeTextView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public BadgeTextView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  private void init() {}
  
  void clearPrevious() {
    this.mAreDimensOverridden = false;
    this.mShapeBadgeItem = null;
  }
  
  protected void onDraw(Canvas paramCanvas) {
    super.onDraw(paramCanvas);
    ShapeBadgeItem shapeBadgeItem = this.mShapeBadgeItem;
    if (shapeBadgeItem != null)
      shapeBadgeItem.draw(paramCanvas); 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    if (this.mAreDimensOverridden) {
      int j = View.MeasureSpec.getMode(paramInt1);
      paramInt1 = View.MeasureSpec.getSize(paramInt1);
      int i = View.MeasureSpec.getMode(paramInt2);
      paramInt2 = View.MeasureSpec.getSize(paramInt2);
      if (j != 1073741824)
        if (j == Integer.MIN_VALUE) {
          paramInt1 = Math.min(this.mDesiredWidth, paramInt1);
        } else {
          paramInt1 = this.mDesiredWidth;
        }  
      if (i != 1073741824)
        if (i == Integer.MIN_VALUE) {
          paramInt2 = Math.min(this.mDesiredHeight, paramInt2);
        } else {
          paramInt2 = this.mDesiredHeight;
        }  
      setMeasuredDimension(paramInt1, paramInt2);
    } else {
      super.onMeasure(paramInt1, paramInt2);
    } 
  }
  
  void recallOnDraw() {
    invalidate();
  }
  
  void setDimens(int paramInt1, int paramInt2) {
    this.mAreDimensOverridden = true;
    this.mDesiredWidth = paramInt1;
    this.mDesiredHeight = paramInt2;
    requestLayout();
  }
  
  void setShapeBadgeItem(ShapeBadgeItem paramShapeBadgeItem) {
    this.mShapeBadgeItem = paramShapeBadgeItem;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigation\BadgeTextView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */