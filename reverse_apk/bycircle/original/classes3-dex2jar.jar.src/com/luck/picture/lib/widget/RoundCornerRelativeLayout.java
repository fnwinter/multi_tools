package com.luck.picture.lib.widget;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Path;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.widget.RelativeLayout;
import com.luck.picture.lib.R;

public class RoundCornerRelativeLayout extends RelativeLayout {
  private final float cornerSize;
  
  private final boolean isBottomNormal;
  
  private final boolean isTopNormal;
  
  private final RectF mRect = new RectF();
  
  private final Path path;
  
  public RoundCornerRelativeLayout(Context paramContext) {
    this(paramContext, null);
  }
  
  public RoundCornerRelativeLayout(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public RoundCornerRelativeLayout(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    TypedArray typedArray = paramContext.getTheme().obtainStyledAttributes(paramAttributeSet, R.styleable.PictureRoundCornerRelativeLayout, paramInt, 0);
    this.cornerSize = typedArray.getDimension(R.styleable.PictureRoundCornerRelativeLayout_psCorners, 0.0F);
    this.isTopNormal = typedArray.getBoolean(R.styleable.PictureRoundCornerRelativeLayout_psTopNormal, false);
    this.isBottomNormal = typedArray.getBoolean(R.styleable.PictureRoundCornerRelativeLayout_psBottomNormal, false);
    typedArray.recycle();
    this.path = new Path();
  }
  
  protected void dispatchDraw(Canvas paramCanvas) {
    paramCanvas.save();
    paramCanvas.clipPath(this.path);
    super.dispatchDraw(paramCanvas);
    paramCanvas.restore();
  }
  
  protected void onSizeChanged(int paramInt1, int paramInt2, int paramInt3, int paramInt4) {
    super.onSizeChanged(paramInt1, paramInt2, paramInt3, paramInt4);
    this.path.reset();
    this.mRect.right = paramInt1;
    this.mRect.bottom = paramInt2;
    boolean bool = this.isTopNormal;
    if (!bool && !this.isBottomNormal) {
      Path path = this.path;
      RectF rectF = this.mRect;
      float f = this.cornerSize;
      path.addRoundRect(rectF, f, f, Path.Direction.CW);
    } else {
      if (bool) {
        float f = this.cornerSize;
        Path path = this.path;
        RectF rectF = this.mRect;
        Path.Direction direction = Path.Direction.CW;
        path.addRoundRect(rectF, new float[] { 0.0F, 0.0F, 0.0F, 0.0F, f, f, f, f }, direction);
      } 
      if (this.isBottomNormal) {
        float f = this.cornerSize;
        Path path = this.path;
        RectF rectF = this.mRect;
        Path.Direction direction = Path.Direction.CW;
        path.addRoundRect(rectF, new float[] { f, f, f, f, 0.0F, 0.0F, 0.0F, 0.0F }, direction);
      } 
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\widget\RoundCornerRelativeLayout.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */