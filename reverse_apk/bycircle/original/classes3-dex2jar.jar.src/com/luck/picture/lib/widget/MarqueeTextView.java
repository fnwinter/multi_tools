package com.luck.picture.lib.widget;

import android.content.Context;
import android.graphics.Rect;
import android.util.AttributeSet;

public class MarqueeTextView extends MediumBoldTextView {
  public MarqueeTextView(Context paramContext) {
    super(paramContext);
  }
  
  public MarqueeTextView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
  }
  
  public boolean isFocused() {
    return true;
  }
  
  public boolean isSelected() {
    return true;
  }
  
  protected void onFocusChanged(boolean paramBoolean, int paramInt, Rect paramRect) {
    if (paramBoolean)
      super.onFocusChanged(true, paramInt, paramRect); 
  }
  
  public void onWindowFocusChanged(boolean paramBoolean) {
    if (paramBoolean)
      super.onWindowFocusChanged(true); 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\widget\MarqueeTextView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */