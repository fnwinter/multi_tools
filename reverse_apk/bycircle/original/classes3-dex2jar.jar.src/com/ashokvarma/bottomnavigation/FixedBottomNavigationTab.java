package com.ashokvarma.bottomnavigation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;

class FixedBottomNavigationTab extends BottomNavigationTab {
  float labelScale;
  
  public FixedBottomNavigationTab(Context paramContext) {
    super(paramContext);
  }
  
  public FixedBottomNavigationTab(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public FixedBottomNavigationTab(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  public FixedBottomNavigationTab(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
  }
  
  void init() {
    this.paddingTopActive = (int)getResources().getDimension(R.dimen.fixed_height_top_padding_active);
    this.paddingTopInActive = (int)getResources().getDimension(R.dimen.fixed_height_top_padding_inactive);
    View view = LayoutInflater.from(getContext()).inflate(R.layout.fixed_bottom_navigation_item, (ViewGroup)this, true);
    this.containerView = view.findViewById(R.id.fixed_bottom_navigation_container);
    this.labelView = (TextView)view.findViewById(R.id.fixed_bottom_navigation_title);
    this.iconView = (ImageView)view.findViewById(R.id.fixed_bottom_navigation_icon);
    this.iconContainerView = (FrameLayout)view.findViewById(R.id.fixed_bottom_navigation_icon_container);
    this.badgeView = (BadgeTextView)view.findViewById(R.id.fixed_bottom_navigation_badge);
    this.labelScale = getResources().getDimension(R.dimen.fixed_label_inactive) / getResources().getDimension(R.dimen.fixed_label_active);
    super.init();
  }
  
  public void select(boolean paramBoolean, int paramInt) {
    this.labelView.animate().scaleX(1.0F).scaleY(1.0F).setDuration(paramInt).start();
    super.select(paramBoolean, paramInt);
  }
  
  protected void setNoTitleIconContainerParams(FrameLayout.LayoutParams paramLayoutParams) {
    paramLayoutParams.height = getContext().getResources().getDimensionPixelSize(R.dimen.fixed_no_title_icon_container_height);
    paramLayoutParams.width = getContext().getResources().getDimensionPixelSize(R.dimen.fixed_no_title_icon_container_width);
  }
  
  protected void setNoTitleIconParams(FrameLayout.LayoutParams paramLayoutParams) {
    paramLayoutParams.height = getContext().getResources().getDimensionPixelSize(R.dimen.fixed_no_title_icon_height);
    paramLayoutParams.width = getContext().getResources().getDimensionPixelSize(R.dimen.fixed_no_title_icon_width);
  }
  
  public void unSelect(boolean paramBoolean, int paramInt) {
    this.labelView.animate().scaleX(this.labelScale).scaleY(this.labelScale).setDuration(paramInt).start();
    super.unSelect(paramBoolean, paramInt);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ashokvarma\bottomnavigation\FixedBottomNavigationTab.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */