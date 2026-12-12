package com.baidubce;

public enum ErrorCode {
  ACCESS_DENIED, INAPPROPRIATE_JSON, INTERNAL_ERROR, INVALID_ACCESS_KEY_ID, INVALID_HTTP_AUTH_HEADER, INVALID_HTTP_REQUEST, INVALID_URI, INVALID_VERSION, MALFORMED_JSON, OPT_IN_REQUIRED, PRECONDITION_FAILED, REQUEST_EXPIRED, REQUEST_TIME_TOO_SKEWED, SIGNATURE_DOES_NOT_MATCH;
  
  private static final ErrorCode[] $VALUES;
  
  private String code;
  
  static {
    ErrorCode errorCode14 = new ErrorCode("ACCESS_DENIED", 0, "AccessDenied");
    ACCESS_DENIED = errorCode14;
    ErrorCode errorCode11 = new ErrorCode("INAPPROPRIATE_JSON", 1, "InappropriateJSON");
    INAPPROPRIATE_JSON = errorCode11;
    ErrorCode errorCode5 = new ErrorCode("INTERNAL_ERROR", 2, "InternalError");
    INTERNAL_ERROR = errorCode5;
    ErrorCode errorCode10 = new ErrorCode("INVALID_ACCESS_KEY_ID", 3, "InvalidAccessKeyId");
    INVALID_ACCESS_KEY_ID = errorCode10;
    ErrorCode errorCode3 = new ErrorCode("INVALID_HTTP_AUTH_HEADER", 4, "InvalidHTTPAuthHeader");
    INVALID_HTTP_AUTH_HEADER = errorCode3;
    ErrorCode errorCode13 = new ErrorCode("INVALID_HTTP_REQUEST", 5, "InvalidHTTPRequest");
    INVALID_HTTP_REQUEST = errorCode13;
    ErrorCode errorCode12 = new ErrorCode("INVALID_URI", 6, "InvalidURI");
    INVALID_URI = errorCode12;
    ErrorCode errorCode6 = new ErrorCode("MALFORMED_JSON", 7, "MalformedJSON");
    MALFORMED_JSON = errorCode6;
    ErrorCode errorCode8 = new ErrorCode("INVALID_VERSION", 8, "InvalidVersion");
    INVALID_VERSION = errorCode8;
    ErrorCode errorCode1 = new ErrorCode("OPT_IN_REQUIRED", 9, "OptInRequired");
    OPT_IN_REQUIRED = errorCode1;
    ErrorCode errorCode9 = new ErrorCode("PRECONDITION_FAILED", 10, "PreconditionFailed");
    PRECONDITION_FAILED = errorCode9;
    ErrorCode errorCode7 = new ErrorCode("REQUEST_EXPIRED", 11, "RequestExpired");
    REQUEST_EXPIRED = errorCode7;
    ErrorCode errorCode4 = new ErrorCode("REQUEST_TIME_TOO_SKEWED", 12, "RequestTimeTooSkewed");
    REQUEST_TIME_TOO_SKEWED = errorCode4;
    ErrorCode errorCode2 = new ErrorCode("SIGNATURE_DOES_NOT_MATCH", 13, "SignatureDoesNotMatch");
    SIGNATURE_DOES_NOT_MATCH = errorCode2;
    $VALUES = new ErrorCode[] { 
        errorCode14, errorCode11, errorCode5, errorCode10, errorCode3, errorCode13, errorCode12, errorCode6, errorCode8, errorCode1, 
        errorCode9, errorCode7, errorCode4, errorCode2 };
  }
  
  ErrorCode(String paramString1) {
    this.code = paramString1;
  }
  
  public boolean equals(String paramString) {
    return this.code.equals(paramString);
  }
  
  public String toString() {
    return this.code;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\ErrorCode.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */