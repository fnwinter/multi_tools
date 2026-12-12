package com.lxj.xpopup.animator;

import android.animation.TimeInterpolator;
import android.view.View;
import android.view.ViewPropertyAnimator;
import androidx.interpolator.view.animation.FastOutSlowInInterpolator;
import com.lxj.xpopup.enums.PopupAnimation;

public class TranslateAnimator extends PopupAnimator {
  public float endTranslationX;
  
  public float endTranslationY;
  
  public float startTranslationX;
  
  public float startTranslationY;
  
  public TranslateAnimator(View paramView, int paramInt, PopupAnimation paramPopupAnimation) {
    super(paramView, paramInt, paramPopupAnimation);
  }
  
  private void applyTranslation() {
    int i = null.$SwitchMap$com$lxj$xpopup$enums$PopupAnimation[this.popupAnimation.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          if (i == 4)
            this.targetView.setTranslationY((((View)this.targetView.getParent()).getMeasuredHeight() - this.targetView.getTop()) + this.targetView.getTranslationY()); 
        } else {
          this.targetView.setTranslationX((((View)this.targetView.getParent()).getMeasuredWidth() - this.targetView.getLeft()) + this.targetView.getTranslationX());
        } 
      } else {
        this.targetView.setTranslationY(-this.targetView.getBottom() + this.targetView.getTranslationY());
      } 
    } else {
      this.targetView.setTranslationX(-this.targetView.getRight() + this.targetView.getTranslationX());
    } 
  }
  
  public void animateDismiss() {
    ViewPropertyAnimator viewPropertyAnimator;
    if (this.animating)
      return; 
    int i = null.$SwitchMap$com$lxj$xpopup$enums$PopupAnimation[this.popupAnimation.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          if (i != 4) {
            viewPropertyAnimator = null;
          } else {
            this.startTranslationY = (((View)this.targetView.getParent()).getMeasuredHeight() - this.targetView.getTop());
            viewPropertyAnimator = this.targetView.animate().translationY(this.startTranslationY);
          } 
        } else {
          this.startTranslationX = (((View)this.targetView.getParent()).getMeasuredWidth() - this.targetView.getLeft());
          viewPropertyAnimator = this.targetView.animate().translationX(this.startTranslationX);
        } 
      } else {
        this.startTranslationY = -this.targetView.getBottom();
        viewPropertyAnimator = this.targetView.animate().translationY(this.startTranslationY);
      } 
    } else {
      this.startTranslationX = -this.targetView.getRight();
      viewPropertyAnimator = this.targetView.animate().translationX(this.startTranslationX);
    } 
    if (viewPropertyAnimator != null)
      observerAnimator(viewPropertyAnimator.setInterpolator((TimeInterpolator)new FastOutSlowInInterpolator()).setDuration((long)(this.animationDuration * 0.8D)).withLayer()).start(); 
  }
  
  public void animateShow() {
    // Byte code:
    //   0: getstatic com/lxj/xpopup/animator/TranslateAnimator$1.$SwitchMap$com$lxj$xpopup$enums$PopupAnimation : [I
    //   3: aload_0
    //   4: getfield popupAnimation : Lcom/lxj/xpopup/enums/PopupAnimation;
    //   7: invokevirtual ordinal : ()I
    //   10: iaload
    //   11: istore_1
    //   12: iload_1
    //   13: iconst_1
    //   14: if_icmpeq -> 55
    //   17: iload_1
    //   18: iconst_2
    //   19: if_icmpeq -> 37
    //   22: iload_1
    //   23: iconst_3
    //   24: if_icmpeq -> 55
    //   27: iload_1
    //   28: iconst_4
    //   29: if_icmpeq -> 37
    //   32: aconst_null
    //   33: astore_2
    //   34: goto -> 70
    //   37: aload_0
    //   38: getfield targetView : Landroid/view/View;
    //   41: invokevirtual animate : ()Landroid/view/ViewPropertyAnimator;
    //   44: aload_0
    //   45: getfield endTranslationY : F
    //   48: invokevirtual translationY : (F)Landroid/view/ViewPropertyAnimator;
    //   51: astore_2
    //   52: goto -> 70
    //   55: aload_0
    //   56: getfield targetView : Landroid/view/View;
    //   59: invokevirtual animate : ()Landroid/view/ViewPropertyAnimator;
    //   62: aload_0
    //   63: getfield endTranslationX : F
    //   66: invokevirtual translationX : (F)Landroid/view/ViewPropertyAnimator;
    //   69: astore_2
    //   70: aload_2
    //   71: ifnull -> 99
    //   74: aload_2
    //   75: new androidx/interpolator/view/animation/FastOutSlowInInterpolator
    //   78: dup
    //   79: invokespecial <init> : ()V
    //   82: invokevirtual setInterpolator : (Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;
    //   85: aload_0
    //   86: getfield animationDuration : I
    //   89: i2l
    //   90: invokevirtual setDuration : (J)Landroid/view/ViewPropertyAnimator;
    //   93: invokevirtual withLayer : ()Landroid/view/ViewPropertyAnimator;
    //   96: invokevirtual start : ()V
    //   99: ldc 'part'
    //   101: new java/lang/StringBuilder
    //   104: dup
    //   105: ldc 'start: '
    //   107: invokespecial <init> : (Ljava/lang/String;)V
    //   110: aload_0
    //   111: getfield targetView : Landroid/view/View;
    //   114: invokevirtual getTranslationY : ()F
    //   117: invokevirtual append : (F)Ljava/lang/StringBuilder;
    //   120: ldc '  endy: '
    //   122: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   125: aload_0
    //   126: getfield endTranslationY : F
    //   129: invokevirtual append : (F)Ljava/lang/StringBuilder;
    //   132: invokevirtual toString : ()Ljava/lang/String;
    //   135: invokestatic e : (Ljava/lang/String;Ljava/lang/String;)I
    //   138: pop
    //   139: return
  }
  
  public void initAnimator() {
    if (!this.hasInit) {
      this.endTranslationX = this.targetView.getTranslationX();
      this.endTranslationY = this.targetView.getTranslationY();
      applyTranslation();
      this.startTranslationX = this.targetView.getTranslationX();
      this.startTranslationY = this.targetView.getTranslationY();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\lxj\xpopup\animator\TranslateAnimator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */