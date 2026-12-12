package com.google.android.material.shape;

import android.view.View;

class ShapeableDelegateV14 extends ShapeableDelegate {
  void invalidateClippingMethod(View paramView) {
    if (this.shapeAppearanceModel != null && !this.maskBounds.isEmpty() && shouldUseCompatClipping())
      paramView.invalidate(); 
  }
  
  boolean shouldUseCompatClipping() {
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\ShapeableDelegateV14.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */