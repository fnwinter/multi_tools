package com.ltwoo.estep.view;

import android.content.Context;
import android.os.Handler;
import android.os.Message;
import android.os.SystemClock;
import android.util.AttributeSet;
import android.view.View;
import androidx.appcompat.widget.AppCompatImageView;
import java.lang.ref.WeakReference;

public class LongClickImageView extends AppCompatImageView {
  private MyHandler handler;
  
  private long intervalTime;
  
  private LongClickRepeatListener repeatListener;
  
  public LongClickImageView(Context paramContext) {
    super(paramContext);
    init();
  }
  
  public LongClickImageView(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    init();
  }
  
  public LongClickImageView(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    init();
  }
  
  private void init() {
    this.handler = new MyHandler(this);
    setOnLongClickListener(new View.OnLongClickListener() {
          final LongClickImageView this$0;
          
          public boolean onLongClick(View param1View) {
            (new Thread(new LongClickImageView.LongClickThread(null))).start();
            return true;
          }
        });
  }
  
  public void setLongClickRepeatListener(LongClickRepeatListener paramLongClickRepeatListener) {
    setLongClickRepeatListener(paramLongClickRepeatListener, 1000L);
  }
  
  public void setLongClickRepeatListener(LongClickRepeatListener paramLongClickRepeatListener, long paramLong) {
    this.repeatListener = paramLongClickRepeatListener;
    this.intervalTime = paramLong;
  }
  
  public static interface LongClickRepeatListener {
    void repeatAction();
  }
  
  private class LongClickThread implements Runnable {
    private int num;
    
    final LongClickImageView this$0;
    
    private LongClickThread() {}
    
    public void run() {
      while (LongClickImageView.this.isPressed()) {
        int i = this.num + 1;
        this.num = i;
        if (i % 5 == 0)
          LongClickImageView.-$$Nest$fgethandler(LongClickImageView.this).sendEmptyMessage(1); 
        SystemClock.sleep(LongClickImageView.-$$Nest$fgetintervalTime(LongClickImageView.this) / 5L);
      } 
    }
  }
  
  private static class MyHandler extends Handler {
    private final WeakReference<LongClickImageView> ref;
    
    MyHandler(LongClickImageView param1LongClickImageView) {
      this.ref = new WeakReference<>(param1LongClickImageView);
    }
    
    public void handleMessage(Message param1Message) {
      super.handleMessage(param1Message);
      LongClickImageView longClickImageView = this.ref.get();
      if (longClickImageView != null && LongClickImageView.-$$Nest$fgetrepeatListener(longClickImageView) != null)
        LongClickImageView.-$$Nest$fgetrepeatListener(longClickImageView).repeatAction(); 
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\view\LongClickImageView.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */