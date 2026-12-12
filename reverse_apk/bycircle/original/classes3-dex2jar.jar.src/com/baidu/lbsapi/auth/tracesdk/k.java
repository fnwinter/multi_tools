package com.baidu.lbsapi.auth.tracesdk;

import java.util.Hashtable;

class k implements Runnable {
  final int a;
  
  final boolean b;
  
  final String c;
  
  final String d;
  
  final Hashtable e;
  
  final LBSAuthManager f;
  
  k(LBSAuthManager paramLBSAuthManager, int paramInt, boolean paramBoolean, String paramString1, String paramString2, Hashtable paramHashtable) {}
  
  public void run() {
    a.a("status = " + this.a + "; forced = " + this.b + "checkAK = " + LBSAuthManager.a(this.f, this.c));
    int i = this.a;
    if (i == 601 || this.b || i == -1 || LBSAuthManager.a(this.f, this.c)) {
      String[] arrayOfString;
      a.a("authenticate sendAuthRequest");
      if (LBSAuthManager.b() != null) {
        arrayOfString = LBSAuthManager.b();
      } else {
        arrayOfString = c.b(LBSAuthManager.c());
      } 
      if (arrayOfString != null && arrayOfString.length > 1) {
        a.a("authStrings.length:" + arrayOfString.length);
        a.a("more sha1 auth");
        LBSAuthManager.a(this.f, this.b, this.d, this.e, arrayOfString, this.c);
        return;
      } 
      LBSAuthManager.a(this.f, this.b, this.d, this.e, this.c);
      return;
    } 
    if (602 == this.a) {
      a.a("authenticate wait ");
      if (LBSAuthManager.d() != null)
        LBSAuthManager.d().b(); 
      LBSAuthManager.a(this.f, null, this.c);
      return;
    } 
    a.a("authenticate else");
    LBSAuthManager.a(this.f, null, this.c);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\lbsapi\auth\tracesdk\k.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */