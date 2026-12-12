package com.baidubce.http;

import com.baidubce.BceClientException;

public interface RetryPolicy {
  public static final int DEFAULT_MAX_DELAY_IN_MILLIS = 30000;
  
  public static final int DEFAULT_MAX_ERROR_RETRY = 3;
  
  public static final DefaultRetryPolicy DEFAULT_RETRY_POLICY = new DefaultRetryPolicy();
  
  long getDelayBeforeNextRetryInMillis(BceClientException paramBceClientException, int paramInt);
  
  long getMaxDelayInMillis();
  
  int getMaxErrorRetry();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\http\RetryPolicy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */