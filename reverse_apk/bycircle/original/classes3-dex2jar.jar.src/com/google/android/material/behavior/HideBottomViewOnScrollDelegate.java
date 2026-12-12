package com.google.android.material.behavior;

import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;

final class HideBottomViewOnScrollDelegate extends HideViewOnScrollDelegate {
  <V extends android.view.View> int getSize(V paramV, ViewGroup.MarginLayoutParams paramMarginLayoutParams) {
    return paramV.getMeasuredHeight() + paramMarginLayoutParams.bottomMargin;
  }
  
  int getTargetTranslation() {
    return 0;
  }
  
  int getViewEdge() {
    return 1;
  }
  
  <V extends android.view.View> ViewPropertyAnimator getViewTranslationAnimator(V paramV, int paramInt) {
    return paramV.animate().translationY(paramInt);
  }
  
  <V extends android.view.View> void setAdditionalHiddenOffset(V paramV, int paramInt1, int paramInt2) {
    paramV.setTranslationY((paramInt1 + paramInt2));
  }
  
  <V extends android.view.View> void setViewTranslation(V paramV, int paramInt) {
    paramV.setTranslationY(paramInt);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\behavior\HideBottomViewOnScrollDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */