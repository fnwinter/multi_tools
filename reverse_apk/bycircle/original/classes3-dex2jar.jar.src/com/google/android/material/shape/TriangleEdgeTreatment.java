package com.google.android.material.shape;

public class TriangleEdgeTreatment extends EdgeTreatment {
  private final boolean inside;
  
  private final float size;
  
  public TriangleEdgeTreatment(float paramFloat, boolean paramBoolean) {
    this.size = paramFloat;
    this.inside = paramBoolean;
  }
  
  public void getEdgePath(float paramFloat1, float paramFloat2, float paramFloat3, ShapePath paramShapePath) {
    if (this.inside) {
      paramShapePath.lineTo(paramFloat2 - this.size * paramFloat3, 0.0F);
      float f = this.size;
      paramShapePath.lineTo(paramFloat2, f * paramFloat3, f * paramFloat3 + paramFloat2, 0.0F);
      paramShapePath.lineTo(paramFloat1, 0.0F);
    } else {
      float f = this.size;
      paramShapePath.lineTo(paramFloat2 - f * paramFloat3, 0.0F, paramFloat2, -f * paramFloat3);
      paramShapePath.lineTo(paramFloat2 + this.size * paramFloat3, 0.0F, paramFloat1, 0.0F);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\TriangleEdgeTreatment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */