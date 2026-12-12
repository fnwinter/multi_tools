package com.ashokvarma.bottomnavigation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Animation;
import android.view.animation.Transformation;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;

class ShiftingBottomNavigationTab extends BottomNavigationTab {
  public ShiftingBottomNavigationTab(Context paramContext) {
    super(paramContext);
  }
  
  public ShiftingBottomNavigationTab(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public ShiftingBottomNavigationTab(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  public ShiftingBottomNavigationTab(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
  }
  
  void init() {
    this.paddingTopActive = (int)getResources().getDimension(R.dimen.shifting_height_top_padding_active);
    this.paddingTopInActive = (int)getResources().getDimension(R.dimen.shifting_height_top_padding_inactive);
    View view = LayoutInflater.from(getContext()).inflate(R.layout.shifting_bottom_navigation_item, (ViewGroup)this, true);
    this.containerView = view.findViewById(R.id.shifting_bottom_navigation_container);
    this.labelView = (TextView)view.findViewById(R.id.shifting_bottom_navigation_title);
    this.iconView = (ImageView)view.findViewById(R.id.shifting_bottom_navigation_icon);
    this.iconContainerView = (FrameLayout)view.findViewById(R.id.shifting_bottom_navigation_icon_container);
    this.badgeView = (BadgeTextView)view.findViewById(R.id.shifting_bottom_navigation_badge);
    super.init();
  }
  
  public void select(boolean paramBoolean, int paramInt) {
    super.select(paramBoolean, paramInt);
    ResizeWidthAnimation resizeWidthAnimation = new ResizeWidthAnimation((View)this, this.mActiveWidth);
    long l = paramInt;
    resizeWidthAnimation.setDuration(l);
    startAnimation(resizeWidthAnimation);
    this.labelView.animate().scaleY(1.0F).scaleX(1.0F).setDuration(l).start();
  }
  
  protected void setNoTitleIconContainerParams(FrameLayout.LayoutParams paramLayoutParams) {
    paramLayoutParams.height = getContext().getResources().getDimensionPixelSize(R.dimen.shifting_no_title_icon_container_height);
    paramLayoutParams.width = getContext().getResources().getDimensionPixelSize(R.dimen.shifting_no_title_icon_container_width);
  }
  
  protected void setNoTitleIconParams(FrameLayout.LayoutParams paramLayoutParams) {
    paramLayoutParams.height = getContext().getResources().getDimensionPixelSize(R.dimen.shifting_no_title_icon_height);
    paramLayoutParams.width = getContext().getResources().getDimensionPixelSize(R.dimen.shifting_no_title_icon_width);
  }
  
  public void unSelect(boolean paramBoolean, int paramInt) {
    super.unSelect(paramBoolean, paramInt);
    ResizeWidthAnimation resizeWidthAnimation = new ResizeWidthAnimation((View)this, this.mInActiveWidth);
    resizeWidthAnimation.setDuration(paramInt);
    startAnimation(resizeWidthAnimation);
    this.labelView.animate().scaleY(0.0F).scaleX(0.0F).setDuration(0L).start();
  }
  
  private class ResizeWidthAnimation extends Animation {
    private int mStartWidth;
    
    private View mView;
    
    private int mWidth;
    
    final ShiftingBottomNavigationTab this$0;
    
    ResizeWidthAnimation(View param1View, int param1Int) {
      this.mView = param1View;
      this.mWidth = param1Int;
      this.mStartWidth = param1View.getWidth();
    }
    
    protected void applyTransformation(float param1Float, Transformation param1Transformation) {
      ViewGroup.LayoutParams layoutParams = this.mView.getLayoutParams();
      int i = this.mStartWidth;
      layoutParams.width = i + (int)((this.mWidth - i) * param1Float);
      this.mView.requestLayout();
    }
    
    public boolean willChangeBounds() {
      return true;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigation\ShiftingBottomNavigationTab.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */