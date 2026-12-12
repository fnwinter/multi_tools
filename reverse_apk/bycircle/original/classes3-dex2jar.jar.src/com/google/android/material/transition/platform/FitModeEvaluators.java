package com.google.android.material.transition.platform;

import android.graphics.RectF;

class FitModeEvaluators {
  private static final FitModeEvaluator HEIGHT;
  
  private static final FitModeEvaluator WIDTH = new FitModeEvaluator() {
      public void applyMask(RectF param1RectF, float param1Float, FitModeResult param1FitModeResult) {
        float f = Math.abs(param1FitModeResult.currentEndHeight - param1FitModeResult.currentStartHeight);
        param1RectF.bottom -= f * param1Float;
      }
      
      public FitModeResult evaluate(float param1Float1, float param1Float2, float param1Float3, float param1Float4, float param1Float5, float param1Float6, float param1Float7) {
        param1Float1 = TransitionUtils.lerp(param1Float4, param1Float6, param1Float2, param1Float3, param1Float1, true);
        param1Float2 = param1Float1 / param1Float4;
        param1Float3 = param1Float1 / param1Float6;
        return new FitModeResult(param1Float2, param1Float3, param1Float1, param1Float5 * param1Float2, param1Float1, param1Float7 * param1Float3);
      }
      
      public boolean shouldMaskStartBounds(FitModeResult param1FitModeResult) {
        boolean bool;
        if (param1FitModeResult.currentStartHeight > param1FitModeResult.currentEndHeight) {
          bool = true;
        } else {
          bool = false;
        } 
        return bool;
      }
    };
  
  static {
    HEIGHT = new FitModeEvaluator() {
        public void applyMask(RectF param1RectF, float param1Float, FitModeResult param1FitModeResult) {
          float f2 = Math.abs(param1FitModeResult.currentEndWidth - param1FitModeResult.currentStartWidth);
          float f1 = param1RectF.left;
          param1Float = f2 / 2.0F * param1Float;
          param1RectF.left = f1 + param1Float;
          param1RectF.right -= param1Float;
        }
        
        public FitModeResult evaluate(float param1Float1, float param1Float2, float param1Float3, float param1Float4, float param1Float5, float param1Float6, float param1Float7) {
          param1Float1 = TransitionUtils.lerp(param1Float5, param1Float7, param1Float2, param1Float3, param1Float1, true);
          param1Float2 = param1Float1 / param1Float5;
          param1Float3 = param1Float1 / param1Float7;
          return new FitModeResult(param1Float2, param1Float3, param1Float4 * param1Float2, param1Float1, param1Float6 * param1Float3, param1Float1);
        }
        
        public boolean shouldMaskStartBounds(FitModeResult param1FitModeResult) {
          boolean bool;
          if (param1FitModeResult.currentStartWidth > param1FitModeResult.currentEndWidth) {
            bool = true;
          } else {
            bool = false;
          } 
          return bool;
        }
      };
  }
  
  static FitModeEvaluator get(int paramInt, boolean paramBoolean, RectF paramRectF1, RectF paramRectF2) {
    FitModeEvaluator fitModeEvaluator;
    if (paramInt != 0) {
      if (paramInt != 1) {
        if (paramInt == 2)
          return HEIGHT; 
        throw new IllegalArgumentException("Invalid fit mode: " + paramInt);
      } 
      return WIDTH;
    } 
    if (shouldAutoFitToWidth(paramBoolean, paramRectF1, paramRectF2)) {
      fitModeEvaluator = WIDTH;
    } else {
      fitModeEvaluator = HEIGHT;
    } 
    return fitModeEvaluator;
  }
  
  private static boolean shouldAutoFitToWidth(boolean paramBoolean, RectF paramRectF1, RectF paramRectF2) {
    float f5 = paramRectF1.width();
    float f1 = paramRectF1.height();
    float f4 = paramRectF2.width();
    float f3 = paramRectF2.height();
    float f2 = f3 * f5 / f4;
    f4 = f4 * f1 / f5;
    boolean bool = true;
    if (paramBoolean) {
      if (f2 >= f1)
        return bool; 
    } else if (f4 >= f3) {
      return bool;
    } 
    return false;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\transition\platform\FitModeEvaluators.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */