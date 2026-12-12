package com.angcyo.tablayout.delegate;

import androidx.viewpager.widget.ViewPager;
import com.angcyo.tablayout.DslTabLayout;
import com.angcyo.tablayout.ViewPagerDelegate;
import kotlin.Metadata;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

@Metadata(d1 = {"\0008\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\013\n\002\b\t\n\002\020\b\n\000\n\002\020\002\n\002\b\004\n\002\020\007\n\002\b\t\b\026\030\000 !2\0020\0012\0020\002:\001!B#\022\006\020\003\032\0020\004\022\b\020\005\032\004\030\0010\006\022\n\b\002\020\007\032\004\030\0010\b¢\006\002\020\tJ\b\020\021\032\0020\022H\026J\020\020\023\032\0020\0242\006\020\025\032\0020\022H\026J \020\026\032\0020\0242\006\020\027\032\0020\0222\006\020\030\032\0020\0312\006\020\032\032\0020\022H\026J\020\020\033\032\0020\0242\006\020\027\032\0020\022H\026J(\020\034\032\0020\0242\006\020\035\032\0020\0222\006\020\036\032\0020\0222\006\020\037\032\0020\b2\006\020 \032\0020\bH\026R\023\020\005\032\004\030\0010\006¢\006\b\n\000\032\004\b\n\020\013R\025\020\007\032\004\030\0010\b¢\006\n\n\002\020\016\032\004\b\f\020\rR\021\020\003\032\0020\004¢\006\b\n\000\032\004\b\017\020\020¨\006\""}, d2 = {"Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;", "Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;", "Lcom/angcyo/tablayout/ViewPagerDelegate;", "viewPager", "Landroidx/viewpager/widget/ViewPager;", "dslTabLayout", "Lcom/angcyo/tablayout/DslTabLayout;", "forceSmoothScroll", "", "(Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;)V", "getDslTabLayout", "()Lcom/angcyo/tablayout/DslTabLayout;", "getForceSmoothScroll", "()Ljava/lang/Boolean;", "Ljava/lang/Boolean;", "getViewPager", "()Landroidx/viewpager/widget/ViewPager;", "onGetCurrentItem", "", "onPageScrollStateChanged", "", "state", "onPageScrolled", "position", "positionOffset", "", "positionOffsetPixels", "onPageSelected", "onSetCurrentItem", "fromIndex", "toIndex", "reselect", "fromUser", "Companion", "ViewPager1Delegate_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
public class ViewPager1Delegate implements ViewPager.OnPageChangeListener, ViewPagerDelegate {
  public static final Companion Companion = new Companion(null);
  
  private final DslTabLayout dslTabLayout;
  
  private final Boolean forceSmoothScroll;
  
  private final ViewPager viewPager;
  
  public ViewPager1Delegate(ViewPager paramViewPager, DslTabLayout paramDslTabLayout, Boolean paramBoolean) {
    this.viewPager = paramViewPager;
    this.dslTabLayout = paramDslTabLayout;
    this.forceSmoothScroll = paramBoolean;
    paramViewPager.addOnPageChangeListener(this);
    if (paramDslTabLayout != null)
      paramDslTabLayout.setupViewPager(this); 
  }
  
  public final DslTabLayout getDslTabLayout() {
    return this.dslTabLayout;
  }
  
  public final Boolean getForceSmoothScroll() {
    return this.forceSmoothScroll;
  }
  
  public final ViewPager getViewPager() {
    return this.viewPager;
  }
  
  public int onGetCurrentItem() {
    return this.viewPager.getCurrentItem();
  }
  
  public void onPageScrollStateChanged(int paramInt) {
    DslTabLayout dslTabLayout = this.dslTabLayout;
    if (dslTabLayout != null)
      dslTabLayout.onPageScrollStateChanged(paramInt); 
  }
  
  public void onPageScrolled(int paramInt1, float paramFloat, int paramInt2) {
    DslTabLayout dslTabLayout = this.dslTabLayout;
    if (dslTabLayout != null)
      dslTabLayout.onPageScrolled(paramInt1, paramFloat, paramInt2); 
  }
  
  public void onPageSelected(int paramInt) {
    DslTabLayout dslTabLayout = this.dslTabLayout;
    if (dslTabLayout != null)
      dslTabLayout.onPageSelected(paramInt); 
  }
  
  public void onSetCurrentItem(int paramInt1, int paramInt2, boolean paramBoolean1, boolean paramBoolean2) {
    if (paramBoolean2) {
      Boolean bool = this.forceSmoothScroll;
      if (bool != null) {
        paramBoolean1 = bool.booleanValue();
      } else if (Math.abs(paramInt2 - paramInt1) <= 1) {
        paramBoolean1 = true;
      } else {
        paramBoolean1 = false;
      } 
      this.viewPager.setCurrentItem(paramInt2, paramBoolean1);
    } 
  }
  
  @Metadata(d1 = {"\000&\n\002\030\002\n\002\020\000\n\002\b\002\n\002\030\002\n\000\n\002\030\002\n\000\n\002\030\002\n\000\n\002\020\013\n\002\b\002\b\003\030\0002\0020\001B\007\b\002¢\006\002\020\002J)\020\003\032\0020\0042\006\020\005\032\0020\0062\b\020\007\032\004\030\0010\b2\n\b\002\020\t\032\004\030\0010\n¢\006\002\020\013¨\006\f"}, d2 = {"Lcom/angcyo/tablayout/delegate/ViewPager1Delegate$Companion;", "", "()V", "install", "Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;", "viewPager", "Landroidx/viewpager/widget/ViewPager;", "dslTabLayout", "Lcom/angcyo/tablayout/DslTabLayout;", "forceSmoothScroll", "", "(Landroidx/viewpager/widget/ViewPager;Lcom/angcyo/tablayout/DslTabLayout;Ljava/lang/Boolean;)Lcom/angcyo/tablayout/delegate/ViewPager1Delegate;", "ViewPager1Delegate_release"}, k = 1, mv = {1, 9, 0}, xi = 48)
  public static final class Companion {
    private Companion() {}
    
    public final ViewPager1Delegate install(ViewPager param1ViewPager, DslTabLayout param1DslTabLayout, Boolean param1Boolean) {
      Intrinsics.checkNotNullParameter(param1ViewPager, "viewPager");
      return new ViewPager1Delegate(param1ViewPager, param1DslTabLayout, param1Boolean);
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\angcyo\tablayout\delegate\ViewPager1Delegate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */