package com.google.android.material.animation;

import android.animation.TypeEvaluator;
import android.graphics.Matrix;

public class MatrixEvaluator implements TypeEvaluator<Matrix> {
  private final float[] tempEndValues = new float[9];
  
  private final Matrix tempMatrix = new Matrix();
  
  private final float[] tempStartValues = new float[9];
  
  public Matrix evaluate(float paramFloat, Matrix paramMatrix1, Matrix paramMatrix2) {
    paramMatrix1.getValues(this.tempStartValues);
    paramMatrix2.getValues(this.tempEndValues);
    for (byte b = 0; b < 9; b++) {
      float[] arrayOfFloat = this.tempEndValues;
      float f2 = arrayOfFloat[b];
      float f1 = this.tempStartValues[b];
      arrayOfFloat[b] = f1 + (f2 - f1) * paramFloat;
    } 
    this.tempMatrix.setValues(this.tempEndValues);
    return this.tempMatrix;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\animation\MatrixEvaluator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */