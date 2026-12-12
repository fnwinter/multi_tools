package com.baidubce.http.handler;

import com.baidubce.BceResponseMetadata;
import com.baidubce.http.BceHttpResponse;
import com.baidubce.model.AbstractBceResponse;
import com.baidubce.services.bos.model.BosResponseMetadata;

public class BosMetadataResponseHandler implements HttpResponseHandler {
  public boolean handle(BceHttpResponse paramBceHttpResponse, AbstractBceResponse paramAbstractBceResponse) throws Exception {
    BceResponseMetadata bceResponseMetadata = paramAbstractBceResponse.getMetadata();
    if (bceResponseMetadata instanceof BosResponseMetadata) {
      BosResponseMetadata bosResponseMetadata = (BosResponseMetadata)bceResponseMetadata;
      bosResponseMetadata.setBosDebugId(paramBceHttpResponse.getHeader("x-bce-debug-id"));
      if (paramBceHttpResponse.getHeader("x-bce-next-append-offset") != null)
        bosResponseMetadata.setNextAppendOffset(Long.valueOf(Long.parseLong(paramBceHttpResponse.getHeader("x-bce-next-append-offset")))); 
      if (paramBceHttpResponse.getHeader("Location") != null)
        bceResponseMetadata.setLocation(paramBceHttpResponse.getHeader("Location")); 
    } 
    return false;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\http\handler\BosMetadataResponseHandler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */