package com.ltwoo.estep.api.exception;

import kotlin.Metadata;

@Metadata(d1 = {"\000$\n\002\030\002\n\002\030\002\n\002\030\002\n\000\n\002\020\003\n\000\n\002\020\b\n\002\b\003\n\002\020\016\n\002\b\003\030\0002\0060\001j\002`\002B\031\b\026\022\006\020\003\032\0020\004\022\006\020\005\032\0020\006¢\006\004\b\007\020\bB\021\b\026\022\006\020\t\032\0020\n¢\006\004\b\007\020\013R\022\020\005\032\004\030\0010\006X\016¢\006\004\n\002\020\f¨\006\r"}, d2 = {"Lcom/ltwoo/estep/api/exception/ApiException;", "Ljava/lang/RuntimeException;", "Lkotlin/RuntimeException;", "throwable", "", "code", "", "<init>", "(Ljava/lang/Throwable;I)V", "message", "", "(Ljava/lang/String;)V", "Ljava/lang/Integer;", "app_ltwooGoogleRelease"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class ApiException extends RuntimeException {
  private Integer code;
  
  public ApiException(String paramString) {
    super(new Throwable(paramString));
  }
  
  public ApiException(Throwable paramThrowable, int paramInt) {
    super(paramThrowable);
    this.code = Integer.valueOf(paramInt);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\api\exception\ApiException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */