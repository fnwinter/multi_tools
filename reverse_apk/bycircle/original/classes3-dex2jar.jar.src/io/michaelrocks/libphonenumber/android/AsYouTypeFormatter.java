package io.michaelrocks.libphonenumber.android;

import io.michaelrocks.libphonenumber.android.internal.RegexCache;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class AsYouTypeFormatter {
  private static final Pattern DIGIT_PATTERN;
  
  private static final String DIGIT_PLACEHOLDER = " ";
  
  private static final Pattern ELIGIBLE_FORMAT_PATTERN;
  
  private static final Phonemetadata.PhoneMetadata EMPTY_METADATA = (new Phonemetadata.PhoneMetadata()).setInternationalPrefix("NA");
  
  private static final int MIN_LEADING_DIGITS_LENGTH = 3;
  
  private static final Pattern NATIONAL_PREFIX_SEPARATORS_PATTERN;
  
  private static final char SEPARATOR_BEFORE_NATIONAL_NUMBER = ' ';
  
  private boolean ableToFormat = true;
  
  private StringBuilder accruedInput = new StringBuilder();
  
  private StringBuilder accruedInputWithoutFormatting = new StringBuilder();
  
  private String currentFormattingPattern = "";
  
  private Phonemetadata.PhoneMetadata currentMetadata;
  
  private String currentOutput = "";
  
  private String defaultCountry;
  
  private Phonemetadata.PhoneMetadata defaultMetadata;
  
  private String extractedNationalPrefix = "";
  
  private StringBuilder formattingTemplate = new StringBuilder();
  
  private boolean inputHasFormatting = false;
  
  private boolean isCompleteNumber = false;
  
  private boolean isExpectingCountryCallingCode = false;
  
  private int lastMatchPosition = 0;
  
  private StringBuilder nationalNumber = new StringBuilder();
  
  private int originalPosition = 0;
  
  private final PhoneNumberUtil phoneUtil;
  
  private int positionToRemember = 0;
  
  private List<Phonemetadata.NumberFormat> possibleFormats = new ArrayList<>();
  
  private StringBuilder prefixBeforeNationalNumber = new StringBuilder();
  
  private RegexCache regexCache = new RegexCache(64);
  
  private boolean shouldAddSpaceAfterNationalPrefix = false;
  
  static {
    ELIGIBLE_FORMAT_PATTERN = Pattern.compile("[-x‐-―−ー－-／  ­​⁠　()（）［］.\\[\\]/~⁓∼～]*(\\$\\d[-x‐-―−ー－-／  ­​⁠　()（）［］.\\[\\]/~⁓∼～]*)+");
    NATIONAL_PREFIX_SEPARATORS_PATTERN = Pattern.compile("[- ]");
    DIGIT_PATTERN = Pattern.compile(" ");
  }
  
  AsYouTypeFormatter(PhoneNumberUtil paramPhoneNumberUtil, String paramString) {
    this.phoneUtil = paramPhoneNumberUtil;
    this.defaultCountry = paramString;
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegion(paramString);
    this.currentMetadata = phoneMetadata;
    this.defaultMetadata = phoneMetadata;
  }
  
  private boolean ableToExtractLongerNdd() {
    if (this.extractedNationalPrefix.length() > 0) {
      this.nationalNumber.insert(0, this.extractedNationalPrefix);
      int i = this.prefixBeforeNationalNumber.lastIndexOf(this.extractedNationalPrefix);
      this.prefixBeforeNationalNumber.setLength(i);
    } 
    return this.extractedNationalPrefix.equals(removeNationalPrefixFromNationalNumber()) ^ true;
  }
  
  private String appendNationalNumber(String paramString) {
    int i = this.prefixBeforeNationalNumber.length();
    return (this.shouldAddSpaceAfterNationalPrefix && i > 0 && this.prefixBeforeNationalNumber.charAt(i - 1) != ' ') ? (new String(this.prefixBeforeNationalNumber) + ' ' + paramString) : (this.prefixBeforeNationalNumber + paramString);
  }
  
  private String attemptToChooseFormattingPattern() {
    if (this.nationalNumber.length() >= 3) {
      getAvailableFormats(this.nationalNumber.toString());
      String str = attemptToFormatAccruedDigits();
      if (str.length() > 0)
        return str; 
      if (maybeCreateNewTemplate()) {
        str = inputAccruedNationalNumber();
      } else {
        str = this.accruedInput.toString();
      } 
      return str;
    } 
    return appendNationalNumber(this.nationalNumber.toString());
  }
  
  private String attemptToChoosePatternWithPrefixExtracted() {
    this.ableToFormat = true;
    this.isExpectingCountryCallingCode = false;
    this.possibleFormats.clear();
    this.lastMatchPosition = 0;
    this.formattingTemplate.setLength(0);
    this.currentFormattingPattern = "";
    return attemptToChooseFormattingPattern();
  }
  
  private boolean attemptToExtractCountryCallingCode() {
    if (this.nationalNumber.length() == 0)
      return false; 
    StringBuilder stringBuilder = new StringBuilder();
    int i = this.phoneUtil.extractCountryCode(this.nationalNumber, stringBuilder);
    if (i == 0)
      return false; 
    this.nationalNumber.setLength(0);
    this.nationalNumber.append(stringBuilder);
    String str = this.phoneUtil.getRegionCodeForCountryCode(i);
    if ("001".equals(str)) {
      this.currentMetadata = this.phoneUtil.getMetadataForNonGeographicalRegion(i);
    } else if (!str.equals(this.defaultCountry)) {
      this.currentMetadata = getMetadataForRegion(str);
    } 
    str = Integer.toString(i);
    this.prefixBeforeNationalNumber.append(str).append(' ');
    this.extractedNationalPrefix = "";
    return true;
  }
  
  private boolean attemptToExtractIdd() {
    Matcher matcher = this.regexCache.getPatternForRegex("\\+|" + this.currentMetadata.getInternationalPrefix()).matcher(this.accruedInputWithoutFormatting);
    if (matcher.lookingAt()) {
      this.isCompleteNumber = true;
      int i = matcher.end();
      this.nationalNumber.setLength(0);
      this.nationalNumber.append(this.accruedInputWithoutFormatting.substring(i));
      this.prefixBeforeNationalNumber.setLength(0);
      this.prefixBeforeNationalNumber.append(this.accruedInputWithoutFormatting.substring(0, i));
      if (this.accruedInputWithoutFormatting.charAt(0) != '+')
        this.prefixBeforeNationalNumber.append(' '); 
      return true;
    } 
    return false;
  }
  
  private boolean createFormattingTemplate(Phonemetadata.NumberFormat paramNumberFormat) {
    String str2 = paramNumberFormat.getPattern();
    this.formattingTemplate.setLength(0);
    String str1 = getFormattingTemplate(str2, paramNumberFormat.getFormat());
    if (str1.length() > 0) {
      this.formattingTemplate.append(str1);
      return true;
    } 
    return false;
  }
  
  private void getAvailableFormats(String paramString) {
    List<Phonemetadata.NumberFormat> list;
    if (this.isCompleteNumber && this.extractedNationalPrefix.length() == 0 && this.currentMetadata.intlNumberFormatSize() > 0) {
      list = this.currentMetadata.intlNumberFormats();
    } else {
      list = this.currentMetadata.numberFormats();
    } 
    for (Phonemetadata.NumberFormat numberFormat : list) {
      if ((this.extractedNationalPrefix.length() <= 0 || !PhoneNumberUtil.formattingRuleHasFirstGroupOnly(numberFormat.getNationalPrefixFormattingRule()) || numberFormat.getNationalPrefixOptionalWhenFormatting() || numberFormat.hasDomesticCarrierCodeFormattingRule()) && (this.extractedNationalPrefix.length() != 0 || this.isCompleteNumber || PhoneNumberUtil.formattingRuleHasFirstGroupOnly(numberFormat.getNationalPrefixFormattingRule()) || numberFormat.getNationalPrefixOptionalWhenFormatting()) && ELIGIBLE_FORMAT_PATTERN.matcher(numberFormat.getFormat()).matches())
        this.possibleFormats.add(numberFormat); 
    } 
    narrowDownPossibleFormats(paramString);
  }
  
  private String getFormattingTemplate(String paramString1, String paramString2) {
    Matcher matcher = this.regexCache.getPatternForRegex(paramString1).matcher("999999999999999");
    matcher.find();
    String str = matcher.group();
    return (str.length() < this.nationalNumber.length()) ? "" : str.replaceAll(paramString1, paramString2).replaceAll("9", " ");
  }
  
  private Phonemetadata.PhoneMetadata getMetadataForRegion(String paramString) {
    int i = this.phoneUtil.getCountryCodeForRegion(paramString);
    paramString = this.phoneUtil.getRegionCodeForCountryCode(i);
    Phonemetadata.PhoneMetadata phoneMetadata = this.phoneUtil.getMetadataForRegion(paramString);
    return (phoneMetadata != null) ? phoneMetadata : EMPTY_METADATA;
  }
  
  private String inputAccruedNationalNumber() {
    int i = this.nationalNumber.length();
    if (i > 0) {
      String str = "";
      for (byte b = 0; b < i; b++)
        str = inputDigitHelper(this.nationalNumber.charAt(b)); 
      if (this.ableToFormat) {
        str = appendNationalNumber(str);
      } else {
        str = this.accruedInput.toString();
      } 
      return str;
    } 
    return this.prefixBeforeNationalNumber.toString();
  }
  
  private String inputDigitHelper(char paramChar) {
    Matcher matcher = DIGIT_PATTERN.matcher(this.formattingTemplate);
    if (matcher.find(this.lastMatchPosition)) {
      String str = matcher.replaceFirst(Character.toString(paramChar));
      this.formattingTemplate.replace(0, str.length(), str);
      int i = matcher.start();
      this.lastMatchPosition = i;
      return this.formattingTemplate.substring(0, i + 1);
    } 
    if (this.possibleFormats.size() == 1)
      this.ableToFormat = false; 
    this.currentFormattingPattern = "";
    return this.accruedInput.toString();
  }
  
  private String inputDigitWithOptionToRememberPosition(char paramChar, boolean paramBoolean) {
    this.accruedInput.append(paramChar);
    if (paramBoolean)
      this.originalPosition = this.accruedInput.length(); 
    if (!isDigitOrLeadingPlusSign(paramChar)) {
      this.ableToFormat = false;
      this.inputHasFormatting = true;
    } else {
      paramChar = normalizeAndAccrueDigitsAndPlusSign(paramChar, paramBoolean);
    } 
    if (!this.ableToFormat) {
      if (this.inputHasFormatting)
        return this.accruedInput.toString(); 
      if (attemptToExtractIdd()) {
        if (attemptToExtractCountryCallingCode())
          return attemptToChoosePatternWithPrefixExtracted(); 
      } else if (ableToExtractLongerNdd()) {
        this.prefixBeforeNationalNumber.append(' ');
        return attemptToChoosePatternWithPrefixExtracted();
      } 
      return this.accruedInput.toString();
    } 
    int i = this.accruedInputWithoutFormatting.length();
    if (i != 0 && i != 1 && i != 2) {
      if (i == 3)
        if (attemptToExtractIdd()) {
          this.isExpectingCountryCallingCode = true;
        } else {
          this.extractedNationalPrefix = removeNationalPrefixFromNationalNumber();
          return attemptToChooseFormattingPattern();
        }  
      if (this.isExpectingCountryCallingCode) {
        if (attemptToExtractCountryCallingCode())
          this.isExpectingCountryCallingCode = false; 
        return this.prefixBeforeNationalNumber + this.nationalNumber.toString();
      } 
      if (this.possibleFormats.size() > 0) {
        String str1 = inputDigitHelper(paramChar);
        String str2 = attemptToFormatAccruedDigits();
        if (str2.length() > 0)
          return str2; 
        narrowDownPossibleFormats(this.nationalNumber.toString());
        if (maybeCreateNewTemplate())
          return inputAccruedNationalNumber(); 
        if (this.ableToFormat) {
          str1 = appendNationalNumber(str1);
        } else {
          str1 = this.accruedInput.toString();
        } 
        return str1;
      } 
      return attemptToChooseFormattingPattern();
    } 
    return this.accruedInput.toString();
  }
  
  private boolean isDigitOrLeadingPlusSign(char paramChar) {
    boolean bool = Character.isDigit(paramChar);
    boolean bool2 = true;
    boolean bool1 = bool2;
    if (!bool)
      if (this.accruedInput.length() == 1 && PhoneNumberUtil.PLUS_CHARS_PATTERN.matcher(Character.toString(paramChar)).matches()) {
        bool1 = bool2;
      } else {
        bool1 = false;
      }  
    return bool1;
  }
  
  private boolean isNanpaNumberWithNationalPrefix() {
    int i = this.currentMetadata.getCountryCode();
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (i == 1) {
      bool1 = bool2;
      if (this.nationalNumber.charAt(0) == '1') {
        bool1 = bool2;
        if (this.nationalNumber.charAt(1) != '0') {
          bool1 = bool2;
          if (this.nationalNumber.charAt(1) != '1')
            bool1 = true; 
        } 
      } 
    } 
    return bool1;
  }
  
  private boolean maybeCreateNewTemplate() {
    Iterator<Phonemetadata.NumberFormat> iterator = this.possibleFormats.iterator();
    while (iterator.hasNext()) {
      Phonemetadata.NumberFormat numberFormat = iterator.next();
      String str = numberFormat.getPattern();
      if (this.currentFormattingPattern.equals(str))
        return false; 
      if (createFormattingTemplate(numberFormat)) {
        this.currentFormattingPattern = str;
        this.shouldAddSpaceAfterNationalPrefix = NATIONAL_PREFIX_SEPARATORS_PATTERN.matcher(numberFormat.getNationalPrefixFormattingRule()).find();
        this.lastMatchPosition = 0;
        return true;
      } 
      iterator.remove();
    } 
    this.ableToFormat = false;
    return false;
  }
  
  private void narrowDownPossibleFormats(String paramString) {
    int i = paramString.length();
    Iterator<Phonemetadata.NumberFormat> iterator = this.possibleFormats.iterator();
    while (iterator.hasNext()) {
      Phonemetadata.NumberFormat numberFormat = iterator.next();
      if (numberFormat.leadingDigitsPatternSize() == 0)
        continue; 
      int j = Math.min(i - 3, numberFormat.leadingDigitsPatternSize() - 1);
      if (!this.regexCache.getPatternForRegex(numberFormat.getLeadingDigitsPattern(j)).matcher(paramString).lookingAt())
        iterator.remove(); 
    } 
  }
  
  private char normalizeAndAccrueDigitsAndPlusSign(char paramChar, boolean paramBoolean) {
    if (paramChar == '+') {
      this.accruedInputWithoutFormatting.append(paramChar);
    } else {
      paramChar = Character.forDigit(Character.digit(paramChar, 10), 10);
      this.accruedInputWithoutFormatting.append(paramChar);
      this.nationalNumber.append(paramChar);
    } 
    if (paramBoolean)
      this.positionToRemember = this.accruedInputWithoutFormatting.length(); 
    return paramChar;
  }
  
  private String removeNationalPrefixFromNationalNumber() {
    boolean bool = isNanpaNumberWithNationalPrefix();
    int i = 1;
    if (bool) {
      this.prefixBeforeNationalNumber.append('1').append(' ');
      this.isCompleteNumber = true;
    } else {
      if (this.currentMetadata.hasNationalPrefixForParsing()) {
        Matcher matcher = this.regexCache.getPatternForRegex(this.currentMetadata.getNationalPrefixForParsing()).matcher(this.nationalNumber);
        if (matcher.lookingAt() && matcher.end() > 0) {
          this.isCompleteNumber = true;
          i = matcher.end();
          this.prefixBeforeNationalNumber.append(this.nationalNumber.substring(0, i));
          String str1 = this.nationalNumber.substring(0, i);
          this.nationalNumber.delete(0, i);
          return str1;
        } 
      } 
      i = 0;
    } 
    String str = this.nationalNumber.substring(0, i);
    this.nationalNumber.delete(0, i);
    return str;
  }
  
  String attemptToFormatAccruedDigits() {
    for (Phonemetadata.NumberFormat numberFormat : this.possibleFormats) {
      Matcher matcher = this.regexCache.getPatternForRegex(numberFormat.getPattern()).matcher(this.nationalNumber);
      if (matcher.matches()) {
        this.shouldAddSpaceAfterNationalPrefix = NATIONAL_PREFIX_SEPARATORS_PATTERN.matcher(numberFormat.getNationalPrefixFormattingRule()).find();
        String str = appendNationalNumber(matcher.replaceAll(numberFormat.getFormat()));
        if (PhoneNumberUtil.normalizeDiallableCharsOnly(str).contentEquals(this.accruedInputWithoutFormatting))
          return str; 
      } 
    } 
    return "";
  }
  
  public void clear() {
    this.currentOutput = "";
    this.accruedInput.setLength(0);
    this.accruedInputWithoutFormatting.setLength(0);
    this.formattingTemplate.setLength(0);
    this.lastMatchPosition = 0;
    this.currentFormattingPattern = "";
    this.prefixBeforeNationalNumber.setLength(0);
    this.extractedNationalPrefix = "";
    this.nationalNumber.setLength(0);
    this.ableToFormat = true;
    this.inputHasFormatting = false;
    this.positionToRemember = 0;
    this.originalPosition = 0;
    this.isCompleteNumber = false;
    this.isExpectingCountryCallingCode = false;
    this.possibleFormats.clear();
    this.shouldAddSpaceAfterNationalPrefix = false;
    if (!this.currentMetadata.equals(this.defaultMetadata))
      this.currentMetadata = getMetadataForRegion(this.defaultCountry); 
  }
  
  String getExtractedNationalPrefix() {
    return this.extractedNationalPrefix;
  }
  
  public int getRememberedPosition() {
    if (!this.ableToFormat)
      return this.originalPosition; 
    int i = 0;
    byte b = 0;
    while (i < this.positionToRemember && b < this.currentOutput.length()) {
      int j = i;
      if (this.accruedInputWithoutFormatting.charAt(i) == this.currentOutput.charAt(b))
        j = i + 1; 
      b++;
      i = j;
    } 
    return b;
  }
  
  public String inputDigit(char paramChar) {
    String str = inputDigitWithOptionToRememberPosition(paramChar, false);
    this.currentOutput = str;
    return str;
  }
  
  public String inputDigitAndRememberPosition(char paramChar) {
    String str = inputDigitWithOptionToRememberPosition(paramChar, true);
    this.currentOutput = str;
    return str;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\AsYouTypeFormatter.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */