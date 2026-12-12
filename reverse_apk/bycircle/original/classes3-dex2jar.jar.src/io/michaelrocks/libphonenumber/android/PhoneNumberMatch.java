package io.michaelrocks.libphonenumber.android;

import java.util.Arrays;

public final class PhoneNumberMatch {
  private final Phonenumber.PhoneNumber number;
  
  private final String rawString;
  
  private final int start;
  
  PhoneNumberMatch(int paramInt, String paramString, Phonenumber.PhoneNumber paramPhoneNumber) {
    if (paramInt >= 0) {
      if (paramString != null && paramPhoneNumber != null) {
        this.start = paramInt;
        this.rawString = paramString;
        this.number = paramPhoneNumber;
        return;
      } 
      throw null;
    } 
    throw new IllegalArgumentException("Start index must be >= 0.");
  }
  
  public int end() {
    return this.start + this.rawString.length();
  }
  
  public boolean equals(Object paramObject) {
    boolean bool = true;
    if (this == paramObject)
      return true; 
    if (!(paramObject instanceof PhoneNumberMatch))
      return false; 
    paramObject = paramObject;
    if (!this.rawString.equals(((PhoneNumberMatch)paramObject).rawString) || this.start != ((PhoneNumberMatch)paramObject).start || !this.number.equals(((PhoneNumberMatch)paramObject).number))
      bool = false; 
    return bool;
  }
  
  public int hashCode() {
    return Arrays.hashCode(new Object[] { Integer.valueOf(this.start), this.rawString, this.number });
  }
  
  public Phonenumber.PhoneNumber number() {
    return this.number;
  }
  
  public String rawString() {
    return this.rawString;
  }
  
  public int start() {
    return this.start;
  }
  
  public String toString() {
    return "PhoneNumberMatch [" + start() + "," + end() + ") " + this.rawString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\PhoneNumberMatch.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */