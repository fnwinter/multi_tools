package com.google.android.material.internal;

import android.animation.ValueAnimator;
import android.view.View;
import java.util.Collection;

public class MultiViewUpdateListener implements ValueAnimator.AnimatorUpdateListener {
  private final Listener listener;
  
  private final View[] views;
  
  public MultiViewUpdateListener(Listener paramListener, Collection<View> paramCollection) {
    this.listener = paramListener;
    this.views = paramCollection.<View>toArray(new View[0]);
  }
  
  public MultiViewUpdateListener(Listener paramListener, View... paramVarArgs) {
    this.listener = paramListener;
    this.views = paramVarArgs;
  }
  
  public static MultiViewUpdateListener alphaListener(Collection<View> paramCollection) {
    return new MultiViewUpdateListener(new MultiViewUpdateListener$$ExternalSyntheticLambda3(), paramCollection);
  }
  
  public static MultiViewUpdateListener alphaListener(View... paramVarArgs) {
    return new MultiViewUpdateListener(new MultiViewUpdateListener$$ExternalSyntheticLambda3(), paramVarArgs);
  }
  
  public static MultiViewUpdateListener scaleListener(Collection<View> paramCollection) {
    return new MultiViewUpdateListener(new MultiViewUpdateListener$$ExternalSyntheticLambda1(), paramCollection);
  }
  
  public static MultiViewUpdateListener scaleListener(View... paramVarArgs) {
    return new MultiViewUpdateListener(new MultiViewUpdateListener$$ExternalSyntheticLambda1(), paramVarArgs);
  }
  
  private static void setAlpha(ValueAnimator paramValueAnimator, View paramView) {
    paramView.setAlpha(((Float)paramValueAnimator.getAnimatedValue()).floatValue());
  }
  
  private static void setScale(ValueAnimator paramValueAnimator, View paramView) {
    Float float_ = (Float)paramValueAnimator.getAnimatedValue();
    paramView.setScaleX(float_.floatValue());
    paramView.setScaleY(float_.floatValue());
  }
  
  private static void setTranslationX(ValueAnimator paramValueAnimator, View paramView) {
    paramView.setTranslationX(((Float)paramValueAnimator.getAnimatedValue()).floatValue());
  }
  
  private static void setTranslationY(ValueAnimator paramValueAnimator, View paramView) {
    paramView.setTranslationY(((Float)paramValueAnimator.getAnimatedValue()).floatValue());
  }
  
  public static MultiViewUpdateListener translationXListener(Collection<View> paramCollection) {
    return new MultiViewUpdateListener(new MultiViewUpdateListener$$ExternalSyntheticLambda0(), paramCollection);
  }
  
  public static MultiViewUpdateListener translationXListener(View... paramVarArgs) {
    return new MultiViewUpdateListener(new MultiViewUpdateListener$$ExternalSyntheticLambda0(), paramVarArgs);
  }
  
  public static MultiViewUpdateListener translationYListener(Collection<View> paramCollection) {
    return new MultiViewUpdateListener(new MultiViewUpdateListener$$ExternalSyntheticLambda2(), paramCollection);
  }
  
  public static MultiViewUpdateListener translationYListener(View... paramVarArgs) {
    return new MultiViewUpdateListener(new MultiViewUpdateListener$$ExternalSyntheticLambda2(), paramVarArgs);
  }
  
  public void onAnimationUpdate(ValueAnimator paramValueAnimator) {
    for (View view : this.views)
      this.listener.onAnimationUpdate(paramValueAnimator, view); 
  }
  
  static interface Listener {
    void onAnimationUpdate(ValueAnimator param1ValueAnimator, View param1View);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\internal\MultiViewUpdateListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */