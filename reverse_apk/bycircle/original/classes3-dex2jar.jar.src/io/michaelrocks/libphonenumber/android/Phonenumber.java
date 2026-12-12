package io.michaelrocks.libphonenumber.android;

import java.io.Serializable;

public final class Phonenumber {
  public static class PhoneNumber implements Serializable {
    private static final long serialVersionUID = 1L;
    
    private CountryCodeSource countryCodeSource_ = CountryCodeSource.UNSPECIFIED;
    
    private int countryCode_ = 0;
    
    private String extension_ = "";
    
    private boolean hasCountryCode;
    
    private boolean hasCountryCodeSource;
    
    private boolean hasExtension;
    
    private boolean hasItalianLeadingZero;
    
    private boolean hasNationalNumber;
    
    private boolean hasNumberOfLeadingZeros;
    
    private boolean hasPreferredDomesticCarrierCode;
    
    private boolean hasRawInput;
    
    private boolean italianLeadingZero_ = false;
    
    private long nationalNumber_ = 0L;
    
    private int numberOfLeadingZeros_ = 1;
    
    private String preferredDomesticCarrierCode_ = "";
    
    private String rawInput_ = "";
    
    public final PhoneNumber clear() {
      clearCountryCode();
      clearNationalNumber();
      clearExtension();
      clearItalianLeadingZero();
      clearNumberOfLeadingZeros();
      clearRawInput();
      clearCountryCodeSource();
      clearPreferredDomesticCarrierCode();
      return this;
    }
    
    public PhoneNumber clearCountryCode() {
      this.hasCountryCode = false;
      this.countryCode_ = 0;
      return this;
    }
    
    public PhoneNumber clearCountryCodeSource() {
      this.hasCountryCodeSource = false;
      this.countryCodeSource_ = CountryCodeSource.UNSPECIFIED;
      return this;
    }
    
    public PhoneNumber clearExtension() {
      this.hasExtension = false;
      this.extension_ = "";
      return this;
    }
    
    public PhoneNumber clearItalianLeadingZero() {
      this.hasItalianLeadingZero = false;
      this.italianLeadingZero_ = false;
      return this;
    }
    
    public PhoneNumber clearNationalNumber() {
      this.hasNationalNumber = false;
      this.nationalNumber_ = 0L;
      return this;
    }
    
    public PhoneNumber clearNumberOfLeadingZeros() {
      this.hasNumberOfLeadingZeros = false;
      this.numberOfLeadingZeros_ = 1;
      return this;
    }
    
    public PhoneNumber clearPreferredDomesticCarrierCode() {
      this.hasPreferredDomesticCarrierCode = false;
      this.preferredDomesticCarrierCode_ = "";
      return this;
    }
    
    public PhoneNumber clearRawInput() {
      this.hasRawInput = false;
      this.rawInput_ = "";
      return this;
    }
    
    public boolean equals(Object param1Object) {
      boolean bool;
      if (param1Object instanceof PhoneNumber && exactlySameAs((PhoneNumber)param1Object)) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public boolean exactlySameAs(PhoneNumber param1PhoneNumber) {
      boolean bool2 = false;
      if (param1PhoneNumber == null)
        return false; 
      if (this == param1PhoneNumber)
        return true; 
      boolean bool1 = bool2;
      if (this.countryCode_ == param1PhoneNumber.countryCode_) {
        bool1 = bool2;
        if (this.nationalNumber_ == param1PhoneNumber.nationalNumber_) {
          bool1 = bool2;
          if (this.extension_.equals(param1PhoneNumber.extension_)) {
            bool1 = bool2;
            if (this.italianLeadingZero_ == param1PhoneNumber.italianLeadingZero_) {
              bool1 = bool2;
              if (this.numberOfLeadingZeros_ == param1PhoneNumber.numberOfLeadingZeros_) {
                bool1 = bool2;
                if (this.rawInput_.equals(param1PhoneNumber.rawInput_)) {
                  bool1 = bool2;
                  if (this.countryCodeSource_ == param1PhoneNumber.countryCodeSource_) {
                    bool1 = bool2;
                    if (this.preferredDomesticCarrierCode_.equals(param1PhoneNumber.preferredDomesticCarrierCode_)) {
                      bool1 = bool2;
                      if (hasPreferredDomesticCarrierCode() == param1PhoneNumber.hasPreferredDomesticCarrierCode())
                        bool1 = true; 
                    } 
                  } 
                } 
              } 
            } 
          } 
        } 
      } 
      return bool1;
    }
    
    public int getCountryCode() {
      return this.countryCode_;
    }
    
    public CountryCodeSource getCountryCodeSource() {
      return this.countryCodeSource_;
    }
    
    public String getExtension() {
      return this.extension_;
    }
    
    public long getNationalNumber() {
      return this.nationalNumber_;
    }
    
    public int getNumberOfLeadingZeros() {
      return this.numberOfLeadingZeros_;
    }
    
    public String getPreferredDomesticCarrierCode() {
      return this.preferredDomesticCarrierCode_;
    }
    
    public String getRawInput() {
      return this.rawInput_;
    }
    
    public boolean hasCountryCode() {
      return this.hasCountryCode;
    }
    
    public boolean hasCountryCodeSource() {
      return this.hasCountryCodeSource;
    }
    
    public boolean hasExtension() {
      return this.hasExtension;
    }
    
    public boolean hasItalianLeadingZero() {
      return this.hasItalianLeadingZero;
    }
    
    public boolean hasNationalNumber() {
      return this.hasNationalNumber;
    }
    
    public boolean hasNumberOfLeadingZeros() {
      return this.hasNumberOfLeadingZeros;
    }
    
    public boolean hasPreferredDomesticCarrierCode() {
      return this.hasPreferredDomesticCarrierCode;
    }
    
    public boolean hasRawInput() {
      return this.hasRawInput;
    }
    
    public int hashCode() {
      char c1;
      int i = getCountryCode();
      int j = Long.valueOf(getNationalNumber()).hashCode();
      int k = getExtension().hashCode();
      boolean bool = isItalianLeadingZero();
      char c2 = 'ӏ';
      if (bool) {
        c1 = 'ӏ';
      } else {
        c1 = 'ӕ';
      } 
      int i1 = getNumberOfLeadingZeros();
      int n = getRawInput().hashCode();
      int m = getCountryCodeSource().hashCode();
      int i2 = getPreferredDomesticCarrierCode().hashCode();
      if (!hasPreferredDomesticCarrierCode())
        c2 = 'ӕ'; 
      return ((((((((2173 + i) * 53 + j) * 53 + k) * 53 + c1) * 53 + i1) * 53 + n) * 53 + m) * 53 + i2) * 53 + c2;
    }
    
    public boolean isItalianLeadingZero() {
      return this.italianLeadingZero_;
    }
    
    public PhoneNumber mergeFrom(PhoneNumber param1PhoneNumber) {
      if (param1PhoneNumber.hasCountryCode())
        setCountryCode(param1PhoneNumber.getCountryCode()); 
      if (param1PhoneNumber.hasNationalNumber())
        setNationalNumber(param1PhoneNumber.getNationalNumber()); 
      if (param1PhoneNumber.hasExtension())
        setExtension(param1PhoneNumber.getExtension()); 
      if (param1PhoneNumber.hasItalianLeadingZero())
        setItalianLeadingZero(param1PhoneNumber.isItalianLeadingZero()); 
      if (param1PhoneNumber.hasNumberOfLeadingZeros())
        setNumberOfLeadingZeros(param1PhoneNumber.getNumberOfLeadingZeros()); 
      if (param1PhoneNumber.hasRawInput())
        setRawInput(param1PhoneNumber.getRawInput()); 
      if (param1PhoneNumber.hasCountryCodeSource())
        setCountryCodeSource(param1PhoneNumber.getCountryCodeSource()); 
      if (param1PhoneNumber.hasPreferredDomesticCarrierCode())
        setPreferredDomesticCarrierCode(param1PhoneNumber.getPreferredDomesticCarrierCode()); 
      return this;
    }
    
    public PhoneNumber setCountryCode(int param1Int) {
      this.hasCountryCode = true;
      this.countryCode_ = param1Int;
      return this;
    }
    
    public PhoneNumber setCountryCodeSource(CountryCodeSource param1CountryCodeSource) {
      param1CountryCodeSource.getClass();
      this.hasCountryCodeSource = true;
      this.countryCodeSource_ = param1CountryCodeSource;
      return this;
    }
    
    public PhoneNumber setExtension(String param1String) {
      param1String.getClass();
      this.hasExtension = true;
      this.extension_ = param1String;
      return this;
    }
    
    public PhoneNumber setItalianLeadingZero(boolean param1Boolean) {
      this.hasItalianLeadingZero = true;
      this.italianLeadingZero_ = param1Boolean;
      return this;
    }
    
    public PhoneNumber setNationalNumber(long param1Long) {
      this.hasNationalNumber = true;
      this.nationalNumber_ = param1Long;
      return this;
    }
    
    public PhoneNumber setNumberOfLeadingZeros(int param1Int) {
      this.hasNumberOfLeadingZeros = true;
      this.numberOfLeadingZeros_ = param1Int;
      return this;
    }
    
    public PhoneNumber setPreferredDomesticCarrierCode(String param1String) {
      param1String.getClass();
      this.hasPreferredDomesticCarrierCode = true;
      this.preferredDomesticCarrierCode_ = param1String;
      return this;
    }
    
    public PhoneNumber setRawInput(String param1String) {
      param1String.getClass();
      this.hasRawInput = true;
      this.rawInput_ = param1String;
      return this;
    }
    
    public String toString() {
      StringBuilder stringBuilder = new StringBuilder("Country Code: ");
      stringBuilder.append(this.countryCode_);
      stringBuilder.append(" National Number: ").append(this.nationalNumber_);
      if (hasItalianLeadingZero() && isItalianLeadingZero())
        stringBuilder.append(" Leading Zero(s): true"); 
      if (hasNumberOfLeadingZeros())
        stringBuilder.append(" Number of leading zeros: ").append(this.numberOfLeadingZeros_); 
      if (hasExtension())
        stringBuilder.append(" Extension: ").append(this.extension_); 
      if (hasCountryCodeSource())
        stringBuilder.append(" Country Code Source: ").append(this.countryCodeSource_); 
      if (hasPreferredDomesticCarrierCode())
        stringBuilder.append(" Preferred Domestic Carrier Code: ").append(this.preferredDomesticCarrierCode_); 
      return stringBuilder.toString();
    }
    
    public enum CountryCodeSource {
      FROM_DEFAULT_COUNTRY, FROM_NUMBER_WITHOUT_PLUS_SIGN, FROM_NUMBER_WITH_IDD, FROM_NUMBER_WITH_PLUS_SIGN, UNSPECIFIED;
      
      private static final CountryCodeSource[] $VALUES;
      
      static {
        CountryCodeSource countryCodeSource1 = new CountryCodeSource("FROM_NUMBER_WITH_PLUS_SIGN", 0);
        FROM_NUMBER_WITH_PLUS_SIGN = countryCodeSource1;
        CountryCodeSource countryCodeSource2 = new CountryCodeSource("FROM_NUMBER_WITH_IDD", 1);
        FROM_NUMBER_WITH_IDD = countryCodeSource2;
        CountryCodeSource countryCodeSource3 = new CountryCodeSource("FROM_NUMBER_WITHOUT_PLUS_SIGN", 2);
        FROM_NUMBER_WITHOUT_PLUS_SIGN = countryCodeSource3;
        CountryCodeSource countryCodeSource4 = new CountryCodeSource("FROM_DEFAULT_COUNTRY", 3);
        FROM_DEFAULT_COUNTRY = countryCodeSource4;
        CountryCodeSource countryCodeSource5 = new CountryCodeSource("UNSPECIFIED", 4);
        UNSPECIFIED = countryCodeSource5;
        $VALUES = new CountryCodeSource[] { countryCodeSource1, countryCodeSource2, countryCodeSource3, countryCodeSource4, countryCodeSource5 };
      }
    }
  }
  
  public enum CountryCodeSource {
    FROM_DEFAULT_COUNTRY, FROM_NUMBER_WITHOUT_PLUS_SIGN, FROM_NUMBER_WITH_IDD, FROM_NUMBER_WITH_PLUS_SIGN, UNSPECIFIED;
    
    private static final CountryCodeSource[] $VALUES;
    
    static {
      CountryCodeSource countryCodeSource1 = new CountryCodeSource("FROM_NUMBER_WITH_PLUS_SIGN", 0);
      FROM_NUMBER_WITH_PLUS_SIGN = countryCodeSource1;
      CountryCodeSource countryCodeSource2 = new CountryCodeSource("FROM_NUMBER_WITH_IDD", 1);
      FROM_NUMBER_WITH_IDD = countryCodeSource2;
      CountryCodeSource countryCodeSource3 = new CountryCodeSource("FROM_NUMBER_WITHOUT_PLUS_SIGN", 2);
      FROM_NUMBER_WITHOUT_PLUS_SIGN = countryCodeSource3;
      CountryCodeSource countryCodeSource4 = new CountryCodeSource("FROM_DEFAULT_COUNTRY", 3);
      FROM_DEFAULT_COUNTRY = countryCodeSource4;
      CountryCodeSource countryCodeSource5 = new CountryCodeSource("UNSPECIFIED", 4);
      UNSPECIFIED = countryCodeSource5;
      $VALUES = new CountryCodeSource[] { countryCodeSource1, countryCodeSource2, countryCodeSource3, countryCodeSource4, countryCodeSource5 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\Phonenumber.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */