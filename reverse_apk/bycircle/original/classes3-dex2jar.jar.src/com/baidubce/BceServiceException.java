package com.baidubce;

public class BceServiceException extends BceClientException {
  private static final long serialVersionUID = 1483785729559154396L;
  
  private String errorCode;
  
  private String errorMessage;
  
  private ErrorType errorType = ErrorType.Unknown;
  
  private String requestId;
  
  private int statusCode;
  
  public BceServiceException(String paramString) {
    super(null);
    this.errorMessage = paramString;
  }
  
  public BceServiceException(String paramString, Exception paramException) {
    super(null, paramException);
    this.errorMessage = paramString;
  }
  
  public String getErrorCode() {
    return this.errorCode;
  }
  
  public String getErrorMessage() {
    return this.errorMessage;
  }
  
  public ErrorType getErrorType() {
    return this.errorType;
  }
  
  public String getMessage() {
    return getErrorMessage() + " (Status Code: " + getStatusCode() + "; Error Code: " + getErrorCode() + "; Request ID: " + getRequestId() + ")";
  }
  
  public String getRequestId() {
    return this.requestId;
  }
  
  public int getStatusCode() {
    return this.statusCode;
  }
  
  public void setErrorCode(String paramString) {
    this.errorCode = paramString;
  }
  
  public void setErrorMessage(String paramString) {
    this.errorMessage = paramString;
  }
  
  public void setErrorType(ErrorType paramErrorType) {
    this.errorType = paramErrorType;
  }
  
  public void setRequestId(String paramString) {
    this.requestId = paramString;
  }
  
  public void setStatusCode(int paramInt) {
    this.statusCode = paramInt;
  }
  
  public enum ErrorType {
    Client, Service, Unknown;
    
    private static final ErrorType[] $VALUES;
    
    static {
      ErrorType errorType3 = new ErrorType("Client", 0);
      Client = errorType3;
      ErrorType errorType1 = new ErrorType("Service", 1);
      Service = errorType1;
      ErrorType errorType2 = new ErrorType("Unknown", 2);
      Unknown = errorType2;
      $VALUES = new ErrorType[] { errorType3, errorType1, errorType2 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\BceServiceException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */