package io.michaelrocks.libphonenumber.android;

import android.content.Context;
import io.michaelrocks.libphonenumber.android.internal.MatcherApi;
import io.michaelrocks.libphonenumber.android.internal.RegexBasedMatcher;
import io.michaelrocks.libphonenumber.android.internal.RegexCache;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.TreeSet;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public class PhoneNumberUtil {
  private static final Map<Character, Character> ALL_PLUS_NUMBER_GROUPING_SYMBOLS;
  
  private static final Map<Character, Character> ALPHA_MAPPINGS;
  
  private static final Map<Character, Character> ALPHA_PHONE_MAPPINGS;
  
  private static final Pattern CAPTURING_DIGIT_PATTERN;
  
  private static final String CAPTURING_EXTN_DIGITS = "(\\p{Nd}{1,7})";
  
  private static final String CC_STRING = "$CC";
  
  private static final String COLOMBIA_MOBILE_TO_FIXED_LINE_PREFIX = "3";
  
  private static final String DEFAULT_EXTN_PREFIX = " ext. ";
  
  private static final Map<Character, Character> DIALLABLE_CHAR_MAPPINGS;
  
  private static final String DIGITS = "\\p{Nd}";
  
  private static final Pattern EXTN_PATTERN;
  
  static final String EXTN_PATTERNS_FOR_MATCHING;
  
  private static final String EXTN_PATTERNS_FOR_PARSING;
  
  private static final String FG_STRING = "$FG";
  
  private static final Pattern FIRST_GROUP_ONLY_PREFIX_PATTERN;
  
  private static final Pattern FIRST_GROUP_PATTERN;
  
  private static final Set<Integer> GEO_MOBILE_COUNTRIES;
  
  private static final Set<Integer> GEO_MOBILE_COUNTRIES_WITHOUT_MOBILE_AREA_CODES;
  
  private static final int MAX_INPUT_STRING_LENGTH = 250;
  
  static final int MAX_LENGTH_COUNTRY_CODE = 3;
  
  static final int MAX_LENGTH_FOR_NSN = 17;
  
  private static final int MIN_LENGTH_FOR_NSN = 2;
  
  private static final Map<Integer, String> MOBILE_TOKEN_MAPPINGS;
  
  private static final int NANPA_COUNTRY_CODE = 1;
  
  static final Pattern NON_DIGITS_PATTERN;
  
  private static final String NP_STRING = "$NP";
  
  static final String PLUS_CHARS = "+＋";
  
  static final Pattern PLUS_CHARS_PATTERN;
  
  static final char PLUS_SIGN = '+';
  
  static final int REGEX_FLAGS = 66;
  
  public static final String REGION_CODE_FOR_NON_GEO_ENTITY = "001";
  
  private static final String RFC3966_EXTN_PREFIX = ";ext=";
  
  private static final String RFC3966_ISDN_SUBADDRESS = ";isub=";
  
  private static final String RFC3966_PHONE_CONTEXT = ";phone-context=";
  
  private static final String RFC3966_PREFIX = "tel:";
  
  private static final String SECOND_NUMBER_START = "[\\\\/] *x";
  
  static final Pattern SECOND_NUMBER_START_PATTERN;
  
  private static final Pattern SEPARATOR_PATTERN;
  
  private static final Pattern SINGLE_INTERNATIONAL_PREFIX;
  
  private static final char STAR_SIGN = '*';
  
  private static final String UNKNOWN_REGION = "ZZ";
  
  private static final String UNWANTED_END_CHARS = "[[\\P{N}&&\\P{L}]&&[^#]]+$";
  
  static final Pattern UNWANTED_END_CHAR_PATTERN;
  
  private static final String VALID_ALPHA;
  
  private static final Pattern VALID_ALPHA_PHONE_PATTERN;
  
  private static final String VALID_PHONE_NUMBER;
  
  private static final Pattern VALID_PHONE_NUMBER_PATTERN;
  
  static final String VALID_PUNCTUATION = "-x‐-―−ー－-／  ­​⁠　()（）［］.\\[\\]/~⁓∼～";
  
  private static final String VALID_START_CHAR = "[+＋\\p{Nd}]";
  
  private static final Pattern VALID_START_CHAR_PATTERN;
  
  private static final Logger logger = Logger.getLogger(PhoneNumberUtil.class.getName());
  
  private final Map<Integer, List<String>> countryCallingCodeToRegionCodeMap;
  
  private final Set<Integer> countryCodesForNonGeographicalRegion = new HashSet<>();
  
  private final MatcherApi matcherApi = RegexBasedMatcher.create();
  
  private final MetadataSource metadataSource;
  
  private final Set<String> nanpaRegions = new HashSet<>(35);
  
  private final RegexCache regexCache = new RegexCache(100);
  
  private volatile ShortNumberInfo shortNumberInfo;
  
  private final Set<String> supportedRegions = new HashSet<>(320);
  
  static {
    HashMap<Object, Object> hashMap3 = new HashMap<>();
    Integer integer = Integer.valueOf(54);
    Character character1 = Character.valueOf('6');
    hashMap3.put(integer, "9");
    MOBILE_TOKEN_MAPPINGS = Collections.unmodifiableMap(hashMap3);
    HashSet<Integer> hashSet1 = new HashSet();
    hashSet1.add(Integer.valueOf(86));
    GEO_MOBILE_COUNTRIES_WITHOUT_MOBILE_AREA_CODES = Collections.unmodifiableSet(hashSet1);
    HashSet<Integer> hashSet2 = new HashSet();
    Character character2 = Character.valueOf('4');
    hashSet2.add(Integer.valueOf(52));
    hashSet2.add(integer);
    Character character3 = Character.valueOf('7');
    hashSet2.add(Integer.valueOf(55));
    hashSet2.add(Integer.valueOf(62));
    hashSet2.addAll(hashSet1);
    GEO_MOBILE_COUNTRIES = Collections.unmodifiableSet(hashSet2);
    HashMap<Object, Object> hashMap1 = new HashMap<>();
    Character character4 = Character.valueOf('0');
    hashMap1.put(character4, character4);
    character4 = Character.valueOf('1');
    hashMap1.put(character4, character4);
    Character character7 = Character.valueOf('2');
    hashMap1.put(character7, character7);
    character4 = Character.valueOf('3');
    hashMap1.put(character4, character4);
    hashMap1.put(character2, character2);
    Character character8 = Character.valueOf('5');
    hashMap1.put(character8, character8);
    hashMap1.put(character1, character1);
    hashMap1.put(character3, character3);
    Character character5 = Character.valueOf('8');
    hashMap1.put(character5, character5);
    Character character6 = Character.valueOf('9');
    hashMap1.put(character6, character6);
    HashMap<Object, Object> hashMap4 = new HashMap<>(40);
    hashMap4.put(Character.valueOf('A'), character7);
    hashMap4.put(Character.valueOf('B'), character7);
    hashMap4.put(Character.valueOf('C'), character7);
    hashMap4.put(Character.valueOf('D'), character4);
    hashMap4.put(Character.valueOf('E'), character4);
    hashMap4.put(Character.valueOf('F'), character4);
    hashMap4.put(Character.valueOf('G'), character2);
    hashMap4.put(Character.valueOf('H'), character2);
    hashMap4.put(Character.valueOf('I'), character2);
    hashMap4.put(Character.valueOf('J'), character8);
    hashMap4.put(Character.valueOf('K'), character8);
    hashMap4.put(Character.valueOf('L'), character8);
    hashMap4.put(Character.valueOf('M'), character1);
    hashMap4.put(Character.valueOf('N'), character1);
    hashMap4.put(Character.valueOf('O'), character1);
    hashMap4.put(Character.valueOf('P'), character3);
    hashMap4.put(Character.valueOf('Q'), character3);
    hashMap4.put(Character.valueOf('R'), character3);
    hashMap4.put(Character.valueOf('S'), character3);
    hashMap4.put(Character.valueOf('T'), character5);
    hashMap4.put(Character.valueOf('U'), character5);
    hashMap4.put(Character.valueOf('V'), character5);
    hashMap4.put(Character.valueOf('W'), character6);
    hashMap4.put(Character.valueOf('X'), character6);
    hashMap4.put(Character.valueOf('Y'), character6);
    hashMap4.put(Character.valueOf('Z'), character6);
    Map<Object, Object> map1 = Collections.unmodifiableMap(hashMap4);
    ALPHA_MAPPINGS = (Map)map1;
    HashMap<Object, Object> hashMap2 = new HashMap<>(100);
    hashMap2.putAll(map1);
    hashMap2.putAll(hashMap1);
    ALPHA_PHONE_MAPPINGS = Collections.unmodifiableMap(hashMap2);
    hashMap2 = new HashMap<>();
    hashMap2.putAll(hashMap1);
    character3 = Character.valueOf('+');
    hashMap2.put(character3, character3);
    character3 = Character.valueOf('*');
    hashMap2.put(character3, character3);
    character3 = Character.valueOf('#');
    hashMap2.put(character3, character3);
    DIALLABLE_CHAR_MAPPINGS = Collections.unmodifiableMap(hashMap2);
    hashMap2 = new HashMap<>();
    Iterator<Character> iterator = map1.keySet().iterator();
    while (iterator.hasNext()) {
      char c = ((Character)iterator.next()).charValue();
      hashMap2.put(Character.valueOf(Character.toLowerCase(c)), Character.valueOf(c));
      hashMap2.put(Character.valueOf(c), Character.valueOf(c));
    } 
    hashMap2.putAll(hashMap1);
    hashMap2.put(Character.valueOf('-'), Character.valueOf('-'));
    hashMap2.put(Character.valueOf('－'), Character.valueOf('-'));
    hashMap2.put(Character.valueOf('‐'), Character.valueOf('-'));
    hashMap2.put(Character.valueOf('‑'), Character.valueOf('-'));
    hashMap2.put(Character.valueOf('‒'), Character.valueOf('-'));
    hashMap2.put(Character.valueOf('–'), Character.valueOf('-'));
    hashMap2.put(Character.valueOf('—'), Character.valueOf('-'));
    hashMap2.put(Character.valueOf('―'), Character.valueOf('-'));
    hashMap2.put(Character.valueOf('−'), Character.valueOf('-'));
    hashMap2.put(Character.valueOf('/'), Character.valueOf('/'));
    hashMap2.put(Character.valueOf('／'), Character.valueOf('/'));
    hashMap2.put(Character.valueOf(' '), Character.valueOf(' '));
    hashMap2.put(Character.valueOf('　'), Character.valueOf(' '));
    hashMap2.put(Character.valueOf('⁠'), Character.valueOf(' '));
    hashMap2.put(Character.valueOf('.'), Character.valueOf('.'));
    hashMap2.put(Character.valueOf('．'), Character.valueOf('.'));
    ALL_PLUS_NUMBER_GROUPING_SYMBOLS = Collections.unmodifiableMap(hashMap2);
    SINGLE_INTERNATIONAL_PREFIX = Pattern.compile("[\\d]+(?:[~⁓∼～][\\d]+)?");
    StringBuilder stringBuilder = new StringBuilder();
    Map<Character, Character> map = ALPHA_MAPPINGS;
    String str1 = stringBuilder.append(Arrays.toString(map.keySet().toArray()).replaceAll("[, \\[\\]]", "")).append(Arrays.toString(map.keySet().toArray()).toLowerCase().replaceAll("[, \\[\\]]", "")).toString();
    VALID_ALPHA = str1;
    PLUS_CHARS_PATTERN = Pattern.compile("[+＋]+");
    SEPARATOR_PATTERN = Pattern.compile("[-x‐-―−ー－-／  ­​⁠　()（）［］.\\[\\]/~⁓∼～]+");
    CAPTURING_DIGIT_PATTERN = Pattern.compile("(\\p{Nd})");
    VALID_START_CHAR_PATTERN = Pattern.compile("[+＋\\p{Nd}]");
    SECOND_NUMBER_START_PATTERN = Pattern.compile("[\\\\/] *x");
    UNWANTED_END_CHAR_PATTERN = Pattern.compile("[[\\P{N}&&\\P{L}]&&[^#]]+$");
    VALID_ALPHA_PHONE_PATTERN = Pattern.compile("(?:.*?[A-Za-z]){3}.*");
    String str2 = "\\p{Nd}{2}|[+＋]*+(?:[-x‐-―−ー－-／  ­​⁠　()（）［］.\\[\\]/~⁓∼～*]*\\p{Nd}){3,}[-x‐-―−ー－-／  ­​⁠　()（）［］.\\[\\]/~⁓∼～*" + str1 + "\\p{Nd}]*";
    VALID_PHONE_NUMBER = str2;
    str1 = createExtnPattern(",;xｘ#＃~～");
    EXTN_PATTERNS_FOR_PARSING = str1;
    EXTN_PATTERNS_FOR_MATCHING = createExtnPattern("xｘ#＃~～");
    EXTN_PATTERN = Pattern.compile("(?:" + str1 + ")$", 66);
    VALID_PHONE_NUMBER_PATTERN = Pattern.compile(str2 + "(?:" + str1 + ")?", 66);
    NON_DIGITS_PATTERN = Pattern.compile("(\\D+)");
    FIRST_GROUP_PATTERN = Pattern.compile("(\\$\\d)");
    FIRST_GROUP_ONLY_PREFIX_PATTERN = Pattern.compile("\\(?\\$1\\)?");
  }
  
  PhoneNumberUtil(MetadataSource paramMetadataSource, Map<Integer, List<String>> paramMap) {
    this.metadataSource = paramMetadataSource;
    this.countryCallingCodeToRegionCodeMap = paramMap;
    for (Map.Entry<Integer, List<String>> entry : paramMap.entrySet()) {
      List<? extends String> list = (List)entry.getValue();
      if (list.size() == 1 && "001".equals(list.get(0))) {
        this.countryCodesForNonGeographicalRegion.add((Integer)entry.getKey());
        continue;
      } 
      this.supportedRegions.addAll(list);
    } 
    if (this.supportedRegions.remove("001"))
      logger.log(Level.WARNING, "invalid metadata (country calling code was mapped to the non-geo entity as well as specific region(s))"); 
    this.nanpaRegions.addAll(paramMap.get(Integer.valueOf(1)));
  }
  
  private void buildNationalNumberForParsing(String paramString, StringBuilder paramStringBuilder) {
    int j = paramString.indexOf(";phone-context=");
    if (j >= 0) {
      int k = ";phone-context=".length() + j;
      if (k < paramString.length() - 1 && paramString.charAt(k) == '+') {
        int m = paramString.indexOf(';', k);
        if (m > 0) {
          paramStringBuilder.append(paramString.substring(k, m));
        } else {
          paramStringBuilder.append(paramString.substring(k));
        } 
      } 
      k = paramString.indexOf("tel:");
      if (k >= 0) {
        k += "tel:".length();
      } else {
        k = 0;
      } 
      paramStringBuilder.append(paramString.substring(k, j));
    } else {
      paramStringBuilder.append(extractPossibleNumber(paramString));
    } 
    int i = paramStringBuilder.indexOf(";isub=");
    if (i > 0)
      paramStringBuilder.delete(i, paramStringBuilder.length()); 
  }
  
  private boolean checkRegionForParsing(CharSequence paramCharSequence, String paramString) {
    return !(!isValidRegionCode(paramString) && (paramCharSequence == null || paramCharSequence.length() == 0 || !PLUS_CHARS_PATTERN.matcher(paramCharSequence).lookingAt()));
  }
  
  public static String convertAlphaCharactersInNumber(CharSequence paramCharSequence) {
    return normalizeHelper(paramCharSequence, ALPHA_PHONE_MAPPINGS, false);
  }
  
  private static Phonenumber.PhoneNumber copyCoreFieldsOnly(Phonenumber.PhoneNumber paramPhoneNumber) {
    Phonenumber.PhoneNumber phoneNumber = new Phonenumber.PhoneNumber();
    phoneNumber.setCountryCode(paramPhoneNumber.getCountryCode());
    phoneNumber.setNationalNumber(paramPhoneNumber.getNationalNumber());
    if (paramPhoneNumber.getExtension().length() > 0)
      phoneNumber.setExtension(paramPhoneNumber.getExtension()); 
    if (paramPhoneNumber.isItalianLeadingZero()) {
      phoneNumber.setItalianLeadingZero(true);
      phoneNumber.setNumberOfLeadingZeros(paramPhoneNumber.getNumberOfLeadingZeros());
    } 
    return phoneNumber;
  }
  
  private static String createExtnPattern(String paramString) {
    return ";ext=(\\p{Nd}{1,7})|[  \\t,]*(?:e?xt(?:ensi(?:ó?|ó))?n?|ｅ?ｘｔｎ?|доб|[" + paramString + "]|int|anexo|ｉｎｔ)[:\\.．]?[  \\t,-]*(\\p{Nd}{1,7})#?|[- ]+(\\p{Nd}{1,5})#";
  }
  
  public static PhoneNumberUtil createInstance(Context paramContext) {
    if (paramContext != null)
      return createInstance(new AssetsMetadataLoader(paramContext.getAssets())); 
    throw new IllegalArgumentException("context could not be null.");
  }
  
  public static PhoneNumberUtil createInstance(MetadataLoader paramMetadataLoader) {
    if (paramMetadataLoader != null)
      return createInstance(new MultiFileMetadataSourceImpl(paramMetadataLoader)); 
    throw new IllegalArgumentException("metadataLoader could not be null.");
  }
  
  public static PhoneNumberUtil createInstance(MetadataSource paramMetadataSource) {
    if (paramMetadataSource != null)
      return new PhoneNumberUtil(paramMetadataSource, CountryCodeToRegionCodeMap.getCountryCodeToRegionCodeMap()); 
    throw new IllegalArgumentException("metadataSource could not be null.");
  }
  
  private static boolean descHasData(Phonemetadata.PhoneNumberDesc paramPhoneNumberDesc) {
    return (paramPhoneNumberDesc.hasExampleNumber() || descHasPossibleNumberData(paramPhoneNumberDesc) || paramPhoneNumberDesc.hasNationalNumberPattern());
  }
  
  private static boolean descHasPossibleNumberData(Phonemetadata.PhoneNumberDesc paramPhoneNumberDesc) {
    int i = paramPhoneNumberDesc.getPossibleLengthCount();
    boolean bool2 = true;
    boolean bool1 = bool2;
    if (i == 1)
      if (paramPhoneNumberDesc.getPossibleLength(0) != -1) {
        bool1 = bool2;
      } else {
        bool1 = false;
      }  
    return bool1;
  }
  
  static CharSequence extractPossibleNumber(CharSequence paramCharSequence) {
    Matcher matcher = VALID_START_CHAR_PATTERN.matcher(paramCharSequence);
    if (matcher.find()) {
      CharSequence charSequence = paramCharSequence.subSequence(matcher.start(), paramCharSequence.length());
      Matcher matcher1 = UNWANTED_END_CHAR_PATTERN.matcher(charSequence);
      paramCharSequence = charSequence;
      if (matcher1.find())
        paramCharSequence = charSequence.subSequence(0, matcher1.start()); 
      matcher1 = SECOND_NUMBER_START_PATTERN.matcher(paramCharSequence);
      charSequence = paramCharSequence;
      if (matcher1.find())
        charSequence = paramCharSequence.subSequence(0, matcher1.start()); 
      return charSequence;
    } 
    return "";
  }
  
  private String formatNsn(String paramString, Phonemetadata.PhoneMetadata paramPhoneMetadata, PhoneNumberFormat paramPhoneNumberFormat) {
    return formatNsn(paramString, paramPhoneMetadata, paramPhoneNumberFormat, null);
  }
  
  private String formatNsn(String paramString, Phonemetadata.PhoneMetadata paramPhoneMetadata, PhoneNumberFormat paramPhoneNumberFormat, CharSequence paramCharSequence) {
    List<Phonemetadata.NumberFormat> list;
    if (paramPhoneMetadata.intlNumberFormats().size() == 0 || paramPhoneNumberFormat == PhoneNumberFormat.NATIONAL) {
      list = paramPhoneMetadata.numberFormats();
    } else {
      list = list.intlNumberFormats();
    } 
    Phonemetadata.NumberFormat numberFormat = chooseFormattingPatternForNumber(list, paramString);
    if (numberFormat != null)
      paramString = formatNsnUsingPattern(paramString, numberFormat, paramPhoneNumberFormat, paramCharSequence); 
    return paramString;
  }
  
  private String formatNsnUsingPattern(String paramString, Phonemetadata.NumberFormat paramNumberFormat, PhoneNumberFormat paramPhoneNumberFormat, CharSequence paramCharSequence) {
    String str1;
    String str3 = paramNumberFormat.getFormat();
    Matcher matcher = this.regexCache.getPatternForRegex(paramNumberFormat.getPattern()).matcher(paramString);
    if (paramPhoneNumberFormat == PhoneNumberFormat.NATIONAL && paramCharSequence != null && paramCharSequence.length() > 0 && paramNumberFormat.getDomesticCarrierCodeFormattingRule().length() > 0) {
      str2 = paramNumberFormat.getDomesticCarrierCodeFormattingRule().replace("$CC", paramCharSequence);
      str1 = matcher.replaceAll(FIRST_GROUP_PATTERN.matcher(str3).replaceFirst(str2));
    } else {
      str2 = str2.getNationalPrefixFormattingRule();
      if (paramPhoneNumberFormat == PhoneNumberFormat.NATIONAL && str2 != null && str2.length() > 0) {
        str1 = str1.replaceAll(FIRST_GROUP_PATTERN.matcher(str3).replaceFirst(str2));
      } else {
        str1 = str1.replaceAll(str3);
      } 
    } 
    String str2 = str1;
    if (paramPhoneNumberFormat == PhoneNumberFormat.RFC3966) {
      Matcher matcher1 = SEPARATOR_PATTERN.matcher(str1);
      if (matcher1.lookingAt())
        str1 = matcher1.replaceFirst(""); 
      str2 = matcher1.reset(str1).replaceAll("-");
    } 
    return str2;
  }
  
  static boolean formattingRuleHasFirstGroupOnly(String paramString) {
    return (paramString.length() == 0 || FIRST_GROUP_ONLY_PREFIX_PATTERN.matcher(paramString).matches());
  }
  
  private int getCountryCodeForValidRegion(String paramString) {
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegion(paramString);
    if (phoneMetadata != null)
      return phoneMetadata.getCountryCode(); 
    throw new IllegalArgumentException("Invalid region code: " + paramString);
  }
  
  public static String getCountryMobileToken(int paramInt) {
    Map<Integer, String> map = MOBILE_TOKEN_MAPPINGS;
    return map.containsKey(Integer.valueOf(paramInt)) ? map.get(Integer.valueOf(paramInt)) : "";
  }
  
  private Phonemetadata.PhoneMetadata getMetadataForRegionOrCallingCode(int paramInt, String paramString) {
    Phonemetadata.PhoneMetadata phoneMetadata;
    if ("001".equals(paramString)) {
      phoneMetadata = getMetadataForNonGeographicalRegion(paramInt);
    } else {
      phoneMetadata = getMetadataForRegion((String)phoneMetadata);
    } 
    return phoneMetadata;
  }
  
  private PhoneNumberType getNumberTypeHelper(String paramString, Phonemetadata.PhoneMetadata paramPhoneMetadata) {
    return !isNumberMatchingDesc(paramString, paramPhoneMetadata.getGeneralDesc()) ? PhoneNumberType.UNKNOWN : (isNumberMatchingDesc(paramString, paramPhoneMetadata.getPremiumRate()) ? PhoneNumberType.PREMIUM_RATE : (isNumberMatchingDesc(paramString, paramPhoneMetadata.getTollFree()) ? PhoneNumberType.TOLL_FREE : (isNumberMatchingDesc(paramString, paramPhoneMetadata.getSharedCost()) ? PhoneNumberType.SHARED_COST : (isNumberMatchingDesc(paramString, paramPhoneMetadata.getVoip()) ? PhoneNumberType.VOIP : (isNumberMatchingDesc(paramString, paramPhoneMetadata.getPersonalNumber()) ? PhoneNumberType.PERSONAL_NUMBER : (isNumberMatchingDesc(paramString, paramPhoneMetadata.getPager()) ? PhoneNumberType.PAGER : (isNumberMatchingDesc(paramString, paramPhoneMetadata.getUan()) ? PhoneNumberType.UAN : (isNumberMatchingDesc(paramString, paramPhoneMetadata.getVoicemail()) ? PhoneNumberType.VOICEMAIL : (isNumberMatchingDesc(paramString, paramPhoneMetadata.getFixedLine()) ? (paramPhoneMetadata.getSameMobileAndFixedLinePattern() ? PhoneNumberType.FIXED_LINE_OR_MOBILE : (isNumberMatchingDesc(paramString, paramPhoneMetadata.getMobile()) ? PhoneNumberType.FIXED_LINE_OR_MOBILE : PhoneNumberType.FIXED_LINE)) : ((!paramPhoneMetadata.getSameMobileAndFixedLinePattern() && isNumberMatchingDesc(paramString, paramPhoneMetadata.getMobile())) ? PhoneNumberType.MOBILE : PhoneNumberType.UNKNOWN))))))))));
  }
  
  private String getRegionCodeForNumberFromRegionList(Phonenumber.PhoneNumber paramPhoneNumber, List<String> paramList) {
    String str = getNationalSignificantNumber(paramPhoneNumber);
    for (String str1 : paramList) {
      Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegion(str1);
      if (phoneMetadata.hasLeadingDigits()) {
        if (this.regexCache.getPatternForRegex(phoneMetadata.getLeadingDigits()).matcher(str).lookingAt())
          return str1; 
        continue;
      } 
      if (getNumberTypeHelper(str, phoneMetadata) != PhoneNumberType.UNKNOWN)
        return str1; 
    } 
    return null;
  }
  
  private Set<PhoneNumberType> getSupportedTypesForMetadata(Phonemetadata.PhoneMetadata paramPhoneMetadata) {
    TreeSet<PhoneNumberType> treeSet = new TreeSet();
    for (PhoneNumberType phoneNumberType : PhoneNumberType.values()) {
      if (phoneNumberType != PhoneNumberType.FIXED_LINE_OR_MOBILE && phoneNumberType != PhoneNumberType.UNKNOWN && descHasData(getNumberDescByType(paramPhoneMetadata, phoneNumberType)))
        treeSet.add(phoneNumberType); 
    } 
    return Collections.unmodifiableSet(treeSet);
  }
  
  private boolean hasFormattingPatternForNumber(Phonenumber.PhoneNumber paramPhoneNumber) {
    int i = paramPhoneNumber.getCountryCode();
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegionOrCallingCode(i, getRegionCodeForCountryCode(i));
    boolean bool = false;
    if (phoneMetadata == null)
      return false; 
    String str = getNationalSignificantNumber(paramPhoneNumber);
    if (chooseFormattingPatternForNumber(phoneMetadata.numberFormats(), str) != null)
      bool = true; 
    return bool;
  }
  
  private boolean hasValidCountryCallingCode(int paramInt) {
    return this.countryCallingCodeToRegionCodeMap.containsKey(Integer.valueOf(paramInt));
  }
  
  private boolean isNationalNumberSuffixOfTheOther(Phonenumber.PhoneNumber paramPhoneNumber1, Phonenumber.PhoneNumber paramPhoneNumber2) {
    String str1 = String.valueOf(paramPhoneNumber1.getNationalNumber());
    String str2 = String.valueOf(paramPhoneNumber2.getNationalNumber());
    return (str1.endsWith(str2) || str2.endsWith(str1));
  }
  
  private boolean isValidRegionCode(String paramString) {
    boolean bool;
    if (paramString != null && this.supportedRegions.contains(paramString)) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  static boolean isViablePhoneNumber(CharSequence paramCharSequence) {
    return (paramCharSequence.length() < 2) ? false : VALID_PHONE_NUMBER_PATTERN.matcher(paramCharSequence).matches();
  }
  
  private void maybeAppendFormattedExtension(Phonenumber.PhoneNumber paramPhoneNumber, Phonemetadata.PhoneMetadata paramPhoneMetadata, PhoneNumberFormat paramPhoneNumberFormat, StringBuilder paramStringBuilder) {
    if (paramPhoneNumber.hasExtension() && paramPhoneNumber.getExtension().length() > 0)
      if (paramPhoneNumberFormat == PhoneNumberFormat.RFC3966) {
        paramStringBuilder.append(";ext=").append(paramPhoneNumber.getExtension());
      } else if (paramPhoneMetadata.hasPreferredExtnPrefix()) {
        paramStringBuilder.append(paramPhoneMetadata.getPreferredExtnPrefix()).append(paramPhoneNumber.getExtension());
      } else {
        paramStringBuilder.append(" ext. ").append(paramPhoneNumber.getExtension());
      }  
  }
  
  static StringBuilder normalize(StringBuilder paramStringBuilder) {
    if (VALID_ALPHA_PHONE_PATTERN.matcher(paramStringBuilder).matches()) {
      paramStringBuilder.replace(0, paramStringBuilder.length(), normalizeHelper(paramStringBuilder, ALPHA_PHONE_MAPPINGS, true));
    } else {
      paramStringBuilder.replace(0, paramStringBuilder.length(), normalizeDigitsOnly(paramStringBuilder));
    } 
    return paramStringBuilder;
  }
  
  public static String normalizeDiallableCharsOnly(CharSequence paramCharSequence) {
    return normalizeHelper(paramCharSequence, DIALLABLE_CHAR_MAPPINGS, true);
  }
  
  static StringBuilder normalizeDigits(CharSequence paramCharSequence, boolean paramBoolean) {
    StringBuilder stringBuilder = new StringBuilder(paramCharSequence.length());
    for (byte b = 0; b < paramCharSequence.length(); b++) {
      char c = paramCharSequence.charAt(b);
      int i = Character.digit(c, 10);
      if (i != -1) {
        stringBuilder.append(i);
      } else if (paramBoolean) {
        stringBuilder.append(c);
      } 
    } 
    return stringBuilder;
  }
  
  public static String normalizeDigitsOnly(CharSequence paramCharSequence) {
    return normalizeDigits(paramCharSequence, false).toString();
  }
  
  private static String normalizeHelper(CharSequence paramCharSequence, Map<Character, Character> paramMap, boolean paramBoolean) {
    StringBuilder stringBuilder = new StringBuilder(paramCharSequence.length());
    for (byte b = 0; b < paramCharSequence.length(); b++) {
      char c = paramCharSequence.charAt(b);
      Character character = paramMap.get(Character.valueOf(Character.toUpperCase(c)));
      if (character != null) {
        stringBuilder.append(character);
      } else if (!paramBoolean) {
        stringBuilder.append(c);
      } 
    } 
    return stringBuilder.toString();
  }
  
  private void parseHelper(CharSequence paramCharSequence, String paramString, boolean paramBoolean1, boolean paramBoolean2, Phonenumber.PhoneNumber paramPhoneNumber) throws NumberParseException {
    if (paramCharSequence != null) {
      if (paramCharSequence.length() <= 250) {
        StringBuilder stringBuilder = new StringBuilder();
        paramCharSequence = paramCharSequence.toString();
        buildNationalNumberForParsing((String)paramCharSequence, stringBuilder);
        if (isViablePhoneNumber(stringBuilder)) {
          if (!paramBoolean2 || checkRegionForParsing(stringBuilder, paramString)) {
            Phonemetadata.PhoneMetadata phoneMetadata1;
            int i;
            String str;
            if (paramBoolean1)
              paramPhoneNumber.setRawInput((String)paramCharSequence); 
            paramCharSequence = maybeStripExtension(stringBuilder);
            if (paramCharSequence.length() > 0)
              paramPhoneNumber.setExtension((String)paramCharSequence); 
            Phonemetadata.PhoneMetadata phoneMetadata2 = getMetadataForRegion(paramString);
            StringBuilder stringBuilder1 = new StringBuilder();
            try {
              i = maybeExtractCountryCode(stringBuilder, phoneMetadata2, stringBuilder1, paramBoolean1, paramPhoneNumber);
            } catch (NumberParseException numberParseException) {
              Matcher matcher = PLUS_CHARS_PATTERN.matcher(stringBuilder);
              if (numberParseException.getErrorType() == NumberParseException.ErrorType.INVALID_COUNTRY_CODE && matcher.lookingAt()) {
                i = maybeExtractCountryCode(stringBuilder.substring(matcher.end()), phoneMetadata2, stringBuilder1, paramBoolean1, paramPhoneNumber);
                if (i == 0)
                  throw new NumberParseException(NumberParseException.ErrorType.INVALID_COUNTRY_CODE, "Could not interpret numbers after plus-sign."); 
              } else {
                throw new NumberParseException(numberParseException.getErrorType(), numberParseException.getMessage());
              } 
            } 
            if (i != 0) {
              str = getRegionCodeForCountryCode(i);
              phoneMetadata1 = phoneMetadata2;
              if (!str.equals(paramString))
                phoneMetadata1 = getMetadataForRegionOrCallingCode(i, str); 
            } else {
              stringBuilder1.append(normalize((StringBuilder)str));
              if (paramString != null) {
                paramPhoneNumber.setCountryCode(phoneMetadata2.getCountryCode());
                phoneMetadata1 = phoneMetadata2;
              } else {
                phoneMetadata1 = phoneMetadata2;
                if (paramBoolean1) {
                  paramPhoneNumber.clearCountryCodeSource();
                  phoneMetadata1 = phoneMetadata2;
                } 
              } 
            } 
            if (stringBuilder1.length() >= 2) {
              StringBuilder stringBuilder2 = stringBuilder1;
              if (phoneMetadata1 != null) {
                StringBuilder stringBuilder4 = new StringBuilder();
                StringBuilder stringBuilder3 = new StringBuilder(stringBuilder1);
                maybeStripNationalPrefixAndCarrierCode(stringBuilder3, phoneMetadata1, stringBuilder4);
                ValidationResult validationResult = testNumberLength(stringBuilder3, phoneMetadata1);
                stringBuilder2 = stringBuilder1;
                if (validationResult != ValidationResult.TOO_SHORT) {
                  stringBuilder2 = stringBuilder1;
                  if (validationResult != ValidationResult.IS_POSSIBLE_LOCAL_ONLY) {
                    stringBuilder2 = stringBuilder1;
                    if (validationResult != ValidationResult.INVALID_LENGTH) {
                      if (paramBoolean1 && stringBuilder4.length() > 0)
                        paramPhoneNumber.setPreferredDomesticCarrierCode(stringBuilder4.toString()); 
                      stringBuilder2 = stringBuilder3;
                    } 
                  } 
                } 
              } 
              i = stringBuilder2.length();
              if (i >= 2) {
                if (i <= 17) {
                  setItalianLeadingZerosForPhoneNumber(stringBuilder2, paramPhoneNumber);
                  paramPhoneNumber.setNationalNumber(Long.parseLong(stringBuilder2.toString()));
                  return;
                } 
                throw new NumberParseException(NumberParseException.ErrorType.TOO_LONG, "The string supplied is too long to be a phone number.");
              } 
              throw new NumberParseException(NumberParseException.ErrorType.TOO_SHORT_NSN, "The string supplied is too short to be a phone number.");
            } 
            throw new NumberParseException(NumberParseException.ErrorType.TOO_SHORT_NSN, "The string supplied is too short to be a phone number.");
          } 
          throw new NumberParseException(NumberParseException.ErrorType.INVALID_COUNTRY_CODE, "Missing or invalid default region.");
        } 
        throw new NumberParseException(NumberParseException.ErrorType.NOT_A_NUMBER, "The string supplied did not seem to be a phone number.");
      } 
      throw new NumberParseException(NumberParseException.ErrorType.TOO_LONG, "The string supplied was too long to parse.");
    } 
    throw new NumberParseException(NumberParseException.ErrorType.NOT_A_NUMBER, "The phone number supplied was null.");
  }
  
  private boolean parsePrefixAsIdd(Pattern paramPattern, StringBuilder paramStringBuilder) {
    Matcher matcher = paramPattern.matcher(paramStringBuilder);
    if (matcher.lookingAt()) {
      int i = matcher.end();
      matcher = CAPTURING_DIGIT_PATTERN.matcher(paramStringBuilder.substring(i));
      if (matcher.find() && normalizeDigitsOnly(matcher.group(1)).equals("0"))
        return false; 
      paramStringBuilder.delete(0, i);
      return true;
    } 
    return false;
  }
  
  private void prefixNumberWithCountryCallingCode(int paramInt, PhoneNumberFormat paramPhoneNumberFormat, StringBuilder paramStringBuilder) {
    int i = null.$SwitchMap$io$michaelrocks$libphonenumber$android$PhoneNumberUtil$PhoneNumberFormat[paramPhoneNumberFormat.ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3)
          return; 
        paramStringBuilder.insert(0, "-").insert(0, paramInt).insert(0, '+').insert(0, "tel:");
        return;
      } 
      paramStringBuilder.insert(0, " ").insert(0, paramInt).insert(0, '+');
      return;
    } 
    paramStringBuilder.insert(0, paramInt).insert(0, '+');
  }
  
  private boolean rawInputContainsNationalPrefix(String paramString1, String paramString2, String paramString3) {
    paramString1 = normalizeDigitsOnly(paramString1);
    if (paramString1.startsWith(paramString2))
      try {
        return isValidNumber(parse(paramString1.substring(paramString2.length()), paramString3));
      } catch (NumberParseException numberParseException) {} 
    return false;
  }
  
  static void setItalianLeadingZerosForPhoneNumber(CharSequence paramCharSequence, Phonenumber.PhoneNumber paramPhoneNumber) {
    if (paramCharSequence.length() > 1 && paramCharSequence.charAt(0) == '0') {
      paramPhoneNumber.setItalianLeadingZero(true);
      byte b;
      for (b = 1; b < paramCharSequence.length() - 1 && paramCharSequence.charAt(b) == '0'; b++);
      if (b != 1)
        paramPhoneNumber.setNumberOfLeadingZeros(b); 
    } 
  }
  
  private ValidationResult testNumberLength(CharSequence paramCharSequence, Phonemetadata.PhoneMetadata paramPhoneMetadata) {
    return testNumberLength(paramCharSequence, paramPhoneMetadata, PhoneNumberType.UNKNOWN);
  }
  
  private ValidationResult testNumberLength(CharSequence paramCharSequence, Phonemetadata.PhoneMetadata paramPhoneMetadata, PhoneNumberType paramPhoneNumberType) {
    ValidationResult validationResult;
    List<Integer> list1;
    Phonemetadata.PhoneNumberDesc phoneNumberDesc = getNumberDescByType(paramPhoneMetadata, paramPhoneNumberType);
    if (phoneNumberDesc.getPossibleLengthList().isEmpty()) {
      list1 = paramPhoneMetadata.getGeneralDesc().getPossibleLengthList();
    } else {
      list1 = phoneNumberDesc.getPossibleLengthList();
    } 
    List<Integer> list4 = phoneNumberDesc.getPossibleLengthLocalOnlyList();
    List<Integer> list3 = list4;
    List<Integer> list2 = list1;
    if (paramPhoneNumberType == PhoneNumberType.FIXED_LINE_OR_MOBILE) {
      if (!descHasPossibleNumberData(getNumberDescByType(paramPhoneMetadata, PhoneNumberType.FIXED_LINE)))
        return testNumberLength(paramCharSequence, paramPhoneMetadata, PhoneNumberType.MOBILE); 
      Phonemetadata.PhoneNumberDesc phoneNumberDesc1 = getNumberDescByType(paramPhoneMetadata, PhoneNumberType.MOBILE);
      list3 = list4;
      list2 = list1;
      if (descHasPossibleNumberData(phoneNumberDesc1)) {
        List<Integer> list;
        list2 = new ArrayList<>(list1);
        if (phoneNumberDesc1.getPossibleLengthList().size() == 0) {
          list = paramPhoneMetadata.getGeneralDesc().getPossibleLengthList();
        } else {
          list = phoneNumberDesc1.getPossibleLengthList();
        } 
        list2.addAll(list);
        Collections.sort(list2);
        if (list4.isEmpty()) {
          list = phoneNumberDesc1.getPossibleLengthLocalOnlyList();
        } else {
          list = new ArrayList<>(list4);
          list.addAll(phoneNumberDesc1.getPossibleLengthLocalOnlyList());
          Collections.sort(list);
        } 
        list3 = list;
      } 
    } 
    if (((Integer)list2.get(0)).intValue() == -1)
      return ValidationResult.INVALID_LENGTH; 
    int j = paramCharSequence.length();
    if (list3.contains(Integer.valueOf(j)))
      return ValidationResult.IS_POSSIBLE_LOCAL_ONLY; 
    int i = ((Integer)list2.get(0)).intValue();
    if (i == j)
      return ValidationResult.IS_POSSIBLE; 
    if (i > j)
      return ValidationResult.TOO_SHORT; 
    if (((Integer)list2.get(list2.size() - 1)).intValue() < j)
      return ValidationResult.TOO_LONG; 
    if (list2.subList(1, list2.size()).contains(Integer.valueOf(j))) {
      validationResult = ValidationResult.IS_POSSIBLE;
    } else {
      validationResult = ValidationResult.INVALID_LENGTH;
    } 
    return validationResult;
  }
  
  public boolean canBeInternationallyDialled(Phonenumber.PhoneNumber paramPhoneNumber) {
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegion(getRegionCodeForNumber(paramPhoneNumber));
    return (phoneMetadata == null) ? true : (isNumberMatchingDesc(getNationalSignificantNumber(paramPhoneNumber), phoneMetadata.getNoInternationalDialling()) ^ true);
  }
  
  Phonemetadata.NumberFormat chooseFormattingPatternForNumber(List<Phonemetadata.NumberFormat> paramList, String paramString) {
    for (Phonemetadata.NumberFormat numberFormat : paramList) {
      int i = numberFormat.leadingDigitsPatternSize();
      if ((i == 0 || this.regexCache.getPatternForRegex(numberFormat.getLeadingDigitsPattern(i - 1)).matcher(paramString).lookingAt()) && this.regexCache.getPatternForRegex(numberFormat.getPattern()).matcher(paramString).matches())
        return numberFormat; 
    } 
    return null;
  }
  
  int extractCountryCode(StringBuilder paramStringBuilder1, StringBuilder paramStringBuilder2) {
    if (paramStringBuilder1.length() != 0 && paramStringBuilder1.charAt(0) != '0') {
      int i = paramStringBuilder1.length();
      for (byte b = 1; b <= 3 && b <= i; b++) {
        int j = Integer.parseInt(paramStringBuilder1.substring(0, b));
        if (this.countryCallingCodeToRegionCodeMap.containsKey(Integer.valueOf(j))) {
          paramStringBuilder2.append(paramStringBuilder1.substring(b));
          return j;
        } 
      } 
    } 
    return 0;
  }
  
  public Iterable<PhoneNumberMatch> findNumbers(CharSequence paramCharSequence, String paramString) {
    return findNumbers(paramCharSequence, paramString, Leniency.VALID, Long.MAX_VALUE);
  }
  
  public Iterable<PhoneNumberMatch> findNumbers(final CharSequence text, final String defaultRegion, final Leniency leniency, final long maxTries) {
    return new Iterable<PhoneNumberMatch>() {
        final PhoneNumberUtil this$0;
        
        final String val$defaultRegion;
        
        final PhoneNumberUtil.Leniency val$leniency;
        
        final long val$maxTries;
        
        final CharSequence val$text;
        
        public Iterator<PhoneNumberMatch> iterator() {
          return new PhoneNumberMatcher(PhoneNumberUtil.this, text, defaultRegion, leniency, maxTries);
        }
      };
  }
  
  public String format(Phonenumber.PhoneNumber paramPhoneNumber, PhoneNumberFormat paramPhoneNumberFormat) {
    if (paramPhoneNumber.getNationalNumber() == 0L && paramPhoneNumber.hasRawInput()) {
      String str = paramPhoneNumber.getRawInput();
      if (str.length() > 0)
        return str; 
    } 
    StringBuilder stringBuilder = new StringBuilder(20);
    format(paramPhoneNumber, paramPhoneNumberFormat, stringBuilder);
    return stringBuilder.toString();
  }
  
  public void format(Phonenumber.PhoneNumber paramPhoneNumber, PhoneNumberFormat paramPhoneNumberFormat, StringBuilder paramStringBuilder) {
    paramStringBuilder.setLength(0);
    int i = paramPhoneNumber.getCountryCode();
    String str = getNationalSignificantNumber(paramPhoneNumber);
    if (paramPhoneNumberFormat == PhoneNumberFormat.E164) {
      paramStringBuilder.append(str);
      prefixNumberWithCountryCallingCode(i, PhoneNumberFormat.E164, paramStringBuilder);
      return;
    } 
    if (!hasValidCountryCallingCode(i)) {
      paramStringBuilder.append(str);
      return;
    } 
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegionOrCallingCode(i, getRegionCodeForCountryCode(i));
    paramStringBuilder.append(formatNsn(str, phoneMetadata, paramPhoneNumberFormat));
    maybeAppendFormattedExtension(paramPhoneNumber, phoneMetadata, paramPhoneNumberFormat, paramStringBuilder);
    prefixNumberWithCountryCallingCode(i, paramPhoneNumberFormat, paramStringBuilder);
  }
  
  public String formatByPattern(Phonenumber.PhoneNumber paramPhoneNumber, PhoneNumberFormat paramPhoneNumberFormat, List<Phonemetadata.NumberFormat> paramList) {
    int i = paramPhoneNumber.getCountryCode();
    String str = getNationalSignificantNumber(paramPhoneNumber);
    if (!hasValidCountryCallingCode(i))
      return str; 
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegionOrCallingCode(i, getRegionCodeForCountryCode(i));
    StringBuilder stringBuilder = new StringBuilder(20);
    Phonemetadata.NumberFormat numberFormat = chooseFormattingPatternForNumber(paramList, str);
    if (numberFormat == null) {
      stringBuilder.append(str);
    } else {
      Phonemetadata.NumberFormat.Builder builder = Phonemetadata.NumberFormat.newBuilder();
      builder.mergeFrom(numberFormat);
      String str1 = numberFormat.getNationalPrefixFormattingRule();
      if (str1.length() > 0) {
        String str2 = phoneMetadata.getNationalPrefix();
        if (str2.length() > 0) {
          builder.setNationalPrefixFormattingRule(str1.replace("$NP", str2).replace("$FG", "$1"));
        } else {
          builder.clearNationalPrefixFormattingRule();
        } 
      } 
      stringBuilder.append(formatNsnUsingPattern(str, builder, paramPhoneNumberFormat));
    } 
    maybeAppendFormattedExtension(paramPhoneNumber, phoneMetadata, paramPhoneNumberFormat, stringBuilder);
    prefixNumberWithCountryCallingCode(i, paramPhoneNumberFormat, stringBuilder);
    return stringBuilder.toString();
  }
  
  public String formatInOriginalFormat(Phonenumber.PhoneNumber paramPhoneNumber, String paramString) {
    if (paramPhoneNumber.hasRawInput() && !hasFormattingPatternForNumber(paramPhoneNumber))
      return paramPhoneNumber.getRawInput(); 
    if (!paramPhoneNumber.hasCountryCodeSource())
      return format(paramPhoneNumber, PhoneNumberFormat.NATIONAL); 
    int i = null.$SwitchMap$io$michaelrocks$libphonenumber$android$Phonenumber$PhoneNumber$CountryCodeSource[paramPhoneNumber.getCountryCodeSource().ordinal()];
    if (i != 1) {
      if (i != 2) {
        if (i != 3) {
          String str5 = getRegionCodeForCountryCode(paramPhoneNumber.getCountryCode());
          String str4 = getNddPrefixForRegion(str5, true);
          String str3 = format(paramPhoneNumber, PhoneNumberFormat.NATIONAL);
          paramString = str3;
          if (str4 != null)
            if (str4.length() == 0) {
              paramString = str3;
            } else if (rawInputContainsNationalPrefix(paramPhoneNumber.getRawInput(), str4, str5)) {
              paramString = str3;
            } else {
              String str;
              Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegion(str5);
              str4 = getNationalSignificantNumber(paramPhoneNumber);
              Phonemetadata.NumberFormat numberFormat = chooseFormattingPatternForNumber(phoneMetadata.numberFormats(), str4);
              if (numberFormat == null) {
                str = str3;
              } else {
                str4 = str.getNationalPrefixFormattingRule();
                i = str4.indexOf("$1");
                if (i <= 0) {
                  str = str3;
                } else if (normalizeDigitsOnly(str4.substring(0, i)).length() == 0) {
                  str = str3;
                } else {
                  Phonemetadata.NumberFormat.Builder builder = Phonemetadata.NumberFormat.newBuilder();
                  builder.mergeFrom((Phonemetadata.NumberFormat)str);
                  builder.clearNationalPrefixFormattingRule();
                  ArrayList<Phonemetadata.NumberFormat.Builder> arrayList = new ArrayList(1);
                  arrayList.add(builder);
                  String str6 = formatByPattern(paramPhoneNumber, PhoneNumberFormat.NATIONAL, (List)arrayList);
                } 
              } 
            }  
        } else {
          paramString = format(paramPhoneNumber, PhoneNumberFormat.INTERNATIONAL).substring(1);
        } 
      } else {
        paramString = formatOutOfCountryCallingNumber(paramPhoneNumber, paramString);
      } 
    } else {
      paramString = format(paramPhoneNumber, PhoneNumberFormat.INTERNATIONAL);
    } 
    String str2 = paramPhoneNumber.getRawInput();
    String str1 = paramString;
    if (paramString != null) {
      str1 = paramString;
      if (str2.length() > 0) {
        str1 = paramString;
        if (!normalizeDiallableCharsOnly(paramString).equals(normalizeDiallableCharsOnly(str2)))
          str1 = str2; 
      } 
    } 
    return str1;
  }
  
  public String formatNationalNumberWithCarrierCode(Phonenumber.PhoneNumber paramPhoneNumber, CharSequence paramCharSequence) {
    int i = paramPhoneNumber.getCountryCode();
    String str = getNationalSignificantNumber(paramPhoneNumber);
    if (!hasValidCountryCallingCode(i))
      return str; 
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegionOrCallingCode(i, getRegionCodeForCountryCode(i));
    StringBuilder stringBuilder = new StringBuilder(20);
    stringBuilder.append(formatNsn(str, phoneMetadata, PhoneNumberFormat.NATIONAL, paramCharSequence));
    maybeAppendFormattedExtension(paramPhoneNumber, phoneMetadata, PhoneNumberFormat.NATIONAL, stringBuilder);
    prefixNumberWithCountryCallingCode(i, PhoneNumberFormat.NATIONAL, stringBuilder);
    return stringBuilder.toString();
  }
  
  public String formatNationalNumberWithPreferredCarrierCode(Phonenumber.PhoneNumber paramPhoneNumber, CharSequence paramCharSequence) {
    if (paramPhoneNumber.getPreferredDomesticCarrierCode().length() > 0)
      paramCharSequence = paramPhoneNumber.getPreferredDomesticCarrierCode(); 
    return formatNationalNumberWithCarrierCode(paramPhoneNumber, paramCharSequence);
  }
  
  String formatNsnUsingPattern(String paramString, Phonemetadata.NumberFormat paramNumberFormat, PhoneNumberFormat paramPhoneNumberFormat) {
    return formatNsnUsingPattern(paramString, paramNumberFormat, paramPhoneNumberFormat, null);
  }
  
  public String formatNumberForMobileDialing(Phonenumber.PhoneNumber paramPhoneNumber, String paramString, boolean paramBoolean) {
    // Byte code:
    //   0: aload_1
    //   1: invokevirtual getCountryCode : ()I
    //   4: istore #6
    //   6: aload_0
    //   7: iload #6
    //   9: invokespecial hasValidCountryCallingCode : (I)Z
    //   12: istore #7
    //   14: ldc_w ''
    //   17: astore #8
    //   19: iload #7
    //   21: ifne -> 40
    //   24: aload_1
    //   25: invokevirtual hasRawInput : ()Z
    //   28: ifeq -> 37
    //   31: aload_1
    //   32: invokevirtual getRawInput : ()Ljava/lang/String;
    //   35: astore #8
    //   37: aload #8
    //   39: areturn
    //   40: new io/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber
    //   43: dup
    //   44: invokespecial <init> : ()V
    //   47: aload_1
    //   48: invokevirtual mergeFrom : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    //   51: invokevirtual clearExtension : ()Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    //   54: astore #9
    //   56: aload_0
    //   57: iload #6
    //   59: invokevirtual getRegionCodeForCountryCode : (I)Ljava/lang/String;
    //   62: astore #10
    //   64: aload_0
    //   65: aload #9
    //   67: invokevirtual getNumberType : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    //   70: astore #11
    //   72: getstatic io/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType.UNKNOWN : Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    //   75: astore_1
    //   76: iconst_0
    //   77: istore #5
    //   79: aload #11
    //   81: aload_1
    //   82: if_acmpeq -> 91
    //   85: iconst_1
    //   86: istore #4
    //   88: goto -> 94
    //   91: iconst_0
    //   92: istore #4
    //   94: aload_2
    //   95: aload #10
    //   97: invokevirtual equals : (Ljava/lang/Object;)Z
    //   100: ifeq -> 355
    //   103: aload #11
    //   105: getstatic io/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType.FIXED_LINE : Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    //   108: if_acmpeq -> 131
    //   111: aload #11
    //   113: getstatic io/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType.MOBILE : Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    //   116: if_acmpeq -> 131
    //   119: iload #5
    //   121: istore #4
    //   123: aload #11
    //   125: getstatic io/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType.FIXED_LINE_OR_MOBILE : Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    //   128: if_acmpne -> 134
    //   131: iconst_1
    //   132: istore #4
    //   134: aload #10
    //   136: ldc_w 'CO'
    //   139: invokevirtual equals : (Ljava/lang/Object;)Z
    //   142: ifeq -> 165
    //   145: aload #11
    //   147: getstatic io/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType.FIXED_LINE : Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    //   150: if_acmpne -> 165
    //   153: aload_0
    //   154: aload #9
    //   156: ldc '3'
    //   158: invokevirtual formatNationalNumberWithCarrierCode : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/CharSequence;)Ljava/lang/String;
    //   161: astore_1
    //   162: goto -> 404
    //   165: aload #10
    //   167: ldc_w 'BR'
    //   170: invokevirtual equals : (Ljava/lang/Object;)Z
    //   173: ifeq -> 208
    //   176: iload #4
    //   178: ifeq -> 208
    //   181: aload #8
    //   183: astore_1
    //   184: aload #9
    //   186: invokevirtual getPreferredDomesticCarrierCode : ()Ljava/lang/String;
    //   189: invokevirtual length : ()I
    //   192: ifle -> 404
    //   195: aload_0
    //   196: aload #9
    //   198: ldc_w ''
    //   201: invokevirtual formatNationalNumberWithPreferredCarrierCode : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Ljava/lang/CharSequence;)Ljava/lang/String;
    //   204: astore_1
    //   205: goto -> 404
    //   208: iload #6
    //   210: iconst_1
    //   211: if_icmpne -> 272
    //   214: aload_0
    //   215: aload_2
    //   216: invokevirtual getMetadataForRegion : (Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;
    //   219: astore_1
    //   220: aload_0
    //   221: aload #9
    //   223: invokevirtual canBeInternationallyDialled : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    //   226: ifeq -> 259
    //   229: aload_0
    //   230: aload_0
    //   231: aload #9
    //   233: invokevirtual getNationalSignificantNumber : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Ljava/lang/String;
    //   236: aload_1
    //   237: invokespecial testNumberLength : (Ljava/lang/CharSequence;Lio/michaelrocks/libphonenumber/android/Phonemetadata$PhoneMetadata;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    //   240: getstatic io/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult.TOO_SHORT : Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$ValidationResult;
    //   243: if_acmpeq -> 259
    //   246: aload_0
    //   247: aload #9
    //   249: getstatic io/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat.INTERNATIONAL : Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    //   252: invokevirtual format : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    //   255: astore_1
    //   256: goto -> 162
    //   259: aload_0
    //   260: aload #9
    //   262: getstatic io/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat.NATIONAL : Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    //   265: invokevirtual format : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    //   268: astore_1
    //   269: goto -> 162
    //   272: aload #10
    //   274: ldc '001'
    //   276: invokevirtual equals : (Ljava/lang/Object;)Z
    //   279: ifne -> 320
    //   282: aload #10
    //   284: ldc_w 'MX'
    //   287: invokevirtual equals : (Ljava/lang/Object;)Z
    //   290: ifne -> 315
    //   293: aload #10
    //   295: ldc_w 'CL'
    //   298: invokevirtual equals : (Ljava/lang/Object;)Z
    //   301: ifne -> 315
    //   304: aload #10
    //   306: ldc_w 'UZ'
    //   309: invokevirtual equals : (Ljava/lang/Object;)Z
    //   312: ifeq -> 342
    //   315: iload #4
    //   317: ifeq -> 342
    //   320: aload_0
    //   321: aload #9
    //   323: invokevirtual canBeInternationallyDialled : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    //   326: ifeq -> 342
    //   329: aload_0
    //   330: aload #9
    //   332: getstatic io/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat.INTERNATIONAL : Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    //   335: invokevirtual format : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    //   338: astore_1
    //   339: goto -> 162
    //   342: aload_0
    //   343: aload #9
    //   345: getstatic io/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat.NATIONAL : Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    //   348: invokevirtual format : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    //   351: astore_1
    //   352: goto -> 162
    //   355: aload #8
    //   357: astore_1
    //   358: iload #4
    //   360: ifeq -> 404
    //   363: aload #8
    //   365: astore_1
    //   366: aload_0
    //   367: aload #9
    //   369: invokevirtual canBeInternationallyDialled : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    //   372: ifeq -> 404
    //   375: iload_3
    //   376: ifeq -> 392
    //   379: aload_0
    //   380: aload #9
    //   382: getstatic io/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat.INTERNATIONAL : Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    //   385: invokevirtual format : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    //   388: astore_1
    //   389: goto -> 402
    //   392: aload_0
    //   393: aload #9
    //   395: getstatic io/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat.E164 : Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    //   398: invokevirtual format : (Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    //   401: astore_1
    //   402: aload_1
    //   403: areturn
    //   404: iload_3
    //   405: ifeq -> 411
    //   408: goto -> 416
    //   411: aload_1
    //   412: invokestatic normalizeDiallableCharsOnly : (Ljava/lang/CharSequence;)Ljava/lang/String;
    //   415: astore_1
    //   416: aload_1
    //   417: areturn
  }
  
  public String formatOutOfCountryCallingNumber(Phonenumber.PhoneNumber paramPhoneNumber, String paramString) {
    if (!isValidRegionCode(paramString)) {
      logger.log(Level.WARNING, "Trying to format number from invalid region " + paramString + ". International formatting applied.");
      return format(paramPhoneNumber, PhoneNumberFormat.INTERNATIONAL);
    } 
    int i = paramPhoneNumber.getCountryCode();
    String str = getNationalSignificantNumber(paramPhoneNumber);
    if (!hasValidCountryCallingCode(i))
      return str; 
    if (i == 1) {
      if (isNANPACountry(paramString))
        return i + " " + format(paramPhoneNumber, PhoneNumberFormat.NATIONAL); 
    } else if (i == getCountryCodeForValidRegion(paramString)) {
      return format(paramPhoneNumber, PhoneNumberFormat.NATIONAL);
    } 
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegion(paramString);
    paramString = phoneMetadata.getInternationalPrefix();
    if (!SINGLE_INTERNATIONAL_PREFIX.matcher(paramString).matches())
      if (phoneMetadata.hasPreferredInternationalPrefix()) {
        paramString = phoneMetadata.getPreferredInternationalPrefix();
      } else {
        paramString = "";
      }  
    phoneMetadata = getMetadataForRegionOrCallingCode(i, getRegionCodeForCountryCode(i));
    StringBuilder stringBuilder = new StringBuilder(formatNsn(str, phoneMetadata, PhoneNumberFormat.INTERNATIONAL));
    maybeAppendFormattedExtension(paramPhoneNumber, phoneMetadata, PhoneNumberFormat.INTERNATIONAL, stringBuilder);
    if (paramString.length() > 0) {
      stringBuilder.insert(0, " ").insert(0, i).insert(0, " ").insert(0, paramString);
    } else {
      prefixNumberWithCountryCallingCode(i, PhoneNumberFormat.INTERNATIONAL, stringBuilder);
    } 
    return stringBuilder.toString();
  }
  
  public String formatOutOfCountryKeepingAlphaChars(Phonenumber.PhoneNumber paramPhoneNumber, String paramString) {
    Phonemetadata.NumberFormat numberFormat;
    Phonemetadata.NumberFormat.Builder builder;
    String str1 = paramPhoneNumber.getRawInput();
    if (str1.length() == 0)
      return formatOutOfCountryCallingNumber(paramPhoneNumber, paramString); 
    int i = paramPhoneNumber.getCountryCode();
    if (!hasValidCountryCallingCode(i))
      return str1; 
    str1 = normalizeHelper(str1, ALL_PLUS_NUMBER_GROUPING_SYMBOLS, true);
    String str3 = getNationalSignificantNumber(paramPhoneNumber);
    String str2 = str1;
    if (str3.length() > 3) {
      int j = str1.indexOf(str3.substring(0, 3));
      str2 = str1;
      if (j != -1)
        str2 = str1.substring(j); 
    } 
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegion(paramString);
    if (i == 1) {
      if (isNANPACountry(paramString))
        return i + " " + str2; 
    } else if (phoneMetadata != null && i == getCountryCodeForValidRegion(paramString)) {
      numberFormat = chooseFormattingPatternForNumber(phoneMetadata.numberFormats(), str3);
      if (numberFormat == null)
        return str2; 
      builder = Phonemetadata.NumberFormat.newBuilder();
      builder.mergeFrom(numberFormat);
      builder.setPattern("(\\d+)(.*)");
      builder.setFormat("$1$2");
      return formatNsnUsingPattern(str2, builder, PhoneNumberFormat.NATIONAL);
    } 
    if (phoneMetadata != null) {
      str1 = phoneMetadata.getInternationalPrefix();
      if (!SINGLE_INTERNATIONAL_PREFIX.matcher(str1).matches())
        str1 = phoneMetadata.getPreferredInternationalPrefix(); 
    } else {
      str1 = "";
    } 
    StringBuilder stringBuilder = new StringBuilder(str2);
    maybeAppendFormattedExtension((Phonenumber.PhoneNumber)numberFormat, getMetadataForRegionOrCallingCode(i, getRegionCodeForCountryCode(i)), PhoneNumberFormat.INTERNATIONAL, stringBuilder);
    if (str1.length() > 0) {
      stringBuilder.insert(0, " ").insert(0, i).insert(0, " ").insert(0, str1);
    } else {
      if (!isValidRegionCode((String)builder))
        logger.log(Level.WARNING, "Trying to format number from invalid region " + builder + ". International formatting applied."); 
      prefixNumberWithCountryCallingCode(i, PhoneNumberFormat.INTERNATIONAL, stringBuilder);
    } 
    return stringBuilder.toString();
  }
  
  public AsYouTypeFormatter getAsYouTypeFormatter(String paramString) {
    return new AsYouTypeFormatter(this, paramString);
  }
  
  public int getCountryCodeForRegion(String paramString) {
    if (!isValidRegionCode(paramString)) {
      Logger logger = logger;
      Level level = Level.WARNING;
      StringBuilder stringBuilder = new StringBuilder("Invalid or missing region code (");
      String str = paramString;
      if (paramString == null)
        str = "null"; 
      logger.log(level, stringBuilder.append(str).append(") provided.").toString());
      return 0;
    } 
    return getCountryCodeForValidRegion(paramString);
  }
  
  public Phonenumber.PhoneNumber getExampleNumber(String paramString) {
    return getExampleNumberForType(paramString, PhoneNumberType.FIXED_LINE);
  }
  
  public Phonenumber.PhoneNumber getExampleNumberForNonGeoEntity(int paramInt) {
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForNonGeographicalRegion(paramInt);
    if (phoneMetadata != null) {
      for (Phonemetadata.PhoneNumberDesc phoneNumberDesc : Arrays.<Phonemetadata.PhoneNumberDesc>asList(new Phonemetadata.PhoneNumberDesc[] { phoneMetadata.getMobile(), phoneMetadata.getTollFree(), phoneMetadata.getSharedCost(), phoneMetadata.getVoip(), phoneMetadata.getVoicemail(), phoneMetadata.getUan(), phoneMetadata.getPremiumRate() })) {
        if (phoneNumberDesc != null)
          try {
            if (phoneNumberDesc.hasExampleNumber()) {
              StringBuilder stringBuilder = new StringBuilder();
              this();
              return parse(stringBuilder.append("+").append(paramInt).append(phoneNumberDesc.getExampleNumber()).toString(), "ZZ");
            } 
          } catch (NumberParseException numberParseException) {
            logger.log(Level.SEVERE, numberParseException.toString());
          }  
      } 
    } else {
      logger.log(Level.WARNING, "Invalid or unknown country calling code provided: " + paramInt);
    } 
    return null;
  }
  
  public Phonenumber.PhoneNumber getExampleNumberForType(PhoneNumberType paramPhoneNumberType) {
    Iterator<String> iterator = getSupportedRegions().iterator();
    while (iterator.hasNext()) {
      Phonenumber.PhoneNumber phoneNumber = getExampleNumberForType(iterator.next(), paramPhoneNumberType);
      if (phoneNumber != null)
        return phoneNumber; 
    } 
    iterator = (Iterator)getSupportedGlobalNetworkCallingCodes().iterator();
    while (iterator.hasNext()) {
      int i = ((Integer)iterator.next()).intValue();
      Phonemetadata.PhoneNumberDesc phoneNumberDesc = getNumberDescByType(getMetadataForNonGeographicalRegion(i), paramPhoneNumberType);
      try {
        if (phoneNumberDesc.hasExampleNumber()) {
          StringBuilder stringBuilder = new StringBuilder();
          this();
          return parse(stringBuilder.append("+").append(i).append(phoneNumberDesc.getExampleNumber()).toString(), "ZZ");
        } 
      } catch (NumberParseException numberParseException) {
        logger.log(Level.SEVERE, numberParseException.toString());
      } 
    } 
    return null;
  }
  
  public Phonenumber.PhoneNumber getExampleNumberForType(String paramString, PhoneNumberType paramPhoneNumberType) {
    if (!isValidRegionCode(paramString)) {
      logger.log(Level.WARNING, "Invalid or unknown region code provided: " + paramString);
      return null;
    } 
    Phonemetadata.PhoneNumberDesc phoneNumberDesc = getNumberDescByType(getMetadataForRegion(paramString), paramPhoneNumberType);
    try {
      if (phoneNumberDesc.hasExampleNumber())
        return parse(phoneNumberDesc.getExampleNumber(), paramString); 
    } catch (NumberParseException numberParseException) {
      logger.log(Level.SEVERE, numberParseException.toString());
    } 
    return null;
  }
  
  public Phonenumber.PhoneNumber getInvalidExampleNumber(String paramString) {
    if (!isValidRegionCode(paramString)) {
      logger.log(Level.WARNING, "Invalid or unknown region code provided: " + paramString);
      return null;
    } 
    Phonemetadata.PhoneNumberDesc phoneNumberDesc = getNumberDescByType(getMetadataForRegion(paramString), PhoneNumberType.FIXED_LINE);
    if (!phoneNumberDesc.hasExampleNumber())
      return null; 
    String str = phoneNumberDesc.getExampleNumber();
    int i = str.length() - 1;
    while (true) {
      if (i >= 2) {
        String str1 = str.substring(0, i);
        try {
          Phonenumber.PhoneNumber phoneNumber = parse(str1, paramString);
          boolean bool = isValidNumber(phoneNumber);
          if (!bool)
            return phoneNumber; 
        } catch (NumberParseException numberParseException) {}
        i--;
        continue;
      } 
      return null;
    } 
  }
  
  public int getLengthOfGeographicalAreaCode(Phonenumber.PhoneNumber paramPhoneNumber) {
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegion(getRegionCodeForNumber(paramPhoneNumber));
    if (phoneMetadata == null)
      return 0; 
    if (!phoneMetadata.hasNationalPrefix() && !paramPhoneNumber.isItalianLeadingZero())
      return 0; 
    PhoneNumberType phoneNumberType = getNumberType(paramPhoneNumber);
    int i = paramPhoneNumber.getCountryCode();
    return (phoneNumberType == PhoneNumberType.MOBILE && GEO_MOBILE_COUNTRIES_WITHOUT_MOBILE_AREA_CODES.contains(Integer.valueOf(i))) ? 0 : (!isNumberGeographical(phoneNumberType, i) ? 0 : getLengthOfNationalDestinationCode(paramPhoneNumber));
  }
  
  public int getLengthOfNationalDestinationCode(Phonenumber.PhoneNumber paramPhoneNumber) {
    Phonenumber.PhoneNumber phoneNumber;
    if (paramPhoneNumber.hasExtension()) {
      phoneNumber = new Phonenumber.PhoneNumber();
      phoneNumber.mergeFrom(paramPhoneNumber);
      phoneNumber.clearExtension();
    } else {
      phoneNumber = paramPhoneNumber;
    } 
    String str = format(phoneNumber, PhoneNumberFormat.INTERNATIONAL);
    String[] arrayOfString = NON_DIGITS_PATTERN.split(str);
    return (arrayOfString.length <= 3) ? 0 : ((getNumberType(paramPhoneNumber) == PhoneNumberType.MOBILE && !getCountryMobileToken(paramPhoneNumber.getCountryCode()).equals("")) ? (arrayOfString[2].length() + arrayOfString[3].length()) : arrayOfString[2].length());
  }
  
  Phonemetadata.PhoneMetadata getMetadataForNonGeographicalRegion(int paramInt) {
    return !this.countryCallingCodeToRegionCodeMap.containsKey(Integer.valueOf(paramInt)) ? null : this.metadataSource.getMetadataForNonGeographicalRegion(paramInt);
  }
  
  Phonemetadata.PhoneMetadata getMetadataForRegion(String paramString) {
    return !isValidRegionCode(paramString) ? null : this.metadataSource.getMetadataForRegion(paramString);
  }
  
  MetadataSource getMetadataSource() {
    return this.metadataSource;
  }
  
  public String getNationalSignificantNumber(Phonenumber.PhoneNumber paramPhoneNumber) {
    StringBuilder stringBuilder = new StringBuilder();
    if (paramPhoneNumber.isItalianLeadingZero() && paramPhoneNumber.getNumberOfLeadingZeros() > 0) {
      char[] arrayOfChar = new char[paramPhoneNumber.getNumberOfLeadingZeros()];
      Arrays.fill(arrayOfChar, '0');
      stringBuilder.append(new String(arrayOfChar));
    } 
    stringBuilder.append(paramPhoneNumber.getNationalNumber());
    return stringBuilder.toString();
  }
  
  public String getNddPrefixForRegion(String paramString, boolean paramBoolean) {
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegion(paramString);
    if (phoneMetadata == null) {
      Logger logger = logger;
      Level level = Level.WARNING;
      StringBuilder stringBuilder = new StringBuilder("Invalid or missing region code (");
      str = paramString;
      if (paramString == null)
        str = "null"; 
      logger.log(level, stringBuilder.append(str).append(") provided.").toString());
      return null;
    } 
    String str = str.getNationalPrefix();
    if (str.length() == 0)
      return null; 
    paramString = str;
    if (paramBoolean)
      paramString = str.replace("~", ""); 
    return paramString;
  }
  
  Phonemetadata.PhoneNumberDesc getNumberDescByType(Phonemetadata.PhoneMetadata paramPhoneMetadata, PhoneNumberType paramPhoneNumberType) {
    switch (paramPhoneNumberType) {
      default:
        return paramPhoneMetadata.getGeneralDesc();
      case null:
        return paramPhoneMetadata.getVoicemail();
      case null:
        return paramPhoneMetadata.getUan();
      case null:
        return paramPhoneMetadata.getPager();
      case null:
        return paramPhoneMetadata.getPersonalNumber();
      case null:
        return paramPhoneMetadata.getVoip();
      case null:
        return paramPhoneMetadata.getSharedCost();
      case null:
      case null:
        return paramPhoneMetadata.getFixedLine();
      case null:
        return paramPhoneMetadata.getMobile();
      case null:
        return paramPhoneMetadata.getTollFree();
      case null:
        break;
    } 
    return paramPhoneMetadata.getPremiumRate();
  }
  
  public PhoneNumberType getNumberType(Phonenumber.PhoneNumber paramPhoneNumber) {
    String str = getRegionCodeForNumber(paramPhoneNumber);
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegionOrCallingCode(paramPhoneNumber.getCountryCode(), str);
    return (phoneMetadata == null) ? PhoneNumberType.UNKNOWN : getNumberTypeHelper(getNationalSignificantNumber(paramPhoneNumber), phoneMetadata);
  }
  
  public String getRegionCodeForCountryCode(int paramInt) {
    String str;
    List list = this.countryCallingCodeToRegionCodeMap.get(Integer.valueOf(paramInt));
    if (list == null) {
      str = "ZZ";
    } else {
      str = str.get(0);
    } 
    return str;
  }
  
  public String getRegionCodeForNumber(Phonenumber.PhoneNumber paramPhoneNumber) {
    int i = paramPhoneNumber.getCountryCode();
    List<String> list = this.countryCallingCodeToRegionCodeMap.get(Integer.valueOf(i));
    if (list == null) {
      logger.log(Level.INFO, "Missing/invalid country_code (" + i + ")");
      return null;
    } 
    return (list.size() == 1) ? list.get(0) : getRegionCodeForNumberFromRegionList(paramPhoneNumber, list);
  }
  
  public List<String> getRegionCodesForCountryCode(int paramInt) {
    List<? extends String> list2 = this.countryCallingCodeToRegionCodeMap.get(Integer.valueOf(paramInt));
    List<? extends String> list1 = list2;
    if (list2 == null)
      list1 = new ArrayList(0); 
    return Collections.unmodifiableList(list1);
  }
  
  public ShortNumberInfo getShortNumberInfo() {
    // Byte code:
    //   0: aload_0
    //   1: getfield shortNumberInfo : Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;
    //   4: ifnonnull -> 46
    //   7: aload_0
    //   8: monitorenter
    //   9: aload_0
    //   10: getfield shortNumberInfo : Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;
    //   13: ifnonnull -> 36
    //   16: new io/michaelrocks/libphonenumber/android/ShortNumberInfo
    //   19: astore_1
    //   20: aload_1
    //   21: aload_0
    //   22: getfield metadataSource : Lio/michaelrocks/libphonenumber/android/MetadataSource;
    //   25: invokestatic create : ()Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;
    //   28: invokespecial <init> : (Lio/michaelrocks/libphonenumber/android/MetadataSource;Lio/michaelrocks/libphonenumber/android/internal/MatcherApi;)V
    //   31: aload_0
    //   32: aload_1
    //   33: putfield shortNumberInfo : Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;
    //   36: aload_0
    //   37: monitorexit
    //   38: goto -> 46
    //   41: astore_1
    //   42: aload_0
    //   43: monitorexit
    //   44: aload_1
    //   45: athrow
    //   46: aload_0
    //   47: getfield shortNumberInfo : Lio/michaelrocks/libphonenumber/android/ShortNumberInfo;
    //   50: areturn
    // Exception table:
    //   from	to	target	type
    //   9	36	41	finally
    //   36	38	41	finally
    //   42	44	41	finally
  }
  
  public Set<Integer> getSupportedCallingCodes() {
    return Collections.unmodifiableSet(this.countryCallingCodeToRegionCodeMap.keySet());
  }
  
  public Set<Integer> getSupportedGlobalNetworkCallingCodes() {
    return Collections.unmodifiableSet(this.countryCodesForNonGeographicalRegion);
  }
  
  public Set<String> getSupportedRegions() {
    return Collections.unmodifiableSet(this.supportedRegions);
  }
  
  public Set<PhoneNumberType> getSupportedTypesForNonGeoEntity(int paramInt) {
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForNonGeographicalRegion(paramInt);
    if (phoneMetadata == null) {
      logger.log(Level.WARNING, "Unknown country calling code for a non-geographical entity provided: " + paramInt);
      return Collections.unmodifiableSet(new TreeSet<>());
    } 
    return getSupportedTypesForMetadata(phoneMetadata);
  }
  
  public Set<PhoneNumberType> getSupportedTypesForRegion(String paramString) {
    if (!isValidRegionCode(paramString)) {
      logger.log(Level.WARNING, "Invalid or unknown region code provided: " + paramString);
      return Collections.unmodifiableSet(new TreeSet<>());
    } 
    return getSupportedTypesForMetadata(getMetadataForRegion(paramString));
  }
  
  public boolean isAlphaNumber(CharSequence paramCharSequence) {
    if (!isViablePhoneNumber(paramCharSequence))
      return false; 
    paramCharSequence = new StringBuilder(paramCharSequence);
    maybeStripExtension((StringBuilder)paramCharSequence);
    return VALID_ALPHA_PHONE_PATTERN.matcher(paramCharSequence).matches();
  }
  
  public boolean isMobileNumberPortableRegion(String paramString) {
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegion(paramString);
    if (phoneMetadata == null) {
      logger.log(Level.WARNING, "Invalid or unknown region code provided: " + paramString);
      return false;
    } 
    return phoneMetadata.isMobileNumberPortableRegion();
  }
  
  public boolean isNANPACountry(String paramString) {
    return this.nanpaRegions.contains(paramString);
  }
  
  public boolean isNumberGeographical(PhoneNumberType paramPhoneNumberType, int paramInt) {
    return (paramPhoneNumberType == PhoneNumberType.FIXED_LINE || paramPhoneNumberType == PhoneNumberType.FIXED_LINE_OR_MOBILE || (GEO_MOBILE_COUNTRIES.contains(Integer.valueOf(paramInt)) && paramPhoneNumberType == PhoneNumberType.MOBILE));
  }
  
  public boolean isNumberGeographical(Phonenumber.PhoneNumber paramPhoneNumber) {
    return isNumberGeographical(getNumberType(paramPhoneNumber), paramPhoneNumber.getCountryCode());
  }
  
  public MatchType isNumberMatch(Phonenumber.PhoneNumber paramPhoneNumber1, Phonenumber.PhoneNumber paramPhoneNumber2) {
    paramPhoneNumber1 = copyCoreFieldsOnly(paramPhoneNumber1);
    paramPhoneNumber2 = copyCoreFieldsOnly(paramPhoneNumber2);
    if (paramPhoneNumber1.hasExtension() && paramPhoneNumber2.hasExtension() && !paramPhoneNumber1.getExtension().equals(paramPhoneNumber2.getExtension()))
      return MatchType.NO_MATCH; 
    int i = paramPhoneNumber1.getCountryCode();
    int j = paramPhoneNumber2.getCountryCode();
    if (i != 0 && j != 0)
      return paramPhoneNumber1.exactlySameAs(paramPhoneNumber2) ? MatchType.EXACT_MATCH : ((i == j && isNationalNumberSuffixOfTheOther(paramPhoneNumber1, paramPhoneNumber2)) ? MatchType.SHORT_NSN_MATCH : MatchType.NO_MATCH); 
    paramPhoneNumber1.setCountryCode(j);
    return paramPhoneNumber1.exactlySameAs(paramPhoneNumber2) ? MatchType.NSN_MATCH : (isNationalNumberSuffixOfTheOther(paramPhoneNumber1, paramPhoneNumber2) ? MatchType.SHORT_NSN_MATCH : MatchType.NO_MATCH);
  }
  
  public MatchType isNumberMatch(Phonenumber.PhoneNumber paramPhoneNumber, CharSequence paramCharSequence) {
    try {
      return isNumberMatch(paramPhoneNumber, parse(paramCharSequence, "ZZ"));
    } catch (NumberParseException numberParseException) {
      if (numberParseException.getErrorType() == NumberParseException.ErrorType.INVALID_COUNTRY_CODE) {
        String str = getRegionCodeForCountryCode(paramPhoneNumber.getCountryCode());
        try {
          MatchType matchType;
          if (!str.equals("ZZ")) {
            matchType = isNumberMatch(paramPhoneNumber, parse(paramCharSequence, str));
            null = matchType;
            if (matchType == MatchType.EXACT_MATCH)
              null = MatchType.NSN_MATCH; 
            return null;
          } 
          Phonenumber.PhoneNumber phoneNumber = new Phonenumber.PhoneNumber();
          this();
          parseHelper((CharSequence)matchType, null, false, false, phoneNumber);
          return isNumberMatch((Phonenumber.PhoneNumber)null, phoneNumber);
        } catch (NumberParseException numberParseException1) {}
      } 
      return MatchType.NOT_A_NUMBER;
    } 
  }
  
  public MatchType isNumberMatch(CharSequence paramCharSequence1, CharSequence paramCharSequence2) {
    try {
      return isNumberMatch(parse(paramCharSequence1, "ZZ"), paramCharSequence2);
    } catch (NumberParseException numberParseException) {
      if (numberParseException.getErrorType() == NumberParseException.ErrorType.INVALID_COUNTRY_CODE)
        try {
          return isNumberMatch(parse(paramCharSequence2, "ZZ"), paramCharSequence1);
        } catch (NumberParseException numberParseException1) {
          if (numberParseException1.getErrorType() == NumberParseException.ErrorType.INVALID_COUNTRY_CODE)
            try {
              Phonenumber.PhoneNumber phoneNumber1 = new Phonenumber.PhoneNumber();
              this();
              Phonenumber.PhoneNumber phoneNumber2 = new Phonenumber.PhoneNumber();
              this();
              parseHelper(paramCharSequence1, null, false, false, phoneNumber1);
              parseHelper(paramCharSequence2, null, false, false, phoneNumber2);
              return isNumberMatch(phoneNumber1, phoneNumber2);
            } catch (NumberParseException numberParseException2) {} 
        }  
      return MatchType.NOT_A_NUMBER;
    } 
  }
  
  boolean isNumberMatchingDesc(String paramString, Phonemetadata.PhoneNumberDesc paramPhoneNumberDesc) {
    int i = paramString.length();
    List<Integer> list = paramPhoneNumberDesc.getPossibleLengthList();
    return (list.size() > 0 && !list.contains(Integer.valueOf(i))) ? false : this.matcherApi.matchNationalNumber(paramString, paramPhoneNumberDesc, false);
  }
  
  public boolean isPossibleNumber(Phonenumber.PhoneNumber paramPhoneNumber) {
    ValidationResult validationResult = isPossibleNumberWithReason(paramPhoneNumber);
    return (validationResult == ValidationResult.IS_POSSIBLE || validationResult == ValidationResult.IS_POSSIBLE_LOCAL_ONLY);
  }
  
  public boolean isPossibleNumber(CharSequence paramCharSequence, String paramString) {
    try {
      return isPossibleNumber(parse(paramCharSequence, paramString));
    } catch (NumberParseException numberParseException) {
      return false;
    } 
  }
  
  public boolean isPossibleNumberForType(Phonenumber.PhoneNumber paramPhoneNumber, PhoneNumberType paramPhoneNumberType) {
    ValidationResult validationResult = isPossibleNumberForTypeWithReason(paramPhoneNumber, paramPhoneNumberType);
    return (validationResult == ValidationResult.IS_POSSIBLE || validationResult == ValidationResult.IS_POSSIBLE_LOCAL_ONLY);
  }
  
  public ValidationResult isPossibleNumberForTypeWithReason(Phonenumber.PhoneNumber paramPhoneNumber, PhoneNumberType paramPhoneNumberType) {
    String str = getNationalSignificantNumber(paramPhoneNumber);
    int i = paramPhoneNumber.getCountryCode();
    return !hasValidCountryCallingCode(i) ? ValidationResult.INVALID_COUNTRY_CODE : testNumberLength(str, getMetadataForRegionOrCallingCode(i, getRegionCodeForCountryCode(i)), paramPhoneNumberType);
  }
  
  public ValidationResult isPossibleNumberWithReason(Phonenumber.PhoneNumber paramPhoneNumber) {
    return isPossibleNumberForTypeWithReason(paramPhoneNumber, PhoneNumberType.UNKNOWN);
  }
  
  public boolean isValidNumber(Phonenumber.PhoneNumber paramPhoneNumber) {
    return isValidNumberForRegion(paramPhoneNumber, getRegionCodeForNumber(paramPhoneNumber));
  }
  
  public boolean isValidNumberForRegion(Phonenumber.PhoneNumber paramPhoneNumber, String paramString) {
    int i = paramPhoneNumber.getCountryCode();
    Phonemetadata.PhoneMetadata phoneMetadata = getMetadataForRegionOrCallingCode(i, paramString);
    boolean bool2 = false;
    boolean bool1 = bool2;
    if (phoneMetadata != null)
      if (!"001".equals(paramString) && i != getCountryCodeForValidRegion(paramString)) {
        bool1 = bool2;
      } else {
        bool1 = bool2;
        if (getNumberTypeHelper(getNationalSignificantNumber(paramPhoneNumber), phoneMetadata) != PhoneNumberType.UNKNOWN)
          bool1 = true; 
      }  
    return bool1;
  }
  
  int maybeExtractCountryCode(CharSequence paramCharSequence, Phonemetadata.PhoneMetadata paramPhoneMetadata, StringBuilder paramStringBuilder, boolean paramBoolean, Phonenumber.PhoneNumber paramPhoneNumber) throws NumberParseException {
    if (paramCharSequence.length() == 0)
      return 0; 
    StringBuilder stringBuilder = new StringBuilder(paramCharSequence);
    if (paramPhoneMetadata != null) {
      paramCharSequence = paramPhoneMetadata.getInternationalPrefix();
    } else {
      paramCharSequence = "NonMatch";
    } 
    Phonenumber.PhoneNumber.CountryCodeSource countryCodeSource = maybeStripInternationalPrefixAndNormalize(stringBuilder, (String)paramCharSequence);
    if (paramBoolean)
      paramPhoneNumber.setCountryCodeSource(countryCodeSource); 
    if (countryCodeSource != Phonenumber.PhoneNumber.CountryCodeSource.FROM_DEFAULT_COUNTRY) {
      if (stringBuilder.length() > 2) {
        int i = extractCountryCode(stringBuilder, paramStringBuilder);
        if (i != 0) {
          paramPhoneNumber.setCountryCode(i);
          return i;
        } 
        throw new NumberParseException(NumberParseException.ErrorType.INVALID_COUNTRY_CODE, "Country calling code supplied was not recognised.");
      } 
      throw new NumberParseException(NumberParseException.ErrorType.TOO_SHORT_AFTER_IDD, "Phone number had an IDD, but after this was not long enough to be a viable phone number.");
    } 
    if (paramPhoneMetadata != null) {
      int i = paramPhoneMetadata.getCountryCode();
      String str1 = String.valueOf(i);
      String str2 = stringBuilder.toString();
      if (str2.startsWith(str1)) {
        StringBuilder stringBuilder1 = new StringBuilder(str2.substring(str1.length()));
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = paramPhoneMetadata.getGeneralDesc();
        maybeStripNationalPrefixAndCarrierCode(stringBuilder1, paramPhoneMetadata, null);
        if ((!this.matcherApi.matchNationalNumber(stringBuilder, phoneNumberDesc, false) && this.matcherApi.matchNationalNumber(stringBuilder1, phoneNumberDesc, false)) || testNumberLength(stringBuilder, paramPhoneMetadata) == ValidationResult.TOO_LONG) {
          paramStringBuilder.append(stringBuilder1);
          if (paramBoolean)
            paramPhoneNumber.setCountryCodeSource(Phonenumber.PhoneNumber.CountryCodeSource.FROM_NUMBER_WITHOUT_PLUS_SIGN); 
          paramPhoneNumber.setCountryCode(i);
          return i;
        } 
      } 
    } 
    paramPhoneNumber.setCountryCode(0);
    return 0;
  }
  
  String maybeStripExtension(StringBuilder paramStringBuilder) {
    Matcher matcher = EXTN_PATTERN.matcher(paramStringBuilder);
    if (matcher.find() && isViablePhoneNumber(paramStringBuilder.substring(0, matcher.start()))) {
      int i = matcher.groupCount();
      for (byte b = 1; b <= i; b++) {
        if (matcher.group(b) != null) {
          String str = matcher.group(b);
          paramStringBuilder.delete(matcher.start(), paramStringBuilder.length());
          return str;
        } 
      } 
    } 
    return "";
  }
  
  Phonenumber.PhoneNumber.CountryCodeSource maybeStripInternationalPrefixAndNormalize(StringBuilder paramStringBuilder, String paramString) {
    Phonenumber.PhoneNumber.CountryCodeSource countryCodeSource;
    if (paramStringBuilder.length() == 0)
      return Phonenumber.PhoneNumber.CountryCodeSource.FROM_DEFAULT_COUNTRY; 
    Matcher matcher = PLUS_CHARS_PATTERN.matcher(paramStringBuilder);
    if (matcher.lookingAt()) {
      paramStringBuilder.delete(0, matcher.end());
      normalize(paramStringBuilder);
      return Phonenumber.PhoneNumber.CountryCodeSource.FROM_NUMBER_WITH_PLUS_SIGN;
    } 
    Pattern pattern = this.regexCache.getPatternForRegex(paramString);
    normalize(paramStringBuilder);
    if (parsePrefixAsIdd(pattern, paramStringBuilder)) {
      countryCodeSource = Phonenumber.PhoneNumber.CountryCodeSource.FROM_NUMBER_WITH_IDD;
    } else {
      countryCodeSource = Phonenumber.PhoneNumber.CountryCodeSource.FROM_DEFAULT_COUNTRY;
    } 
    return countryCodeSource;
  }
  
  boolean maybeStripNationalPrefixAndCarrierCode(StringBuilder paramStringBuilder1, Phonemetadata.PhoneMetadata paramPhoneMetadata, StringBuilder paramStringBuilder2) {
    int i = paramStringBuilder1.length();
    String str = paramPhoneMetadata.getNationalPrefixForParsing();
    if (i != 0 && str.length() != 0) {
      Matcher matcher = this.regexCache.getPatternForRegex(str).matcher(paramStringBuilder1);
      if (matcher.lookingAt()) {
        Phonemetadata.PhoneNumberDesc phoneNumberDesc = paramPhoneMetadata.getGeneralDesc();
        boolean bool = this.matcherApi.matchNationalNumber(paramStringBuilder1, phoneNumberDesc, false);
        int j = matcher.groupCount();
        String str1 = paramPhoneMetadata.getNationalPrefixTransformRule();
        if (str1 == null || str1.length() == 0 || matcher.group(j) == null) {
          if (bool && !this.matcherApi.matchNationalNumber(paramStringBuilder1.substring(matcher.end()), phoneNumberDesc, false))
            return false; 
          if (paramStringBuilder2 != null && j > 0 && matcher.group(j) != null)
            paramStringBuilder2.append(matcher.group(1)); 
          paramStringBuilder1.delete(0, matcher.end());
          return true;
        } 
        StringBuilder stringBuilder = new StringBuilder(paramStringBuilder1);
        stringBuilder.replace(0, i, matcher.replaceFirst(str1));
        if (bool && !this.matcherApi.matchNationalNumber(stringBuilder.toString(), phoneNumberDesc, false))
          return false; 
        if (paramStringBuilder2 != null && j > 1)
          paramStringBuilder2.append(matcher.group(1)); 
        paramStringBuilder1.replace(0, paramStringBuilder1.length(), stringBuilder.toString());
        return true;
      } 
    } 
    return false;
  }
  
  public Phonenumber.PhoneNumber parse(CharSequence paramCharSequence, String paramString) throws NumberParseException {
    Phonenumber.PhoneNumber phoneNumber = new Phonenumber.PhoneNumber();
    parse(paramCharSequence, paramString, phoneNumber);
    return phoneNumber;
  }
  
  public void parse(CharSequence paramCharSequence, String paramString, Phonenumber.PhoneNumber paramPhoneNumber) throws NumberParseException {
    parseHelper(paramCharSequence, paramString, false, true, paramPhoneNumber);
  }
  
  public Phonenumber.PhoneNumber parseAndKeepRawInput(CharSequence paramCharSequence, String paramString) throws NumberParseException {
    Phonenumber.PhoneNumber phoneNumber = new Phonenumber.PhoneNumber();
    parseAndKeepRawInput(paramCharSequence, paramString, phoneNumber);
    return phoneNumber;
  }
  
  public void parseAndKeepRawInput(CharSequence paramCharSequence, String paramString, Phonenumber.PhoneNumber paramPhoneNumber) throws NumberParseException {
    parseHelper(paramCharSequence, paramString, true, true, paramPhoneNumber);
  }
  
  public boolean truncateTooLongNumber(Phonenumber.PhoneNumber paramPhoneNumber) {
    if (isValidNumber(paramPhoneNumber))
      return true; 
    Phonenumber.PhoneNumber phoneNumber = new Phonenumber.PhoneNumber();
    phoneNumber.mergeFrom(paramPhoneNumber);
    long l = paramPhoneNumber.getNationalNumber();
    while (true) {
      long l1 = l / 10L;
      phoneNumber.setNationalNumber(l1);
      if (isPossibleNumberWithReason(phoneNumber) == ValidationResult.TOO_SHORT || l1 == 0L)
        break; 
      l = l1;
      if (isValidNumber(phoneNumber)) {
        paramPhoneNumber.setNationalNumber(l1);
        return true;
      } 
    } 
    return false;
  }
  
  public enum Leniency {
    EXACT_GROUPING, POSSIBLE, STRICT_GROUPING, VALID;
    
    private static final Leniency[] $VALUES;
    
    static {
      null 2 = new null("POSSIBLE", 0);
      POSSIBLE = 2;
      null 1 = new null("VALID", 1);
      VALID = 1;
      null 3 = new null("STRICT_GROUPING", 2);
      STRICT_GROUPING = 3;
      null  = new null("EXACT_GROUPING", 3);
      EXACT_GROUPING = ;
      $VALUES = new Leniency[] { 2, 1, 3,  };
    }
    
    abstract boolean verify(Phonenumber.PhoneNumber param1PhoneNumber, CharSequence param1CharSequence, PhoneNumberUtil param1PhoneNumberUtil, PhoneNumberMatcher param1PhoneNumberMatcher);
  }
  
  enum null {
    boolean verify(Phonenumber.PhoneNumber param1PhoneNumber, CharSequence param1CharSequence, PhoneNumberUtil param1PhoneNumberUtil, PhoneNumberMatcher param1PhoneNumberMatcher) {
      return param1PhoneNumberUtil.isPossibleNumber(param1PhoneNumber);
    }
  }
  
  enum null {
    boolean verify(Phonenumber.PhoneNumber param1PhoneNumber, CharSequence param1CharSequence, PhoneNumberUtil param1PhoneNumberUtil, PhoneNumberMatcher param1PhoneNumberMatcher) {
      return (!param1PhoneNumberUtil.isValidNumber(param1PhoneNumber) || !PhoneNumberMatcher.containsOnlyValidXChars(param1PhoneNumber, param1CharSequence.toString(), param1PhoneNumberUtil)) ? false : PhoneNumberMatcher.isNationalPrefixPresentIfRequired(param1PhoneNumber, param1PhoneNumberUtil);
    }
  }
  
  enum null {
    boolean verify(Phonenumber.PhoneNumber param1PhoneNumber, CharSequence param1CharSequence, PhoneNumberUtil param1PhoneNumberUtil, PhoneNumberMatcher param1PhoneNumberMatcher) {
      String str = param1CharSequence.toString();
      return (!param1PhoneNumberUtil.isValidNumber(param1PhoneNumber) || !PhoneNumberMatcher.containsOnlyValidXChars(param1PhoneNumber, str, param1PhoneNumberUtil) || PhoneNumberMatcher.containsMoreThanOneSlashInNationalNumber(param1PhoneNumber, str) || !PhoneNumberMatcher.isNationalPrefixPresentIfRequired(param1PhoneNumber, param1PhoneNumberUtil)) ? false : param1PhoneNumberMatcher.checkNumberGroupingIsValid(param1PhoneNumber, param1CharSequence, param1PhoneNumberUtil, new PhoneNumberMatcher.NumberGroupingChecker() {
            final PhoneNumberUtil.Leniency.null this$0;
            
            public boolean checkGroups(PhoneNumberUtil param3PhoneNumberUtil, Phonenumber.PhoneNumber param3PhoneNumber, StringBuilder param3StringBuilder, String[] param3ArrayOfString) {
              return PhoneNumberMatcher.allNumberGroupsRemainGrouped(param3PhoneNumberUtil, param3PhoneNumber, param3StringBuilder, param3ArrayOfString);
            }
          });
    }
  }
  
  class null implements PhoneNumberMatcher.NumberGroupingChecker {
    final PhoneNumberUtil.Leniency.null this$0;
    
    public boolean checkGroups(PhoneNumberUtil param1PhoneNumberUtil, Phonenumber.PhoneNumber param1PhoneNumber, StringBuilder param1StringBuilder, String[] param1ArrayOfString) {
      return PhoneNumberMatcher.allNumberGroupsRemainGrouped(param1PhoneNumberUtil, param1PhoneNumber, param1StringBuilder, param1ArrayOfString);
    }
  }
  
  enum null {
    boolean verify(Phonenumber.PhoneNumber param1PhoneNumber, CharSequence param1CharSequence, PhoneNumberUtil param1PhoneNumberUtil, PhoneNumberMatcher param1PhoneNumberMatcher) {
      String str = param1CharSequence.toString();
      return (!param1PhoneNumberUtil.isValidNumber(param1PhoneNumber) || !PhoneNumberMatcher.containsOnlyValidXChars(param1PhoneNumber, str, param1PhoneNumberUtil) || PhoneNumberMatcher.containsMoreThanOneSlashInNationalNumber(param1PhoneNumber, str) || !PhoneNumberMatcher.isNationalPrefixPresentIfRequired(param1PhoneNumber, param1PhoneNumberUtil)) ? false : param1PhoneNumberMatcher.checkNumberGroupingIsValid(param1PhoneNumber, param1CharSequence, param1PhoneNumberUtil, new PhoneNumberMatcher.NumberGroupingChecker() {
            final PhoneNumberUtil.Leniency.null this$0;
            
            public boolean checkGroups(PhoneNumberUtil param3PhoneNumberUtil, Phonenumber.PhoneNumber param3PhoneNumber, StringBuilder param3StringBuilder, String[] param3ArrayOfString) {
              return PhoneNumberMatcher.allNumberGroupsAreExactlyPresent(param3PhoneNumberUtil, param3PhoneNumber, param3StringBuilder, param3ArrayOfString);
            }
          });
    }
  }
  
  class null implements PhoneNumberMatcher.NumberGroupingChecker {
    final PhoneNumberUtil.Leniency.null this$0;
    
    public boolean checkGroups(PhoneNumberUtil param1PhoneNumberUtil, Phonenumber.PhoneNumber param1PhoneNumber, StringBuilder param1StringBuilder, String[] param1ArrayOfString) {
      return PhoneNumberMatcher.allNumberGroupsAreExactlyPresent(param1PhoneNumberUtil, param1PhoneNumber, param1StringBuilder, param1ArrayOfString);
    }
  }
  
  public enum MatchType {
    EXACT_MATCH, NOT_A_NUMBER, NO_MATCH, NSN_MATCH, SHORT_NSN_MATCH;
    
    private static final MatchType[] $VALUES;
    
    static {
      MatchType matchType5 = new MatchType("NOT_A_NUMBER", 0);
      NOT_A_NUMBER = matchType5;
      MatchType matchType2 = new MatchType("NO_MATCH", 1);
      NO_MATCH = matchType2;
      MatchType matchType4 = new MatchType("SHORT_NSN_MATCH", 2);
      SHORT_NSN_MATCH = matchType4;
      MatchType matchType1 = new MatchType("NSN_MATCH", 3);
      NSN_MATCH = matchType1;
      MatchType matchType3 = new MatchType("EXACT_MATCH", 4);
      EXACT_MATCH = matchType3;
      $VALUES = new MatchType[] { matchType5, matchType2, matchType4, matchType1, matchType3 };
    }
  }
  
  public enum PhoneNumberFormat {
    E164, INTERNATIONAL, NATIONAL, RFC3966;
    
    private static final PhoneNumberFormat[] $VALUES;
    
    static {
      PhoneNumberFormat phoneNumberFormat3 = new PhoneNumberFormat("E164", 0);
      E164 = phoneNumberFormat3;
      PhoneNumberFormat phoneNumberFormat1 = new PhoneNumberFormat("INTERNATIONAL", 1);
      INTERNATIONAL = phoneNumberFormat1;
      PhoneNumberFormat phoneNumberFormat4 = new PhoneNumberFormat("NATIONAL", 2);
      NATIONAL = phoneNumberFormat4;
      PhoneNumberFormat phoneNumberFormat2 = new PhoneNumberFormat("RFC3966", 3);
      RFC3966 = phoneNumberFormat2;
      $VALUES = new PhoneNumberFormat[] { phoneNumberFormat3, phoneNumberFormat1, phoneNumberFormat4, phoneNumberFormat2 };
    }
  }
  
  public enum PhoneNumberType {
    FIXED_LINE, FIXED_LINE_OR_MOBILE, MOBILE, PAGER, PERSONAL_NUMBER, PREMIUM_RATE, SHARED_COST, TOLL_FREE, UAN, UNKNOWN, VOICEMAIL, VOIP;
    
    private static final PhoneNumberType[] $VALUES;
    
    static {
      PhoneNumberType phoneNumberType7 = new PhoneNumberType("FIXED_LINE", 0);
      FIXED_LINE = phoneNumberType7;
      PhoneNumberType phoneNumberType11 = new PhoneNumberType("MOBILE", 1);
      MOBILE = phoneNumberType11;
      PhoneNumberType phoneNumberType2 = new PhoneNumberType("FIXED_LINE_OR_MOBILE", 2);
      FIXED_LINE_OR_MOBILE = phoneNumberType2;
      PhoneNumberType phoneNumberType10 = new PhoneNumberType("TOLL_FREE", 3);
      TOLL_FREE = phoneNumberType10;
      PhoneNumberType phoneNumberType5 = new PhoneNumberType("PREMIUM_RATE", 4);
      PREMIUM_RATE = phoneNumberType5;
      PhoneNumberType phoneNumberType12 = new PhoneNumberType("SHARED_COST", 5);
      SHARED_COST = phoneNumberType12;
      PhoneNumberType phoneNumberType1 = new PhoneNumberType("VOIP", 6);
      VOIP = phoneNumberType1;
      PhoneNumberType phoneNumberType6 = new PhoneNumberType("PERSONAL_NUMBER", 7);
      PERSONAL_NUMBER = phoneNumberType6;
      PhoneNumberType phoneNumberType8 = new PhoneNumberType("PAGER", 8);
      PAGER = phoneNumberType8;
      PhoneNumberType phoneNumberType3 = new PhoneNumberType("UAN", 9);
      UAN = phoneNumberType3;
      PhoneNumberType phoneNumberType9 = new PhoneNumberType("VOICEMAIL", 10);
      VOICEMAIL = phoneNumberType9;
      PhoneNumberType phoneNumberType4 = new PhoneNumberType("UNKNOWN", 11);
      UNKNOWN = phoneNumberType4;
      $VALUES = new PhoneNumberType[] { 
          phoneNumberType7, phoneNumberType11, phoneNumberType2, phoneNumberType10, phoneNumberType5, phoneNumberType12, phoneNumberType1, phoneNumberType6, phoneNumberType8, phoneNumberType3, 
          phoneNumberType9, phoneNumberType4 };
    }
  }
  
  public enum ValidationResult {
    INVALID_COUNTRY_CODE, INVALID_LENGTH, IS_POSSIBLE, IS_POSSIBLE_LOCAL_ONLY, TOO_LONG, TOO_SHORT;
    
    private static final ValidationResult[] $VALUES;
    
    static {
      ValidationResult validationResult1 = new ValidationResult("IS_POSSIBLE", 0);
      IS_POSSIBLE = validationResult1;
      ValidationResult validationResult5 = new ValidationResult("IS_POSSIBLE_LOCAL_ONLY", 1);
      IS_POSSIBLE_LOCAL_ONLY = validationResult5;
      ValidationResult validationResult6 = new ValidationResult("INVALID_COUNTRY_CODE", 2);
      INVALID_COUNTRY_CODE = validationResult6;
      ValidationResult validationResult4 = new ValidationResult("TOO_SHORT", 3);
      TOO_SHORT = validationResult4;
      ValidationResult validationResult2 = new ValidationResult("INVALID_LENGTH", 4);
      INVALID_LENGTH = validationResult2;
      ValidationResult validationResult3 = new ValidationResult("TOO_LONG", 5);
      TOO_LONG = validationResult3;
      $VALUES = new ValidationResult[] { validationResult1, validationResult5, validationResult6, validationResult4, validationResult2, validationResult3 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\PhoneNumberUtil.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */