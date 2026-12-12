package com.google.android.material.shape;

import android.graphics.drawable.Drawable;
import android.view.View;
import com.google.android.material.internal.ViewUtils;

public class MaterialShapeUtils {
  static CornerTreatment createCornerTreatment(int paramInt) {
    return (paramInt != 0) ? ((paramInt != 1) ? createDefaultCornerTreatment() : new CutCornerTreatment()) : new RoundedCornerTreatment();
  }
  
  static CornerTreatment createDefaultCornerTreatment() {
    return new RoundedCornerTreatment();
  }
  
  static EdgeTreatment createDefaultEdgeTreatment() {
    return new EdgeTreatment();
  }
  
  public static void setElevation(View paramView, float paramFloat) {
    Drawable drawable = paramView.getBackground();
    if (drawable instanceof MaterialShapeDrawable)
      ((MaterialShapeDrawable)drawable).setElevation(paramFloat); 
  }
  
  public static void setParentAbsoluteElevation(View paramView) {
    Drawable drawable = paramView.getBackground();
    if (drawable instanceof MaterialShapeDrawable)
      setParentAbsoluteElevation(paramView, (MaterialShapeDrawable)drawable); 
  }
  
  public static void setParentAbsoluteElevation(View paramView, MaterialShapeDrawable paramMaterialShapeDrawable) {
    if (paramMaterialShapeDrawable.isElevationOverlayEnabled())
      paramMaterialShapeDrawable.setParentAbsoluteElevation(ViewUtils.getParentAbsoluteElevation(paramView)); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\MaterialShapeUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */