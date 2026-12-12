package com.baidu.trace.b;

import android.text.TextUtils;

final class c implements Runnable {
  private StringBuffer a;
  
  private a.d b;
  
  c(a.d paramd, StringBuffer paramStringBuffer) {}
  
  public final void run() {
    if (!TextUtils.isEmpty(this.a.toString())) {
      a.d.-$$Nest$sma(this.b.a, this.b.f, this.a.toString(), this.b.b, this.b.g);
      return;
    } 
    a.d.-$$Nest$sma(this.b.a, this.b.f, 14001, "请求失败", this.b.b, this.b.g);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\b\c.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */