package com.contrarywind.timer;

import android.os.Handler;
import android.os.Message;
import com.contrarywind.view.WheelView;

public final class MessageHandler extends Handler {
  public static final int WHAT_INVALIDATE_LOOP_VIEW = 1000;
  
  public static final int WHAT_ITEM_SELECTED = 3000;
  
  public static final int WHAT_SMOOTH_SCROLL = 2000;
  
  private final WheelView wheelView;
  
  public MessageHandler(WheelView paramWheelView) {
    this.wheelView = paramWheelView;
  }
  
  public final void handleMessage(Message paramMessage) {
    int i = paramMessage.what;
    if (i != 1000) {
      if (i != 2000) {
        if (i == 3000)
          this.wheelView.onItemSelected(); 
      } else {
        this.wheelView.smoothScroll(WheelView.ACTION.FLING);
      } 
    } else {
      this.wheelView.invalidate();
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\contrarywind\timer\MessageHandler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */