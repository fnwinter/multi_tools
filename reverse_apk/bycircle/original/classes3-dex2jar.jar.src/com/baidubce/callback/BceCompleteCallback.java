package com.baidubce.callback;

import com.baidubce.BceClientException;
import com.baidubce.BceServiceException;

public interface BceCompleteCallback<T> {
  void onFailure(BceClientException paramBceClientException, BceServiceException paramBceServiceException);
  
  void onSuccess(T paramT);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\callback\BceCompleteCallback.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */