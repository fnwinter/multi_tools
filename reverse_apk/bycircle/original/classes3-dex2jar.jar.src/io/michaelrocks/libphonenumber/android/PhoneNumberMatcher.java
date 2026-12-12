package io.michaelrocks.libphonenumber.android;

import io.michaelrocks.libphonenumber.android.internal.RegexCache;
import java.util.Iterator;
import java.util.NoSuchElementException;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

final class PhoneNumberMatcher implements Iterator<PhoneNumberMatch> {
  private static final Pattern[] INNER_MATCHES;
  
  private static final Pattern LEAD_CLASS;
  
  private static final Pattern MATCHING_BRACKETS;
  
  private static final Pattern PATTERN;
  
  private static final Pattern PUB_PAGES = Pattern.compile("\\d{1,5}-+\\d{1,5}\\s{0,4}\\(\\d{1,4}");
  
  private static final Pattern SLASH_SEPARATED_DATES = Pattern.compile("(?:(?:[0-3]?\\d/[01]?\\d)|(?:[01]?\\d/[0-3]?\\d))/(?:[12]\\d)?\\d{2}");
  
  private static final Pattern TIME_STAMPS = Pattern.compile("[12]\\d{3}[-/]?[01]\\d[-/]?[0-3]\\d +[0-2]\\d$");
  
  private static final Pattern TIME_STAMPS_SUFFIX = Pattern.compile(":[0-5]\\d");
  
  private PhoneNumberMatch lastMatch = null;
  
  private final PhoneNumberUtil.Leniency leniency;
  
  private long maxTries;
  
  private final PhoneNumberUtil phoneUtil;
  
  private final String preferredRegion;
  
  private final RegexCache regexCache = new RegexCache(32);
  
  private int searchIndex = 0;
  
  private State state = State.NOT_READY;
  
  private final CharSequence text;
  
  static {
    INNER_MATCHES = new Pattern[] { Pattern.compile("/+(.*)"), Pattern.compile("(\\([^(]*)"), Pattern.compile("(?:\\p{Z}-|-\\p{Z})\\p{Z}*(.+)"), Pattern.compile("[‒-―－]\\p{Z}*(.+)"), Pattern.compile("\\.+\\p{Z}*([^.]+)"), Pattern.compile("\\p{Z}+(\\P{Z}+)") };
    String str1 = limit(0, 3);
    MATCHING_BRACKETS = Pattern.compile("(?:[(\\[（［])?(?:[^(\\[（［)\\]）］]+[)\\]）］])?[^(\\[（［)\\]）］]+(?:[(\\[（［][^(\\[（［)\\]）］]+[)\\]）］])" + str1 + "[^(\\[（［)\\]）］]*");
    str1 = limit(0, 2);
    String str3 = limit(0, 4);
    String str2 = limit(0, 20);
    str3 = "[-x‐-―−ー－-／  ­​⁠　()（）［］.\\[\\]/~⁓∼～]" + str3;
    String str4 = "\\p{Nd}" + limit(1, 20);
    LEAD_CLASS = Pattern.compile("[(\\[（［+＋]");
    PATTERN = Pattern.compile("(?:[(\\[（［+＋]" + str3 + ")" + str1 + str4 + "(?:" + str3 + str4 + ")" + str2 + "(?:" + PhoneNumberUtil.EXTN_PATTERNS_FOR_MATCHING + ")?", 66);
  }
  
  PhoneNumberMatcher(PhoneNumberUtil paramPhoneNumberUtil, CharSequence paramCharSequence, String paramString, PhoneNumberUtil.Leniency paramLeniency, long paramLong) {
    if (paramPhoneNumberUtil != null && paramLeniency != null) {
      if (paramLong >= 0L) {
        this.phoneUtil = paramPhoneNumberUtil;
        if (paramCharSequence == null)
          paramCharSequence = ""; 
        this.text = paramCharSequence;
        this.preferredRegion = paramString;
        this.leniency = paramLeniency;
        this.maxTries = paramLong;
        return;
      } 
      throw new IllegalArgumentException();
    } 
    throw null;
  }
  
  static boolean allNumberGroupsAreExactlyPresent(PhoneNumberUtil paramPhoneNumberUtil, Phonenumber.PhoneNumber paramPhoneNumber, StringBuilder paramStringBuilder, String[] paramArrayOfString) {
    int i;
    String[] arrayOfString = PhoneNumberUtil.NON_DIGITS_PATTERN.split(paramStringBuilder.toString());
    boolean bool = paramPhoneNumber.hasExtension();
    boolean bool1 = true;
    if (bool) {
      i = arrayOfString.length - 2;
    } else {
      i = arrayOfString.length - 1;
    } 
    bool = bool1;
    if (arrayOfString.length != 1)
      if (arrayOfString[i].contains(paramPhoneNumberUtil.getNationalSignificantNumber(paramPhoneNumber))) {
        bool = bool1;
      } else {
        int j = paramArrayOfString.length - 1;
        while (j > 0 && i >= 0) {
          if (!arrayOfString[i].equals(paramArrayOfString[j]))
            return false; 
          j--;
          i--;
        } 
        if (i >= 0 && arrayOfString[i].endsWith(paramArrayOfString[0])) {
          bool = bool1;
        } else {
          bool = false;
        } 
      }  
    return bool;
  }
  
  static boolean allNumberGroupsRemainGrouped(PhoneNumberUtil paramPhoneNumberUtil, Phonenumber.PhoneNumber paramPhoneNumber, StringBuilder paramStringBuilder, String[] paramArrayOfString) {
    if (paramPhoneNumber.getCountryCodeSource() != Phonenumber.PhoneNumber.CountryCodeSource.FROM_DEFAULT_COUNTRY) {
      String str = Integer.toString(paramPhoneNumber.getCountryCode());
      b1 = paramStringBuilder.indexOf(str) + str.length();
    } else {
      b1 = 0;
    } 
    byte b2 = 0;
    int i = b1;
    for (byte b1 = b2; b1 < paramArrayOfString.length; b1++) {
      i = paramStringBuilder.indexOf(paramArrayOfString[b1], i);
      if (i < 0)
        return false; 
      i += paramArrayOfString[b1].length();
      if (b1 == 0 && i < paramStringBuilder.length() && paramPhoneNumberUtil.getNddPrefixForRegion(paramPhoneNumberUtil.getRegionCodeForCountryCode(paramPhoneNumber.getCountryCode()), true) != null && Character.isDigit(paramStringBuilder.charAt(i))) {
        String str = paramPhoneNumberUtil.getNationalSignificantNumber(paramPhoneNumber);
        return paramStringBuilder.substring(i - paramArrayOfString[b1].length()).startsWith(str);
      } 
    } 
    return paramStringBuilder.substring(i).contains(paramPhoneNumber.getExtension());
  }
  
  static boolean containsMoreThanOneSlashInNationalNumber(Phonenumber.PhoneNumber paramPhoneNumber, String paramString) {
    int i = paramString.indexOf('/');
    if (i < 0)
      return false; 
    int j = paramString.indexOf('/', i + 1);
    return (j < 0) ? false : (((paramPhoneNumber.getCountryCodeSource() == Phonenumber.PhoneNumber.CountryCodeSource.FROM_NUMBER_WITH_PLUS_SIGN || paramPhoneNumber.getCountryCodeSource() == Phonenumber.PhoneNumber.CountryCodeSource.FROM_NUMBER_WITHOUT_PLUS_SIGN) && PhoneNumberUtil.normalizeDigitsOnly(paramString.substring(0, i)).equals(Integer.toString(paramPhoneNumber.getCountryCode()))) ? paramString.substring(j + 1).contains("/") : true);
  }
  
  static boolean containsOnlyValidXChars(Phonenumber.PhoneNumber paramPhoneNumber, String paramString, PhoneNumberUtil paramPhoneNumberUtil) {
    // Byte code:
    //   0: iconst_0
    //   1: istore_3
    //   2: iload_3
    //   3: aload_1
    //   4: invokevirtual length : ()I
    //   7: iconst_1
    //   8: isub
    //   9: if_icmpge -> 116
    //   12: aload_1
    //   13: iload_3
    //   14: invokevirtual charAt : (I)C
    //   17: istore #5
    //   19: iload #5
    //   21: bipush #120
    //   23: if_icmpeq -> 36
    //   26: iload_3
    //   27: istore #4
    //   29: iload #5
    //   31: bipush #88
    //   33: if_icmpne -> 108
    //   36: iload_3
    //   37: iconst_1
    //   38: iadd
    //   39: istore #4
    //   41: aload_1
    //   42: iload #4
    //   44: invokevirtual charAt : (I)C
    //   47: istore #5
    //   49: iload #5
    //   51: bipush #120
    //   53: if_icmpeq -> 89
    //   56: iload #5
    //   58: bipush #88
    //   60: if_icmpne -> 66
    //   63: goto -> 89
    //   66: iload_3
    //   67: istore #4
    //   69: aload_1
    //   70: iload_3
    //   71: invokevirtual substring : (I)Ljava/lang/String;
    //   74: invokestatic normalizeDigitsOnly : (Ljava/lang/CharSequence;)Ljava/lang/String;
    //   77: aload_0
    //   78: invokevirtual getExtension : ()Ljava/lang/String;
    //   81: invokevirtual equals : (Ljava/lang/Object;)Z
    //   84: ifne -> 108
    //   87: iconst_0
    //   88: ireturn
    //   89: aload_2
    //   90: aload_0
    //   91: aload_1
    //   92: iload #4
    //   94: invokevirtual substring : (I)Ljava/lang/String;
    //   97: invokevirtual isNumberMatch : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/CharSequence;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    //   100: getstatic io/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType.NSN_MATCH : Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$MatchType;
    //   103: if_acmpeq -> 108
    //   106: iconst_0
    //   107: ireturn
    //   108: iload #4
    //   110: iconst_1
    //   111: iadd
    //   112: istore_3
    //   113: goto -> 2
    //   116: iconst_1
    //   117: ireturn
  }
  
  private PhoneNumberMatch extractInnerMatch(CharSequence paramCharSequence, int paramInt) {
    Pattern[] arrayOfPattern = INNER_MATCHES;
    int i = arrayOfPattern.length;
    for (byte b = 0; b < i; b++) {
      Matcher matcher = arrayOfPattern[b].matcher(paramCharSequence);
      boolean bool;
      for (bool = true; matcher.find() && this.maxTries > 0L; bool = bool1) {
        boolean bool1 = bool;
        if (bool) {
          PhoneNumberMatch phoneNumberMatch1 = parseAndVerify(trimAfterFirstMatch(PhoneNumberUtil.UNWANTED_END_CHAR_PATTERN, paramCharSequence.subSequence(0, matcher.start())), paramInt);
          if (phoneNumberMatch1 != null)
            return phoneNumberMatch1; 
          this.maxTries--;
          bool1 = false;
        } 
        PhoneNumberMatch phoneNumberMatch = parseAndVerify(trimAfterFirstMatch(PhoneNumberUtil.UNWANTED_END_CHAR_PATTERN, matcher.group(1)), matcher.start(1) + paramInt);
        if (phoneNumberMatch != null)
          return phoneNumberMatch; 
        this.maxTries--;
      } 
    } 
    return null;
  }
  
  private PhoneNumberMatch extractMatch(CharSequence paramCharSequence, int paramInt) {
    if (SLASH_SEPARATED_DATES.matcher(paramCharSequence).find())
      return null; 
    if (TIME_STAMPS.matcher(paramCharSequence).find()) {
      String str = this.text.toString().substring(paramCharSequence.length() + paramInt);
      if (TIME_STAMPS_SUFFIX.matcher(str).lookingAt())
        return null; 
    } 
    PhoneNumberMatch phoneNumberMatch = parseAndVerify(paramCharSequence, paramInt);
    return (phoneNumberMatch != null) ? phoneNumberMatch : extractInnerMatch(paramCharSequence, paramInt);
  }
  
  private PhoneNumberMatch find(int paramInt) {
    Matcher matcher = PATTERN.matcher(this.text);
    while (this.maxTries > 0L && matcher.find(paramInt)) {
      paramInt = matcher.start();
      CharSequence charSequence1 = this.text.subSequence(paramInt, matcher.end());
      CharSequence charSequence2 = trimAfterFirstMatch(PhoneNumberUtil.SECOND_NUMBER_START_PATTERN, charSequence1);
      PhoneNumberMatch phoneNumberMatch = extractMatch(charSequence2, paramInt);
      if (phoneNumberMatch != null)
        return phoneNumberMatch; 
      paramInt += charSequence2.length();
      this.maxTries--;
    } 
    return null;
  }
  
  private static String[] getNationalNumberGroups(PhoneNumberUtil paramPhoneNumberUtil, Phonenumber.PhoneNumber paramPhoneNumber) {
    String str = paramPhoneNumberUtil.format(paramPhoneNumber, PhoneNumberUtil.PhoneNumberFormat.RFC3966);
    int j = str.indexOf(';');
    int i = j;
    if (j < 0)
      i = str.length(); 
    return str.substring(str.indexOf('-') + 1, i).split("-");
  }
  
  private static String[] getNationalNumberGroups(PhoneNumberUtil paramPhoneNumberUtil, Phonenumber.PhoneNumber paramPhoneNumber, Phonemetadata.NumberFormat paramNumberFormat) {
    return paramPhoneNumberUtil.formatNsnUsingPattern(paramPhoneNumberUtil.getNationalSignificantNumber(paramPhoneNumber), paramNumberFormat, PhoneNumberUtil.PhoneNumberFormat.RFC3966).split("-");
  }
  
  private static boolean isInvalidPunctuationSymbol(char paramChar) {
    return (paramChar == '%' || Character.getType(paramChar) == 26);
  }
  
  static boolean isLatinLetter(char paramChar) {
    boolean bool1 = Character.isLetter(paramChar);
    boolean bool = false;
    if (!bool1 && Character.getType(paramChar) != 6)
      return false; 
    Character.UnicodeBlock unicodeBlock = Character.UnicodeBlock.of(paramChar);
    if (unicodeBlock.equals(Character.UnicodeBlock.BASIC_LATIN) || unicodeBlock.equals(Character.UnicodeBlock.LATIN_1_SUPPLEMENT) || unicodeBlock.equals(Character.UnicodeBlock.LATIN_EXTENDED_A) || unicodeBlock.equals(Character.UnicodeBlock.LATIN_EXTENDED_ADDITIONAL) || unicodeBlock.equals(Character.UnicodeBlock.LATIN_EXTENDED_B) || unicodeBlock.equals(Character.UnicodeBlock.COMBINING_DIACRITICAL_MARKS))
      bool = true; 
    return bool;
  }
  
  static boolean isNationalPrefixPresentIfRequired(Phonenumber.PhoneNumber paramPhoneNumber, PhoneNumberUtil paramPhoneNumberUtil) {
    if (paramPhoneNumber.getCountryCodeSource() != Phonenumber.PhoneNumber.CountryCodeSource.FROM_DEFAULT_COUNTRY)
      return true; 
    Phonemetadata.PhoneMetadata phoneMetadata = paramPhoneNumberUtil.getMetadataForRegion(paramPhoneNumberUtil.getRegionCodeForCountryCode(paramPhoneNumber.getCountryCode()));
    if (phoneMetadata == null)
      return true; 
    String str = paramPhoneNumberUtil.getNationalSignificantNumber(paramPhoneNumber);
    Phonemetadata.NumberFormat numberFormat = paramPhoneNumberUtil.chooseFormattingPatternForNumber(phoneMetadata.numberFormats(), str);
    return (numberFormat != null && numberFormat.getNationalPrefixFormattingRule().length() > 0) ? (numberFormat.getNationalPrefixOptionalWhenFormatting() ? true : (PhoneNumberUtil.formattingRuleHasFirstGroupOnly(numberFormat.getNationalPrefixFormattingRule()) ? true : paramPhoneNumberUtil.maybeStripNationalPrefixAndCarrierCode(new StringBuilder(PhoneNumberUtil.normalizeDigitsOnly(paramPhoneNumber.getRawInput())), phoneMetadata, null))) : true;
  }
  
  private static String limit(int paramInt1, int paramInt2) {
    if (paramInt1 >= 0 && paramInt2 > 0 && paramInt2 >= paramInt1)
      return "{" + paramInt1 + "," + paramInt2 + "}"; 
    throw new IllegalArgumentException();
  }
  
  private PhoneNumberMatch parseAndVerify(CharSequence paramCharSequence, int paramInt) {
    try {
      if (MATCHING_BRACKETS.matcher(paramCharSequence).matches() && !PUB_PAGES.matcher(paramCharSequence).find()) {
        if (this.leniency.compareTo(PhoneNumberUtil.Leniency.VALID) >= 0) {
          if (paramInt > 0 && !LEAD_CLASS.matcher(paramCharSequence).lookingAt()) {
            char c = this.text.charAt(paramInt - 1);
            if (isInvalidPunctuationSymbol(c) || isLatinLetter(c))
              return null; 
          } 
          int i = paramCharSequence.length() + paramInt;
          if (i < this.text.length()) {
            char c = this.text.charAt(i);
            if (isInvalidPunctuationSymbol(c) || isLatinLetter(c))
              return null; 
          } 
        } 
        Phonenumber.PhoneNumber phoneNumber = this.phoneUtil.parseAndKeepRawInput(paramCharSequence, this.preferredRegion);
        if (this.leniency.verify(phoneNumber, paramCharSequence, this.phoneUtil, this)) {
          phoneNumber.clearCountryCodeSource();
          phoneNumber.clearRawInput();
          phoneNumber.clearPreferredDomesticCarrierCode();
          return new PhoneNumberMatch(paramInt, paramCharSequence.toString(), phoneNumber);
        } 
      } 
    } catch (NumberParseException numberParseException) {}
    return null;
  }
  
  private static CharSequence trimAfterFirstMatch(Pattern paramPattern, CharSequence paramCharSequence) {
    Matcher matcher = paramPattern.matcher(paramCharSequence);
    CharSequence charSequence = paramCharSequence;
    if (matcher.find())
      charSequence = paramCharSequence.subSequence(0, matcher.start()); 
    return charSequence;
  }
  
  boolean checkNumberGroupingIsValid(Phonenumber.PhoneNumber paramPhoneNumber, CharSequence paramCharSequence, PhoneNumberUtil paramPhoneNumberUtil, NumberGroupingChecker paramNumberGroupingChecker) {
    paramCharSequence = PhoneNumberUtil.normalizeDigits(paramCharSequence, true);
    if (paramNumberGroupingChecker.checkGroups(paramPhoneNumberUtil, paramPhoneNumber, (StringBuilder)paramCharSequence, getNationalNumberGroups(paramPhoneNumberUtil, paramPhoneNumber)))
      return true; 
    Phonemetadata.PhoneMetadata phoneMetadata = paramPhoneNumberUtil.getMetadataSource().getAlternateFormatsForCountry(paramPhoneNumber.getCountryCode());
    String str = paramPhoneNumberUtil.getNationalSignificantNumber(paramPhoneNumber);
    if (phoneMetadata != null)
      for (Phonemetadata.NumberFormat numberFormat : phoneMetadata.numberFormats()) {
        if ((numberFormat.leadingDigitsPatternSize() <= 0 || this.regexCache.getPatternForRegex(numberFormat.getLeadingDigitsPattern(0)).matcher(str).lookingAt()) && paramNumberGroupingChecker.checkGroups(paramPhoneNumberUtil, paramPhoneNumber, (StringBuilder)paramCharSequence, getNationalNumberGroups(paramPhoneNumberUtil, paramPhoneNumber, numberFormat)))
          return true; 
      }  
    return false;
  }
  
  public boolean hasNext() {
    boolean bool;
    if (this.state == State.NOT_READY) {
      PhoneNumberMatch phoneNumberMatch = find(this.searchIndex);
      this.lastMatch = phoneNumberMatch;
      if (phoneNumberMatch == null) {
        this.state = State.DONE;
      } else {
        this.searchIndex = phoneNumberMatch.end();
        this.state = State.READY;
      } 
    } 
    if (this.state == State.READY) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public PhoneNumberMatch next() {
    if (hasNext()) {
      PhoneNumberMatch phoneNumberMatch = this.lastMatch;
      this.lastMatch = null;
      this.state = State.NOT_READY;
      return phoneNumberMatch;
    } 
    throw new NoSuchElementException();
  }
  
  public void remove() {
    throw new UnsupportedOperationException();
  }
  
  static interface NumberGroupingChecker {
    boolean checkGroups(PhoneNumberUtil param1PhoneNumberUtil, Phonenumber.PhoneNumber param1PhoneNumber, StringBuilder param1StringBuilder, String[] param1ArrayOfString);
  }
  
  private enum State {
    DONE, NOT_READY, READY;
    
    private static final State[] $VALUES;
    
    static {
      State state2 = new State("NOT_READY", 0);
      NOT_READY = state2;
      State state1 = new State("READY", 1);
      READY = state1;
      State state3 = new State("DONE", 2);
      DONE = state3;
      $VALUES = new State[] { state2, state1, state3 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\PhoneNumberMatcher.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */