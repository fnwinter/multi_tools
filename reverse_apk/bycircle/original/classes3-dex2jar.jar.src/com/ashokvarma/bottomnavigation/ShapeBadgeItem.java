package com.ashokvarma.bottomnavigation;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;
import android.text.TextUtils;
import android.view.ViewGroup;
import androidx.core.content.ContextCompat;
import com.ashokvarma.bottomnavigation.utils.Utils;

public class ShapeBadgeItem extends BadgeItem<ShapeBadgeItem> {
  public static final int SHAPE_HEART = 2;
  
  public static final int SHAPE_OVAL = 0;
  
  public static final int SHAPE_RECTANGLE = 1;
  
  public static final int SHAPE_STAR_3_VERTICES = 3;
  
  public static final int SHAPE_STAR_4_VERTICES = 4;
  
  public static final int SHAPE_STAR_5_VERTICES = 5;
  
  public static final int SHAPE_STAR_6_VERTICES = 6;
  
  private Paint mCanvasPaint;
  
  private RectF mCanvasRect = new RectF();
  
  private int mEdgeMarginInPx;
  
  private int mHeightInPixels;
  
  private Path mPath = new Path();
  
  private int mShape = 5;
  
  private int mShapeColor = -65536;
  
  private String mShapeColorCode;
  
  private int mShapeColorResource;
  
  private int mWidthInPixels;
  
  public ShapeBadgeItem() {
    Paint paint = new Paint();
    this.mCanvasPaint = paint;
    paint.setColor(this.mShapeColor);
    this.mCanvasPaint.setAntiAlias(true);
    this.mCanvasPaint.setStyle(Paint.Style.FILL);
  }
  
  private void drawHeart(Canvas paramCanvas) {
    float f2 = (paramCanvas.getHeight() / 3);
    this.mPath.reset();
    this.mPath.moveTo((paramCanvas.getWidth() / 2), paramCanvas.getHeight());
    this.mPath.lineTo(f2 / 3.0F, 7.0F * f2 / 4.0F);
    Path path = this.mPath;
    float f1 = (paramCanvas.getWidth() / 2);
    f2 *= 2.0F;
    path.arcTo(new RectF(0.0F, 0.0F, f1, f2), -225.0F, 225.0F);
    this.mPath.arcTo(new RectF((paramCanvas.getWidth() / 2), 0.0F, paramCanvas.getWidth(), f2), -180.0F, 225.0F);
    this.mPath.close();
    paramCanvas.drawPath(this.mPath, this.mCanvasPaint);
  }
  
  private void drawStar(Canvas paramCanvas, int paramInt) {
    double d4 = 6.283185307179586D / paramInt;
    double d5 = d4 / 2.0D;
    double d3 = getStarAntiClockRotationOffset(paramInt);
    float f3 = paramCanvas.getWidth() / 2.0F;
    float f2 = paramCanvas.getHeight() / 2.0F;
    if (paramCanvas.getWidth() > paramCanvas.getHeight()) {
      f1 = paramCanvas.getHeight() * 0.5F;
      i = paramCanvas.getHeight();
    } else {
      f1 = paramCanvas.getWidth() * 0.5F;
      i = paramCanvas.getWidth();
    } 
    float f4 = i;
    this.mPath.reset();
    Path path = this.mPath;
    double d2 = f3;
    double d6 = f1;
    double d1 = 0.0D - d3;
    float f1 = (float)(d2 + Math.cos(d1) * d6);
    double d7 = f2;
    path.moveTo(f1, (float)(d7 + Math.sin(d1) * d6));
    path = this.mPath;
    d1 = (f4 * 0.25F);
    double d8 = 0.0D + d5 - d3;
    path.lineTo((float)(d2 + Math.cos(d8) * d1), (float)(Math.sin(d8) * d1 + d7));
    for (int i = 1; i < paramInt; i++) {
      path = this.mPath;
      double d = i * d4;
      d8 = d - d3;
      path.lineTo((float)(d2 + Math.cos(d8) * d6), (float)(d7 + Math.sin(d8) * d6));
      path = this.mPath;
      d8 = d + d5 - d3;
      path.lineTo((float)(d2 + d1 * Math.cos(d8)), (float)(Math.sin(d8) * d1 + d7));
    } 
    this.mPath.close();
    paramCanvas.drawPath(this.mPath, this.mCanvasPaint);
  }
  
  private int getShapeColor(Context paramContext) {
    int i = this.mShapeColorResource;
    return (i != 0) ? ContextCompat.getColor(paramContext, i) : (!TextUtils.isEmpty(this.mShapeColorCode) ? Color.parseColor(this.mShapeColorCode) : this.mShapeColor);
  }
  
  private double getStarAntiClockRotationOffset(int paramInt) {
    return (paramInt == 5) ? 0.3141592653589793D : ((paramInt == 6) ? 0.5235987755982988D : 0.0D);
  }
  
  private void refreshColor() {
    if (isWeakReferenceValid())
      this.mCanvasPaint.setColor(getShapeColor(((BadgeTextView)getTextView().get()).getContext())); 
    refreshDraw();
  }
  
  private void refreshDraw() {
    if (isWeakReferenceValid())
      ((BadgeTextView)getTextView().get()).recallOnDraw(); 
  }
  
  private void refreshMargin() {
    if (isWeakReferenceValid()) {
      ViewGroup.MarginLayoutParams marginLayoutParams = (ViewGroup.MarginLayoutParams)((BadgeTextView)getTextView().get()).getLayoutParams();
      marginLayoutParams.bottomMargin = this.mEdgeMarginInPx;
      marginLayoutParams.topMargin = this.mEdgeMarginInPx;
      marginLayoutParams.rightMargin = this.mEdgeMarginInPx;
      marginLayoutParams.leftMargin = this.mEdgeMarginInPx;
      ((BadgeTextView)getTextView().get()).setLayoutParams((ViewGroup.LayoutParams)marginLayoutParams);
    } 
  }
  
  void bindToBottomTabInternal(BottomNavigationTab paramBottomNavigationTab) {
    if (this.mHeightInPixels == 0)
      this.mHeightInPixels = Utils.dp2px(paramBottomNavigationTab.getContext(), 12.0F); 
    if (this.mWidthInPixels == 0)
      this.mWidthInPixels = Utils.dp2px(paramBottomNavigationTab.getContext(), 12.0F); 
    if (this.mEdgeMarginInPx == 0)
      this.mEdgeMarginInPx = Utils.dp2px(paramBottomNavigationTab.getContext(), 4.0F); 
    refreshMargin();
    refreshColor();
    paramBottomNavigationTab.badgeView.setShapeBadgeItem(this);
    paramBottomNavigationTab.badgeView.setDimens(this.mWidthInPixels, this.mHeightInPixels);
  }
  
  void draw(Canvas paramCanvas) {
    this.mCanvasRect.set(0.0F, 0.0F, paramCanvas.getWidth(), paramCanvas.getHeight());
    int i = this.mShape;
    if (i == 1) {
      paramCanvas.drawRect(this.mCanvasRect, this.mCanvasPaint);
    } else if (i == 0) {
      paramCanvas.drawOval(this.mCanvasRect, this.mCanvasPaint);
    } else {
      if (i == 3 || i == 4 || i == 5 || i == 6) {
        drawStar(paramCanvas, i);
        return;
      } 
      if (i == 2)
        drawHeart(paramCanvas); 
    } 
  }
  
  ShapeBadgeItem getSubInstance() {
    return this;
  }
  
  public ShapeBadgeItem setEdgeMarginInDp(Context paramContext, int paramInt) {
    this.mEdgeMarginInPx = Utils.dp2px(paramContext, paramInt);
    refreshMargin();
    return this;
  }
  
  public ShapeBadgeItem setEdgeMarginInPixels(int paramInt) {
    this.mEdgeMarginInPx = paramInt;
    refreshMargin();
    return this;
  }
  
  public ShapeBadgeItem setShape(int paramInt) {
    this.mShape = paramInt;
    refreshDraw();
    return this;
  }
  
  public ShapeBadgeItem setShapeColor(int paramInt) {
    this.mShapeColor = paramInt;
    refreshColor();
    return this;
  }
  
  public ShapeBadgeItem setShapeColor(String paramString) {
    this.mShapeColorCode = paramString;
    refreshColor();
    return this;
  }
  
  public ShapeBadgeItem setShapeColorResource(int paramInt) {
    this.mShapeColorResource = paramInt;
    refreshColor();
    return this;
  }
  
  public ShapeBadgeItem setSizeInDp(Context paramContext, int paramInt1, int paramInt2) {
    this.mHeightInPixels = Utils.dp2px(paramContext, paramInt1);
    this.mWidthInPixels = Utils.dp2px(paramContext, paramInt2);
    if (isWeakReferenceValid())
      ((BadgeTextView)getTextView().get()).setDimens(this.mWidthInPixels, this.mHeightInPixels); 
    return this;
  }
  
  public ShapeBadgeItem setSizeInPixels(int paramInt1, int paramInt2) {
    this.mHeightInPixels = paramInt1;
    this.mWidthInPixels = paramInt2;
    if (isWeakReferenceValid())
      ((BadgeTextView)getTextView().get()).setDimens(this.mWidthInPixels, this.mHeightInPixels); 
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigation\ShapeBadgeItem.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */