package com.google.android.material.bottomnavigation;

import android.content.Context;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import androidx.appcompat.widget.TintTypedArray;
import androidx.core.view.WindowInsetsCompat;
import com.google.android.material.R;
import com.google.android.material.internal.ThemeEnforcement;
import com.google.android.material.internal.ViewUtils;
import com.google.android.material.navigation.NavigationBarMenuView;
import com.google.android.material.navigation.NavigationBarView;

public class BottomNavigationView extends NavigationBarView {
  private static final int MAX_ITEM_COUNT = 6;
  
  public BottomNavigationView(Context paramContext) {
    this(paramContext, (AttributeSet)null);
  }
  
  public BottomNavigationView(Context paramContext, AttributeSet paramAttributeSet) {
    this(paramContext, paramAttributeSet, R.attr.bottomNavigationStyle);
  }
  
  public BottomNavigationView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    this(paramContext, paramAttributeSet, paramInt, R.style.Widget_Design_BottomNavigationView);
  }
  
  public BottomNavigationView(Context paramContext, AttributeSet paramAttributeSet, int paramInt1, int paramInt2) {
    super(paramContext, paramAttributeSet, paramInt1, paramInt2);
    TintTypedArray tintTypedArray = ThemeEnforcement.obtainTintedStyledAttributes(getContext(), paramAttributeSet, R.styleable.BottomNavigationView, paramInt1, paramInt2, new int[0]);
    setItemHorizontalTranslationEnabled(tintTypedArray.getBoolean(R.styleable.BottomNavigationView_itemHorizontalTranslationEnabled, true));
    if (tintTypedArray.hasValue(R.styleable.BottomNavigationView_android_minHeight))
      setMinimumHeight(tintTypedArray.getDimensionPixelSize(R.styleable.BottomNavigationView_android_minHeight, 0)); 
    tintTypedArray.recycle();
    applyWindowInsets();
  }
  
  private void applyWindowInsets() {
    ViewUtils.doOnApplyWindowInsets((View)this, new ViewUtils.OnApplyWindowInsetsListener() {
          final BottomNavigationView this$0;
          
          public WindowInsetsCompat onApplyWindowInsets(View param1View, WindowInsetsCompat param1WindowInsetsCompat, ViewUtils.RelativePadding param1RelativePadding) {
            param1RelativePadding.bottom += param1WindowInsetsCompat.getSystemWindowInsetBottom();
            int i = param1View.getLayoutDirection();
            boolean bool = true;
            if (i != 1)
              bool = false; 
            i = param1WindowInsetsCompat.getSystemWindowInsetLeft();
            int j = param1WindowInsetsCompat.getSystemWindowInsetRight();
            int m = param1RelativePadding.start;
            if (bool) {
              k = j;
            } else {
              k = i;
            } 
            param1RelativePadding.start = m + k;
            int k = param1RelativePadding.end;
            if (!bool)
              i = j; 
            param1RelativePadding.end = k + i;
            param1RelativePadding.applyToView(param1View);
            return param1WindowInsetsCompat;
          }
        });
  }
  
  private int makeMinHeightSpec(int paramInt) {
    int j = getSuggestedMinimumHeight();
    int i = paramInt;
    if (View.MeasureSpec.getMode(paramInt) != 1073741824) {
      i = paramInt;
      if (j > 0) {
        i = getPaddingTop();
        int k = getPaddingBottom();
        i = View.MeasureSpec.makeMeasureSpec(Math.max(View.MeasureSpec.getSize(paramInt), j + i + k), -2147483648);
      } 
    } 
    return i;
  }
  
  protected NavigationBarMenuView createNavigationBarMenuView(Context paramContext) {
    return new BottomNavigationMenuView(paramContext);
  }
  
  public int getMaxItemCount() {
    return 6;
  }
  
  public boolean isItemHorizontalTranslationEnabled() {
    return ((BottomNavigationMenuView)getMenuView()).isItemHorizontalTranslationEnabled();
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    super.onMeasure(paramInt1, makeMinHeightSpec(paramInt2));
    if (View.MeasureSpec.getMode(paramInt2) != 1073741824)
      setMeasuredDimension(getMeasuredWidth(), Math.max(getMeasuredHeight(), getSuggestedMinimumHeight() + getPaddingTop() + getPaddingBottom())); 
  }
  
  public boolean onTouchEvent(MotionEvent paramMotionEvent) {
    super.onTouchEvent(paramMotionEvent);
    return true;
  }
  
  public void setItemHorizontalTranslationEnabled(boolean paramBoolean) {
    BottomNavigationMenuView bottomNavigationMenuView = (BottomNavigationMenuView)getMenuView();
    if (bottomNavigationMenuView.isItemHorizontalTranslationEnabled() != paramBoolean) {
      bottomNavigationMenuView.setItemHorizontalTranslationEnabled(paramBoolean);
      getPresenter().updateMenuView(false);
    } 
  }
  
  @Deprecated
  public void setOnNavigationItemReselectedListener(OnNavigationItemReselectedListener paramOnNavigationItemReselectedListener) {
    setOnItemReselectedListener(paramOnNavigationItemReselectedListener);
  }
  
  @Deprecated
  public void setOnNavigationItemSelectedListener(OnNavigationItemSelectedListener paramOnNavigationItemSelectedListener) {
    setOnItemSelectedListener(paramOnNavigationItemSelectedListener);
  }
  
  @Deprecated
  public static interface OnNavigationItemReselectedListener extends NavigationBarView.OnItemReselectedListener {}
  
  @Deprecated
  public static interface OnNavigationItemSelectedListener extends NavigationBarView.OnItemSelectedListener {}
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\bottomnavigation\BottomNavigationView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */