package com.orhanobut.logger;

public interface Printer {
  void addAdapter(LogAdapter paramLogAdapter);
  
  void clearLogAdapters();
  
  void d(Object paramObject);
  
  void d(String paramString, Object... paramVarArgs);
  
  void e(String paramString, Object... paramVarArgs);
  
  void e(Throwable paramThrowable, String paramString, Object... paramVarArgs);
  
  void i(String paramString, Object... paramVarArgs);
  
  void json(String paramString);
  
  void log(int paramInt, String paramString1, String paramString2, Throwable paramThrowable);
  
  Printer t(String paramString);
  
  void v(String paramString, Object... paramVarArgs);
  
  void w(String paramString, Object... paramVarArgs);
  
  void wtf(String paramString, Object... paramVarArgs);
  
  void xml(String paramString);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\orhanobut\logger\Printer.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */