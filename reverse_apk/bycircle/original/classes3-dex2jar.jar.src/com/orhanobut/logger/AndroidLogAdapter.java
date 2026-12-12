package com.orhanobut.logger;

public class AndroidLogAdapter implements LogAdapter {
  private final FormatStrategy formatStrategy = PrettyFormatStrategy.newBuilder().build();
  
  public AndroidLogAdapter() {}
  
  public AndroidLogAdapter(FormatStrategy paramFormatStrategy) {}
  
  public boolean isLoggable(int paramInt, String paramString) {
    return true;
  }
  
  public void log(int paramInt, String paramString1, String paramString2) {
    this.formatStrategy.log(paramInt, paramString1, paramString2);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\orhanobut\logger\AndroidLogAdapter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */