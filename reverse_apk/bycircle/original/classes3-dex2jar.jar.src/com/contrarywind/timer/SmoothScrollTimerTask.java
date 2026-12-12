package com.contrarywind.timer;

import com.contrarywind.view.WheelView;
import java.util.TimerTask;

public final class SmoothScrollTimerTask extends TimerTask {
  private int offset;
  
  private int realOffset;
  
  private int realTotalOffset;
  
  private final WheelView wheelView;
  
  public SmoothScrollTimerTask(WheelView paramWheelView, int paramInt) {
    this.wheelView = paramWheelView;
    this.offset = paramInt;
    this.realTotalOffset = Integer.MAX_VALUE;
    this.realOffset = 0;
  }
  
  public final void run() {
    if (this.realTotalOffset == Integer.MAX_VALUE)
      this.realTotalOffset = this.offset; 
    int i = this.realTotalOffset;
    int j = (int)(i * 0.1F);
    this.realOffset = j;
    if (j == 0)
      if (i < 0) {
        this.realOffset = -1;
      } else {
        this.realOffset = 1;
      }  
    if (Math.abs(i) <= 1) {
      this.wheelView.cancelFuture();
      this.wheelView.getHandler().sendEmptyMessage(3000);
    } else {
      WheelView wheelView = this.wheelView;
      wheelView.setTotalScrollY(wheelView.getTotalScrollY() + this.realOffset);
      if (!this.wheelView.isLoop()) {
        float f2 = this.wheelView.getItemHeight();
        float f3 = -this.wheelView.getInitPosition();
        float f1 = (this.wheelView.getItemsCount() - 1 - this.wheelView.getInitPosition());
        if (this.wheelView.getTotalScrollY() <= f3 * f2 || this.wheelView.getTotalScrollY() >= f1 * f2) {
          wheelView = this.wheelView;
          wheelView.setTotalScrollY(wheelView.getTotalScrollY() - this.realOffset);
          this.wheelView.cancelFuture();
          this.wheelView.getHandler().sendEmptyMessage(3000);
          return;
        } 
      } 
      this.wheelView.getHandler().sendEmptyMessage(1000);
      this.realTotalOffset -= this.realOffset;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\contrarywind\timer\SmoothScrollTimerTask.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */