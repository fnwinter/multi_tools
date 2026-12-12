package com.google.android.material.shape;

import android.graphics.Outline;
import android.view.View;
import android.view.ViewOutlineProvider;

class ShapeableDelegateV33 extends ShapeableDelegate {
  ShapeableDelegateV33(View paramView) {
    initMaskOutlineProvider(paramView);
  }
  
  private void initMaskOutlineProvider(View paramView) {
    paramView.setOutlineProvider(new ViewOutlineProvider() {
          final ShapeableDelegateV33 this$0;
          
          public void getOutline(View param1View, Outline param1Outline) {
            if (!ShapeableDelegateV33.this.shapePath.isEmpty())
              param1Outline.setPath(ShapeableDelegateV33.this.shapePath); 
          }
        });
  }
  
  void invalidateClippingMethod(View paramView) {
    paramView.setClipToOutline(shouldUseCompatClipping() ^ true);
    if (shouldUseCompatClipping()) {
      paramView.invalidate();
    } else {
      paramView.invalidateOutline();
    } 
  }
  
  boolean shouldUseCompatClipping() {
    return this.forceCompatClippingEnabled;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\shape\ShapeableDelegateV33.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */