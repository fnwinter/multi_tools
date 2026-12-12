package com.orhanobut.logger;

import android.util.Log;

public class LogcatLogStrategy implements LogStrategy {
  public void log(int paramInt, String paramString1, String paramString2) {
    Log.println(paramInt, paramString1, paramString2);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\orhanobut\logger\LogcatLogStrategy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */