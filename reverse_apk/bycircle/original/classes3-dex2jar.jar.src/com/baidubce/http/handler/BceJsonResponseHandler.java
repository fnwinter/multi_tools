package com.baidubce.http.handler;

import com.baidubce.http.BceHttpResponse;
import com.baidubce.model.AbstractBceResponse;
import com.baidubce.util.JsonUtils;
import java.io.InputStream;

public class BceJsonResponseHandler implements HttpResponseHandler {
  public boolean handle(BceHttpResponse paramBceHttpResponse, AbstractBceResponse paramAbstractBceResponse) throws Exception {
    InputStream inputStream = paramBceHttpResponse.getContent();
    if (inputStream != null) {
      if (paramAbstractBceResponse.getMetadata().getContentLength() > 0L || "chunked".equalsIgnoreCase(paramAbstractBceResponse.getMetadata().getTransferEncoding()))
        JsonUtils.load(paramBceHttpResponse, paramAbstractBceResponse); 
      inputStream.close();
    } 
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\http\handler\BceJsonResponseHandler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */