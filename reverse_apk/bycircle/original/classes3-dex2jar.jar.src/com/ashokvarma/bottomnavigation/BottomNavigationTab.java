package com.ashokvarma.bottomnavigation;

import android.animation.ValueAnimator;
import android.content.Context;
import android.content.res.ColorStateList;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.StateListDrawable;
import android.util.AttributeSet;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;
import androidx.core.graphics.drawable.DrawableCompat;

abstract class BottomNavigationTab extends FrameLayout {
  protected BadgeItem badgeItem;
  
  BadgeTextView badgeView;
  
  View containerView;
  
  FrameLayout iconContainerView;
  
  ImageView iconView;
  
  boolean isActive = false;
  
  protected boolean isInActiveIconSet = false;
  
  protected boolean isNoTitleMode;
  
  TextView labelView;
  
  protected int mActiveColor;
  
  protected int mActiveWidth;
  
  protected int mBackgroundColor;
  
  protected Drawable mCompactIcon;
  
  protected Drawable mCompactInActiveIcon;
  
  protected int mInActiveColor;
  
  protected int mInActiveWidth;
  
  protected String mLabel;
  
  protected int mPosition;
  
  protected int paddingTopActive;
  
  protected int paddingTopInActive;
  
  public BottomNavigationTab(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public BottomNavigationTab(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, 0);
  }
  
  public BottomNavigationTab(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  public BottomNavigationTab(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
    init();
  }
  
  public int getActiveColor() {
    return this.mActiveColor;
  }
  
  public boolean getIsNoTitleMode() {
    return this.isNoTitleMode;
  }
  
  public int getPosition() {
    return this.mPosition;
  }
  
  void init() {
    setLayoutParams(new ViewGroup.LayoutParams(-2, -1));
  }
  
  public void initialise(boolean paramBoolean) {
    this.iconView.setSelected(false);
    if (this.isInActiveIconSet) {
      StateListDrawable stateListDrawable = new StateListDrawable();
      Drawable drawable = this.mCompactIcon;
      stateListDrawable.addState(new int[] { 16842913 }, drawable);
      drawable = this.mCompactInActiveIcon;
      stateListDrawable.addState(new int[] { -16842913 }, drawable);
      drawable = this.mCompactInActiveIcon;
      stateListDrawable.addState(new int[0], drawable);
      this.iconView.setImageDrawable((Drawable)stateListDrawable);
    } else {
      if (paramBoolean) {
        Drawable drawable = this.mCompactIcon;
        int[] arrayOfInt = new int[0];
        int i = this.mActiveColor;
        int j = this.mInActiveColor;
        DrawableCompat.setTintList(drawable, new ColorStateList(new int[][] { { 16842913 }, , { -16842913 }, , arrayOfInt }, new int[] { i, j, j }));
      } else {
        Drawable drawable = this.mCompactIcon;
        int i = this.mBackgroundColor;
        int j = this.mInActiveColor;
        DrawableCompat.setTintList(drawable, new ColorStateList(new int[][] { { 16842913 }, , { -16842913 }, , {} }, new int[] { i, j, j }));
      } 
      this.iconView.setImageDrawable(this.mCompactIcon);
    } 
    if (this.isNoTitleMode) {
      this.labelView.setVisibility(8);
      FrameLayout.LayoutParams layoutParams = (FrameLayout.LayoutParams)this.iconContainerView.getLayoutParams();
      layoutParams.gravity = 17;
      setNoTitleIconContainerParams(layoutParams);
      this.iconContainerView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
      layoutParams = (FrameLayout.LayoutParams)this.iconView.getLayoutParams();
      setNoTitleIconParams(layoutParams);
      this.iconView.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    } 
  }
  
  public void select(boolean paramBoolean, int paramInt) {
    this.isActive = true;
    ValueAnimator valueAnimator = ValueAnimator.ofInt(new int[] { this.containerView.getPaddingTop(), this.paddingTopActive });
    valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final BottomNavigationTab this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            BottomNavigationTab.this.containerView.setPadding(BottomNavigationTab.this.containerView.getPaddingLeft(), ((Integer)param1ValueAnimator.getAnimatedValue()).intValue(), BottomNavigationTab.this.containerView.getPaddingRight(), BottomNavigationTab.this.containerView.getPaddingBottom());
          }
        });
    valueAnimator.setDuration(paramInt);
    valueAnimator.start();
    this.iconView.setSelected(true);
    if (paramBoolean) {
      this.labelView.setTextColor(this.mActiveColor);
    } else {
      this.labelView.setTextColor(this.mBackgroundColor);
    } 
    BadgeItem badgeItem = this.badgeItem;
    if (badgeItem != null)
      badgeItem.select(); 
  }
  
  public void setActiveColor(int paramInt) {
    this.mActiveColor = paramInt;
  }
  
  public void setActiveWidth(int paramInt) {
    this.mActiveWidth = paramInt;
  }
  
  public void setBadgeItem(BadgeItem paramBadgeItem) {
    this.badgeItem = paramBadgeItem;
  }
  
  public void setIcon(Drawable paramDrawable) {
    this.mCompactIcon = DrawableCompat.wrap(paramDrawable);
  }
  
  public void setInactiveColor(int paramInt) {
    this.mInActiveColor = paramInt;
    this.labelView.setTextColor(paramInt);
  }
  
  public void setInactiveIcon(Drawable paramDrawable) {
    this.mCompactInActiveIcon = DrawableCompat.wrap(paramDrawable);
    this.isInActiveIconSet = true;
  }
  
  public void setInactiveWidth(int paramInt) {
    this.mInActiveWidth = paramInt;
    ViewGroup.LayoutParams layoutParams = getLayoutParams();
    layoutParams.width = this.mInActiveWidth;
    setLayoutParams(layoutParams);
  }
  
  public void setIsNoTitleMode(boolean paramBoolean) {
    this.isNoTitleMode = paramBoolean;
  }
  
  public void setItemBackgroundColor(int paramInt) {
    this.mBackgroundColor = paramInt;
  }
  
  public void setLabel(String paramString) {
    this.mLabel = paramString;
    this.labelView.setText(paramString);
  }
  
  protected abstract void setNoTitleIconContainerParams(FrameLayout.LayoutParams paramLayoutParams);
  
  protected abstract void setNoTitleIconParams(FrameLayout.LayoutParams paramLayoutParams);
  
  public void setPosition(int paramInt) {
    this.mPosition = paramInt;
  }
  
  public void unSelect(boolean paramBoolean, int paramInt) {
    this.isActive = false;
    ValueAnimator valueAnimator = ValueAnimator.ofInt(new int[] { this.containerView.getPaddingTop(), this.paddingTopInActive });
    valueAnimator.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
          final BottomNavigationTab this$0;
          
          public void onAnimationUpdate(ValueAnimator param1ValueAnimator) {
            BottomNavigationTab.this.containerView.setPadding(BottomNavigationTab.this.containerView.getPaddingLeft(), ((Integer)param1ValueAnimator.getAnimatedValue()).intValue(), BottomNavigationTab.this.containerView.getPaddingRight(), BottomNavigationTab.this.containerView.getPaddingBottom());
          }
        });
    valueAnimator.setDuration(paramInt);
    valueAnimator.start();
    this.labelView.setTextColor(this.mInActiveColor);
    this.iconView.setSelected(false);
    BadgeItem badgeItem = this.badgeItem;
    if (badgeItem != null)
      badgeItem.unSelect(); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigation\BottomNavigationTab.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */