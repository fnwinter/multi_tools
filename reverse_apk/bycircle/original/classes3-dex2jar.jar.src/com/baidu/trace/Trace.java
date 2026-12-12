package com.baidu.trace;

import android.app.Notification;
import android.text.TextUtils;

public class Trace {
  protected static int a = 5;
  
  protected static int b = 30;
  
  protected static int c = 0;
  
  protected static int d = 600000;
  
  protected static String e = "";
  
  private long f;
  
  private String g;
  
  private boolean h;
  
  private Notification i;
  
  private String j;
  
  public Trace() {
    this.f = 0L;
    this.g = "";
    this.h = false;
    this.i = null;
    this.j = "";
  }
  
  public Trace(long paramLong, String paramString) {
    this.g = "";
    this.h = false;
    this.i = null;
    this.j = "";
    this.f = paramLong;
    setEntityName(paramString);
  }
  
  public Trace(long paramLong, String paramString, boolean paramBoolean) {
    this.g = "";
    this.i = null;
    this.j = "";
    this.f = paramLong;
    this.h = paramBoolean;
    setEntityName(paramString);
  }
  
  public Trace(long paramLong, String paramString, boolean paramBoolean, Notification paramNotification) {
    this.j = "";
    this.f = paramLong;
    this.g = paramString;
    this.h = paramBoolean;
    this.i = paramNotification;
  }
  
  protected static boolean a(int paramInt) {
    if (paramInt < 50)
      return false; 
    c = paramInt;
    return true;
  }
  
  protected static boolean a(int paramInt1, int paramInt2) {
    if (paramInt1 <= 0 || paramInt1 > 300 || paramInt2 < paramInt1 || paramInt2 < 2 || paramInt2 > 300 || paramInt2 % paramInt1 != 0)
      return false; 
    a = paramInt1;
    b = paramInt2;
    return true;
  }
  
  protected static boolean b(int paramInt) {
    if (paramInt <= 0)
      return false; 
    d = paramInt;
    return true;
  }
  
  public String getDynamicAK() {
    return this.j;
  }
  
  public String getEntityName() {
    return this.g;
  }
  
  public Notification getNotification() {
    return this.i;
  }
  
  public long getServiceId() {
    return this.f;
  }
  
  public boolean isNeedObjectStorage() {
    return this.h;
  }
  
  public void setDynamicAK(String paramString) {
    this.j = paramString;
  }
  
  public void setEntityName(String paramString) {
    this.g = paramString;
    if (!TextUtils.isEmpty(paramString))
      e = paramString; 
  }
  
  public void setNeedObjectStorage(boolean paramBoolean) {
    this.h = paramBoolean;
  }
  
  public void setNotification(Notification paramNotification) {
    this.i = paramNotification;
  }
  
  public void setServiceId(long paramLong) {
    this.f = paramLong;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\Trace.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */