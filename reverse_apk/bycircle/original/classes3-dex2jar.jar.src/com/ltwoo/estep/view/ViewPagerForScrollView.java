package com.ltwoo.estep.view;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import androidx.viewpager.widget.ViewPager;

public class ViewPagerForScrollView extends ViewPager {
  public ViewPagerForScrollView(Context paramContext) {
    super(paramContext);
  }
  
  public ViewPagerForScrollView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    byte b = 0;
    int i;
    for (i = 0; b < getChildCount(); i = paramInt2) {
      View view = getChildAt(b);
      view.measure(paramInt1, View.MeasureSpec.makeMeasureSpec(0, 0));
      int j = view.getMeasuredHeight();
      paramInt2 = i;
      if (j > i)
        paramInt2 = j; 
      b++;
    } 
    super.onMeasure(paramInt1, View.MeasureSpec.makeMeasureSpec(i, 1073741824));
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\view\ViewPagerForScrollView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */