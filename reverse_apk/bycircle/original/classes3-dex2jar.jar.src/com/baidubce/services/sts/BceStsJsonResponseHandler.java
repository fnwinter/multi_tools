package com.baidubce.services.sts;

import com.baidubce.http.BceHttpResponse;
import com.baidubce.http.handler.BceJsonResponseHandler;
import com.baidubce.model.AbstractBceResponse;
import com.baidubce.services.sts.model.GetSessionTokenResponse;
import com.baidubce.util.JsonUtils;
import java.io.InputStream;

public class BceStsJsonResponseHandler extends BceJsonResponseHandler {
  public boolean handle(BceHttpResponse paramBceHttpResponse, AbstractBceResponse paramAbstractBceResponse) throws Exception {
    InputStream inputStream;
    if (paramAbstractBceResponse instanceof GetSessionTokenResponse) {
      GetSessionTokenResponse getSessionTokenResponse = (GetSessionTokenResponse)paramAbstractBceResponse;
      inputStream = paramBceHttpResponse.getContent();
      if (inputStream != null) {
        if (paramAbstractBceResponse.getMetadata().getContentLength() > 0L || "chunked".equalsIgnoreCase(paramAbstractBceResponse.getMetadata().getTransferEncoding()))
          JsonUtils.load(inputStream, (AbstractBceResponse)getSessionTokenResponse); 
        inputStream.close();
      } 
      return true;
    } 
    return super.handle((BceHttpResponse)inputStream, paramAbstractBceResponse);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\sts\BceStsJsonResponseHandler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */