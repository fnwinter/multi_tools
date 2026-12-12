package com.ltwoo.estep.base;

import android.app.Dialog;
import android.content.Context;
import android.os.Handler;
import com.ltwoo.estep.R;
import com.ltwoo.estep.utils.DialogUtils;
import io.reactivex.rxjava3.core.Observer;

public abstract class RxSubscriber<T> implements Observer<T> {
  private Context mContext;
  
  private Dialog mLoadDialog;
  
  private String msg;
  
  private boolean showDialog;
  
  public RxSubscriber(Context paramContext) {
    this(paramContext, paramContext.getString(R.string.please_wait), true);
  }
  
  public RxSubscriber(Context paramContext, String paramString, boolean paramBoolean) {
    this.mContext = paramContext;
    this.msg = paramString;
    this.showDialog = paramBoolean;
    onStart();
  }
  
  public RxSubscriber(Context paramContext, boolean paramBoolean) {
    this(paramContext, paramContext.getString(R.string.please_wait), paramBoolean);
  }
  
  protected abstract void _onError(String paramString);
  
  protected abstract void _onNext(T paramT);
  
  public void hideDialog() {
    this.showDialog = false;
  }
  
  public void onComplete() {
    if (this.showDialog)
      (new Handler()).postDelayed(new Runnable() {
            final RxSubscriber this$0;
            
            public void run() {
              DialogUtils.cancelDialogForLoading(RxSubscriber.-$$Nest$fgetmLoadDialog(RxSubscriber.this), RxSubscriber.-$$Nest$fgetmContext(RxSubscriber.this));
            }
          }500L); 
  }
  
  public void onError(Throwable paramThrowable) {
    if (this.showDialog)
      DialogUtils.cancelDialogForLoading(this.mLoadDialog, this.mContext); 
    _onError(paramThrowable.toString());
    paramThrowable.printStackTrace();
  }
  
  public void onNext(T paramT) {
    DialogUtils.cancelDialogForLoading(this.mLoadDialog, this.mContext);
    _onNext(paramT);
  }
  
  public void onStart() {
    if (this.showDialog)
      try {
        Handler handler = new Handler();
        this(this.mContext.getMainLooper());
        Runnable runnable = new Runnable() {
            final RxSubscriber this$0;
            
            public void run() {
              RxSubscriber rxSubscriber = RxSubscriber.this;
              RxSubscriber.-$$Nest$fputmLoadDialog(rxSubscriber, DialogUtils.showDialogForLoading(RxSubscriber.-$$Nest$fgetmContext(rxSubscriber), RxSubscriber.-$$Nest$fgetmsg(RxSubscriber.this), true));
            }
          };
        super(this);
        handler.post(runnable);
      } catch (Exception exception) {
        exception.printStackTrace();
        this.mLoadDialog.cancel();
      }  
  }
  
  public void showDialog() {
    this.showDialog = true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\base\RxSubscriber.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */