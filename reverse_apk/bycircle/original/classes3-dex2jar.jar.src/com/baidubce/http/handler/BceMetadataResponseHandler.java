package com.baidubce.http.handler;

import com.baidubce.BceResponseMetadata;
import com.baidubce.http.BceHttpResponse;
import com.baidubce.model.AbstractBceResponse;
import com.baidubce.util.JoinerUtils;

public class BceMetadataResponseHandler implements HttpResponseHandler {
  public boolean handle(BceHttpResponse paramBceHttpResponse, AbstractBceResponse paramAbstractBceResponse) throws Exception {
    BceResponseMetadata bceResponseMetadata = paramAbstractBceResponse.getMetadata();
    bceResponseMetadata.setBceRequestId(paramBceHttpResponse.getHeader("x-bce-request-id"));
    bceResponseMetadata.setBceContentSha256(paramBceHttpResponse.getHeader("x-bce-content-sha256"));
    bceResponseMetadata.setContentDisposition(paramBceHttpResponse.getHeader("Content-Disposition"));
    bceResponseMetadata.setContentEncoding(paramBceHttpResponse.getHeader("Content-Encoding"));
    bceResponseMetadata.setContentLength(paramBceHttpResponse.getHeaderAsLong("Content-Length"));
    bceResponseMetadata.setContentMd5(paramBceHttpResponse.getHeader("Content-MD5"));
    bceResponseMetadata.setContentRange(paramBceHttpResponse.getHeader("Content-Range"));
    bceResponseMetadata.setContentType(paramBceHttpResponse.getHeader("Content-Type"));
    bceResponseMetadata.setDate(paramBceHttpResponse.getHeaderAsRfc822Date("Date"));
    bceResponseMetadata.setTransferEncoding(paramBceHttpResponse.getHeader("Transfer-Encoding"));
    bceResponseMetadata.setLocation(paramBceHttpResponse.getHeader("Location"));
    String str = paramBceHttpResponse.getHeader("ETag");
    if (str != null)
      bceResponseMetadata.setETag(JoinerUtils.cut("\"", str)); 
    bceResponseMetadata.setExpires(paramBceHttpResponse.getHeaderAsRfc822Date("Expires"));
    bceResponseMetadata.setLastModified(paramBceHttpResponse.getHeaderAsRfc822Date("Last-Modified"));
    bceResponseMetadata.setServer(paramBceHttpResponse.getHeader("Server"));
    return false;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\http\handler\BceMetadataResponseHandler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */