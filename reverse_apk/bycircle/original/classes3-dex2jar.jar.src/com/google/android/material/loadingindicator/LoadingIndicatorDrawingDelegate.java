package com.google.android.material.loadingindicator;

import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import androidx.graphics.shapes.Morph;
import androidx.graphics.shapes.RoundedPolygon;
import androidx.graphics.shapes.Shapes_androidKt;
import com.google.android.material.color.MaterialColors;
import com.google.android.material.math.MathUtils;
import com.google.android.material.shape.MaterialShapes;

class LoadingIndicatorDrawingDelegate {
  private static final Morph[] INDETERMINATE_MORPH_SEQUENCE;
  
  private static final RoundedPolygon[] INDETERMINATE_SHAPES;
  
  final Path indicatorPath = new Path();
  
  final Matrix indicatorPathTransform = new Matrix();
  
  LoadingIndicatorSpec specs;
  
  static {
    RoundedPolygon[] arrayOfRoundedPolygon = new RoundedPolygon[7];
    RoundedPolygon roundedPolygon = MaterialShapes.normalize(MaterialShapes.SOFT_BURST, true, new RectF(-1.0F, -1.0F, 1.0F, 1.0F));
    int i = 0;
    arrayOfRoundedPolygon[0] = roundedPolygon;
    arrayOfRoundedPolygon[1] = MaterialShapes.normalize(MaterialShapes.COOKIE_9, true, new RectF(-1.0F, -1.0F, 1.0F, 1.0F));
    arrayOfRoundedPolygon[2] = MaterialShapes.normalize(MaterialShapes.PENTAGON, true, new RectF(-1.0F, -1.0F, 1.0F, 1.0F));
    arrayOfRoundedPolygon[3] = MaterialShapes.normalize(MaterialShapes.PILL, true, new RectF(-1.0F, -1.0F, 1.0F, 1.0F));
    arrayOfRoundedPolygon[4] = MaterialShapes.normalize(MaterialShapes.SUNNY, true, new RectF(-1.0F, -1.0F, 1.0F, 1.0F));
    arrayOfRoundedPolygon[5] = MaterialShapes.normalize(MaterialShapes.COOKIE_4, true, new RectF(-1.0F, -1.0F, 1.0F, 1.0F));
    arrayOfRoundedPolygon[6] = MaterialShapes.normalize(MaterialShapes.OVAL, true, new RectF(-1.0F, -1.0F, 1.0F, 1.0F));
    INDETERMINATE_SHAPES = arrayOfRoundedPolygon;
    INDETERMINATE_MORPH_SEQUENCE = new Morph[arrayOfRoundedPolygon.length];
    while (true) {
      RoundedPolygon[] arrayOfRoundedPolygon1 = INDETERMINATE_SHAPES;
      if (i < arrayOfRoundedPolygon1.length) {
        Morph[] arrayOfMorph = INDETERMINATE_MORPH_SEQUENCE;
        roundedPolygon = arrayOfRoundedPolygon1[i];
        int j = i + 1;
        arrayOfMorph[i] = new Morph(roundedPolygon, arrayOfRoundedPolygon1[j % arrayOfRoundedPolygon1.length]);
        i = j;
        continue;
      } 
      break;
    } 
  }
  
  public LoadingIndicatorDrawingDelegate(LoadingIndicatorSpec paramLoadingIndicatorSpec) {
    this.specs = paramLoadingIndicatorSpec;
  }
  
  void adjustCanvas(Canvas paramCanvas, Rect paramRect) {
    paramCanvas.translate(paramRect.centerX(), paramRect.centerY());
    if (this.specs.scaleToFit) {
      float f = Math.min(paramRect.width() / getPreferredWidth(), paramRect.height() / getPreferredHeight());
      paramCanvas.scale(f, f);
    } 
    paramCanvas.clipRect(-getPreferredWidth() / 2.0F, -getPreferredHeight() / 2.0F, getPreferredWidth() / 2.0F, getPreferredHeight() / 2.0F);
    paramCanvas.rotate(-90.0F);
  }
  
  void drawContainer(Canvas paramCanvas, Paint paramPaint, int paramInt1, int paramInt2) {
    float f = Math.min(this.specs.containerWidth, this.specs.containerHeight) / 2.0F;
    paramPaint.setColor(MaterialColors.compositeARGBWithAlpha(paramInt1, paramInt2));
    paramPaint.setStyle(Paint.Style.FILL);
    paramCanvas.drawRoundRect(new RectF(-this.specs.containerWidth / 2.0F, -this.specs.containerHeight / 2.0F, this.specs.containerWidth / 2.0F, this.specs.containerHeight / 2.0F), f, f, paramPaint);
  }
  
  void drawIndicator(Canvas paramCanvas, Paint paramPaint, IndicatorState paramIndicatorState, int paramInt) {
    paramPaint.setColor(MaterialColors.compositeARGBWithAlpha(paramIndicatorState.color, paramInt));
    paramPaint.setStyle(Paint.Style.FILL);
    paramCanvas.save();
    paramCanvas.rotate(paramIndicatorState.rotationDegree);
    this.indicatorPath.rewind();
    paramInt = (int)Math.floor(paramIndicatorState.morphFraction);
    Morph[] arrayOfMorph = INDETERMINATE_MORPH_SEQUENCE;
    int i = MathUtils.floorMod(paramInt, arrayOfMorph.length);
    float f2 = paramIndicatorState.morphFraction;
    float f1 = paramInt;
    Shapes_androidKt.toPath(arrayOfMorph[i], f2 - f1, this.indicatorPath);
    this.indicatorPathTransform.setScale(this.specs.indicatorSize / 2.0F, this.specs.indicatorSize / 2.0F);
    this.indicatorPath.transform(this.indicatorPathTransform);
    paramCanvas.drawPath(this.indicatorPath, paramPaint);
    paramCanvas.restore();
  }
  
  int getPreferredHeight() {
    return Math.max(this.specs.containerWidth, this.specs.indicatorSize);
  }
  
  int getPreferredWidth() {
    return Math.max(this.specs.containerHeight, this.specs.indicatorSize);
  }
  
  protected static class IndicatorState {
    int color;
    
    float morphFraction;
    
    float rotationDegree;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\loadingindicator\LoadingIndicatorDrawingDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */