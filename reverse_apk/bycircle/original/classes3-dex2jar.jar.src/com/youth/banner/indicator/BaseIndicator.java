package com.youth.banner.indicator;

import android.content.Context;
import android.graphics.Paint;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import com.youth.banner.config.IndicatorConfig;

public class BaseIndicator extends View implements Indicator {
  protected IndicatorConfig config = new IndicatorConfig();
  
  protected Paint mPaint;
  
  protected float offset;
  
  public BaseIndicator(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public BaseIndicator(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public BaseIndicator(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    Paint paint = new Paint();
    this.mPaint = paint;
    paint.setAntiAlias(true);
    this.mPaint.setColor(0);
    this.mPaint.setColor(this.config.getNormalColor());
  }
  
  public IndicatorConfig getIndicatorConfig() {
    return this.config;
  }
  
  public View getIndicatorView() {
    if (this.config.isAttachToBanner()) {
      FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-2, -2);
      int i = this.config.getGravity();
      if (i != 0) {
        if (i != 1) {
          if (i == 2)
            layoutParams.gravity = 8388693; 
        } else {
          layoutParams.gravity = 81;
        } 
      } else {
        layoutParams.gravity = 8388691;
      } 
      layoutParams.leftMargin = (this.config.getMargins()).leftMargin;
      layoutParams.rightMargin = (this.config.getMargins()).rightMargin;
      layoutParams.topMargin = (this.config.getMargins()).topMargin;
      layoutParams.bottomMargin = (this.config.getMargins()).bottomMargin;
      setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    } 
    return this;
  }
  
  public void onPageChanged(int paramInt1, int paramInt2) {
    this.config.setIndicatorSize(paramInt1);
    this.config.setCurrentPosition(paramInt2);
    requestLayout();
  }
  
  public void onPageScrollStateChanged(int paramInt) {}
  
  public void onPageScrolled(int paramInt1, float paramFloat, int paramInt2) {
    this.offset = paramFloat;
    invalidate();
  }
  
  public void onPageSelected(int paramInt) {
    this.config.setCurrentPosition(paramInt);
    invalidate();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banner\indicator\BaseIndicator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */