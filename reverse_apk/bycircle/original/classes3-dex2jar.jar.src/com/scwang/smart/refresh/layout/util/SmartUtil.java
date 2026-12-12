package com.scwang.smart.refresh.layout.util;

import android.content.res.Resources;
import android.graphics.PointF;
import android.view.View;
import android.view.ViewGroup;
import android.view.animation.Interpolator;
import android.webkit.WebView;
import android.widget.AbsListView;
import android.widget.ScrollView;
import androidx.core.widget.NestedScrollView;
import androidx.recyclerview.widget.RecyclerView;
import com.scwang.smart.refresh.layout.kernel.R;

public class SmartUtil implements Interpolator {
  public static int INTERPOLATOR_DECELERATE = 1;
  
  public static int INTERPOLATOR_VISCOUS_FLUID = 0;
  
  private static final float VISCOUS_FLUID_NORMALIZE;
  
  private static final float VISCOUS_FLUID_OFFSET;
  
  private static final float VISCOUS_FLUID_SCALE = 8.0F;
  
  private static float density = (Resources.getSystem().getDisplayMetrics()).density;
  
  private int type;
  
  static {
    float f = 1.0F / viscousFluid(1.0F);
    VISCOUS_FLUID_NORMALIZE = f;
    VISCOUS_FLUID_OFFSET = 1.0F - f * viscousFluid(1.0F);
  }
  
  public SmartUtil(int paramInt) {
    this.type = paramInt;
  }
  
  public static boolean canLoadMore(View paramView, PointF paramPointF, boolean paramBoolean) {
    Object object;
    boolean bool2 = true;
    if (paramView.canScrollVertically(1) && paramView.getVisibility() == 0)
      return false; 
    if (paramView instanceof ViewGroup && paramPointF != null && !isScrollableView(paramView)) {
      ViewGroup viewGroup = (ViewGroup)paramView;
      int i = viewGroup.getChildCount();
      PointF pointF = new PointF();
      while (i > 0) {
        View view = viewGroup.getChildAt(i - 1);
        if (isTransformedTouchPointInView((View)viewGroup, view, paramPointF.x, paramPointF.y, pointF)) {
          object = view.getTag(R.id.srl_tag);
          if ("fixed".equals(object) || "fixed-top".equals(object))
            return false; 
          paramPointF.offset(pointF.x, pointF.y);
          paramBoolean = canLoadMore(view, paramPointF, paramBoolean);
          paramPointF.offset(-pointF.x, -pointF.y);
          return paramBoolean;
        } 
        i--;
      } 
    } 
    boolean bool1 = bool2;
    if (!paramBoolean)
      if (object.canScrollVertically(-1)) {
        bool1 = bool2;
      } else {
        bool1 = false;
      }  
    return bool1;
  }
  
  public static boolean canRefresh(View paramView, PointF paramPointF) {
    if (paramView.canScrollVertically(-1) && paramView.getVisibility() == 0)
      return false; 
    if (paramView instanceof ViewGroup && paramPointF != null) {
      ViewGroup viewGroup = (ViewGroup)paramView;
      int i = viewGroup.getChildCount();
      PointF pointF = new PointF();
      while (i > 0) {
        paramView = viewGroup.getChildAt(i - 1);
        if (isTransformedTouchPointInView((View)viewGroup, paramView, paramPointF.x, paramPointF.y, pointF)) {
          Object object = paramView.getTag(R.id.srl_tag);
          if ("fixed".equals(object) || "fixed-bottom".equals(object))
            return false; 
          paramPointF.offset(pointF.x, pointF.y);
          boolean bool = canRefresh(paramView, paramPointF);
          paramPointF.offset(-pointF.x, -pointF.y);
          return bool;
        } 
        i--;
      } 
    } 
    return true;
  }
  
  public static int dp2px(float paramFloat) {
    return (int)(paramFloat * density + 0.5F);
  }
  
  public static void fling(View paramView, int paramInt) {
    if (paramView instanceof ScrollView) {
      ((ScrollView)paramView).fling(paramInt);
    } else if (paramView instanceof AbsListView) {
      ((AbsListView)paramView).fling(paramInt);
    } else if (paramView instanceof WebView) {
      ((WebView)paramView).flingScroll(0, paramInt);
    } else if (paramView instanceof NestedScrollView) {
      ((NestedScrollView)paramView).fling(paramInt);
    } else if (paramView instanceof RecyclerView) {
      ((RecyclerView)paramView).fling(0, paramInt);
    } 
  }
  
  public static boolean isContentView(View paramView) {
    boolean bool1 = paramView instanceof com.scwang.smart.refresh.layout.api.RefreshComponent;
    boolean bool = false;
    if (bool1)
      return false; 
    if (isScrollableView(paramView) || paramView instanceof androidx.viewpager.widget.ViewPager || paramView instanceof androidx.core.view.NestedScrollingParent)
      bool = true; 
    return bool;
  }
  
  public static boolean isScrollableView(View paramView) {
    boolean bool1 = paramView instanceof com.scwang.smart.refresh.layout.api.RefreshComponent;
    boolean bool = false;
    if (bool1)
      return false; 
    if (paramView instanceof AbsListView || paramView instanceof ScrollView || paramView instanceof androidx.core.view.ScrollingView || paramView instanceof WebView || paramView instanceof androidx.core.view.NestedScrollingChild)
      bool = true; 
    return bool;
  }
  
  public static boolean isTransformedTouchPointInView(View paramView1, View paramView2, float paramFloat1, float paramFloat2, PointF paramPointF) {
    boolean bool;
    if (paramView2.getVisibility() != 0)
      return false; 
    float[] arrayOfFloat = new float[2];
    arrayOfFloat[0] = paramFloat1;
    arrayOfFloat[1] = paramFloat2;
    arrayOfFloat[0] = (paramView1.getScrollX() - paramView2.getLeft()) + paramFloat1;
    float f1 = arrayOfFloat[1] + (paramView1.getScrollY() - paramView2.getTop());
    arrayOfFloat[1] = f1;
    float f2 = arrayOfFloat[0];
    if (f2 >= 0.0F && f1 >= 0.0F && f2 < paramView2.getWidth() && arrayOfFloat[1] < paramView2.getHeight()) {
      bool = true;
    } else {
      bool = false;
    } 
    if (bool && paramPointF != null)
      paramPointF.set(arrayOfFloat[0] - paramFloat1, arrayOfFloat[1] - paramFloat2); 
    return bool;
  }
  
  public static int measureViewHeight(View paramView) {
    int i;
    ViewGroup.LayoutParams layoutParams2 = paramView.getLayoutParams();
    ViewGroup.LayoutParams layoutParams1 = layoutParams2;
    if (layoutParams2 == null)
      layoutParams1 = new ViewGroup.LayoutParams(-1, -2); 
    int j = ViewGroup.getChildMeasureSpec(0, 0, layoutParams1.width);
    if (layoutParams1.height > 0) {
      i = View.MeasureSpec.makeMeasureSpec(layoutParams1.height, 1073741824);
    } else {
      i = View.MeasureSpec.makeMeasureSpec(0, 0);
    } 
    paramView.measure(j, i);
    return paramView.getMeasuredHeight();
  }
  
  public static float px2dp(int paramInt) {
    return paramInt / density;
  }
  
  public static void scrollListBy(AbsListView paramAbsListView, int paramInt) {
    paramAbsListView.scrollListBy(paramInt);
  }
  
  private static float viscousFluid(float paramFloat) {
    paramFloat *= 8.0F;
    if (paramFloat < 1.0F) {
      paramFloat -= 1.0F - (float)Math.exp(-paramFloat);
    } else {
      paramFloat = 0.36787945F + (1.0F - (float)Math.exp((1.0F - paramFloat))) * 0.63212055F;
    } 
    return paramFloat;
  }
  
  public float getInterpolation(float paramFloat) {
    if (this.type == INTERPOLATOR_DECELERATE) {
      paramFloat = 1.0F - paramFloat;
      return 1.0F - paramFloat * paramFloat;
    } 
    float f = VISCOUS_FLUID_NORMALIZE * viscousFluid(paramFloat);
    paramFloat = f;
    if (f > 0.0F)
      paramFloat = f + VISCOUS_FLUID_OFFSET; 
    return paramFloat;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layou\\util\SmartUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */