package com.google.android.material.progressindicator;

import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathMeasure;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Build;
import android.util.Pair;
import androidx.core.math.MathUtils;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.math.MathUtils;
import java.util.ArrayList;

final class CircularDrawingDelegate extends DrawingDelegate<CircularProgressIndicatorSpec> {
  private static final float QUARTER_CIRCLE_CONTROL_HANDLE_LENGTH = 0.5522848F;
  
  private static final float ROUND_CAP_RAMP_DOWN_THRESHHOLD = 0.01F;
  
  private float adjustedRadius;
  
  private float adjustedWavelength;
  
  private final RectF arcBounds = new RectF();
  
  private float cachedAmplitude;
  
  private float cachedRadius;
  
  private int cachedWavelength;
  
  private float displayedAmplitude;
  
  private float displayedCornerRadius;
  
  private float displayedTrackThickness;
  
  private boolean drawingDeterminateIndicator;
  
  private final Pair<DrawingDelegate<CircularProgressIndicatorSpec>.PathPoint, DrawingDelegate<CircularProgressIndicatorSpec>.PathPoint> endPoints = new Pair(new DrawingDelegate.PathPoint(this), new DrawingDelegate.PathPoint(this));
  
  private float totalTrackLengthFraction;
  
  CircularDrawingDelegate(CircularProgressIndicatorSpec paramCircularProgressIndicatorSpec) {
    super(paramCircularProgressIndicatorSpec);
  }
  
  private void appendCubicPerHalfCycle(Path paramPath, DrawingDelegate<CircularProgressIndicatorSpec>.PathPoint paramPathPoint1, DrawingDelegate<CircularProgressIndicatorSpec>.PathPoint paramPathPoint2) {
    float f = this.adjustedWavelength / 2.0F * 0.48F;
    paramPathPoint1 = new DrawingDelegate.PathPoint(this, paramPathPoint1);
    DrawingDelegate.PathPoint pathPoint = new DrawingDelegate.PathPoint(this, paramPathPoint2);
    paramPathPoint1.moveAlong(f);
    pathPoint.moveAlong(-f);
    paramPath.cubicTo(paramPathPoint1.posVec[0], paramPathPoint1.posVec[1], pathPoint.posVec[0], pathPoint.posVec[1], paramPathPoint2.posVec[0], paramPathPoint2.posVec[1]);
  }
  
  private void calculateDisplayedPath(PathMeasure paramPathMeasure, Path paramPath, Pair<DrawingDelegate<CircularProgressIndicatorSpec>.PathPoint, DrawingDelegate<CircularProgressIndicatorSpec>.PathPoint> paramPair, float paramFloat1, float paramFloat2, float paramFloat3, float paramFloat4) {
    int i;
    paramFloat3 = this.displayedAmplitude * paramFloat3;
    if (this.drawingDeterminateIndicator) {
      i = this.spec.wavelengthDeterminate;
    } else {
      i = this.spec.wavelengthIndeterminate;
    } 
    if (this.adjustedRadius != this.cachedRadius || (paramPathMeasure == this.activePathMeasure && (paramFloat3 != this.cachedAmplitude || i != this.cachedWavelength))) {
      this.cachedAmplitude = paramFloat3;
      this.cachedWavelength = i;
      this.cachedRadius = this.adjustedRadius;
      invalidateCachedPaths();
    } 
    paramPath.rewind();
    float f1 = 0.0F;
    float f2 = MathUtils.clamp(paramFloat2, 0.0F, 1.0F);
    paramFloat3 = paramFloat1;
    paramFloat2 = f1;
    if (this.spec.hasWavyEffect(this.drawingDeterminateIndicator)) {
      paramFloat2 = paramFloat4 / (float)(this.adjustedRadius * 6.283185307179586D / this.adjustedWavelength);
      paramFloat3 = paramFloat1 + paramFloat2;
      paramFloat2 = 0.0F - paramFloat2 * 360.0F;
    } 
    paramFloat3 %= 1.0F;
    paramFloat1 = paramPathMeasure.getLength() * paramFloat3 / 2.0F;
    paramFloat3 = (paramFloat3 + f2) * paramPathMeasure.getLength() / 2.0F;
    paramPathMeasure.getSegment(paramFloat1, paramFloat3, paramPath, true);
    DrawingDelegate.PathPoint pathPoint2 = (DrawingDelegate.PathPoint)paramPair.first;
    pathPoint2.reset();
    paramPathMeasure.getPosTan(paramFloat1, pathPoint2.posVec, pathPoint2.tanVec);
    DrawingDelegate.PathPoint pathPoint1 = (DrawingDelegate.PathPoint)paramPair.second;
    pathPoint1.reset();
    paramPathMeasure.getPosTan(paramFloat3, pathPoint1.posVec, pathPoint1.tanVec);
    this.transform.reset();
    this.transform.setRotate(paramFloat2);
    pathPoint2.rotate(paramFloat2);
    pathPoint1.rotate(paramFloat2);
    paramPath.transform(this.transform);
  }
  
  private void createWavyPath(PathMeasure paramPathMeasure, Path paramPath, float paramFloat) {
    paramPath.rewind();
    float f = paramPathMeasure.getLength();
    if (this.drawingDeterminateIndicator) {
      i = this.spec.wavelengthDeterminate;
    } else {
      i = this.spec.wavelengthIndeterminate;
    } 
    int j = Math.max(3, (int)(f / i / 2.0F)) * 2;
    this.adjustedWavelength = f / j;
    ArrayList<DrawingDelegate.PathPoint> arrayList = new ArrayList();
    int i;
    for (i = 0; i < j; i++) {
      DrawingDelegate.PathPoint pathPoint1 = new DrawingDelegate.PathPoint(this);
      float f1 = this.adjustedWavelength;
      f = i;
      paramPathMeasure.getPosTan(f1 * f, pathPoint1.posVec, pathPoint1.tanVec);
      DrawingDelegate.PathPoint pathPoint2 = new DrawingDelegate.PathPoint(this);
      f1 = this.adjustedWavelength;
      paramPathMeasure.getPosTan(f * f1 + f1 / 2.0F, pathPoint2.posVec, pathPoint2.tanVec);
      arrayList.add(pathPoint1);
      pathPoint2.moveAcross(paramFloat * 2.0F);
      arrayList.add(pathPoint2);
    } 
    arrayList.add(arrayList.get(0));
    DrawingDelegate.PathPoint pathPoint = arrayList.get(0);
    paramFloat = pathPoint.posVec[0];
    float[] arrayOfFloat = pathPoint.posVec;
    i = 1;
    paramPath.moveTo(paramFloat, arrayOfFloat[1]);
    while (i < arrayList.size()) {
      DrawingDelegate.PathPoint pathPoint1 = arrayList.get(i);
      appendCubicPerHalfCycle(paramPath, pathPoint, pathPoint1);
      i++;
      pathPoint = pathPoint1;
    } 
  }
  
  private void drawArc(Canvas paramCanvas, Paint paramPaint, float paramFloat1, float paramFloat2, int paramInt1, int paramInt2, int paramInt3, float paramFloat3, float paramFloat4, boolean paramBoolean) {
    if (paramFloat2 >= paramFloat1) {
      paramFloat2 -= paramFloat1;
    } else {
      paramFloat2 = paramFloat2 + 1.0F - paramFloat1;
    } 
    float f1 = paramFloat1 % 1.0F;
    paramFloat1 = f1;
    if (f1 < 0.0F)
      paramFloat1 = f1 + 1.0F; 
    f1 = paramFloat1;
    if (this.totalTrackLengthFraction < 1.0F) {
      paramFloat1 = f1 + paramFloat2;
      if (paramFloat1 > 1.0F) {
        drawArc(paramCanvas, paramPaint, f1, 1.0F, paramInt1, paramInt2, 0, paramFloat3, paramFloat4, paramBoolean);
        drawArc(paramCanvas, paramPaint, 1.0F, paramFloat1, paramInt1, 0, paramInt3, paramFloat3, paramFloat4, paramBoolean);
        return;
      } 
    } 
    float f3 = (float)Math.toDegrees((this.displayedCornerRadius / this.adjustedRadius));
    float f4 = paramFloat2 - 0.99F;
    paramFloat1 = paramFloat2;
    float f2 = f1;
    if (f4 >= 0.0F) {
      f4 = f4 * f3 / 180.0F / 0.01F;
      paramFloat2 += f4;
      paramFloat1 = paramFloat2;
      f2 = f1;
      if (!paramBoolean) {
        f2 = f1 - f4 / 2.0F;
        paramFloat1 = paramFloat2;
      } 
    } 
    f1 = MathUtils.lerp(1.0F - this.totalTrackLengthFraction, 1.0F, f2);
    paramFloat2 = MathUtils.lerp(0.0F, this.totalTrackLengthFraction, paramFloat1);
    paramFloat1 = (float)Math.toDegrees((paramInt2 / this.adjustedRadius));
    paramFloat2 = paramFloat2 * 360.0F - paramFloat1 - (float)Math.toDegrees((paramInt3 / this.adjustedRadius));
    f1 = f1 * 360.0F + paramFloat1;
    if (paramFloat2 <= 0.0F)
      return; 
    if (this.spec.hasWavyEffect(this.drawingDeterminateIndicator) && paramBoolean && paramFloat3 > 0.0F) {
      paramInt2 = 1;
    } else {
      paramInt2 = 0;
    } 
    paramPaint.setAntiAlias(true);
    paramPaint.setColor(paramInt1);
    paramPaint.setStrokeWidth(this.displayedTrackThickness);
    paramFloat1 = this.displayedCornerRadius * 2.0F;
    f2 = f3 * 2.0F;
    if (paramFloat2 < f2) {
      paramFloat2 /= f2;
      paramFloat4 = f1 + f3 * paramFloat2;
      DrawingDelegate.PathPoint pathPoint = new DrawingDelegate.PathPoint(this);
      if (paramInt2 == 0) {
        pathPoint.rotate(paramFloat4 + 90.0F);
        pathPoint.moveAcross(-this.adjustedRadius);
      } else {
        paramFloat4 = paramFloat4 / 360.0F * this.activePathMeasure.getLength() / 2.0F;
        f1 = this.displayedAmplitude * paramFloat3;
        paramFloat3 = this.adjustedRadius;
        if (paramFloat3 != this.cachedRadius || f1 != this.cachedAmplitude) {
          this.cachedAmplitude = f1;
          this.cachedRadius = paramFloat3;
          invalidateCachedPaths();
        } 
        this.activePathMeasure.getPosTan(paramFloat4, pathPoint.posVec, pathPoint.tanVec);
      } 
      paramPaint.setStyle(Paint.Style.FILL);
      drawRoundedBlock(paramCanvas, paramPaint, pathPoint, paramFloat1, this.displayedTrackThickness, paramFloat2);
    } else {
      Paint.Cap cap;
      paramPaint.setStyle(Paint.Style.STROKE);
      if (this.spec.useStrokeCap()) {
        cap = Paint.Cap.ROUND;
      } else {
        cap = Paint.Cap.BUTT;
      } 
      paramPaint.setStrokeCap(cap);
      f1 += f3;
      paramFloat2 -= f2;
      ((DrawingDelegate.PathPoint)this.endPoints.first).reset();
      ((DrawingDelegate.PathPoint)this.endPoints.second).reset();
      if (paramInt2 == 0) {
        ((DrawingDelegate.PathPoint)this.endPoints.first).rotate(f1 + 90.0F);
        ((DrawingDelegate.PathPoint)this.endPoints.first).moveAcross(-this.adjustedRadius);
        ((DrawingDelegate.PathPoint)this.endPoints.second).rotate(f1 + paramFloat2 + 90.0F);
        ((DrawingDelegate.PathPoint)this.endPoints.second).moveAcross(-this.adjustedRadius);
        RectF rectF = this.arcBounds;
        paramFloat3 = this.adjustedRadius;
        rectF.set(-paramFloat3, -paramFloat3, paramFloat3, paramFloat3);
        paramCanvas.drawArc(this.arcBounds, f1, paramFloat2, false, paramPaint);
      } else {
        calculateDisplayedPath(this.activePathMeasure, this.displayedActivePath, this.endPoints, f1 / 360.0F, paramFloat2 / 360.0F, paramFloat3, paramFloat4);
        paramCanvas.drawPath(this.displayedActivePath, paramPaint);
      } 
      if (!this.spec.useStrokeCap() && this.displayedCornerRadius > 0.0F) {
        paramPaint.setStyle(Paint.Style.FILL);
        drawRoundedBlock(paramCanvas, paramPaint, (DrawingDelegate.PathPoint)this.endPoints.first, paramFloat1, this.displayedTrackThickness);
        drawRoundedBlock(paramCanvas, paramPaint, (DrawingDelegate.PathPoint)this.endPoints.second, paramFloat1, this.displayedTrackThickness);
      } 
    } 
  }
  
  private void drawRoundedBlock(Canvas paramCanvas, Paint paramPaint, DrawingDelegate<CircularProgressIndicatorSpec>.PathPoint paramPathPoint, float paramFloat1, float paramFloat2) {
    drawRoundedBlock(paramCanvas, paramPaint, paramPathPoint, paramFloat1, paramFloat2, 1.0F);
  }
  
  private void drawRoundedBlock(Canvas paramCanvas, Paint paramPaint, DrawingDelegate<CircularProgressIndicatorSpec>.PathPoint paramPathPoint, float paramFloat1, float paramFloat2, float paramFloat3) {
    float f1 = Math.min(paramFloat2, this.displayedTrackThickness);
    float f2 = this.displayedCornerRadius * f1 / this.displayedTrackThickness;
    paramFloat2 = paramFloat1 / 2.0F;
    f2 = Math.min(paramFloat2, f2);
    RectF rectF = new RectF(-paramFloat1 / 2.0F, -f1 / 2.0F, paramFloat2, f1 / 2.0F);
    paramCanvas.save();
    paramCanvas.translate(paramPathPoint.posVec[0], paramPathPoint.posVec[1]);
    paramCanvas.rotate(vectorToCanvasRotation(paramPathPoint.tanVec));
    paramCanvas.scale(paramFloat3, paramFloat3);
    paramCanvas.drawRoundRect(rectF, f2, f2, paramPaint);
    paramCanvas.restore();
  }
  
  private int getSize() {
    return this.spec.indicatorSize + this.spec.indicatorInset * 2;
  }
  
  void adjustCanvas(Canvas paramCanvas, Rect paramRect, float paramFloat, boolean paramBoolean1, boolean paramBoolean2) {
    float f2 = paramRect.width() / getPreferredWidth();
    float f3 = paramRect.height() / getPreferredHeight();
    float f1 = this.spec.indicatorSize / 2.0F + this.spec.indicatorInset;
    paramCanvas.translate(f1 * f2 + paramRect.left, f1 * f3 + paramRect.top);
    paramCanvas.rotate(-90.0F);
    paramCanvas.scale(f2, f3);
    if (this.spec.indicatorDirection != 0) {
      paramCanvas.scale(1.0F, -1.0F);
      if (Build.VERSION.SDK_INT == 29)
        paramCanvas.rotate(0.1F); 
    } 
    f2 = -f1;
    paramCanvas.clipRect(f2, f2, f1, f1);
    this.displayedTrackThickness = this.spec.trackThickness * paramFloat;
    this.displayedCornerRadius = Math.min(this.spec.trackThickness / 2, this.spec.getTrackCornerRadiusInPx()) * paramFloat;
    this.displayedAmplitude = this.spec.waveAmplitude * paramFloat;
    this.adjustedRadius = (this.spec.indicatorSize - this.spec.trackThickness) / 2.0F;
    if (paramBoolean1 || paramBoolean2) {
      f1 = (1.0F - paramFloat) * this.spec.trackThickness / 2.0F;
      if ((paramBoolean1 && this.spec.showAnimationBehavior == 2) || (paramBoolean2 && this.spec.hideAnimationBehavior == 1)) {
        this.adjustedRadius += f1;
      } else if ((paramBoolean1 && this.spec.showAnimationBehavior == 1) || (paramBoolean2 && this.spec.hideAnimationBehavior == 2)) {
        this.adjustedRadius -= f1;
      } 
    } 
    if (paramBoolean2 && this.spec.hideAnimationBehavior == 3) {
      this.totalTrackLengthFraction = paramFloat;
    } else {
      this.totalTrackLengthFraction = 1.0F;
    } 
  }
  
  void drawStopIndicator(Canvas paramCanvas, Paint paramPaint, int paramInt1, int paramInt2) {}
  
  void fillIndicator(Canvas paramCanvas, Paint paramPaint, DrawingDelegate.ActiveIndicator paramActiveIndicator, int paramInt) {
    paramInt = MaterialColors.compositeARGBWithAlpha(paramActiveIndicator.color, paramInt);
    paramCanvas.save();
    paramCanvas.rotate(paramActiveIndicator.rotationDegree);
    this.drawingDeterminateIndicator = paramActiveIndicator.isDeterminate;
    drawArc(paramCanvas, paramPaint, paramActiveIndicator.startFraction, paramActiveIndicator.endFraction, paramInt, paramActiveIndicator.gapSize, paramActiveIndicator.gapSize, paramActiveIndicator.amplitudeFraction, paramActiveIndicator.phaseFraction, true);
    paramCanvas.restore();
  }
  
  void fillTrack(Canvas paramCanvas, Paint paramPaint, float paramFloat1, float paramFloat2, int paramInt1, int paramInt2, int paramInt3) {
    paramInt1 = MaterialColors.compositeARGBWithAlpha(paramInt1, paramInt2);
    this.drawingDeterminateIndicator = false;
    drawArc(paramCanvas, paramPaint, paramFloat1, paramFloat2, paramInt1, paramInt3, paramInt3, 0.0F, 0.0F, false);
  }
  
  int getPreferredHeight() {
    return getSize();
  }
  
  int getPreferredWidth() {
    return getSize();
  }
  
  void invalidateCachedPaths() {
    this.cachedActivePath.rewind();
    this.cachedActivePath.moveTo(1.0F, 0.0F);
    for (byte b = 0; b < 2; b++) {
      this.cachedActivePath.cubicTo(1.0F, 0.5522848F, 0.5522848F, 1.0F, 0.0F, 1.0F);
      this.cachedActivePath.cubicTo(-0.5522848F, 1.0F, -1.0F, 0.5522848F, -1.0F, 0.0F);
      this.cachedActivePath.cubicTo(-1.0F, -0.5522848F, -0.5522848F, -1.0F, 0.0F, -1.0F);
      this.cachedActivePath.cubicTo(0.5522848F, -1.0F, 1.0F, -0.5522848F, 1.0F, 0.0F);
    } 
    this.transform.reset();
    Matrix matrix = this.transform;
    float f = this.adjustedRadius;
    matrix.setScale(f, f);
    this.cachedActivePath.transform(this.transform);
    if (this.spec.hasWavyEffect(this.drawingDeterminateIndicator)) {
      this.activePathMeasure.setPath(this.cachedActivePath, false);
      createWavyPath(this.activePathMeasure, this.cachedActivePath, this.cachedAmplitude);
    } 
    this.activePathMeasure.setPath(this.cachedActivePath, false);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\progressindicator\CircularDrawingDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */