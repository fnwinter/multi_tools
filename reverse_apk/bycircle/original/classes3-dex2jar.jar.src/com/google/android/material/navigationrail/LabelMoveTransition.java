package com.google.android.material.navigationrail;

import android.animation.Animator;
import android.animation.ValueAnimator;
import android.view.View;
import android.view.ViewGroup;
import androidx.transition.Transition;
import androidx.transition.TransitionValues;

class LabelMoveTransition extends Transition {
  private static final float HORIZONTAL_DISTANCE = -30.0F;
  
  private static final String LABEL_VISIBILITY = "NavigationRailLabelVisibility";
  
  public void captureEndValues(TransitionValues paramTransitionValues) {
    paramTransitionValues.values.put("NavigationRailLabelVisibility", Integer.valueOf(paramTransitionValues.view.getVisibility()));
  }
  
  public void captureStartValues(TransitionValues paramTransitionValues) {
    paramTransitionValues.values.put("NavigationRailLabelVisibility", Integer.valueOf(paramTransitionValues.view.getVisibility()));
  }
  
  public Animator createAnimator(ViewGroup paramViewGroup, TransitionValues paramTransitionValues1, TransitionValues paramTransitionValues2) {
    if (paramTransitionValues1 == null || paramTransitionValues2 == null || paramTransitionValues1.values.get("NavigationRailLabelVisibility") == null || paramTransitionValues2.values.get("NavigationRailLabelVisibility") == null)
      return super.createAnimator(paramViewGroup, paramTransitionValues1, paramTransitionValues2); 
    if (((Integer)paramTransitionValues1.values.get("NavigationRailLabelVisibility")).intValue() != 8 || ((Integer)paramTransitionValues2.values.get("NavigationRailLabelVisibility")).intValue() != 0)
      return super.createAnimator(paramViewGroup, paramTransitionValues1, paramTransitionValues2); 
    View view = paramTransitionValues2.view;
    ValueAnimator valueAnimator = ValueAnimator.ofFloat(new float[] { 0.0F, 1.0F });
    valueAnimator.addUpdateListener(new LabelMoveTransition$$ExternalSyntheticLambda0(view));
    return (Animator)valueAnimator;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\navigationrail\LabelMoveTransition.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */