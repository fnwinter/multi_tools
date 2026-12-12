package com.google.android.material.behavior;

import android.view.ViewGroup;
import android.view.ViewPropertyAnimator;

abstract class HideViewOnScrollDelegate {
  abstract <V extends android.view.View> int getSize(V paramV, ViewGroup.MarginLayoutParams paramMarginLayoutParams);
  
  abstract int getTargetTranslation();
  
  abstract int getViewEdge();
  
  abstract <V extends android.view.View> ViewPropertyAnimator getViewTranslationAnimator(V paramV, int paramInt);
  
  abstract <V extends android.view.View> void setAdditionalHiddenOffset(V paramV, int paramInt1, int paramInt2);
  
  abstract <V extends android.view.View> void setViewTranslation(V paramV, int paramInt);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\behavior\HideViewOnScrollDelegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */