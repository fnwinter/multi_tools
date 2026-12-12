package com.contrarywind.timer;

import com.contrarywind.view.WheelView;
import java.util.TimerTask;

public final class InertiaTimerTask extends TimerTask {
  private float mCurrentVelocityY;
  
  private final float mFirstVelocityY;
  
  private final WheelView mWheelView;
  
  public InertiaTimerTask(WheelView paramWheelView, float paramFloat) {
    this.mWheelView = paramWheelView;
    this.mFirstVelocityY = paramFloat;
    this.mCurrentVelocityY = 2.14748365E9F;
  }
  
  public final void run() {
    if (this.mCurrentVelocityY == 2.14748365E9F) {
      float f4 = Math.abs(this.mFirstVelocityY);
      float f3 = 2000.0F;
      if (f4 > 2000.0F) {
        if (this.mFirstVelocityY <= 0.0F)
          f3 = -2000.0F; 
        this.mCurrentVelocityY = f3;
      } else {
        this.mCurrentVelocityY = this.mFirstVelocityY;
      } 
    } 
    if (Math.abs(this.mCurrentVelocityY) >= 0.0F && Math.abs(this.mCurrentVelocityY) <= 20.0F) {
      this.mWheelView.cancelFuture();
      this.mWheelView.getHandler().sendEmptyMessage(2000);
      return;
    } 
    int i = (int)(this.mCurrentVelocityY / 100.0F);
    WheelView wheelView = this.mWheelView;
    float f1 = wheelView.getTotalScrollY();
    float f2 = i;
    wheelView.setTotalScrollY(f1 - f2);
    if (!this.mWheelView.isLoop()) {
      float f3;
      f1 = this.mWheelView.getItemHeight();
      float f4 = -this.mWheelView.getInitPosition() * f1;
      float f5 = (this.mWheelView.getItemsCount() - 1 - this.mWheelView.getInitPosition()) * f1;
      double d2 = this.mWheelView.getTotalScrollY();
      double d1 = f1 * 0.25D;
      if (d2 - d1 < f4) {
        f1 = this.mWheelView.getTotalScrollY() + f2;
        f3 = f5;
      } else {
        f1 = f4;
        f3 = f5;
        if (this.mWheelView.getTotalScrollY() + d1 > f5) {
          f3 = this.mWheelView.getTotalScrollY() + f2;
          f1 = f4;
        } 
      } 
      if (this.mWheelView.getTotalScrollY() <= f1) {
        this.mCurrentVelocityY = 40.0F;
        this.mWheelView.setTotalScrollY((int)f1);
      } else if (this.mWheelView.getTotalScrollY() >= f3) {
        this.mWheelView.setTotalScrollY((int)f3);
        this.mCurrentVelocityY = -40.0F;
      } 
    } 
    f1 = this.mCurrentVelocityY;
    if (f1 < 0.0F) {
      this.mCurrentVelocityY = f1 + 20.0F;
    } else {
      this.mCurrentVelocityY = f1 - 20.0F;
    } 
    this.mWheelView.getHandler().sendEmptyMessage(1000);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\contrarywind\timer\InertiaTimerTask.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */