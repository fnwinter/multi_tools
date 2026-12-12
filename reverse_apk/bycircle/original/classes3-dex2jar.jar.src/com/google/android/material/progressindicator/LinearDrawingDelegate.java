package com.google.android.material.progressindicator;

import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.Pair;
import androidx.core.math.MathUtils;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.math.MathUtils;

final class LinearDrawingDelegate extends DrawingDelegate<LinearProgressIndicatorSpec> {
  private float adjustedWavelength;
  
  private int cachedWavelength;
  
  private float displayedAmplitude;
  
  private float displayedCornerRadius;
  
  private float displayedInnerCornerRadius;
  
  private float displayedTrackThickness;
  
  private boolean drawingDeterminateIndicator;
  
  Pair<DrawingDelegate<LinearProgressIndicatorSpec>.PathPoint, DrawingDelegate<LinearProgressIndicatorSpec>.PathPoint> endPoints = new Pair(new DrawingDelegate.PathPoint(this), new DrawingDelegate.PathPoint(this));
  
  private float totalTrackLengthFraction;
  
  private float trackLength = 300.0F;
  
  LinearDrawingDelegate(LinearProgressIndicatorSpec paramLinearProgressIndicatorSpec) {
    super(paramLinearProgressIndicatorSpec);
  }
  
  private void calculateDisplayedPath(PathMeasure paramPathMeasure, Path paramPath, Pair<DrawingDelegate<LinearProgressIndicatorSpec>.PathPoint, DrawingDelegate<LinearProgressIndicatorSpec>.PathPoint> paramPair, float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    int i;
    if (this.drawingDeterminateIndicator) {
      i = this.spec.wavelengthDeterminate;
    } else {
      i = this.spec.wavelengthIndeterminate;
    } 
    if (paramPathMeasure == this.activePathMeasure && i != this.cachedWavelength) {
      this.cachedWavelength = i;
      invalidateCachedPaths();
    } 
    paramPath.rewind();
    float f4 = -this.trackLength / 2.0F;
    boolean bool = this.spec.hasWavyEffect(this.drawingDeterminateIndicator);
    float f2 = f4;
    float f3 = paramFloat1;
    float f1 = paramFloat2;
    if (bool) {
      f1 = this.trackLength;
      f2 = this.adjustedWavelength;
      f3 = f1 / f2;
      f1 = paramFloat4 / f3;
      float f = f3 / (f3 + 1.0F);
      f3 = (paramFloat1 + f1) * f;
      f1 = (paramFloat2 + f1) * f;
      f2 = f4 - paramFloat4 * f2;
    } 
    paramFloat1 = f3 * paramPathMeasure.getLength();
    paramFloat2 = f1 * paramPathMeasure.getLength();
    paramPathMeasure.getSegment(paramFloat1, paramFloat2, paramPath, true);
    DrawingDelegate.PathPoint pathPoint2 = (DrawingDelegate.PathPoint)paramPair.first;
    pathPoint2.reset();
    paramPathMeasure.getPosTan(paramFloat1, pathPoint2.posVec, pathPoint2.tanVec);
    DrawingDelegate.PathPoint pathPoint1 = (DrawingDelegate.PathPoint)paramPair.second;
    pathPoint1.reset();
    paramPathMeasure.getPosTan(paramFloat2, pathPoint1.posVec, pathPoint1.tanVec);
    this.transform.reset();
    this.transform.setTranslate(f2, 0.0F);
    pathPoint2.translate(f2, 0.0F);
    pathPoint1.translate(f2, 0.0F);
    if (bool) {
      paramFloat1 = this.displayedAmplitude * paramFloat3;
      this.transform.postScale(1.0F, paramFloat1);
      pathPoint2.scale(1.0F, paramFloat1);
      pathPoint1.scale(1.0F, paramFloat1);
    } 
    paramPath.transform(this.transform);
  }
  
  private void drawLine(Canvas paramCanvas, Paint paramPaint, float paramFloat1, float paramFloat2, int paramInt1, int paramInt2, int paramInt3, float paramFloat3, float paramFloat4, boolean paramBoolean) {
    paramFloat1 = MathUtils.clamp(paramFloat1, 0.0F, 1.0F);
    paramFloat2 = MathUtils.clamp(paramFloat2, 0.0F, 1.0F);
    paramFloat1 = MathUtils.lerp(1.0F - this.totalTrackLengthFraction, 1.0F, paramFloat1);
    paramFloat2 = MathUtils.lerp(1.0F - this.totalTrackLengthFraction, 1.0F, paramFloat2);
    int i = (int)(paramInt2 * MathUtils.clamp(paramFloat1, 0.0F, 0.01F) / 0.01F);
    paramInt2 = (int)(paramInt3 * (1.0F - MathUtils.clamp(paramFloat2, 0.99F, 1.0F)) / 0.01F);
    float f1 = this.trackLength;
    paramInt3 = (int)(paramFloat1 * f1 + i);
    i = (int)(paramFloat2 * f1 - paramInt2);
    paramFloat1 = this.displayedCornerRadius;
    paramFloat2 = this.displayedInnerCornerRadius;
    if (paramFloat1 != paramFloat2) {
      paramFloat2 = Math.max(paramFloat1, paramFloat2);
      paramFloat1 = this.trackLength;
      paramFloat2 /= paramFloat1;
      paramFloat1 = MathUtils.lerp(this.displayedCornerRadius, this.displayedInnerCornerRadius, MathUtils.clamp(paramInt3 / paramFloat1, 0.0F, paramFloat2) / paramFloat2);
      float f3 = this.displayedCornerRadius;
      float f4 = this.displayedInnerCornerRadius;
      f1 = this.trackLength;
      paramFloat2 = MathUtils.lerp(f3, f4, MathUtils.clamp((f1 - i) / f1, 0.0F, paramFloat2) / paramFloat2);
    } else {
      paramFloat2 = paramFloat1;
    } 
    float f2 = -this.trackLength / 2.0F;
    if (this.spec.hasWavyEffect(this.drawingDeterminateIndicator) && paramBoolean && paramFloat3 > 0.0F) {
      paramInt2 = 1;
    } else {
      paramInt2 = 0;
    } 
    if (paramInt3 <= i) {
      float f3 = paramInt3 + paramFloat1;
      f1 = i - paramFloat2;
      float f5 = paramFloat1 * 2.0F;
      float f4 = paramFloat2 * 2.0F;
      paramPaint.setColor(paramInt1);
      paramPaint.setAntiAlias(true);
      paramPaint.setStrokeWidth(this.displayedTrackThickness);
      ((DrawingDelegate.PathPoint)this.endPoints.first).reset();
      ((DrawingDelegate.PathPoint)this.endPoints.second).reset();
      ((DrawingDelegate.PathPoint)this.endPoints.first).translate(f3 + f2, 0.0F);
      ((DrawingDelegate.PathPoint)this.endPoints.second).translate(f2 + f1, 0.0F);
      if (paramInt3 == 0 && f1 + paramFloat2 < f3 + paramFloat1) {
        drawRoundedBlock(paramCanvas, paramPaint, (DrawingDelegate.PathPoint)this.endPoints.first, f5, this.displayedTrackThickness, paramFloat1, (DrawingDelegate.PathPoint)this.endPoints.second, f4, this.displayedTrackThickness, paramFloat2, true);
      } else if (f3 - paramFloat1 > f1 - paramFloat2) {
        drawRoundedBlock(paramCanvas, paramPaint, (DrawingDelegate.PathPoint)this.endPoints.second, f4, this.displayedTrackThickness, paramFloat2, (DrawingDelegate.PathPoint)this.endPoints.first, f5, this.displayedTrackThickness, paramFloat1, false);
      } else {
        Paint.Cap cap;
        paramPaint.setStyle(Paint.Style.STROKE);
        if (this.spec.useStrokeCap()) {
          cap = Paint.Cap.ROUND;
        } else {
          cap = Paint.Cap.BUTT;
        } 
        paramPaint.setStrokeCap(cap);
        if (paramInt2 == 0) {
          paramCanvas.drawLine(((DrawingDelegate.PathPoint)this.endPoints.first).posVec[0], ((DrawingDelegate.PathPoint)this.endPoints.first).posVec[1], ((DrawingDelegate.PathPoint)this.endPoints.second).posVec[0], ((DrawingDelegate.PathPoint)this.endPoints.second).posVec[1], paramPaint);
        } else {
          PathMeasure pathMeasure = this.activePathMeasure;
          Path path = this.displayedActivePath;
          Pair<DrawingDelegate<LinearProgressIndicatorSpec>.PathPoint, DrawingDelegate<LinearProgressIndicatorSpec>.PathPoint> pair = this.endPoints;
          f2 = this.trackLength;
          calculateDisplayedPath(pathMeasure, path, pair, f3 / f2, f1 / f2, paramFloat3, paramFloat4);
          paramCanvas.drawPath(this.displayedActivePath, paramPaint);
        } 
        if (!this.spec.useStrokeCap()) {
          if (f3 > 0.0F && paramFloat1 > 0.0F)
            drawRoundedBlock(paramCanvas, paramPaint, (DrawingDelegate.PathPoint)this.endPoints.first, f5, this.displayedTrackThickness, paramFloat1); 
          if (f1 < this.trackLength && paramFloat2 > 0.0F)
            drawRoundedBlock(paramCanvas, paramPaint, (DrawingDelegate.PathPoint)this.endPoints.second, f4, this.displayedTrackThickness, paramFloat2); 
        } 
      } 
    } 
  }
  
  private void drawRoundedBlock(Canvas paramCanvas, Paint paramPaint, DrawingDelegate<LinearProgressIndicatorSpec>.PathPoint paramPathPoint, float paramFloat1, float paramFloat2, float paramFloat3) {
    drawRoundedBlock(paramCanvas, paramPaint, paramPathPoint, paramFloat1, paramFloat2, paramFloat3, (DrawingDelegate<LinearProgressIndicatorSpec>.PathPoint)null, 0.0F, 0.0F, 0.0F, false);
  }
  
  private void drawRoundedBlock(Canvas paramCanvas, Paint paramPaint, DrawingDelegate<LinearProgressIndicatorSpec>.PathPoint paramPathPoint1, float paramFloat1, float paramFloat2, float paramFloat3, DrawingDelegate<LinearProgressIndicatorSpec>.PathPoint paramPathPoint2, float paramFloat4, float paramFloat5, float paramFloat6, boolean paramBoolean) {
    float f1 = Math.min(paramFloat2, this.displayedTrackThickness);
    float f2 = -paramFloat1 / 2.0F;
    paramFloat2 = -f1 / 2.0F;
    float f3 = paramFloat1 / 2.0F;
    f1 /= 2.0F;
    RectF rectF = new RectF(f2, paramFloat2, f3, f1);
    paramPaint.setStyle(Paint.Style.FILL);
    paramCanvas.save();
    if (paramPathPoint2 != null) {
      paramFloat5 = Math.min(paramFloat5, this.displayedTrackThickness);
      paramFloat6 = Math.min(paramFloat4 / 2.0F, paramFloat6 * paramFloat5 / this.displayedTrackThickness);
      RectF rectF2 = new RectF();
      if (paramBoolean) {
        paramFloat1 = paramPathPoint2.posVec[0] - paramFloat6 - paramPathPoint1.posVec[0] - paramFloat3;
        if (paramFloat1 > 0.0F) {
          paramPathPoint2.translate(-paramFloat1 / 2.0F, 0.0F);
          paramFloat1 = paramFloat4 + paramFloat1;
        } else {
          paramFloat1 = paramFloat4;
        } 
        rectF2.set(0.0F, paramFloat2, f3, f1);
      } else {
        paramFloat1 = paramPathPoint2.posVec[0] + paramFloat6 - paramPathPoint1.posVec[0] + paramFloat3;
        if (paramFloat1 < 0.0F) {
          paramPathPoint2.translate(-paramFloat1 / 2.0F, 0.0F);
          paramFloat1 = paramFloat4 - paramFloat1;
        } else {
          paramFloat1 = paramFloat4;
        } 
        rectF2.set(f2, paramFloat2, 0.0F, f1);
      } 
      RectF rectF1 = new RectF(-paramFloat1 / 2.0F, -paramFloat5 / 2.0F, paramFloat1 / 2.0F, paramFloat5 / 2.0F);
      paramCanvas.translate(paramPathPoint2.posVec[0], paramPathPoint2.posVec[1]);
      paramCanvas.rotate(vectorToCanvasRotation(paramPathPoint2.tanVec));
      Path path = new Path();
      path.addRoundRect(rectF1, paramFloat6, paramFloat6, Path.Direction.CCW);
      paramCanvas.clipPath(path);
      paramCanvas.rotate(-vectorToCanvasRotation(paramPathPoint2.tanVec));
      paramCanvas.translate(-paramPathPoint2.posVec[0], -paramPathPoint2.posVec[1]);
      paramCanvas.translate(paramPathPoint1.posVec[0], paramPathPoint1.posVec[1]);
      paramCanvas.rotate(vectorToCanvasRotation(paramPathPoint1.tanVec));
      paramCanvas.drawRect(rectF2, paramPaint);
      paramCanvas.drawRoundRect(rectF, paramFloat3, paramFloat3, paramPaint);
    } else {
      paramCanvas.translate(paramPathPoint1.posVec[0], paramPathPoint1.posVec[1]);
      paramCanvas.rotate(vectorToCanvasRotation(paramPathPoint1.tanVec));
      paramCanvas.drawRoundRect(rectF, paramFloat3, paramFloat3, paramPaint);
    } 
    paramCanvas.restore();
  }
  
  void adjustCanvas(Canvas paramCanvas, Rect paramRect, float paramFloat, boolean paramBoolean1, boolean paramBoolean2) {
    if (this.trackLength != paramRect.width()) {
      this.trackLength = paramRect.width();
      invalidateCachedPaths();
    } 
    float f2 = getPreferredHeight();
    paramCanvas.translate(paramRect.left + paramRect.width() / 2.0F, paramRect.top + paramRect.height() / 2.0F + Math.max(0.0F, (paramRect.height() - f2) / 2.0F));
    if (this.spec.drawHorizontallyInverse)
      paramCanvas.scale(-1.0F, 1.0F); 
    float f1 = this.trackLength / 2.0F;
    f2 /= 2.0F;
    paramCanvas.clipRect(-f1, -f2, f1, f2);
    this.displayedTrackThickness = this.spec.trackThickness * paramFloat;
    this.displayedCornerRadius = Math.min(this.spec.trackThickness / 2, this.spec.getTrackCornerRadiusInPx()) * paramFloat;
    this.displayedAmplitude = this.spec.waveAmplitude * paramFloat;
    this.displayedInnerCornerRadius = Math.min(this.spec.trackThickness / 2.0F, this.spec.getTrackInnerCornerRadiusInPx()) * paramFloat;
    if (paramBoolean1 || paramBoolean2) {
      if ((paramBoolean1 && this.spec.showAnimationBehavior == 2) || (paramBoolean2 && this.spec.hideAnimationBehavior == 1))
        paramCanvas.scale(1.0F, -1.0F); 
      if (paramBoolean1 || (paramBoolean2 && this.spec.hideAnimationBehavior != 3))
        paramCanvas.translate(0.0F, this.spec.trackThickness * (1.0F - paramFloat) / 2.0F); 
    } 
    if (paramBoolean2 && this.spec.hideAnimationBehavior == 3) {
      this.totalTrackLengthFraction = paramFloat;
    } else {
      this.totalTrackLengthFraction = 1.0F;
    } 
  }
  
  void drawStopIndicator(Canvas paramCanvas, Paint paramPaint, int paramInt1, int paramInt2) {
    paramInt1 = MaterialColors.compositeARGBWithAlpha(paramInt1, paramInt2);
    this.drawingDeterminateIndicator = false;
    if (this.spec.trackStopIndicatorSize > 0 && paramInt1 != 0) {
      float f;
      paramPaint.setStyle(Paint.Style.FILL);
      paramPaint.setColor(paramInt1);
      if (this.spec.trackStopIndicatorPadding != null) {
        f = this.spec.trackStopIndicatorPadding.floatValue() + this.spec.trackStopIndicatorSize / 2.0F;
      } else {
        f = this.displayedTrackThickness / 2.0F;
      } 
      drawRoundedBlock(paramCanvas, paramPaint, new DrawingDelegate.PathPoint(this, new float[] { this.trackLength / 2.0F - f, 0.0F }, new float[] { 1.0F, 0.0F }), this.spec.trackStopIndicatorSize, this.spec.trackStopIndicatorSize, this.displayedCornerRadius * this.spec.trackStopIndicatorSize / this.displayedTrackThickness);
    } 
  }
  
  void fillIndicator(Canvas paramCanvas, Paint paramPaint, DrawingDelegate.ActiveIndicator paramActiveIndicator, int paramInt) {
    paramInt = MaterialColors.compositeARGBWithAlpha(paramActiveIndicator.color, paramInt);
    this.drawingDeterminateIndicator = paramActiveIndicator.isDeterminate;
    drawLine(paramCanvas, paramPaint, paramActiveIndicator.startFraction, paramActiveIndicator.endFraction, paramInt, paramActiveIndicator.gapSize, paramActiveIndicator.gapSize, paramActiveIndicator.amplitudeFraction, paramActiveIndicator.phaseFraction, true);
  }
  
  void fillTrack(Canvas paramCanvas, Paint paramPaint, float paramFloat1, float paramFloat2, int paramInt1, int paramInt2, int paramInt3) {
    paramInt1 = MaterialColors.compositeARGBWithAlpha(paramInt1, paramInt2);
    this.drawingDeterminateIndicator = false;
    drawLine(paramCanvas, paramPaint, paramFloat1, paramFloat2, paramInt1, paramInt3, paramInt3, 0.0F, 0.0F, false);
  }
  
  int getPreferredHeight() {
    return this.spec.trackThickness + this.spec.waveAmplitude * 2;
  }
  
  int getPreferredWidth() {
    return -1;
  }
  
  void invalidateCachedPaths() {
    this.cachedActivePath.rewind();
    if (this.spec.hasWavyEffect(this.drawingDeterminateIndicator)) {
      if (this.drawingDeterminateIndicator) {
        i = this.spec.wavelengthDeterminate;
      } else {
        i = this.spec.wavelengthIndeterminate;
      } 
      float f = this.trackLength;
      int j = (int)(f / i);
      this.adjustedWavelength = f / j;
      for (int i = 0; i <= j; i++) {
        Path path = this.cachedActivePath;
        int k = i * 2;
        float f1 = k;
        f = (k + 1);
        path.cubicTo(f1 + 0.48F, 0.0F, f - 0.48F, 1.0F, f, 1.0F);
        path = this.cachedActivePath;
        f1 = (k + 2);
        path.cubicTo(f + 0.48F, 1.0F, f1 - 0.48F, 0.0F, f1, 0.0F);
      } 
      this.transform.reset();
      this.transform.setScale(this.adjustedWavelength / 2.0F, -2.0F);
      this.transform.postTranslate(0.0F, 1.0F);
      this.cachedActivePath.transform(this.transform);
    } else {
      this.cachedActivePath.lineTo(this.trackLength, 0.0F);
    } 
    this.activePathMeasure.setPath(this.cachedActivePath, false);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\LinearDrawingDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */