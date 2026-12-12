package com.kongzue.dialogx.util.views;

import android.content.Context;
import android.util.AttributeSet;
import android.view.View;
import android.widget.BaseAdapter;
import android.widget.ListView;

public class PopMenuListView extends ListView {
  private float maxHeight = -1.0F;
  
  public PopMenuListView(Context paramContext) {
    super(paramContext);
  }
  
  public PopMenuListView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public PopMenuListView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
  }
  
  public float getMaxHeight() {
    return this.maxHeight;
  }
  
  public boolean isCanScroll() {
    int j = getCount();
    int i = getFirstVisiblePosition();
    int k = getLastVisiblePosition();
    boolean bool2 = true;
    boolean bool1 = bool2;
    if (i == 0)
      if (j != k + 1) {
        bool1 = bool2;
      } else {
        bool1 = false;
      }  
    return bool1;
  }
  
  protected void layoutChildren() {
    try {
      super.layoutChildren();
    } catch (IllegalStateException illegalStateException) {
      ((BaseAdapter)getAdapter()).notifyDataSetChanged();
      super.layoutChildren();
    } 
  }
  
  protected void onMeasure(int paramInt1, int paramInt2) {
    int j = View.MeasureSpec.getSize(paramInt2);
    float f = this.maxHeight;
    int i = paramInt2;
    if (f <= j) {
      i = paramInt2;
      if (f > -1.0F)
        i = View.MeasureSpec.makeMeasureSpec(Float.valueOf(f).intValue(), -2147483648); 
    } 
    super.onMeasure(paramInt1, i);
  }
  
  public PopMenuListView setMaxHeight(float paramFloat) {
    this.maxHeight = paramFloat;
    return this;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialog\\util\views\PopMenuListView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */