package io.michaelrocks.libphonenumber.android;

public class NumberParseException extends Exception {
  private ErrorType errorType;
  
  private String message;
  
  public NumberParseException(ErrorType paramErrorType, String paramString) {
    super(paramString);
    this.message = paramString;
    this.errorType = paramErrorType;
  }
  
  public ErrorType getErrorType() {
    return this.errorType;
  }
  
  public String toString() {
    return "Error type: " + this.errorType + ". " + this.message;
  }
  
  public enum ErrorType {
    INVALID_COUNTRY_CODE, NOT_A_NUMBER, TOO_LONG, TOO_SHORT_AFTER_IDD, TOO_SHORT_NSN;
    
    private static final ErrorType[] $VALUES;
    
    static {
      ErrorType errorType4 = new ErrorType("INVALID_COUNTRY_CODE", 0);
      INVALID_COUNTRY_CODE = errorType4;
      ErrorType errorType3 = new ErrorType("NOT_A_NUMBER", 1);
      NOT_A_NUMBER = errorType3;
      ErrorType errorType1 = new ErrorType("TOO_SHORT_AFTER_IDD", 2);
      TOO_SHORT_AFTER_IDD = errorType1;
      ErrorType errorType2 = new ErrorType("TOO_SHORT_NSN", 3);
      TOO_SHORT_NSN = errorType2;
      ErrorType errorType5 = new ErrorType("TOO_LONG", 4);
      TOO_LONG = errorType5;
      $VALUES = new ErrorType[] { errorType4, errorType3, errorType1, errorType2, errorType5 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\NumberParseException.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */