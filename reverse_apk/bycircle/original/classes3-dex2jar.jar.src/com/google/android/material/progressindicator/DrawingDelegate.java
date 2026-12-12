package com.google.android.material.progressindicator;

import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.Rect;
import java.util.Arrays;

abstract class DrawingDelegate<S extends BaseProgressIndicatorSpec> {
  static final float WAVE_SMOOTHNESS = 0.48F;
  
  final PathMeasure activePathMeasure;
  
  final Path cachedActivePath;
  
  final Path displayedActivePath;
  
  S spec;
  
  final Matrix transform;
  
  public DrawingDelegate(S paramS) {
    Path path = new Path();
    this.cachedActivePath = path;
    this.displayedActivePath = new Path();
    this.activePathMeasure = new PathMeasure(path, false);
    this.spec = paramS;
    this.transform = new Matrix();
  }
  
  abstract void adjustCanvas(Canvas paramCanvas, Rect paramRect, float paramFloat, boolean paramBoolean1, boolean paramBoolean2);
  
  abstract void drawStopIndicator(Canvas paramCanvas, Paint paramPaint, int paramInt1, int paramInt2);
  
  abstract void fillIndicator(Canvas paramCanvas, Paint paramPaint, ActiveIndicator paramActiveIndicator, int paramInt);
  
  abstract void fillTrack(Canvas paramCanvas, Paint paramPaint, float paramFloat1, float paramFloat2, int paramInt1, int paramInt2, int paramInt3);
  
  abstract int getPreferredHeight();
  
  abstract int getPreferredWidth();
  
  abstract void invalidateCachedPaths();
  
  void validateSpecAndAdjustCanvas(Canvas paramCanvas, Rect paramRect, float paramFloat, boolean paramBoolean1, boolean paramBoolean2) {
    this.spec.validateSpec();
    adjustCanvas(paramCanvas, paramRect, paramFloat, paramBoolean1, paramBoolean2);
  }
  
  float vectorToCanvasRotation(float[] paramArrayOffloat) {
    return (float)Math.toDegrees(Math.atan2(paramArrayOffloat[1], paramArrayOffloat[0]));
  }
  
  protected static class ActiveIndicator {
    float amplitudeFraction = 1.0F;
    
    int color;
    
    float endFraction;
    
    int gapSize;
    
    boolean isDeterminate;
    
    float phaseFraction;
    
    float rotationDegree;
    
    float startFraction;
  }
  
  protected class PathPoint {
    float[] posVec;
    
    float[] tanVec;
    
    final DrawingDelegate this$0;
    
    final Matrix transform;
    
    public PathPoint() {
      this.posVec = new float[2];
      float[] arrayOfFloat = new float[2];
      this.tanVec = arrayOfFloat;
      arrayOfFloat[0] = 1.0F;
      this.transform = new Matrix();
    }
    
    public PathPoint(PathPoint param1PathPoint) {
      this(param1PathPoint.posVec, param1PathPoint.tanVec);
    }
    
    public PathPoint(float[] param1ArrayOffloat1, float[] param1ArrayOffloat2) {
      float[] arrayOfFloat = new float[2];
      this.posVec = arrayOfFloat;
      this.tanVec = new float[2];
      System.arraycopy(param1ArrayOffloat1, 0, arrayOfFloat, 0, 2);
      System.arraycopy(param1ArrayOffloat2, 0, this.tanVec, 0, 2);
      this.transform = new Matrix();
    }
    
    float distance(PathPoint param1PathPoint) {
      float[] arrayOfFloat1 = param1PathPoint.posVec;
      float f = arrayOfFloat1[0];
      float[] arrayOfFloat2 = this.posVec;
      return (float)Math.hypot((f - arrayOfFloat2[0]), (arrayOfFloat1[1] - arrayOfFloat2[1]));
    }
    
    void moveAcross(float param1Float) {
      float[] arrayOfFloat = this.tanVec;
      float f = (float)(Math.atan2(arrayOfFloat[1], arrayOfFloat[0]) + 1.5707963267948966D);
      arrayOfFloat = this.posVec;
      double d1 = arrayOfFloat[0];
      double d2 = param1Float;
      double d3 = f;
      arrayOfFloat[0] = (float)(d1 + Math.cos(d3) * d2);
      arrayOfFloat = this.posVec;
      arrayOfFloat[1] = (float)(arrayOfFloat[1] + d2 * Math.sin(d3));
    }
    
    void moveAlong(float param1Float) {
      float[] arrayOfFloat = this.tanVec;
      float f = (float)Math.atan2(arrayOfFloat[1], arrayOfFloat[0]);
      arrayOfFloat = this.posVec;
      double d3 = arrayOfFloat[0];
      double d1 = param1Float;
      double d2 = f;
      arrayOfFloat[0] = (float)(d3 + Math.cos(d2) * d1);
      arrayOfFloat = this.posVec;
      arrayOfFloat[1] = (float)(arrayOfFloat[1] + d1 * Math.sin(d2));
    }
    
    public void reset() {
      Arrays.fill(this.posVec, 0.0F);
      Arrays.fill(this.tanVec, 0.0F);
      this.tanVec[0] = 1.0F;
      this.transform.reset();
    }
    
    public void rotate(float param1Float) {
      this.transform.reset();
      this.transform.setRotate(param1Float);
      this.transform.mapPoints(this.posVec);
      this.transform.mapPoints(this.tanVec);
    }
    
    void scale(float param1Float1, float param1Float2) {
      float[] arrayOfFloat = this.posVec;
      arrayOfFloat[0] = arrayOfFloat[0] * param1Float1;
      arrayOfFloat[1] = arrayOfFloat[1] * param1Float2;
      arrayOfFloat = this.tanVec;
      arrayOfFloat[0] = arrayOfFloat[0] * param1Float1;
      arrayOfFloat[1] = arrayOfFloat[1] * param1Float2;
    }
    
    void translate(float param1Float1, float param1Float2) {
      float[] arrayOfFloat = this.posVec;
      arrayOfFloat[0] = arrayOfFloat[0] + param1Float1;
      arrayOfFloat[1] = arrayOfFloat[1] + param1Float2;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\DrawingDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */