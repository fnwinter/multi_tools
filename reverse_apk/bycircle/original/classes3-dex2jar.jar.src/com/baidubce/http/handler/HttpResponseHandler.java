package com.baidubce.http.handler;

import com.baidubce.http.BceHttpResponse;
import com.baidubce.model.AbstractBceResponse;

public interface HttpResponseHandler {
  boolean handle(BceHttpResponse paramBceHttpResponse, AbstractBceResponse paramAbstractBceResponse) throws Exception;
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\http\handler\HttpResponseHandler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */