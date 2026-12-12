package com.baidubce.http;

import com.baidubce.BceClientException;
import com.baidubce.BceServiceException;
import com.baidubce.ErrorCode;
import com.baidubce.util.BLog;
import com.baidubce.util.CheckUtils;

public class DefaultRetryPolicy implements RetryPolicy {
  private static final int SCALE_FACTOR = 300;
  
  private long maxDelayInMillis;
  
  private int maxErrorRetry;
  
  public DefaultRetryPolicy() {
    this(3, 30000L);
  }
  
  public DefaultRetryPolicy(int paramInt, long paramLong) {
    boolean bool1;
    boolean bool2 = true;
    if (paramInt >= 0) {
      bool1 = true;
    } else {
      bool1 = false;
    } 
    CheckUtils.checkArgument(bool1, "maxErrorRetry should be a non-negative.");
    if (paramLong >= 0L) {
      bool1 = bool2;
    } else {
      bool1 = false;
    } 
    CheckUtils.checkArgument(bool1, "maxDelayInMillis should be a non-negative.");
    this.maxErrorRetry = paramInt;
    this.maxDelayInMillis = paramLong;
  }
  
  public long getDelayBeforeNextRetryInMillis(BceClientException paramBceClientException, int paramInt) {
    return !shouldRetry(paramBceClientException, paramInt) ? -1L : ((paramInt < 0) ? 0L : ((1 << paramInt + 1) * 300));
  }
  
  public long getMaxDelayInMillis() {
    return this.maxDelayInMillis;
  }
  
  public int getMaxErrorRetry() {
    return this.maxErrorRetry;
  }
  
  protected boolean shouldRetry(BceClientException paramBceClientException, int paramInt) {
    if (paramBceClientException.getCause() instanceof java.io.IOException) {
      BLog.error("Retry for IOException.");
      return true;
    } 
    if (paramBceClientException instanceof BceServiceException) {
      BceServiceException bceServiceException = (BceServiceException)paramBceClientException;
      if (bceServiceException.getStatusCode() == 500) {
        BLog.error("Retry for internal server error.");
        return true;
      } 
      if (bceServiceException.getStatusCode() == 503) {
        BLog.error("Retry for service unavailable.");
        return true;
      } 
      String str = bceServiceException.getErrorCode();
      if (ErrorCode.REQUEST_EXPIRED.equals(str)) {
        BLog.error("Retry for request expired.");
        return true;
      } 
      if (ErrorCode.REQUEST_TIME_TOO_SKEWED.equals(str)) {
        BLog.error("Retry for request time too skewed");
        return true;
      } 
    } 
    return false;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\http\DefaultRetryPolicy.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */