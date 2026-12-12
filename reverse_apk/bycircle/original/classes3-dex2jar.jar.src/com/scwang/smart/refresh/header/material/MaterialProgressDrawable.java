package com.scwang.smart.refresh.header.material;

import android.content.res.Resources;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Animatable;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.view.animation.Animation;
import android.view.animation.Interpolator;
import android.view.animation.LinearInterpolator;
import android.view.animation.Transformation;
import androidx.interpolator.view.animation.FastOutSlowInInterpolator;
import java.lang.annotation.Retention;
import java.lang.annotation.RetentionPolicy;
import java.util.ArrayList;
import java.util.List;

public class MaterialProgressDrawable extends Drawable implements Animatable {
  private static final int ANIMATION_DURATION = 1332;
  
  private static final byte ARROW_HEIGHT = 5;
  
  private static final byte ARROW_HEIGHT_LARGE = 6;
  
  private static final float ARROW_OFFSET_ANGLE = 5.0F;
  
  private static final byte ARROW_WIDTH = 10;
  
  private static final byte ARROW_WIDTH_LARGE = 12;
  
  private static final float CENTER_RADIUS = 8.75F;
  
  private static final float CENTER_RADIUS_LARGE = 12.5F;
  
  private static final byte CIRCLE_DIAMETER = 40;
  
  private static final byte CIRCLE_DIAMETER_LARGE = 56;
  
  private static final int[] COLORS;
  
  private static final float COLOR_START_DELAY_OFFSET = 0.75F;
  
  public static final byte DEFAULT = 1;
  
  private static final float END_TRIM_START_DELAY_OFFSET = 0.5F;
  
  private static final float FULL_ROTATION = 1080.0F;
  
  public static final byte LARGE = 0;
  
  private static final Interpolator LINEAR_INTERPOLATOR = (Interpolator)new LinearInterpolator();
  
  static final Interpolator MATERIAL_INTERPOLATOR = (Interpolator)new FastOutSlowInInterpolator();
  
  private static final float MAX_PROGRESS_ARC = 0.8F;
  
  private static final byte NUM_POINTS = 5;
  
  private static final float START_TRIM_DURATION_OFFSET = 0.5F;
  
  private static final float STROKE_WIDTH = 2.5F;
  
  private static final float STROKE_WIDTH_LARGE = 3.0F;
  
  private Animation mAnimation;
  
  private final List<Animation> mAnimators = new ArrayList<>();
  
  boolean mFinishing;
  
  private float mHeight;
  
  private View mParent;
  
  private final Ring mRing = new Ring();
  
  private float mRotation;
  
  float mRotationCount;
  
  private float mWidth;
  
  static {
    COLORS = new int[] { -16777216 };
  }
  
  public MaterialProgressDrawable(View paramView) {
    this.mParent = paramView;
    setColorSchemeColors(COLORS);
    updateSizes(1);
    setupAnimators();
  }
  
  private int evaluateColorChange(float paramFloat, int paramInt1, int paramInt2) {
    int k = paramInt1 >> 24 & 0xFF;
    int i = paramInt1 >> 16 & 0xFF;
    int j = paramInt1 >> 8 & 0xFF;
    paramInt1 &= 0xFF;
    return k + (int)(((paramInt2 >> 24 & 0xFF) - k) * paramFloat) << 24 | i + (int)(((paramInt2 >> 16 & 0xFF) - i) * paramFloat) << 16 | j + (int)(((paramInt2 >> 8 & 0xFF) - j) * paramFloat) << 8 | paramInt1 + (int)(paramFloat * ((paramInt2 & 0xFF) - paramInt1));
  }
  
  private void setSizeParameters(int paramInt1, int paramInt2, float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    float f = (Resources.getSystem().getDisplayMetrics()).density;
    this.mWidth = paramInt1 * f;
    this.mHeight = paramInt2 * f;
    this.mRing.setColorIndex(0);
    Paint paint = this.mRing.mPaint;
    paramFloat2 *= f;
    paint.setStrokeWidth(paramFloat2);
    this.mRing.mStrokeWidth = paramFloat2;
    this.mRing.mRingCenterRadius = (paramFloat1 * f);
    this.mRing.mArrowWidth = (int)(paramFloat3 * f);
    this.mRing.mArrowHeight = (int)(paramFloat4 * f);
    this.mRing.setInsets((int)this.mWidth, (int)this.mHeight);
    invalidateSelf();
  }
  
  private void setupAnimators() {
    final Ring ring = this.mRing;
    Animation animation = new Animation() {
        final MaterialProgressDrawable this$0;
        
        final MaterialProgressDrawable.Ring val$ring;
        
        public void applyTransformation(float param1Float, Transformation param1Transformation) {
          if (MaterialProgressDrawable.this.mFinishing) {
            MaterialProgressDrawable.this.applyFinishTranslation(param1Float, ring);
          } else {
            float f1 = MaterialProgressDrawable.this.getMinProgressArc(ring);
            float f2 = ring.mStartingEndTrim;
            float f4 = ring.mStartingStartTrim;
            float f3 = ring.mStartingRotation;
            MaterialProgressDrawable.this.updateRingColor(param1Float, ring);
            if (param1Float <= 0.5F) {
              float f = param1Float / 0.5F;
              ring.mStartTrim = f4 + (0.8F - f1) * MaterialProgressDrawable.MATERIAL_INTERPOLATOR.getInterpolation(f);
            } 
            if (param1Float > 0.5F) {
              float f = (param1Float - 0.5F) / 0.5F;
              ring.mEndTrim = f2 + (0.8F - f1) * MaterialProgressDrawable.MATERIAL_INTERPOLATOR.getInterpolation(f);
            } 
            MaterialProgressDrawable.this.setProgressRotation(f3 + 0.25F * param1Float);
            f1 = MaterialProgressDrawable.this.mRotationCount / 5.0F;
            MaterialProgressDrawable.this.setRotation(param1Float * 216.0F + f1 * 1080.0F);
          } 
        }
      };
    animation.setRepeatCount(-1);
    animation.setRepeatMode(1);
    animation.setInterpolator(LINEAR_INTERPOLATOR);
    animation.setAnimationListener(new Animation.AnimationListener() {
          final MaterialProgressDrawable this$0;
          
          final MaterialProgressDrawable.Ring val$ring;
          
          public void onAnimationEnd(Animation param1Animation) {}
          
          public void onAnimationRepeat(Animation param1Animation) {
            ring.storeOriginals();
            ring.goToNextColor();
            MaterialProgressDrawable.Ring ring = ring;
            ring.mStartTrim = ring.mEndTrim;
            if (MaterialProgressDrawable.this.mFinishing) {
              MaterialProgressDrawable.this.mFinishing = false;
              param1Animation.setDuration(1332L);
              MaterialProgressDrawable.this.showArrow(false);
            } else {
              MaterialProgressDrawable materialProgressDrawable = MaterialProgressDrawable.this;
              materialProgressDrawable.mRotationCount = (materialProgressDrawable.mRotationCount + 1.0F) % 5.0F;
            } 
          }
          
          public void onAnimationStart(Animation param1Animation) {
            MaterialProgressDrawable.this.mRotationCount = 0.0F;
          }
        });
    this.mAnimation = animation;
  }
  
  void applyFinishTranslation(float paramFloat, Ring paramRing) {
    updateRingColor(paramFloat, paramRing);
    float f1 = (float)(Math.floor((paramRing.mStartingRotation / 0.8F)) + 1.0D);
    float f2 = getMinProgressArc(paramRing);
    setStartEndTrim(paramRing.mStartingStartTrim + (paramRing.mStartingEndTrim - f2 - paramRing.mStartingStartTrim) * paramFloat, paramRing.mStartingEndTrim);
    setProgressRotation(paramRing.mStartingRotation + (f1 - paramRing.mStartingRotation) * paramFloat);
  }
  
  public void draw(Canvas paramCanvas) {
    Rect rect = getBounds();
    int i = paramCanvas.save();
    paramCanvas.rotate(this.mRotation, rect.exactCenterX(), rect.exactCenterY());
    this.mRing.draw(paramCanvas, rect);
    paramCanvas.restoreToCount(i);
  }
  
  public int getIntrinsicHeight() {
    return (int)this.mHeight;
  }
  
  public int getIntrinsicWidth() {
    return (int)this.mWidth;
  }
  
  float getMinProgressArc(Ring paramRing) {
    return (float)Math.toRadians(paramRing.mStrokeWidth / paramRing.mRingCenterRadius * 6.283185307179586D);
  }
  
  public int getOpacity() {
    return -3;
  }
  
  public boolean isRunning() {
    List<Animation> list = this.mAnimators;
    int i = list.size();
    for (byte b = 0; b < i; b++) {
      Animation animation = list.get(b);
      if (animation.hasStarted() && !animation.hasEnded())
        return true; 
    } 
    return false;
  }
  
  public void setAlpha(int paramInt) {}
  
  public void setArrowScale(float paramFloat) {
    if (this.mRing.mArrowScale != paramFloat) {
      this.mRing.mArrowScale = paramFloat;
      invalidateSelf();
    } 
  }
  
  public void setColorFilter(ColorFilter paramColorFilter) {
    this.mRing.mPaint.setColorFilter(paramColorFilter);
    invalidateSelf();
  }
  
  public void setColorSchemeColors(int... paramVarArgs) {
    this.mRing.mColors = paramVarArgs;
    this.mRing.setColorIndex(0);
  }
  
  public void setProgressRotation(float paramFloat) {
    this.mRing.mRotation = paramFloat;
    invalidateSelf();
  }
  
  void setRotation(float paramFloat) {
    this.mRotation = paramFloat;
    invalidateSelf();
  }
  
  public void setStartEndTrim(float paramFloat1, float paramFloat2) {
    this.mRing.mStartTrim = paramFloat1;
    this.mRing.mEndTrim = paramFloat2;
    invalidateSelf();
  }
  
  public void showArrow(boolean paramBoolean) {
    if (this.mRing.mShowArrow != paramBoolean) {
      this.mRing.mShowArrow = paramBoolean;
      invalidateSelf();
    } 
  }
  
  public void start() {
    this.mAnimation.reset();
    this.mRing.storeOriginals();
    if (this.mRing.mEndTrim != this.mRing.mStartTrim) {
      this.mFinishing = true;
      this.mAnimation.setDuration(666L);
      this.mParent.startAnimation(this.mAnimation);
    } else {
      this.mRing.setColorIndex(0);
      this.mRing.resetOriginals();
      this.mAnimation.setDuration(1332L);
      this.mParent.startAnimation(this.mAnimation);
    } 
  }
  
  public void stop() {
    this.mParent.clearAnimation();
    this.mRing.setColorIndex(0);
    this.mRing.resetOriginals();
    showArrow(false);
    setRotation(0.0F);
  }
  
  void updateRingColor(float paramFloat, Ring paramRing) {
    if (paramFloat > 0.75F)
      paramRing.mCurrentColor = evaluateColorChange((paramFloat - 0.75F) / 0.25F, paramRing.getStartingColor(), paramRing.getNextColor()); 
  }
  
  public void updateSizes(int paramInt) {
    if (paramInt == 0) {
      setSizeParameters(56, 56, 12.5F, 3.0F, 12.0F, 6.0F);
    } else {
      setSizeParameters(40, 40, 8.75F, 2.5F, 10.0F, 5.0F);
    } 
  }
  
  @Retention(RetentionPolicy.SOURCE)
  public static @interface ProgressDrawableSize {}
  
  private class Ring {
    Path mArrow;
    
    int mArrowHeight;
    
    final Paint mArrowPaint;
    
    float mArrowScale;
    
    int mArrowWidth;
    
    int mColorIndex;
    
    int[] mColors;
    
    int mCurrentColor;
    
    float mEndTrim;
    
    final Paint mPaint;
    
    double mRingCenterRadius;
    
    float mRotation;
    
    boolean mShowArrow;
    
    float mStartTrim;
    
    float mStartingEndTrim;
    
    float mStartingRotation;
    
    float mStartingStartTrim;
    
    float mStrokeInset;
    
    float mStrokeWidth;
    
    final RectF mTempBounds = new RectF();
    
    final MaterialProgressDrawable this$0;
    
    Ring() {
      Paint paint2 = new Paint();
      this.mPaint = paint2;
      Paint paint1 = new Paint();
      this.mArrowPaint = paint1;
      this.mStartTrim = 0.0F;
      this.mEndTrim = 0.0F;
      this.mRotation = 0.0F;
      this.mStrokeWidth = 5.0F;
      this.mStrokeInset = 2.5F;
      paint2.setStrokeCap(Paint.Cap.SQUARE);
      paint2.setAntiAlias(true);
      paint2.setStyle(Paint.Style.STROKE);
      paint1.setStyle(Paint.Style.FILL);
      paint1.setAntiAlias(true);
    }
    
    private void drawTriangle(Canvas param1Canvas, float param1Float1, float param1Float2, Rect param1Rect) {
      if (this.mShowArrow) {
        Path path = this.mArrow;
        if (path == null) {
          path = new Path();
          this.mArrow = path;
          path.setFillType(Path.FillType.EVEN_ODD);
        } else {
          path.reset();
        } 
        float f2 = ((int)this.mStrokeInset / 2);
        float f4 = this.mArrowScale;
        float f1 = (float)(this.mRingCenterRadius * Math.cos(0.0D) + param1Rect.exactCenterX());
        float f3 = (float)(this.mRingCenterRadius * Math.sin(0.0D) + param1Rect.exactCenterY());
        this.mArrow.moveTo(0.0F, 0.0F);
        this.mArrow.lineTo(this.mArrowWidth * this.mArrowScale, 0.0F);
        path = this.mArrow;
        float f5 = this.mArrowWidth;
        float f6 = this.mArrowScale;
        path.lineTo(f5 * f6 / 2.0F, this.mArrowHeight * f6);
        this.mArrow.offset(f1 - f2 * f4, f3);
        this.mArrow.close();
        this.mArrowPaint.setColor(this.mCurrentColor);
        param1Canvas.rotate(param1Float1 + param1Float2 - 5.0F, param1Rect.exactCenterX(), param1Rect.exactCenterY());
        param1Canvas.drawPath(this.mArrow, this.mArrowPaint);
      } 
    }
    
    private int getNextColorIndex() {
      return (this.mColorIndex + 1) % this.mColors.length;
    }
    
    public void draw(Canvas param1Canvas, Rect param1Rect) {
      RectF rectF = this.mTempBounds;
      rectF.set(param1Rect);
      float f1 = this.mStrokeInset;
      rectF.inset(f1, f1);
      float f2 = this.mStartTrim;
      f1 = this.mRotation;
      f2 = (f2 + f1) * 360.0F;
      f1 = (this.mEndTrim + f1) * 360.0F - f2;
      if (f1 != 0.0F) {
        this.mPaint.setColor(this.mCurrentColor);
        param1Canvas.drawArc(rectF, f2, f1, false, this.mPaint);
      } 
      drawTriangle(param1Canvas, f2, f1, param1Rect);
    }
    
    public int getNextColor() {
      return this.mColors[getNextColorIndex()];
    }
    
    public int getStartingColor() {
      return this.mColors[this.mColorIndex];
    }
    
    public void goToNextColor() {
      setColorIndex(getNextColorIndex());
    }
    
    public void resetOriginals() {
      this.mStartingStartTrim = 0.0F;
      this.mStartingEndTrim = 0.0F;
      this.mStartingRotation = 0.0F;
      this.mStartTrim = 0.0F;
      this.mEndTrim = 0.0F;
      this.mRotation = 0.0F;
    }
    
    public void setColorIndex(int param1Int) {
      this.mColorIndex = param1Int;
      this.mCurrentColor = this.mColors[param1Int];
    }
    
    public void setInsets(int param1Int1, int param1Int2) {
      float f = Math.min(param1Int1, param1Int2);
      double d = this.mRingCenterRadius;
      if (d <= 0.0D || f < 0.0F) {
        d = Math.ceil((this.mStrokeWidth / 2.0F));
      } else {
        d = (f / 2.0F) - d;
      } 
      this.mStrokeInset = (float)d;
    }
    
    public void storeOriginals() {
      this.mStartingStartTrim = this.mStartTrim;
      this.mStartingEndTrim = this.mEndTrim;
      this.mStartingRotation = this.mRotation;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\header\material\MaterialProgressDrawable.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */