package com.baidubce.http;

import com.baidubce.util.BLog;
import com.baidubce.util.DateUtils;
import java.io.IOException;
import java.io.InputStream;
import java.util.Date;
import java.util.HashMap;
import java.util.Map;
import okhttp3.Headers;
import okhttp3.Response;

public class BceHttpResponse {
  private InputStream content;
  
  private Response httpResponse;
  
  public BceHttpResponse(Response paramResponse) throws IOException {
    this.httpResponse = paramResponse;
    try {
      this.content = paramResponse.body().byteStream();
    } catch (Exception exception) {
      this.content = null;
    } 
  }
  
  public InputStream getContent() {
    return this.content;
  }
  
  public String getHeader(String paramString) {
    return this.httpResponse.header(paramString, null);
  }
  
  public long getHeaderAsLong(String paramString) {
    String str = getHeader(paramString);
    if (str == null)
      return -1L; 
    try {
      return Long.valueOf(str).longValue();
    } catch (Exception exception) {
      BLog.error("Invalid " + paramString + ":" + str, exception);
      return -1L;
    } 
  }
  
  public Date getHeaderAsRfc822Date(String paramString) {
    String str = getHeader(paramString);
    if (str == null)
      return null; 
    try {
      return DateUtils.parseRfc822Date(str);
    } catch (Exception exception) {
      BLog.error("Invalid " + paramString + ":" + str, exception);
      return null;
    } 
  }
  
  public Map<String, String> getHeaders() {
    Headers headers = getHttpResponse().headers();
    HashMap<Object, Object> hashMap = new HashMap<>();
    for (byte b = 0; b < headers.size(); b++)
      hashMap.put(headers.name(b), headers.value(b)); 
    return (Map)hashMap;
  }
  
  public Response getHttpResponse() {
    return this.httpResponse;
  }
  
  public int getStatusCode() {
    return this.httpResponse.code();
  }
  
  public String getStatusText() {
    return this.httpResponse.message();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\http\BceHttpResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */