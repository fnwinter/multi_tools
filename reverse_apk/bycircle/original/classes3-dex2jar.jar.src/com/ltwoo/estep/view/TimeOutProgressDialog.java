package com.ltwoo.estep.view;

import android.app.ProgressDialog;
import android.content.Context;
import android.os.Handler;
import android.os.Message;
import com.ltwoo.estep.R;
import java.util.Timer;
import java.util.TimerTask;

public class TimeOutProgressDialog extends ProgressDialog {
  public static final String TAG = "ProgressDialog";
  
  private Handler mHandler = new Handler() {
      final TimeOutProgressDialog this$0;
      
      public void handleMessage(Message param1Message) {
        if (TimeOutProgressDialog.-$$Nest$fgetmTimeOutListener(TimeOutProgressDialog.this) != null) {
          TimeOutProgressDialog.-$$Nest$fgetmTimeOutListener(TimeOutProgressDialog.this).onTimeOut(TimeOutProgressDialog.this);
          TimeOutProgressDialog.this.dismiss();
        } 
      }
    };
  
  private long mTimeOut = 0L;
  
  private OnTimeOutListener mTimeOutListener = null;
  
  private Timer mTimer = null;
  
  public TimeOutProgressDialog(Context paramContext) {
    super(paramContext);
  }
  
  public static TimeOutProgressDialog createProgressDialog(Context paramContext, long paramLong, OnTimeOutListener paramOnTimeOutListener) {
    TimeOutProgressDialog timeOutProgressDialog = new TimeOutProgressDialog(paramContext);
    timeOutProgressDialog.setMessage(paramContext.getString(R.string.loading));
    if (paramLong != 0L)
      timeOutProgressDialog.setTimeOut(paramLong, paramOnTimeOutListener); 
    return timeOutProgressDialog;
  }
  
  public void onStart() {
    super.onStart();
    if (this.mTimeOut > 0L) {
      this.mTimer = new Timer();
      TimerTask timerTask = new TimerTask() {
          final TimeOutProgressDialog this$0;
          
          public void run() {
            Message message = TimeOutProgressDialog.-$$Nest$fgetmHandler(TimeOutProgressDialog.this).obtainMessage();
            TimeOutProgressDialog.-$$Nest$fgetmHandler(TimeOutProgressDialog.this).sendMessage(message);
          }
        };
      this.mTimer.schedule(timerTask, this.mTimeOut);
    } 
  }
  
  protected void onStop() {
    super.onStop();
    Timer timer = this.mTimer;
    if (timer != null) {
      timer.cancel();
      this.mTimer = null;
    } 
  }
  
  public void setTimeOut(long paramLong, OnTimeOutListener paramOnTimeOutListener) {
    this.mTimeOut = paramLong;
    if (paramOnTimeOutListener != null)
      this.mTimeOutListener = paramOnTimeOutListener; 
  }
  
  public static interface OnTimeOutListener {
    void onTimeOut(ProgressDialog param1ProgressDialog);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\view\TimeOutProgressDialog.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */