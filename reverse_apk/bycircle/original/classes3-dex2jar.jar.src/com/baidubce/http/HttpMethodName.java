package com.baidubce.http;

public enum HttpMethodName {
  DELETE, GET, HEAD, POST, PUT;
  
  private static final HttpMethodName[] $VALUES;
  
  static {
    HttpMethodName httpMethodName3 = new HttpMethodName("GET", 0);
    GET = httpMethodName3;
    HttpMethodName httpMethodName1 = new HttpMethodName("POST", 1);
    POST = httpMethodName1;
    HttpMethodName httpMethodName5 = new HttpMethodName("PUT", 2);
    PUT = httpMethodName5;
    HttpMethodName httpMethodName4 = new HttpMethodName("DELETE", 3);
    DELETE = httpMethodName4;
    HttpMethodName httpMethodName2 = new HttpMethodName("HEAD", 4);
    HEAD = httpMethodName2;
    $VALUES = new HttpMethodName[] { httpMethodName3, httpMethodName1, httpMethodName5, httpMethodName4, httpMethodName2 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\http\HttpMethodName.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */