package com.kongzue.dialogx.interfaces;

public interface ProgressViewInterface {
  void error();
  
  void loading();
  
  void noLoading();
  
  void progress(float paramFloat);
  
  ProgressViewInterface setColor(int paramInt);
  
  void success();
  
  void warning();
  
  ProgressViewInterface whenShowTick(Runnable paramRunnable);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\kongzue\dialogx\interfaces\ProgressViewInterface.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */