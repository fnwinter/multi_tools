package com.baidubce.services.bos;

import com.baidubce.http.BceHttpResponse;
import com.baidubce.http.handler.HttpResponseHandler;
import com.baidubce.model.AbstractBceResponse;
import com.baidubce.services.bos.model.BosObject;
import com.baidubce.services.bos.model.GetObjectResponse;
import com.baidubce.services.bos.model.ObjectMetadata;
import com.baidubce.util.BLog;
import com.baidubce.util.JoinerUtils;
import com.baidubce.util.LengthCheckInputStream;
import java.io.InputStream;
import java.net.URLDecoder;
import java.util.Map;

public class BosObjectResponseHandler implements HttpResponseHandler {
  public boolean handle(BceHttpResponse paramBceHttpResponse, AbstractBceResponse paramAbstractBceResponse) throws Exception {
    if (!(paramAbstractBceResponse instanceof GetObjectResponse))
      return false; 
    BosObject bosObject = new BosObject();
    ObjectMetadata objectMetadata = bosObject.getObjectMetadata();
    objectMetadata.setContentLength(paramBceHttpResponse.getHeaderAsLong("Content-Length"));
    objectMetadata.setContentType(paramBceHttpResponse.getHeader("Content-Type"));
    objectMetadata.setContentEncoding(paramBceHttpResponse.getHeader("Content-Encoding"));
    objectMetadata.setContentMd5(paramBceHttpResponse.getHeader("Content-MD5"));
    objectMetadata.setExpires(paramBceHttpResponse.getHeader("Expires"));
    objectMetadata.setObjectType(paramBceHttpResponse.getHeader("x-bce-object-type"));
    objectMetadata.setAppendOffset(paramBceHttpResponse.getHeaderAsLong("x-bce-next-append-offset"));
    objectMetadata.setContentDisposition(paramBceHttpResponse.getHeader("Content-Disposition"));
    objectMetadata.setCacheControl(paramBceHttpResponse.getHeader("Cache-Control"));
    String str2 = paramBceHttpResponse.getHeader("x-bce-storage-class");
    String str1 = str2;
    if (str2 == null)
      str1 = "STANDARD"; 
    objectMetadata.setStorageClass(str1);
    str1 = paramBceHttpResponse.getHeader("ETag");
    if (str1 != null)
      objectMetadata.setETag(JoinerUtils.cut("\"", str1)); 
    objectMetadata.setContentLength(objectMetadata.getContentLength());
    str2 = paramBceHttpResponse.getHeader("Content-Range");
    objectMetadata.setContentRange(str2);
    if (str2 != null) {
      int i = str2.lastIndexOf('/');
      if (i >= 0)
        try {
          objectMetadata.setInstanceLength(Long.parseLong(str2.substring(i + 1)));
        } catch (NumberFormatException numberFormatException) {
          BLog.error("Fail to parse length from Content-Range: " + str2, numberFormatException);
        }  
    } 
    objectMetadata.setLastModified(paramBceHttpResponse.getHeaderAsRfc822Date("Last-Modified"));
    objectMetadata.setBceContentSha256(paramBceHttpResponse.getHeader("x-bce-content-sha256"));
    for (Map.Entry entry : paramBceHttpResponse.getHeaders().entrySet()) {
      String str = (String)entry.getKey();
      if (str.startsWith("x-bce-meta-"))
        objectMetadata.addUserMetadata(URLDecoder.decode(str.substring("x-bce-meta-".length()), "UTF-8"), URLDecoder.decode((String)entry.getValue(), "UTF-8")); 
    } 
    InputStream inputStream = paramBceHttpResponse.getContent();
    if (inputStream != null) {
      LengthCheckInputStream lengthCheckInputStream;
      InputStream inputStream1 = inputStream;
      if (objectMetadata.getContentLength() >= 0L)
        lengthCheckInputStream = new LengthCheckInputStream(inputStream, objectMetadata.getContentLength(), true); 
      bosObject.setObjectContent(new BosObjectInputStream((InputStream)lengthCheckInputStream, paramBceHttpResponse.getHttpResponse()));
    } 
    ((GetObjectResponse)paramAbstractBceResponse).setObject(bosObject);
    return true;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\BosObjectResponseHandler.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */