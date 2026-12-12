package com.ltwoo.estep.api.exception;

import kotlin.Metadata;

@Metadata(d1 = {"\000\024\n\002\030\002\n\002\020\000\n\002\b\003\n\002\020\b\n\002\b\005\bÆ\002\030\0002\0020\001B\t\b\002¢\006\004\b\002\020\003R\020\020\004\032\0020\0058\006XD¢\006\002\n\000R\020\020\006\032\0020\0058\006XD¢\006\002\n\000R\020\020\007\032\0020\0058\006XD¢\006\002\n\000R\020\020\b\032\0020\0058\006XD¢\006\002\n\000R\020\020\t\032\0020\0058\006XD¢\006\002\n\000¨\006\n"}, d2 = {"Lcom/ltwoo/estep/api/exception/ErrorStatus;", "", "<init>", "()V", "SUCCESS", "", "UNKNOWN_ERROR", "SERVER_ERROR", "NETWORK_ERROR", "API_ERROR", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class ErrorStatus {
  public static final int API_ERROR;
  
  public static final ErrorStatus INSTANCE = new ErrorStatus();
  
  public static final int NETWORK_ERROR;
  
  public static final int SERVER_ERROR;
  
  public static final int SUCCESS = 0;
  
  public static final int UNKNOWN_ERROR = 1002;
  
  static {
    SERVER_ERROR = 1003;
    NETWORK_ERROR = 1004;
    API_ERROR = 1005;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\api\exception\ErrorStatus.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */