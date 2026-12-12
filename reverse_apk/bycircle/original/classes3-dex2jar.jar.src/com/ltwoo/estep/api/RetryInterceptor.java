package com.ltwoo.estep.api;

import java.io.IOException;
import okhttp3.Interceptor;
import okhttp3.Request;
import okhttp3.Response;

public class RetryInterceptor implements Interceptor {
  public int maxRetry;
  
  private int retryNum = 3;
  
  public RetryInterceptor(int paramInt) {
    this.maxRetry = paramInt;
  }
  
  public Response intercept(Interceptor.Chain paramChain) throws IOException {
    Request request = paramChain.request();
    Response response = paramChain.proceed(request);
    while (!response.isSuccessful()) {
      int i = this.retryNum;
      if (i < this.maxRetry) {
        this.retryNum = i + 1;
        response = paramChain.proceed(request);
      } 
    } 
    return response;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\ltwoo\estep\api\RetryInterceptor.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */