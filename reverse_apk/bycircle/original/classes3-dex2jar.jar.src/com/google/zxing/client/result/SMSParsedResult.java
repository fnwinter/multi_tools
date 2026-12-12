package com.google.zxing.client.result;

public final class SMSParsedResult extends ParsedResult {
  private final String body;
  
  private final String[] numbers;
  
  private final String subject;
  
  private final String[] vias;
  
  public SMSParsedResult(String paramString1, String paramString2, String paramString3, String paramString4) {
    super(ParsedResultType.SMS);
    this.numbers = new String[] { paramString1 };
    this.vias = new String[] { paramString2 };
    this.subject = paramString3;
    this.body = paramString4;
  }
  
  public SMSParsedResult(String[] paramArrayOfString1, String[] paramArrayOfString2, String paramString1, String paramString2) {
    super(ParsedResultType.SMS);
    this.numbers = paramArrayOfString1;
    this.vias = paramArrayOfString2;
    this.subject = paramString1;
    this.body = paramString2;
  }
  
  public String getBody() {
    return this.body;
  }
  
  public String getDisplayResult() {
    StringBuilder stringBuilder = new StringBuilder(100);
    maybeAppend(this.numbers, stringBuilder);
    maybeAppend(this.subject, stringBuilder);
    maybeAppend(this.body, stringBuilder);
    return stringBuilder.toString();
  }
  
  public String[] getNumbers() {
    return this.numbers;
  }
  
  public String getSMSURI() {
    StringBuilder stringBuilder = new StringBuilder("sms:");
    boolean bool2 = true;
    boolean bool1 = true;
    byte b;
    for (b = 0; b < this.numbers.length; b++) {
      if (bool1) {
        bool1 = false;
      } else {
        stringBuilder.append(',');
      } 
      stringBuilder.append(this.numbers[b]);
      String[] arrayOfString = this.vias;
      if (arrayOfString != null && arrayOfString[b] != null) {
        stringBuilder.append(";via=");
        stringBuilder.append(this.vias[b]);
      } 
    } 
    if (this.body != null) {
      b = 1;
    } else {
      b = 0;
    } 
    if (this.subject != null) {
      bool1 = bool2;
    } else {
      bool1 = false;
    } 
    if (b != 0 || bool1) {
      stringBuilder.append('?');
      if (b != 0) {
        stringBuilder.append("body=");
        stringBuilder.append(this.body);
      } 
      if (bool1) {
        if (b != 0)
          stringBuilder.append('&'); 
        stringBuilder.append("subject=");
        stringBuilder.append(this.subject);
      } 
    } 
    return stringBuilder.toString();
  }
  
  public String getSubject() {
    return this.subject;
  }
  
  public String[] getVias() {
    return this.vias;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\zxing\client\result\SMSParsedResult.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */