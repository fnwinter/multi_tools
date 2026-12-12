package com.google.android.material.behavior;

import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;

final class HideRightViewOnScrollDelegate extends HideViewOnScrollDelegate {
  <V extends android.view.View> int getSize(V paramV, ViewGroup.MarginLayoutParams paramMarginLayoutParams) {
    return paramV.getMeasuredWidth() + paramMarginLayoutParams.rightMargin;
  }
  
  int getTargetTranslation() {
    return 0;
  }
  
  int getViewEdge() {
    return 0;
  }
  
  <V extends android.view.View> ViewPropertyAnimator getViewTranslationAnimator(V paramV, int paramInt) {
    return paramV.animate().translationX(paramInt);
  }
  
  <V extends android.view.View> void setAdditionalHiddenOffset(V paramV, int paramInt1, int paramInt2) {
    paramV.setTranslationX((paramInt1 + paramInt2));
  }
  
  <V extends android.view.View> void setViewTranslation(V paramV, int paramInt) {
    paramV.setTranslationX(paramInt);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\behavior\HideRightViewOnScrollDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */