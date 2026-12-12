package com.youth.banner.util;

import android.content.Context;
import androidx.recyclerview.widget.LinearLayoutManager;
import androidx.recyclerview.widget.LinearSmoothScroller;
import androidx.recyclerview.widget.RecyclerView;
import androidx.viewpager2.widget.ViewPager2;
import com.youth.banner.Banner;
import java.lang.reflect.Field;

public class ScrollSpeedManger extends LinearLayoutManager {
  private Banner banner;
  
  public ScrollSpeedManger(Banner paramBanner, LinearLayoutManager paramLinearLayoutManager) {
    super(paramBanner.getContext(), paramLinearLayoutManager.getOrientation(), false);
    this.banner = paramBanner;
  }
  
  public static void reflectLayoutManager(Banner paramBanner) {
    if (paramBanner.getScrollTime() < 100)
      return; 
    try {
      ViewPager2 viewPager2 = paramBanner.getViewPager2();
      RecyclerView recyclerView = (RecyclerView)viewPager2.getChildAt(0);
      recyclerView.setOverScrollMode(2);
      ScrollSpeedManger scrollSpeedManger = new ScrollSpeedManger();
      this(paramBanner, (LinearLayoutManager)recyclerView.getLayoutManager());
      recyclerView.setLayoutManager((RecyclerView.LayoutManager)scrollSpeedManger);
      Field field = ViewPager2.class.getDeclaredField("mLayoutManager");
      field.setAccessible(true);
      field.set(viewPager2, scrollSpeedManger);
      field = ViewPager2.class.getDeclaredField("mPageTransformerAdapter");
      field.setAccessible(true);
      Object object2 = field.get(viewPager2);
      if (object2 != null) {
        field = object2.getClass().getDeclaredField("mLayoutManager");
        field.setAccessible(true);
        field.set(object2, scrollSpeedManger);
      } 
      field = ViewPager2.class.getDeclaredField("mScrollEventAdapter");
      field.setAccessible(true);
      Object object1 = field.get(viewPager2);
      if (object1 != null) {
        Field field1 = object1.getClass().getDeclaredField("mLayoutManager");
        field1.setAccessible(true);
        field1.set(object1, scrollSpeedManger);
      } 
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public void smoothScrollToPosition(RecyclerView paramRecyclerView, RecyclerView.State paramState, int paramInt) {
    LinearSmoothScroller linearSmoothScroller = new LinearSmoothScroller(paramRecyclerView.getContext()) {
        final ScrollSpeedManger this$0;
        
        protected int calculateTimeForDeceleration(int param1Int) {
          return ScrollSpeedManger.this.banner.getScrollTime();
        }
      };
    linearSmoothScroller.setTargetPosition(paramInt);
    startSmoothScroll((RecyclerView.SmoothScroller)linearSmoothScroller);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\youth\banne\\util\ScrollSpeedManger.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */