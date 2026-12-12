package io.michaelrocks.libphonenumber.android;

import java.io.Externalizable;
import java.io.IOException;
import java.io.ObjectInput;
import java.io.ObjectOutput;
import java.util.ArrayList;
import java.util.List;

public final class Phonemetadata {
  public static class NumberFormat implements Externalizable {
    private static final long serialVersionUID = 1L;
    
    private String domesticCarrierCodeFormattingRule_ = "";
    
    private String format_ = "";
    
    private boolean hasDomesticCarrierCodeFormattingRule;
    
    private boolean hasFormat;
    
    private boolean hasNationalPrefixFormattingRule;
    
    private boolean hasNationalPrefixOptionalWhenFormatting;
    
    private boolean hasPattern;
    
    private List<String> leadingDigitsPattern_ = new ArrayList<>();
    
    private String nationalPrefixFormattingRule_ = "";
    
    private boolean nationalPrefixOptionalWhenFormatting_ = false;
    
    private String pattern_ = "";
    
    public static Builder newBuilder() {
      return new Builder();
    }
    
    public NumberFormat addLeadingDigitsPattern(String param1String) {
      param1String.getClass();
      this.leadingDigitsPattern_.add(param1String);
      return this;
    }
    
    public NumberFormat clearNationalPrefixFormattingRule() {
      this.hasNationalPrefixFormattingRule = false;
      this.nationalPrefixFormattingRule_ = "";
      return this;
    }
    
    public String getDomesticCarrierCodeFormattingRule() {
      return this.domesticCarrierCodeFormattingRule_;
    }
    
    public String getFormat() {
      return this.format_;
    }
    
    public String getLeadingDigitsPattern(int param1Int) {
      return this.leadingDigitsPattern_.get(param1Int);
    }
    
    public String getNationalPrefixFormattingRule() {
      return this.nationalPrefixFormattingRule_;
    }
    
    public boolean getNationalPrefixOptionalWhenFormatting() {
      return this.nationalPrefixOptionalWhenFormatting_;
    }
    
    public String getPattern() {
      return this.pattern_;
    }
    
    public boolean hasDomesticCarrierCodeFormattingRule() {
      return this.hasDomesticCarrierCodeFormattingRule;
    }
    
    public boolean hasFormat() {
      return this.hasFormat;
    }
    
    public boolean hasNationalPrefixFormattingRule() {
      return this.hasNationalPrefixFormattingRule;
    }
    
    public boolean hasNationalPrefixOptionalWhenFormatting() {
      return this.hasNationalPrefixOptionalWhenFormatting;
    }
    
    public boolean hasPattern() {
      return this.hasPattern;
    }
    
    public List<String> leadingDigitPatterns() {
      return this.leadingDigitsPattern_;
    }
    
    public int leadingDigitsPatternSize() {
      return this.leadingDigitsPattern_.size();
    }
    
    public void readExternal(ObjectInput param1ObjectInput) throws IOException {
      setPattern(param1ObjectInput.readUTF());
      setFormat(param1ObjectInput.readUTF());
      int i = param1ObjectInput.readInt();
      for (byte b = 0; b < i; b++)
        this.leadingDigitsPattern_.add(param1ObjectInput.readUTF()); 
      if (param1ObjectInput.readBoolean())
        setNationalPrefixFormattingRule(param1ObjectInput.readUTF()); 
      if (param1ObjectInput.readBoolean())
        setDomesticCarrierCodeFormattingRule(param1ObjectInput.readUTF()); 
      setNationalPrefixOptionalWhenFormatting(param1ObjectInput.readBoolean());
    }
    
    public NumberFormat setDomesticCarrierCodeFormattingRule(String param1String) {
      this.hasDomesticCarrierCodeFormattingRule = true;
      this.domesticCarrierCodeFormattingRule_ = param1String;
      return this;
    }
    
    public NumberFormat setFormat(String param1String) {
      this.hasFormat = true;
      this.format_ = param1String;
      return this;
    }
    
    public NumberFormat setNationalPrefixFormattingRule(String param1String) {
      this.hasNationalPrefixFormattingRule = true;
      this.nationalPrefixFormattingRule_ = param1String;
      return this;
    }
    
    public NumberFormat setNationalPrefixOptionalWhenFormatting(boolean param1Boolean) {
      this.hasNationalPrefixOptionalWhenFormatting = true;
      this.nationalPrefixOptionalWhenFormatting_ = param1Boolean;
      return this;
    }
    
    public NumberFormat setPattern(String param1String) {
      this.hasPattern = true;
      this.pattern_ = param1String;
      return this;
    }
    
    public void writeExternal(ObjectOutput param1ObjectOutput) throws IOException {
      param1ObjectOutput.writeUTF(this.pattern_);
      param1ObjectOutput.writeUTF(this.format_);
      int i = leadingDigitsPatternSize();
      param1ObjectOutput.writeInt(i);
      for (byte b = 0; b < i; b++)
        param1ObjectOutput.writeUTF(this.leadingDigitsPattern_.get(b)); 
      param1ObjectOutput.writeBoolean(this.hasNationalPrefixFormattingRule);
      if (this.hasNationalPrefixFormattingRule)
        param1ObjectOutput.writeUTF(this.nationalPrefixFormattingRule_); 
      param1ObjectOutput.writeBoolean(this.hasDomesticCarrierCodeFormattingRule);
      if (this.hasDomesticCarrierCodeFormattingRule)
        param1ObjectOutput.writeUTF(this.domesticCarrierCodeFormattingRule_); 
      param1ObjectOutput.writeBoolean(this.nationalPrefixOptionalWhenFormatting_);
    }
    
    public static final class Builder extends NumberFormat {
      public Phonemetadata.NumberFormat build() {
        return this;
      }
      
      public Builder mergeFrom(Phonemetadata.NumberFormat param2NumberFormat) {
        if (param2NumberFormat.hasPattern())
          setPattern(param2NumberFormat.getPattern()); 
        if (param2NumberFormat.hasFormat())
          setFormat(param2NumberFormat.getFormat()); 
        for (byte b = 0; b < param2NumberFormat.leadingDigitsPatternSize(); b++)
          addLeadingDigitsPattern(param2NumberFormat.getLeadingDigitsPattern(b)); 
        if (param2NumberFormat.hasNationalPrefixFormattingRule())
          setNationalPrefixFormattingRule(param2NumberFormat.getNationalPrefixFormattingRule()); 
        if (param2NumberFormat.hasDomesticCarrierCodeFormattingRule())
          setDomesticCarrierCodeFormattingRule(param2NumberFormat.getDomesticCarrierCodeFormattingRule()); 
        if (param2NumberFormat.hasNationalPrefixOptionalWhenFormatting())
          setNationalPrefixOptionalWhenFormatting(param2NumberFormat.getNationalPrefixOptionalWhenFormatting()); 
        return this;
      }
    }
  }
  
  public static final class Builder extends NumberFormat {
    public Phonemetadata.NumberFormat build() {
      return this;
    }
    
    public Builder mergeFrom(Phonemetadata.NumberFormat param1NumberFormat) {
      if (param1NumberFormat.hasPattern())
        setPattern(param1NumberFormat.getPattern()); 
      if (param1NumberFormat.hasFormat())
        setFormat(param1NumberFormat.getFormat()); 
      for (byte b = 0; b < param1NumberFormat.leadingDigitsPatternSize(); b++)
        addLeadingDigitsPattern(param1NumberFormat.getLeadingDigitsPattern(b)); 
      if (param1NumberFormat.hasNationalPrefixFormattingRule())
        setNationalPrefixFormattingRule(param1NumberFormat.getNationalPrefixFormattingRule()); 
      if (param1NumberFormat.hasDomesticCarrierCodeFormattingRule())
        setDomesticCarrierCodeFormattingRule(param1NumberFormat.getDomesticCarrierCodeFormattingRule()); 
      if (param1NumberFormat.hasNationalPrefixOptionalWhenFormatting())
        setNationalPrefixOptionalWhenFormatting(param1NumberFormat.getNationalPrefixOptionalWhenFormatting()); 
      return this;
    }
  }
  
  public static class PhoneMetadata implements Externalizable {
    private static final long serialVersionUID = 1L;
    
    private Phonemetadata.PhoneNumberDesc carrierSpecific_ = null;
    
    private int countryCode_ = 0;
    
    private Phonemetadata.PhoneNumberDesc emergency_ = null;
    
    private Phonemetadata.PhoneNumberDesc fixedLine_ = null;
    
    private Phonemetadata.PhoneNumberDesc generalDesc_ = null;
    
    private boolean hasCarrierSpecific;
    
    private boolean hasCountryCode;
    
    private boolean hasEmergency;
    
    private boolean hasFixedLine;
    
    private boolean hasGeneralDesc;
    
    private boolean hasId;
    
    private boolean hasInternationalPrefix;
    
    private boolean hasLeadingDigits;
    
    private boolean hasLeadingZeroPossible;
    
    private boolean hasMainCountryForCode;
    
    private boolean hasMobile;
    
    private boolean hasMobileNumberPortableRegion;
    
    private boolean hasNationalPrefix;
    
    private boolean hasNationalPrefixForParsing;
    
    private boolean hasNationalPrefixTransformRule;
    
    private boolean hasNoInternationalDialling;
    
    private boolean hasPager;
    
    private boolean hasPersonalNumber;
    
    private boolean hasPreferredExtnPrefix;
    
    private boolean hasPreferredInternationalPrefix;
    
    private boolean hasPremiumRate;
    
    private boolean hasSameMobileAndFixedLinePattern;
    
    private boolean hasSharedCost;
    
    private boolean hasShortCode;
    
    private boolean hasSmsServices;
    
    private boolean hasStandardRate;
    
    private boolean hasTollFree;
    
    private boolean hasUan;
    
    private boolean hasVoicemail;
    
    private boolean hasVoip;
    
    private String id_ = "";
    
    private String internationalPrefix_ = "";
    
    private List<Phonemetadata.NumberFormat> intlNumberFormat_ = new ArrayList<>();
    
    private String leadingDigits_ = "";
    
    private boolean leadingZeroPossible_ = false;
    
    private boolean mainCountryForCode_ = false;
    
    private boolean mobileNumberPortableRegion_ = false;
    
    private Phonemetadata.PhoneNumberDesc mobile_ = null;
    
    private String nationalPrefixForParsing_ = "";
    
    private String nationalPrefixTransformRule_ = "";
    
    private String nationalPrefix_ = "";
    
    private Phonemetadata.PhoneNumberDesc noInternationalDialling_ = null;
    
    private List<Phonemetadata.NumberFormat> numberFormat_ = new ArrayList<>();
    
    private Phonemetadata.PhoneNumberDesc pager_ = null;
    
    private Phonemetadata.PhoneNumberDesc personalNumber_ = null;
    
    private String preferredExtnPrefix_ = "";
    
    private String preferredInternationalPrefix_ = "";
    
    private Phonemetadata.PhoneNumberDesc premiumRate_ = null;
    
    private boolean sameMobileAndFixedLinePattern_ = false;
    
    private Phonemetadata.PhoneNumberDesc sharedCost_ = null;
    
    private Phonemetadata.PhoneNumberDesc shortCode_ = null;
    
    private Phonemetadata.PhoneNumberDesc smsServices_ = null;
    
    private Phonemetadata.PhoneNumberDesc standardRate_ = null;
    
    private Phonemetadata.PhoneNumberDesc tollFree_ = null;
    
    private Phonemetadata.PhoneNumberDesc uan_ = null;
    
    private Phonemetadata.PhoneNumberDesc voicemail_ = null;
    
    private Phonemetadata.PhoneNumberDesc voip_ = null;
    
    public static Builder newBuilder() {
      return new Builder();
    }
    
    public PhoneMetadata addIntlNumberFormat(Phonemetadata.NumberFormat param1NumberFormat) {
      param1NumberFormat.getClass();
      this.intlNumberFormat_.add(param1NumberFormat);
      return this;
    }
    
    public PhoneMetadata addNumberFormat(Phonemetadata.NumberFormat param1NumberFormat) {
      param1NumberFormat.getClass();
      this.numberFormat_.add(param1NumberFormat);
      return this;
    }
    
    public PhoneMetadata clearIntlNumberFormat() {
      this.intlNumberFormat_.clear();
      return this;
    }
    
    public PhoneMetadata clearLeadingZeroPossible() {
      this.hasLeadingZeroPossible = false;
      this.leadingZeroPossible_ = false;
      return this;
    }
    
    public PhoneMetadata clearMainCountryForCode() {
      this.hasMainCountryForCode = false;
      this.mainCountryForCode_ = false;
      return this;
    }
    
    public PhoneMetadata clearMobileNumberPortableRegion() {
      this.hasMobileNumberPortableRegion = false;
      this.mobileNumberPortableRegion_ = false;
      return this;
    }
    
    public PhoneMetadata clearNationalPrefix() {
      this.hasNationalPrefix = false;
      this.nationalPrefix_ = "";
      return this;
    }
    
    public PhoneMetadata clearNationalPrefixTransformRule() {
      this.hasNationalPrefixTransformRule = false;
      this.nationalPrefixTransformRule_ = "";
      return this;
    }
    
    public PhoneMetadata clearPreferredExtnPrefix() {
      this.hasPreferredExtnPrefix = false;
      this.preferredExtnPrefix_ = "";
      return this;
    }
    
    public PhoneMetadata clearPreferredInternationalPrefix() {
      this.hasPreferredInternationalPrefix = false;
      this.preferredInternationalPrefix_ = "";
      return this;
    }
    
    public PhoneMetadata clearSameMobileAndFixedLinePattern() {
      this.hasSameMobileAndFixedLinePattern = false;
      this.sameMobileAndFixedLinePattern_ = false;
      return this;
    }
    
    public Phonemetadata.PhoneNumberDesc getCarrierSpecific() {
      return this.carrierSpecific_;
    }
    
    public int getCountryCode() {
      return this.countryCode_;
    }
    
    public Phonemetadata.PhoneNumberDesc getEmergency() {
      return this.emergency_;
    }
    
    public Phonemetadata.PhoneNumberDesc getFixedLine() {
      return this.fixedLine_;
    }
    
    public Phonemetadata.PhoneNumberDesc getGeneralDesc() {
      return this.generalDesc_;
    }
    
    public String getId() {
      return this.id_;
    }
    
    public String getInternationalPrefix() {
      return this.internationalPrefix_;
    }
    
    public Phonemetadata.NumberFormat getIntlNumberFormat(int param1Int) {
      return this.intlNumberFormat_.get(param1Int);
    }
    
    public String getLeadingDigits() {
      return this.leadingDigits_;
    }
    
    public boolean getMainCountryForCode() {
      return this.mainCountryForCode_;
    }
    
    public Phonemetadata.PhoneNumberDesc getMobile() {
      return this.mobile_;
    }
    
    public String getNationalPrefix() {
      return this.nationalPrefix_;
    }
    
    public String getNationalPrefixForParsing() {
      return this.nationalPrefixForParsing_;
    }
    
    public String getNationalPrefixTransformRule() {
      return this.nationalPrefixTransformRule_;
    }
    
    public Phonemetadata.PhoneNumberDesc getNoInternationalDialling() {
      return this.noInternationalDialling_;
    }
    
    public Phonemetadata.NumberFormat getNumberFormat(int param1Int) {
      return this.numberFormat_.get(param1Int);
    }
    
    public Phonemetadata.PhoneNumberDesc getPager() {
      return this.pager_;
    }
    
    public Phonemetadata.PhoneNumberDesc getPersonalNumber() {
      return this.personalNumber_;
    }
    
    public String getPreferredExtnPrefix() {
      return this.preferredExtnPrefix_;
    }
    
    public String getPreferredInternationalPrefix() {
      return this.preferredInternationalPrefix_;
    }
    
    public Phonemetadata.PhoneNumberDesc getPremiumRate() {
      return this.premiumRate_;
    }
    
    public boolean getSameMobileAndFixedLinePattern() {
      return this.sameMobileAndFixedLinePattern_;
    }
    
    public Phonemetadata.PhoneNumberDesc getSharedCost() {
      return this.sharedCost_;
    }
    
    public Phonemetadata.PhoneNumberDesc getShortCode() {
      return this.shortCode_;
    }
    
    public Phonemetadata.PhoneNumberDesc getSmsServices() {
      return this.smsServices_;
    }
    
    public Phonemetadata.PhoneNumberDesc getStandardRate() {
      return this.standardRate_;
    }
    
    public Phonemetadata.PhoneNumberDesc getTollFree() {
      return this.tollFree_;
    }
    
    public Phonemetadata.PhoneNumberDesc getUan() {
      return this.uan_;
    }
    
    public Phonemetadata.PhoneNumberDesc getVoicemail() {
      return this.voicemail_;
    }
    
    public Phonemetadata.PhoneNumberDesc getVoip() {
      return this.voip_;
    }
    
    public boolean hasCarrierSpecific() {
      return this.hasCarrierSpecific;
    }
    
    public boolean hasCountryCode() {
      return this.hasCountryCode;
    }
    
    public boolean hasEmergency() {
      return this.hasEmergency;
    }
    
    public boolean hasFixedLine() {
      return this.hasFixedLine;
    }
    
    public boolean hasGeneralDesc() {
      return this.hasGeneralDesc;
    }
    
    public boolean hasId() {
      return this.hasId;
    }
    
    public boolean hasInternationalPrefix() {
      return this.hasInternationalPrefix;
    }
    
    public boolean hasLeadingDigits() {
      return this.hasLeadingDigits;
    }
    
    public boolean hasLeadingZeroPossible() {
      return this.hasLeadingZeroPossible;
    }
    
    public boolean hasMainCountryForCode() {
      return this.hasMainCountryForCode;
    }
    
    public boolean hasMobile() {
      return this.hasMobile;
    }
    
    public boolean hasMobileNumberPortableRegion() {
      return this.hasMobileNumberPortableRegion;
    }
    
    public boolean hasNationalPrefix() {
      return this.hasNationalPrefix;
    }
    
    public boolean hasNationalPrefixForParsing() {
      return this.hasNationalPrefixForParsing;
    }
    
    public boolean hasNationalPrefixTransformRule() {
      return this.hasNationalPrefixTransformRule;
    }
    
    public boolean hasNoInternationalDialling() {
      return this.hasNoInternationalDialling;
    }
    
    public boolean hasPager() {
      return this.hasPager;
    }
    
    public boolean hasPersonalNumber() {
      return this.hasPersonalNumber;
    }
    
    public boolean hasPreferredExtnPrefix() {
      return this.hasPreferredExtnPrefix;
    }
    
    public boolean hasPreferredInternationalPrefix() {
      return this.hasPreferredInternationalPrefix;
    }
    
    public boolean hasPremiumRate() {
      return this.hasPremiumRate;
    }
    
    public boolean hasSameMobileAndFixedLinePattern() {
      return this.hasSameMobileAndFixedLinePattern;
    }
    
    public boolean hasSharedCost() {
      return this.hasSharedCost;
    }
    
    public boolean hasShortCode() {
      return this.hasShortCode;
    }
    
    public boolean hasSmsServices() {
      return this.hasSmsServices;
    }
    
    public boolean hasStandardRate() {
      return this.hasStandardRate;
    }
    
    public boolean hasTollFree() {
      return this.hasTollFree;
    }
    
    public boolean hasUan() {
      return this.hasUan;
    }
    
    public boolean hasVoicemail() {
      return this.hasVoicemail;
    }
    
    public boolean hasVoip() {
      return this.hasVoip;
    }
    
    public int intlNumberFormatSize() {
      return this.intlNumberFormat_.size();
    }
    
    public List<Phonemetadata.NumberFormat> intlNumberFormats() {
      return this.intlNumberFormat_;
    }
    
    public boolean isLeadingZeroPossible() {
      return this.leadingZeroPossible_;
    }
    
    public boolean isMainCountryForCode() {
      return this.mainCountryForCode_;
    }
    
    public boolean isMobileNumberPortableRegion() {
      return this.mobileNumberPortableRegion_;
    }
    
    public int numberFormatSize() {
      return this.numberFormat_.size();
    }
    
    public List<Phonemetadata.NumberFormat> numberFormats() {
      return this.numberFormat_;
    }
    
    public void readExternal(ObjectInput param1ObjectInput) throws IOException {
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setGeneralDesc(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setFixedLine(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setMobile(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setTollFree(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setPremiumRate(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setSharedCost(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setPersonalNumber(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setVoip(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setPager(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setUan(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setEmergency(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setVoicemail(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setShortCode(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setStandardRate(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setCarrierSpecific(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setSmsServices(phoneNumberDesc);
      } 
      if (param1ObjectInput.readBoolean()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = new Phonemetadata.PhoneNumberDesc();
        phoneNumberDesc.readExternal(param1ObjectInput);
        setNoInternationalDialling(phoneNumberDesc);
      } 
      setId(param1ObjectInput.readUTF());
      setCountryCode(param1ObjectInput.readInt());
      setInternationalPrefix(param1ObjectInput.readUTF());
      if (param1ObjectInput.readBoolean())
        setPreferredInternationalPrefix(param1ObjectInput.readUTF()); 
      if (param1ObjectInput.readBoolean())
        setNationalPrefix(param1ObjectInput.readUTF()); 
      if (param1ObjectInput.readBoolean())
        setPreferredExtnPrefix(param1ObjectInput.readUTF()); 
      if (param1ObjectInput.readBoolean())
        setNationalPrefixForParsing(param1ObjectInput.readUTF()); 
      if (param1ObjectInput.readBoolean())
        setNationalPrefixTransformRule(param1ObjectInput.readUTF()); 
      setSameMobileAndFixedLinePattern(param1ObjectInput.readBoolean());
      int i = param1ObjectInput.readInt();
      boolean bool = false;
      byte b;
      for (b = 0; b < i; b++) {
        Phonemetadata.NumberFormat numberFormat = new Phonemetadata.NumberFormat();
        numberFormat.readExternal(param1ObjectInput);
        this.numberFormat_.add(numberFormat);
      } 
      i = param1ObjectInput.readInt();
      for (b = bool; b < i; b++) {
        Phonemetadata.NumberFormat numberFormat = new Phonemetadata.NumberFormat();
        numberFormat.readExternal(param1ObjectInput);
        this.intlNumberFormat_.add(numberFormat);
      } 
      setMainCountryForCode(param1ObjectInput.readBoolean());
      if (param1ObjectInput.readBoolean())
        setLeadingDigits(param1ObjectInput.readUTF()); 
      setLeadingZeroPossible(param1ObjectInput.readBoolean());
      setMobileNumberPortableRegion(param1ObjectInput.readBoolean());
    }
    
    public PhoneMetadata setCarrierSpecific(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasCarrierSpecific = true;
      this.carrierSpecific_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setCountryCode(int param1Int) {
      this.hasCountryCode = true;
      this.countryCode_ = param1Int;
      return this;
    }
    
    public PhoneMetadata setEmergency(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasEmergency = true;
      this.emergency_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setFixedLine(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasFixedLine = true;
      this.fixedLine_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setGeneralDesc(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasGeneralDesc = true;
      this.generalDesc_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setId(String param1String) {
      this.hasId = true;
      this.id_ = param1String;
      return this;
    }
    
    public PhoneMetadata setInternationalPrefix(String param1String) {
      this.hasInternationalPrefix = true;
      this.internationalPrefix_ = param1String;
      return this;
    }
    
    public PhoneMetadata setLeadingDigits(String param1String) {
      this.hasLeadingDigits = true;
      this.leadingDigits_ = param1String;
      return this;
    }
    
    public PhoneMetadata setLeadingZeroPossible(boolean param1Boolean) {
      this.hasLeadingZeroPossible = true;
      this.leadingZeroPossible_ = param1Boolean;
      return this;
    }
    
    public PhoneMetadata setMainCountryForCode(boolean param1Boolean) {
      this.hasMainCountryForCode = true;
      this.mainCountryForCode_ = param1Boolean;
      return this;
    }
    
    public PhoneMetadata setMobile(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasMobile = true;
      this.mobile_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setMobileNumberPortableRegion(boolean param1Boolean) {
      this.hasMobileNumberPortableRegion = true;
      this.mobileNumberPortableRegion_ = param1Boolean;
      return this;
    }
    
    public PhoneMetadata setNationalPrefix(String param1String) {
      this.hasNationalPrefix = true;
      this.nationalPrefix_ = param1String;
      return this;
    }
    
    public PhoneMetadata setNationalPrefixForParsing(String param1String) {
      this.hasNationalPrefixForParsing = true;
      this.nationalPrefixForParsing_ = param1String;
      return this;
    }
    
    public PhoneMetadata setNationalPrefixTransformRule(String param1String) {
      this.hasNationalPrefixTransformRule = true;
      this.nationalPrefixTransformRule_ = param1String;
      return this;
    }
    
    public PhoneMetadata setNoInternationalDialling(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasNoInternationalDialling = true;
      this.noInternationalDialling_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setPager(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasPager = true;
      this.pager_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setPersonalNumber(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasPersonalNumber = true;
      this.personalNumber_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setPreferredExtnPrefix(String param1String) {
      this.hasPreferredExtnPrefix = true;
      this.preferredExtnPrefix_ = param1String;
      return this;
    }
    
    public PhoneMetadata setPreferredInternationalPrefix(String param1String) {
      this.hasPreferredInternationalPrefix = true;
      this.preferredInternationalPrefix_ = param1String;
      return this;
    }
    
    public PhoneMetadata setPremiumRate(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasPremiumRate = true;
      this.premiumRate_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setSameMobileAndFixedLinePattern(boolean param1Boolean) {
      this.hasSameMobileAndFixedLinePattern = true;
      this.sameMobileAndFixedLinePattern_ = param1Boolean;
      return this;
    }
    
    public PhoneMetadata setSharedCost(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasSharedCost = true;
      this.sharedCost_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setShortCode(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasShortCode = true;
      this.shortCode_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setSmsServices(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasSmsServices = true;
      this.smsServices_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setStandardRate(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasStandardRate = true;
      this.standardRate_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setTollFree(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasTollFree = true;
      this.tollFree_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setUan(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasUan = true;
      this.uan_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setVoicemail(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasVoicemail = true;
      this.voicemail_ = param1PhoneNumberDesc;
      return this;
    }
    
    public PhoneMetadata setVoip(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      param1PhoneNumberDesc.getClass();
      this.hasVoip = true;
      this.voip_ = param1PhoneNumberDesc;
      return this;
    }
    
    public void writeExternal(ObjectOutput param1ObjectOutput) throws IOException {
      param1ObjectOutput.writeBoolean(this.hasGeneralDesc);
      if (this.hasGeneralDesc)
        this.generalDesc_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasFixedLine);
      if (this.hasFixedLine)
        this.fixedLine_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasMobile);
      if (this.hasMobile)
        this.mobile_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasTollFree);
      if (this.hasTollFree)
        this.tollFree_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasPremiumRate);
      if (this.hasPremiumRate)
        this.premiumRate_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasSharedCost);
      if (this.hasSharedCost)
        this.sharedCost_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasPersonalNumber);
      if (this.hasPersonalNumber)
        this.personalNumber_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasVoip);
      if (this.hasVoip)
        this.voip_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasPager);
      if (this.hasPager)
        this.pager_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasUan);
      if (this.hasUan)
        this.uan_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasEmergency);
      if (this.hasEmergency)
        this.emergency_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasVoicemail);
      if (this.hasVoicemail)
        this.voicemail_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasShortCode);
      if (this.hasShortCode)
        this.shortCode_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasStandardRate);
      if (this.hasStandardRate)
        this.standardRate_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasCarrierSpecific);
      if (this.hasCarrierSpecific)
        this.carrierSpecific_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasSmsServices);
      if (this.hasSmsServices)
        this.smsServices_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.hasNoInternationalDialling);
      if (this.hasNoInternationalDialling)
        this.noInternationalDialling_.writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeUTF(this.id_);
      param1ObjectOutput.writeInt(this.countryCode_);
      param1ObjectOutput.writeUTF(this.internationalPrefix_);
      param1ObjectOutput.writeBoolean(this.hasPreferredInternationalPrefix);
      if (this.hasPreferredInternationalPrefix)
        param1ObjectOutput.writeUTF(this.preferredInternationalPrefix_); 
      param1ObjectOutput.writeBoolean(this.hasNationalPrefix);
      if (this.hasNationalPrefix)
        param1ObjectOutput.writeUTF(this.nationalPrefix_); 
      param1ObjectOutput.writeBoolean(this.hasPreferredExtnPrefix);
      if (this.hasPreferredExtnPrefix)
        param1ObjectOutput.writeUTF(this.preferredExtnPrefix_); 
      param1ObjectOutput.writeBoolean(this.hasNationalPrefixForParsing);
      if (this.hasNationalPrefixForParsing)
        param1ObjectOutput.writeUTF(this.nationalPrefixForParsing_); 
      param1ObjectOutput.writeBoolean(this.hasNationalPrefixTransformRule);
      if (this.hasNationalPrefixTransformRule)
        param1ObjectOutput.writeUTF(this.nationalPrefixTransformRule_); 
      param1ObjectOutput.writeBoolean(this.sameMobileAndFixedLinePattern_);
      int i = numberFormatSize();
      param1ObjectOutput.writeInt(i);
      boolean bool = false;
      byte b;
      for (b = 0; b < i; b++)
        ((Phonemetadata.NumberFormat)this.numberFormat_.get(b)).writeExternal(param1ObjectOutput); 
      i = intlNumberFormatSize();
      param1ObjectOutput.writeInt(i);
      for (b = bool; b < i; b++)
        ((Phonemetadata.NumberFormat)this.intlNumberFormat_.get(b)).writeExternal(param1ObjectOutput); 
      param1ObjectOutput.writeBoolean(this.mainCountryForCode_);
      param1ObjectOutput.writeBoolean(this.hasLeadingDigits);
      if (this.hasLeadingDigits)
        param1ObjectOutput.writeUTF(this.leadingDigits_); 
      param1ObjectOutput.writeBoolean(this.leadingZeroPossible_);
      param1ObjectOutput.writeBoolean(this.mobileNumberPortableRegion_);
    }
    
    public static final class Builder extends PhoneMetadata {
      public Phonemetadata.PhoneMetadata build() {
        return this;
      }
    }
  }
  
  public static final class Builder extends PhoneMetadata {
    public Phonemetadata.PhoneMetadata build() {
      return this;
    }
  }
  
  public static class PhoneMetadataCollection implements Externalizable {
    private static final long serialVersionUID = 1L;
    
    private List<Phonemetadata.PhoneMetadata> metadata_ = new ArrayList<>();
    
    public static Builder newBuilder() {
      return new Builder();
    }
    
    public PhoneMetadataCollection addMetadata(Phonemetadata.PhoneMetadata param1PhoneMetadata) {
      param1PhoneMetadata.getClass();
      this.metadata_.add(param1PhoneMetadata);
      return this;
    }
    
    public PhoneMetadataCollection clear() {
      this.metadata_.clear();
      return this;
    }
    
    public int getMetadataCount() {
      return this.metadata_.size();
    }
    
    public List<Phonemetadata.PhoneMetadata> getMetadataList() {
      return this.metadata_;
    }
    
    public void readExternal(ObjectInput param1ObjectInput) throws IOException {
      int i = param1ObjectInput.readInt();
      for (byte b = 0; b < i; b++) {
        Phonemetadata.PhoneMetadata phoneMetadata = new Phonemetadata.PhoneMetadata();
        phoneMetadata.readExternal(param1ObjectInput);
        this.metadata_.add(phoneMetadata);
      } 
    }
    
    public void writeExternal(ObjectOutput param1ObjectOutput) throws IOException {
      int i = getMetadataCount();
      param1ObjectOutput.writeInt(i);
      for (byte b = 0; b < i; b++)
        ((Phonemetadata.PhoneMetadata)this.metadata_.get(b)).writeExternal(param1ObjectOutput); 
    }
    
    public static final class Builder extends PhoneMetadataCollection {
      public Phonemetadata.PhoneMetadataCollection build() {
        return this;
      }
    }
  }
  
  public static final class Builder extends PhoneMetadataCollection {
    public Phonemetadata.PhoneMetadataCollection build() {
      return this;
    }
  }
  
  public static class PhoneNumberDesc implements Externalizable {
    private static final long serialVersionUID = 1L;
    
    private String exampleNumber_ = "";
    
    private boolean hasExampleNumber;
    
    private boolean hasNationalNumberPattern;
    
    private String nationalNumberPattern_ = "";
    
    private List<Integer> possibleLengthLocalOnly_ = new ArrayList<>();
    
    private List<Integer> possibleLength_ = new ArrayList<>();
    
    public static Builder newBuilder() {
      return new Builder();
    }
    
    public PhoneNumberDesc addPossibleLength(int param1Int) {
      this.possibleLength_.add(Integer.valueOf(param1Int));
      return this;
    }
    
    public PhoneNumberDesc addPossibleLengthLocalOnly(int param1Int) {
      this.possibleLengthLocalOnly_.add(Integer.valueOf(param1Int));
      return this;
    }
    
    public PhoneNumberDesc clearExampleNumber() {
      this.hasExampleNumber = false;
      this.exampleNumber_ = "";
      return this;
    }
    
    public PhoneNumberDesc clearNationalNumberPattern() {
      this.hasNationalNumberPattern = false;
      this.nationalNumberPattern_ = "";
      return this;
    }
    
    public PhoneNumberDesc clearPossibleLength() {
      this.possibleLength_.clear();
      return this;
    }
    
    public PhoneNumberDesc clearPossibleLengthLocalOnly() {
      this.possibleLengthLocalOnly_.clear();
      return this;
    }
    
    public boolean exactlySameAs(PhoneNumberDesc param1PhoneNumberDesc) {
      boolean bool;
      if (this.nationalNumberPattern_.equals(param1PhoneNumberDesc.nationalNumberPattern_) && this.possibleLength_.equals(param1PhoneNumberDesc.possibleLength_) && this.possibleLengthLocalOnly_.equals(param1PhoneNumberDesc.possibleLengthLocalOnly_) && this.exampleNumber_.equals(param1PhoneNumberDesc.exampleNumber_)) {
        bool = true;
      } else {
        bool = false;
      } 
      return bool;
    }
    
    public String getExampleNumber() {
      return this.exampleNumber_;
    }
    
    public String getNationalNumberPattern() {
      return this.nationalNumberPattern_;
    }
    
    public int getPossibleLength(int param1Int) {
      return ((Integer)this.possibleLength_.get(param1Int)).intValue();
    }
    
    public int getPossibleLengthCount() {
      return this.possibleLength_.size();
    }
    
    public List<Integer> getPossibleLengthList() {
      return this.possibleLength_;
    }
    
    public int getPossibleLengthLocalOnly(int param1Int) {
      return ((Integer)this.possibleLengthLocalOnly_.get(param1Int)).intValue();
    }
    
    public int getPossibleLengthLocalOnlyCount() {
      return this.possibleLengthLocalOnly_.size();
    }
    
    public List<Integer> getPossibleLengthLocalOnlyList() {
      return this.possibleLengthLocalOnly_;
    }
    
    public boolean hasExampleNumber() {
      return this.hasExampleNumber;
    }
    
    public boolean hasNationalNumberPattern() {
      return this.hasNationalNumberPattern;
    }
    
    public void readExternal(ObjectInput param1ObjectInput) throws IOException {
      if (param1ObjectInput.readBoolean())
        setNationalNumberPattern(param1ObjectInput.readUTF()); 
      int i = param1ObjectInput.readInt();
      boolean bool = false;
      byte b;
      for (b = 0; b < i; b++)
        this.possibleLength_.add(Integer.valueOf(param1ObjectInput.readInt())); 
      i = param1ObjectInput.readInt();
      for (b = bool; b < i; b++)
        this.possibleLengthLocalOnly_.add(Integer.valueOf(param1ObjectInput.readInt())); 
      if (param1ObjectInput.readBoolean())
        setExampleNumber(param1ObjectInput.readUTF()); 
    }
    
    public PhoneNumberDesc setExampleNumber(String param1String) {
      this.hasExampleNumber = true;
      this.exampleNumber_ = param1String;
      return this;
    }
    
    public PhoneNumberDesc setNationalNumberPattern(String param1String) {
      this.hasNationalNumberPattern = true;
      this.nationalNumberPattern_ = param1String;
      return this;
    }
    
    public void writeExternal(ObjectOutput param1ObjectOutput) throws IOException {
      param1ObjectOutput.writeBoolean(this.hasNationalNumberPattern);
      if (this.hasNationalNumberPattern)
        param1ObjectOutput.writeUTF(this.nationalNumberPattern_); 
      int i = getPossibleLengthCount();
      param1ObjectOutput.writeInt(i);
      boolean bool = false;
      byte b;
      for (b = 0; b < i; b++)
        param1ObjectOutput.writeInt(((Integer)this.possibleLength_.get(b)).intValue()); 
      i = getPossibleLengthLocalOnlyCount();
      param1ObjectOutput.writeInt(i);
      for (b = bool; b < i; b++)
        param1ObjectOutput.writeInt(((Integer)this.possibleLengthLocalOnly_.get(b)).intValue()); 
      param1ObjectOutput.writeBoolean(this.hasExampleNumber);
      if (this.hasExampleNumber)
        param1ObjectOutput.writeUTF(this.exampleNumber_); 
    }
    
    public static final class Builder extends PhoneNumberDesc {
      public Phonemetadata.PhoneNumberDesc build() {
        return this;
      }
      
      public Builder mergeFrom(Phonemetadata.PhoneNumberDesc param2PhoneNumberDesc) {
        byte b1;
        if (param2PhoneNumberDesc.hasNationalNumberPattern())
          setNationalNumberPattern(param2PhoneNumberDesc.getNationalNumberPattern()); 
        byte b3 = 0;
        byte b2 = 0;
        while (true) {
          b1 = b3;
          if (b2 < param2PhoneNumberDesc.getPossibleLengthCount()) {
            addPossibleLength(param2PhoneNumberDesc.getPossibleLength(b2));
            b2++;
            continue;
          } 
          break;
        } 
        while (b1 < param2PhoneNumberDesc.getPossibleLengthLocalOnlyCount()) {
          addPossibleLengthLocalOnly(param2PhoneNumberDesc.getPossibleLengthLocalOnly(b1));
          b1++;
        } 
        if (param2PhoneNumberDesc.hasExampleNumber())
          setExampleNumber(param2PhoneNumberDesc.getExampleNumber()); 
        return this;
      }
    }
  }
  
  public static final class Builder extends PhoneNumberDesc {
    public Phonemetadata.PhoneNumberDesc build() {
      return this;
    }
    
    public Builder mergeFrom(Phonemetadata.PhoneNumberDesc param1PhoneNumberDesc) {
      byte b1;
      if (param1PhoneNumberDesc.hasNationalNumberPattern())
        setNationalNumberPattern(param1PhoneNumberDesc.getNationalNumberPattern()); 
      byte b3 = 0;
      byte b2 = 0;
      while (true) {
        b1 = b3;
        if (b2 < param1PhoneNumberDesc.getPossibleLengthCount()) {
          addPossibleLength(param1PhoneNumberDesc.getPossibleLength(b2));
          b2++;
          continue;
        } 
        break;
      } 
      while (b1 < param1PhoneNumberDesc.getPossibleLengthLocalOnlyCount()) {
        addPossibleLengthLocalOnly(param1PhoneNumberDesc.getPossibleLengthLocalOnly(b1));
        b1++;
      } 
      if (param1PhoneNumberDesc.hasExampleNumber())
        setExampleNumber(param1PhoneNumberDesc.getExampleNumber()); 
      return this;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\Phonemetadata.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */