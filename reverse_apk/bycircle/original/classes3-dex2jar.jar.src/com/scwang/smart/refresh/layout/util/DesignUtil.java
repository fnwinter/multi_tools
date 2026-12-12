package com.scwang.smart.refresh.layout.util;

import android.view.View;
import android.view.ViewGroup;
import com.google.android.material.appbar.AppBarLayout;
import com.scwang.smart.refresh.layout.api.RefreshKernel;
import com.scwang.smart.refresh.layout.listener.CoordinatorLayoutListener;

public class DesignUtil {
  public static void checkCoordinatorLayout(View paramView, RefreshKernel paramRefreshKernel, CoordinatorLayoutListener paramCoordinatorLayoutListener) {
    try {
      if (paramView instanceof androidx.coordinatorlayout.widget.CoordinatorLayout) {
        paramRefreshKernel.getRefreshLayout().setEnableNestedScroll(false);
        ViewGroup viewGroup = (ViewGroup)paramView;
        for (int i = viewGroup.getChildCount() - 1; i >= 0; i--) {
          View view = viewGroup.getChildAt(i);
          if (view instanceof AppBarLayout) {
            AppBarLayout appBarLayout = (AppBarLayout)view;
            AppBarLayout.OnOffsetChangedListener onOffsetChangedListener = new AppBarLayout.OnOffsetChangedListener() {
                final CoordinatorLayoutListener val$listener;
                
                public void onOffsetChanged(AppBarLayout param1AppBarLayout, int param1Int) {
                  boolean bool1;
                  CoordinatorLayoutListener coordinatorLayoutListener = listener;
                  boolean bool2 = true;
                  if (param1Int >= 0) {
                    bool1 = true;
                  } else {
                    bool1 = false;
                  } 
                  if (param1AppBarLayout.getTotalScrollRange() + param1Int > 0)
                    bool2 = false; 
                  coordinatorLayoutListener.onCoordinatorUpdate(bool1, bool2);
                }
              };
            super(paramCoordinatorLayoutListener);
            appBarLayout.addOnOffsetChangedListener(onOffsetChangedListener);
          } 
        } 
      } 
    } finally {
      paramView = null;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\scwang\smart\refresh\layou\\util\DesignUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */