package com.google.android.material.shape;

public class CutCornerTreatment extends CornerTreatment {
  float size = -1.0F;
  
  public CutCornerTreatment() {}
  
  @Deprecated
  public CutCornerTreatment(float paramFloat) {}
  
  public void getCornerPath(ShapePath paramShapePath, float paramFloat1, float paramFloat2, float paramFloat3) {
    paramFloat2 = paramFloat3 * paramFloat2;
    paramShapePath.reset(0.0F, paramFloat2, 180.0F, 180.0F - paramFloat1);
    double d2 = Math.sin(Math.toRadians(paramFloat1));
    double d1 = paramFloat2;
    paramShapePath.lineTo((float)(d2 * d1), (float)(Math.sin(Math.toRadians((90.0F - paramFloat1))) * d1));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\CutCornerTreatment.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */