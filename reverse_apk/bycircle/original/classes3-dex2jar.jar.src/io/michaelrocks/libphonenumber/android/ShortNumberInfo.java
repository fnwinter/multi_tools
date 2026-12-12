package io.michaelrocks.libphonenumber.android;

import io.michaelrocks.libphonenumber.android.internal.MatcherApi;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.logging.Level;
import java.util.logging.Logger;

public class ShortNumberInfo {
  private static final Set<String> REGIONS_WHERE_EMERGENCY_NUMBERS_MUST_BE_EXACT;
  
  private static final Logger logger = Logger.getLogger(ShortNumberInfo.class.getName());
  
  private final Map<Integer, List<String>> countryCallingCodeToRegionCodeMap;
  
  private final MatcherApi matcherApi;
  
  private final MetadataSource metadataSource;
  
  static {
    HashSet<String> hashSet = new HashSet();
    REGIONS_WHERE_EMERGENCY_NUMBERS_MUST_BE_EXACT = hashSet;
    hashSet.add("BR");
    hashSet.add("CL");
    hashSet.add("NI");
  }
  
  ShortNumberInfo(MetadataSource paramMetadataSource, MatcherApi paramMatcherApi) {
    this.metadataSource = paramMetadataSource;
    this.matcherApi = paramMatcherApi;
    this.countryCallingCodeToRegionCodeMap = CountryCodeToRegionCodeMap.getCountryCodeToRegionCodeMap();
  }
  
  private static String getNationalSignificantNumber(Phonenumber.PhoneNumber paramPhoneNumber) {
    StringBuilder stringBuilder = new StringBuilder();
    if (paramPhoneNumber.isItalianLeadingZero()) {
      char[] arrayOfChar = new char[paramPhoneNumber.getNumberOfLeadingZeros()];
      Arrays.fill(arrayOfChar, '0');
      stringBuilder.append(new String(arrayOfChar));
    } 
    stringBuilder.append(paramPhoneNumber.getNationalNumber());
    return stringBuilder.toString();
  }
  
  private String getRegionCodeForShortNumberFromRegionList(Phonenumber.PhoneNumber paramPhoneNumber, List<String> paramList) {
    if (paramList.size() == 0)
      return null; 
    if (paramList.size() == 1)
      return paramList.get(0); 
    String str = getNationalSignificantNumber(paramPhoneNumber);
    for (String str1 : paramList) {
      Phonemetadata.PhoneMetadata phoneMetadata = this.metadataSource.getShortNumberMetadataForRegion(str1);
      if (phoneMetadata != null && matchesPossibleNumberAndNationalNumber(str, phoneMetadata.getShortCode()))
        return str1; 
    } 
    return null;
  }
  
  private List<String> getRegionCodesForCountryCode(int paramInt) {
    List<? extends String> list2 = this.countryCallingCodeToRegionCodeMap.get(Integer.valueOf(paramInt));
    List<? extends String> list1 = list2;
    if (list2 == null)
      list1 = new ArrayList(0); 
    return Collections.unmodifiableList(list1);
  }
  
  private boolean matchesEmergencyNumberHelper(CharSequence paramCharSequence, String paramString, boolean paramBoolean) {
    CharSequence charSequence = PhoneNumberUtil.extractPossibleNumber(paramCharSequence);
    boolean bool = PhoneNumberUtil.PLUS_CHARS_PATTERN.matcher(charSequence).lookingAt();
    boolean bool1 = false;
    if (bool)
      return false; 
    Phonemetadata.PhoneMetadata phoneMetadata = this.metadataSource.getShortNumberMetadataForRegion(paramString);
    if (phoneMetadata == null || !phoneMetadata.hasEmergency())
      return false; 
    charSequence = PhoneNumberUtil.normalizeDigitsOnly(charSequence);
    bool = bool1;
    if (paramBoolean) {
      bool = bool1;
      if (!REGIONS_WHERE_EMERGENCY_NUMBERS_MUST_BE_EXACT.contains(paramString))
        bool = true; 
    } 
    return this.matcherApi.matchNationalNumber(charSequence, phoneMetadata.getEmergency(), bool);
  }
  
  private boolean matchesPossibleNumberAndNationalNumber(String paramString, Phonemetadata.PhoneNumberDesc paramPhoneNumberDesc) {
    return (paramPhoneNumberDesc.getPossibleLengthCount() > 0 && !paramPhoneNumberDesc.getPossibleLengthList().contains(Integer.valueOf(paramString.length()))) ? false : this.matcherApi.matchNationalNumber(paramString, paramPhoneNumberDesc, false);
  }
  
  private boolean regionDialingFromMatchesNumber(Phonenumber.PhoneNumber paramPhoneNumber, String paramString) {
    return getRegionCodesForCountryCode(paramPhoneNumber.getCountryCode()).contains(paramString);
  }
  
  public boolean connectsToEmergencyNumber(String paramString1, String paramString2) {
    return matchesEmergencyNumberHelper(paramString1, paramString2, true);
  }
  
  String getExampleShortNumber(String paramString) {
    Phonemetadata.PhoneMetadata phoneMetadata = this.metadataSource.getShortNumberMetadataForRegion(paramString);
    if (phoneMetadata == null)
      return ""; 
    Phonemetadata.PhoneNumberDesc phoneNumberDesc = phoneMetadata.getShortCode();
    return phoneNumberDesc.hasExampleNumber() ? phoneNumberDesc.getExampleNumber() : "";
  }
  
  String getExampleShortNumberForCost(String paramString, ShortNumberCost paramShortNumberCost) {
    Phonemetadata.PhoneNumberDesc phoneNumberDesc;
    Phonemetadata.PhoneMetadata phoneMetadata = this.metadataSource.getShortNumberMetadataForRegion(paramString);
    if (phoneMetadata == null)
      return ""; 
    int i = null.$SwitchMap$io$michaelrocks$libphonenumber$android$ShortNumberInfo$ShortNumberCost[paramShortNumberCost.ordinal()];
    if (i != 1) {
      if (i != 3) {
        if (i != 4) {
          phoneMetadata = null;
        } else {
          phoneNumberDesc = phoneMetadata.getTollFree();
        } 
      } else {
        phoneNumberDesc = phoneNumberDesc.getStandardRate();
      } 
    } else {
      phoneNumberDesc = phoneNumberDesc.getPremiumRate();
    } 
    return (phoneNumberDesc != null && phoneNumberDesc.hasExampleNumber()) ? phoneNumberDesc.getExampleNumber() : "";
  }
  
  public ShortNumberCost getExpectedCost(Phonenumber.PhoneNumber paramPhoneNumber) {
    List<String> list = getRegionCodesForCountryCode(paramPhoneNumber.getCountryCode());
    if (list.size() == 0)
      return ShortNumberCost.UNKNOWN_COST; 
    if (list.size() == 1)
      return getExpectedCostForRegion(paramPhoneNumber, list.get(0)); 
    ShortNumberCost shortNumberCost = ShortNumberCost.TOLL_FREE;
    Iterator<String> iterator = list.iterator();
    while (iterator.hasNext()) {
      ShortNumberCost shortNumberCost1 = getExpectedCostForRegion(paramPhoneNumber, iterator.next());
      int i = null.$SwitchMap$io$michaelrocks$libphonenumber$android$ShortNumberInfo$ShortNumberCost[shortNumberCost1.ordinal()];
      if (i != 1) {
        if (i != 2) {
          if (i != 3) {
            if (i != 4)
              logger.log(Level.SEVERE, "Unrecognised cost for region: " + shortNumberCost1); 
            continue;
          } 
          if (shortNumberCost != ShortNumberCost.UNKNOWN_COST)
            shortNumberCost = ShortNumberCost.STANDARD_RATE; 
          continue;
        } 
        shortNumberCost = ShortNumberCost.UNKNOWN_COST;
        continue;
      } 
      return ShortNumberCost.PREMIUM_RATE;
    } 
    return shortNumberCost;
  }
  
  public ShortNumberCost getExpectedCostForRegion(Phonenumber.PhoneNumber paramPhoneNumber, String paramString) {
    if (!regionDialingFromMatchesNumber(paramPhoneNumber, paramString))
      return ShortNumberCost.UNKNOWN_COST; 
    Phonemetadata.PhoneMetadata phoneMetadata = this.metadataSource.getShortNumberMetadataForRegion(paramString);
    if (phoneMetadata == null)
      return ShortNumberCost.UNKNOWN_COST; 
    String str = getNationalSignificantNumber(paramPhoneNumber);
    return !phoneMetadata.getGeneralDesc().getPossibleLengthList().contains(Integer.valueOf(str.length())) ? ShortNumberCost.UNKNOWN_COST : (matchesPossibleNumberAndNationalNumber(str, phoneMetadata.getPremiumRate()) ? ShortNumberCost.PREMIUM_RATE : (matchesPossibleNumberAndNationalNumber(str, phoneMetadata.getStandardRate()) ? ShortNumberCost.STANDARD_RATE : (matchesPossibleNumberAndNationalNumber(str, phoneMetadata.getTollFree()) ? ShortNumberCost.TOLL_FREE : (isEmergencyNumber(str, paramString) ? ShortNumberCost.TOLL_FREE : ShortNumberCost.UNKNOWN_COST))));
  }
  
  Set<String> getSupportedRegions() {
    return Collections.emptySet();
  }
  
  public boolean isCarrierSpecific(Phonenumber.PhoneNumber paramPhoneNumber) {
    boolean bool;
    String str2 = getRegionCodeForShortNumberFromRegionList(paramPhoneNumber, getRegionCodesForCountryCode(paramPhoneNumber.getCountryCode()));
    String str1 = getNationalSignificantNumber(paramPhoneNumber);
    Phonemetadata.PhoneMetadata phoneMetadata = this.metadataSource.getShortNumberMetadataForRegion(str2);
    if (phoneMetadata != null && matchesPossibleNumberAndNationalNumber(str1, phoneMetadata.getCarrierSpecific())) {
      bool = true;
    } else {
      bool = false;
    } 
    return bool;
  }
  
  public boolean isCarrierSpecificForRegion(Phonenumber.PhoneNumber paramPhoneNumber, String paramString) {
    boolean bool = regionDialingFromMatchesNumber(paramPhoneNumber, paramString);
    boolean bool1 = false;
    if (!bool)
      return false; 
    String str = getNationalSignificantNumber(paramPhoneNumber);
    Phonemetadata.PhoneMetadata phoneMetadata = this.metadataSource.getShortNumberMetadataForRegion(paramString);
    bool = bool1;
    if (phoneMetadata != null) {
      bool = bool1;
      if (matchesPossibleNumberAndNationalNumber(str, phoneMetadata.getCarrierSpecific()))
        bool = true; 
    } 
    return bool;
  }
  
  public boolean isEmergencyNumber(CharSequence paramCharSequence, String paramString) {
    return matchesEmergencyNumberHelper(paramCharSequence, paramString, false);
  }
  
  public boolean isPossibleShortNumber(Phonenumber.PhoneNumber paramPhoneNumber) {
    List<String> list = getRegionCodesForCountryCode(paramPhoneNumber.getCountryCode());
    int i = getNationalSignificantNumber(paramPhoneNumber).length();
    for (String str : list) {
      Phonemetadata.PhoneMetadata phoneMetadata = this.metadataSource.getShortNumberMetadataForRegion(str);
      if (phoneMetadata != null && phoneMetadata.getGeneralDesc().getPossibleLengthList().contains(Integer.valueOf(i)))
        return true; 
    } 
    return false;
  }
  
  public boolean isPossibleShortNumberForRegion(Phonenumber.PhoneNumber paramPhoneNumber, String paramString) {
    if (!regionDialingFromMatchesNumber(paramPhoneNumber, paramString))
      return false; 
    Phonemetadata.PhoneMetadata phoneMetadata = this.metadataSource.getShortNumberMetadataForRegion(paramString);
    if (phoneMetadata == null)
      return false; 
    int i = getNationalSignificantNumber(paramPhoneNumber).length();
    return phoneMetadata.getGeneralDesc().getPossibleLengthList().contains(Integer.valueOf(i));
  }
  
  public boolean isSmsServiceForRegion(Phonenumber.PhoneNumber paramPhoneNumber, String paramString) {
    boolean bool = regionDialingFromMatchesNumber(paramPhoneNumber, paramString);
    boolean bool1 = false;
    if (!bool)
      return false; 
    Phonemetadata.PhoneMetadata phoneMetadata = this.metadataSource.getShortNumberMetadataForRegion(paramString);
    bool = bool1;
    if (phoneMetadata != null) {
      bool = bool1;
      if (matchesPossibleNumberAndNationalNumber(getNationalSignificantNumber(paramPhoneNumber), phoneMetadata.getSmsServices()))
        bool = true; 
    } 
    return bool;
  }
  
  public boolean isValidShortNumber(Phonenumber.PhoneNumber paramPhoneNumber) {
    List<String> list = getRegionCodesForCountryCode(paramPhoneNumber.getCountryCode());
    String str = getRegionCodeForShortNumberFromRegionList(paramPhoneNumber, list);
    return (list.size() > 1 && str != null) ? true : isValidShortNumberForRegion(paramPhoneNumber, str);
  }
  
  public boolean isValidShortNumberForRegion(Phonenumber.PhoneNumber paramPhoneNumber, String paramString) {
    if (!regionDialingFromMatchesNumber(paramPhoneNumber, paramString))
      return false; 
    Phonemetadata.PhoneMetadata phoneMetadata = this.metadataSource.getShortNumberMetadataForRegion(paramString);
    if (phoneMetadata == null)
      return false; 
    String str = getNationalSignificantNumber(paramPhoneNumber);
    return !matchesPossibleNumberAndNationalNumber(str, phoneMetadata.getGeneralDesc()) ? false : matchesPossibleNumberAndNationalNumber(str, phoneMetadata.getShortCode());
  }
  
  public enum ShortNumberCost {
    PREMIUM_RATE, STANDARD_RATE, TOLL_FREE, UNKNOWN_COST;
    
    private static final ShortNumberCost[] $VALUES;
    
    static {
      ShortNumberCost shortNumberCost3 = new ShortNumberCost("TOLL_FREE", 0);
      TOLL_FREE = shortNumberCost3;
      ShortNumberCost shortNumberCost2 = new ShortNumberCost("STANDARD_RATE", 1);
      STANDARD_RATE = shortNumberCost2;
      ShortNumberCost shortNumberCost4 = new ShortNumberCost("PREMIUM_RATE", 2);
      PREMIUM_RATE = shortNumberCost4;
      ShortNumberCost shortNumberCost1 = new ShortNumberCost("UNKNOWN_COST", 3);
      UNKNOWN_COST = shortNumberCost1;
      $VALUES = new ShortNumberCost[] { shortNumberCost3, shortNumberCost2, shortNumberCost4, shortNumberCost1 };
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\ShortNumberInfo.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */