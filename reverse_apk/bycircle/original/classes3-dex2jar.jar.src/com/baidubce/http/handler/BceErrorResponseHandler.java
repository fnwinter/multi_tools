package com.baidubce.http.handler;

import com.baidubce.BceErrorResponse;
import com.baidubce.BceServiceException;
import com.baidubce.http.BceHttpResponse;
import com.baidubce.model.AbstractBceResponse;
import com.baidubce.util.JsonUtils;
import java.io.InputStream;

public class BceErrorResponseHandler implements HttpResponseHandler {
  public boolean handle(BceHttpResponse paramBceHttpResponse, AbstractBceResponse paramAbstractBceResponse) throws Exception {
    if (paramBceHttpResponse.getStatusCode() / 100 == 2)
      return false; 
    InputStream inputStream = paramBceHttpResponse.getContent();
    BceServiceException bceServiceException1 = null;
    BceServiceException bceServiceException2 = null;
    if (inputStream != null) {
      BceErrorResponse bceErrorResponse = JsonUtils.loadError(inputStream);
      if (bceErrorResponse == null) {
        bceServiceException1 = new BceServiceException(paramBceHttpResponse.getStatusText());
        bceServiceException1.setErrorCode(null);
        bceServiceException1.setRequestId(paramBceHttpResponse.getHeader("x-bce-request-id"));
      } else {
        bceServiceException1 = bceServiceException2;
        if (bceErrorResponse.getMessage() != null) {
          bceServiceException1 = new BceServiceException(bceErrorResponse.getMessage());
          bceServiceException1.setErrorCode(bceErrorResponse.getCode());
          bceServiceException1.setRequestId(bceErrorResponse.getRequestId());
        } 
      } 
      inputStream.close();
    } 
    bceServiceException2 = bceServiceException1;
    if (bceServiceException1 == null) {
      bceServiceException2 = new BceServiceException(paramBceHttpResponse.getStatusText());
      bceServiceException2.setRequestId(paramAbstractBceResponse.getMetadata().getBceRequestId());
    } 
    bceServiceException2.setStatusCode(paramBceHttpResponse.getStatusCode());
    if (bceServiceException2.getStatusCode() >= 500) {
      bceServiceException2.setErrorType(BceServiceException.ErrorType.Service);
    } else {
      bceServiceException2.setErrorType(BceServiceException.ErrorType.Client);
    } 
    throw bceServiceException2;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\http\handler\BceErrorResponseHandler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */