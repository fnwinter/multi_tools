package com.hbb20;

import android.content.Context;
import android.content.res.Resources;
import android.util.Log;
import java.io.IOException;
import java.text.Collator;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import org.xmlpull.v1.XmlPullParser;
import org.xmlpull.v1.XmlPullParserException;
import org.xmlpull.v1.XmlPullParserFactory;

public class CCPCountry implements Comparable<CCPCountry> {
  private static String ANGUILLA_AREA_CODES = "264";
  
  private static String ANTIGUA_AND_BARBUDA_AREA_CODES = "268";
  
  private static String BAHAMAS_AREA_CODES = "242";
  
  private static String BARBADOS_AREA_CODES = "246";
  
  private static String BERMUDA_AREA_CODES = "441";
  
  private static String BRITISH_VIRGIN_ISLANDS_AREA_CODES = "284";
  
  private static String CANADA_AREA_CODES = "204/226/236/249/250/289/306/343/365/403/416/418/431/437/438/450/506/514/519/579/581/587/600/604/613/639/647/705/709/769/778/780/782/807/819/825/867/873/902/905/";
  
  private static String CAYMAN_ISLANDS_AREA_CODES = "345";
  
  static int DEFAULT_FLAG_RES = -99;
  
  private static String DOMINICAN_REPUBLIC_AREA_CODES = "809/829/849";
  
  private static String DOMINICA_AREA_CODES = "767";
  
  private static String GRENADA_AREA_CODES = "473";
  
  private static String ISLE_OF_MAN = "1624";
  
  private static String JAMAICA_AREA_CODES = "876";
  
  private static String MONTSERRAT_AREA_CODES = "664";
  
  private static String PUERTO_RICO_AREA_CODES = "787";
  
  private static String SAINT_KITTS_AND_NEVIS_AREA_CODES = "869";
  
  private static String SAINT_LUCIA_AREA_CODES = "758";
  
  private static String SAINT_VINCENT_AND_THE_GRENADINES_AREA_CODES = "784";
  
  private static String SINT_MAARTEN_AREA_CODES = "721";
  
  static String TAG = "Class Country";
  
  private static String TRINIDAD_AND_TOBAGO_AREA_CODES = "868";
  
  private static String TURKS_AND_CAICOS_ISLANDS_AREA_CODES = "649";
  
  private static String US_VIRGIN_ISLANDS_AREA_CODES = "340";
  
  static String dialogTitle;
  
  static CountryCodePicker.Language loadedLibraryMasterListLanguage;
  
  static List<CCPCountry> loadedLibraryMaterList;
  
  static String noResultFoundAckMessage;
  
  static String searchHintMessage;
  
  String englishName;
  
  int flagResID = DEFAULT_FLAG_RES;
  
  String name;
  
  String nameCode;
  
  String phoneCode;
  
  public CCPCountry() {}
  
  public CCPCountry(String paramString1, String paramString2, String paramString3, int paramInt) {
    this.nameCode = paramString1.toUpperCase(Locale.ROOT);
    this.phoneCode = paramString2;
    this.name = paramString3;
    this.flagResID = paramInt;
  }
  
  private boolean containsQueryWord(String paramString1, String paramString2, String paramString3) {
    if (paramString2 != null && paramString3 != null)
      try {
        return paramString2.toLowerCase(Locale.ROOT).contains(paramString3);
      } catch (Exception exception) {
        Log.w("CCPCountry", paramString1 + ":" + paramString2 + " failed to execute toLowerCase(Locale.ROOT).contains(query) for query:" + paramString3);
      }  
    return false;
  }
  
  static CCPCountry getCountryForCode(Context paramContext, CountryCodePicker.Language paramLanguage, List<CCPCountry> paramList, int paramInt) {
    return getCountryForCode(paramContext, paramLanguage, paramList, paramInt + "");
  }
  
  public static CCPCountry getCountryForCode(Context paramContext, CountryCodePicker.Language paramLanguage, List<CCPCountry> paramList, String paramString) {
    if (paramList != null && !paramList.isEmpty())
      for (CCPCountry cCPCountry : paramList) {
        if (cCPCountry.getPhoneCode().equals(paramString))
          return cCPCountry; 
      }  
    for (CCPCountry cCPCountry : getLibraryMasterCountryList(paramContext, paramLanguage)) {
      if (cCPCountry.getPhoneCode().equals(paramString))
        return cCPCountry; 
    } 
    return null;
  }
  
  static CCPCountry getCountryForCodeFromEnglishList(String paramString) {
    for (CCPCountry cCPCountry : getLibraryMasterCountriesEnglish()) {
      if (cCPCountry.getPhoneCode().equals(paramString))
        return cCPCountry; 
    } 
    return null;
  }
  
  static CCPCountry getCountryForNameCodeFromCustomMasterList(Context paramContext, List<CCPCountry> paramList, CountryCodePicker.Language paramLanguage, String paramString) {
    if (paramList == null || paramList.size() == 0)
      return getCountryForNameCodeFromLibraryMasterList(paramContext, paramLanguage, paramString); 
    for (CCPCountry cCPCountry : paramList) {
      if (cCPCountry.getNameCode().equalsIgnoreCase(paramString))
        return cCPCountry; 
    } 
    return null;
  }
  
  static CCPCountry getCountryForNameCodeFromEnglishList(String paramString) {
    for (CCPCountry cCPCountry : getLibraryMasterCountriesEnglish()) {
      if (cCPCountry.getNameCode().equalsIgnoreCase(paramString))
        return cCPCountry; 
    } 
    return null;
  }
  
  public static CCPCountry getCountryForNameCodeFromLibraryMasterList(Context paramContext, CountryCodePicker.Language paramLanguage, String paramString) {
    for (CCPCountry cCPCountry : getLibraryMasterCountryList(paramContext, paramLanguage)) {
      if (cCPCountry.getNameCode().equalsIgnoreCase(paramString))
        return cCPCountry; 
    } 
    return null;
  }
  
  public static CCPCountry getCountryForNumber(Context paramContext, CountryCodePicker.Language paramLanguage, String paramString) {
    return getCountryForNumber(paramContext, paramLanguage, null, paramString);
  }
  
  static CCPCountry getCountryForNumber(Context paramContext, CountryCodePicker.Language paramLanguage, List<CCPCountry> paramList, String paramString) {
    if (paramString == null)
      return null; 
    String str = paramString.trim();
    if (str.length() != 0) {
      int i = 0;
      if (str.charAt(0) == '+')
        i = 1; 
      for (int j = i; j <= str.length(); j++) {
        String str1 = str.substring(i, j);
        try {
          CCPCountryGroup cCPCountryGroup = CCPCountryGroup.getCountryGroupForPhoneCode(Integer.parseInt(str1));
        } catch (Exception exception) {
          exception = null;
        } 
        if (exception != null) {
          i += str1.length();
          return (str.length() >= ((CCPCountryGroup)exception).areaCodeLength + i) ? exception.getCountryForAreaCode(paramContext, paramLanguage, str.substring(i, ((CCPCountryGroup)exception).areaCodeLength + i)) : getCountryForNameCodeFromLibraryMasterList(paramContext, paramLanguage, ((CCPCountryGroup)exception).defaultNameCode);
        } 
        CCPCountry cCPCountry = getCountryForCode(paramContext, paramLanguage, paramList, str1);
        if (cCPCountry != null)
          return cCPCountry; 
      } 
    } 
    return null;
  }
  
  static List<CCPCountry> getCustomMasterCountryList(Context paramContext, CountryCodePicker paramCountryCodePicker) {
    paramCountryCodePicker.refreshCustomMasterList();
    return (paramCountryCodePicker.customMasterCountriesList != null && paramCountryCodePicker.customMasterCountriesList.size() > 0) ? paramCountryCodePicker.getCustomMasterCountriesList() : getLibraryMasterCountryList(paramContext, paramCountryCodePicker.getLanguageToApply());
  }
  
  public static String getDialogTitle(Context paramContext, CountryCodePicker.Language paramLanguage) {
    CountryCodePicker.Language language = loadedLibraryMasterListLanguage;
    if (language != null && language == paramLanguage) {
      String str = dialogTitle;
      if (str == null || str.length() == 0) {
        loadDataFromXML(paramContext, paramLanguage);
        return dialogTitle;
      } 
      return dialogTitle;
    } 
    loadDataFromXML(paramContext, paramLanguage);
    return dialogTitle;
  }
  
  static String getFlagEmoji(CCPCountry paramCCPCountry) {
    String str = paramCCPCountry.getNameCode().toLowerCase();
    str.hashCode();
    int i = str.hashCode();
    short s = -1;
    switch (i) {
      case 3901:
        if (!str.equals("zw"))
          break; 
        s = 249;
        break;
      case 3891:
        if (!str.equals("zm"))
          break; 
        s = 248;
        break;
      case 3879:
        if (!str.equals("za"))
          break; 
        s = 247;
        break;
      case 3867:
        if (!str.equals("yt"))
          break; 
        s = 246;
        break;
      case 3852:
        if (!str.equals("ye"))
          break; 
        s = 245;
        break;
      case 3827:
        if (!str.equals("xk"))
          break; 
        s = 244;
        break;
      case 3804:
        if (!str.equals("ws"))
          break; 
        s = 243;
        break;
      case 3791:
        if (!str.equals("wf"))
          break; 
        s = 242;
        break;
      case 3775:
        if (!str.equals("vu"))
          break; 
        s = 241;
        break;
      case 3768:
        if (!str.equals("vn"))
          break; 
        s = 240;
        break;
      case 3763:
        if (!str.equals("vi"))
          break; 
        s = 239;
        break;
      case 3761:
        if (!str.equals("vg"))
          break; 
        s = 238;
        break;
      case 3759:
        if (!str.equals("ve"))
          break; 
        s = 237;
        break;
      case 3757:
        if (!str.equals("vc"))
          break; 
        s = 236;
        break;
      case 3755:
        if (!str.equals("va"))
          break; 
        s = 235;
        break;
      case 3749:
        if (!str.equals("uz"))
          break; 
        s = 234;
        break;
      case 3748:
        if (!str.equals("uy"))
          break; 
        s = 233;
        break;
      case 3742:
        if (!str.equals("us"))
          break; 
        s = 232;
        break;
      case 3736:
        if (!str.equals("um"))
          break; 
        s = 231;
        break;
      case 3730:
        if (!str.equals("ug"))
          break; 
        s = 230;
        break;
      case 3724:
        if (!str.equals("ua"))
          break; 
        s = 229;
        break;
      case 3718:
        if (!str.equals("tz"))
          break; 
        s = 228;
        break;
      case 3715:
        if (!str.equals("tw"))
          break; 
        s = 227;
        break;
      case 3714:
        if (!str.equals("tv"))
          break; 
        s = 226;
        break;
      case 3712:
        if (!str.equals("tt"))
          break; 
        s = 225;
        break;
      case 3710:
        if (!str.equals("tr"))
          break; 
        s = 224;
        break;
      case 3707:
        if (!str.equals("to"))
          break; 
        s = 223;
        break;
      case 3706:
        if (!str.equals("tn"))
          break; 
        s = 222;
        break;
      case 3705:
        if (!str.equals("tm"))
          break; 
        s = 221;
        break;
      case 3704:
        if (!str.equals("tl"))
          break; 
        s = 220;
        break;
      case 3703:
        if (!str.equals("tk"))
          break; 
        s = 219;
        break;
      case 3702:
        if (!str.equals("tj"))
          break; 
        s = 218;
        break;
      case 3700:
        if (!str.equals("th"))
          break; 
        s = 217;
        break;
      case 3699:
        if (!str.equals("tg"))
          break; 
        s = 216;
        break;
      case 3698:
        if (!str.equals("tf"))
          break; 
        s = 215;
        break;
      case 3696:
        if (!str.equals("td"))
          break; 
        s = 214;
        break;
      case 3695:
        if (!str.equals("tc"))
          break; 
        s = 213;
        break;
      case 3687:
        if (!str.equals("sz"))
          break; 
        s = 212;
        break;
      case 3686:
        if (!str.equals("sy"))
          break; 
        s = 211;
        break;
      case 3685:
        if (!str.equals("sx"))
          break; 
        s = 210;
        break;
      case 3683:
        if (!str.equals("sv"))
          break; 
        s = 209;
        break;
      case 3681:
        if (!str.equals("st"))
          break; 
        s = 208;
        break;
      case 3680:
        if (!str.equals("ss"))
          break; 
        s = 207;
        break;
      case 3679:
        if (!str.equals("sr"))
          break; 
        s = 206;
        break;
      case 3676:
        if (!str.equals("so"))
          break; 
        s = 205;
        break;
      case 3675:
        if (!str.equals("sn"))
          break; 
        s = 204;
        break;
      case 3674:
        if (!str.equals("sm"))
          break; 
        s = 203;
        break;
      case 3673:
        if (!str.equals("sl"))
          break; 
        s = 202;
        break;
      case 3672:
        if (!str.equals("sk"))
          break; 
        s = 201;
        break;
      case 3671:
        if (!str.equals("sj"))
          break; 
        s = 200;
        break;
      case 3670:
        if (!str.equals("si"))
          break; 
        s = 199;
        break;
      case 3669:
        if (!str.equals("sh"))
          break; 
        s = 198;
        break;
      case 3668:
        if (!str.equals("sg"))
          break; 
        s = 197;
        break;
      case 3666:
        if (!str.equals("se"))
          break; 
        s = 196;
        break;
      case 3665:
        if (!str.equals("sd"))
          break; 
        s = 195;
        break;
      case 3664:
        if (!str.equals("sc"))
          break; 
        s = 194;
        break;
      case 3663:
        if (!str.equals("sb"))
          break; 
        s = 193;
        break;
      case 3662:
        if (!str.equals("sa"))
          break; 
        s = 192;
        break;
      case 3653:
        if (!str.equals("rw"))
          break; 
        s = 191;
        break;
      case 3651:
        if (!str.equals("ru"))
          break; 
        s = 190;
        break;
      case 3649:
        if (!str.equals("rs"))
          break; 
        s = 189;
        break;
      case 3645:
        if (!str.equals("ro"))
          break; 
        s = 188;
        break;
      case 3635:
        if (!str.equals("re"))
          break; 
        s = 187;
        break;
      case 3600:
        if (!str.equals("qa"))
          break; 
        s = 186;
        break;
      case 3593:
        if (!str.equals("py"))
          break; 
        s = 185;
        break;
      case 3591:
        if (!str.equals("pw"))
          break; 
        s = 184;
        break;
      case 3588:
        if (!str.equals("pt"))
          break; 
        s = 183;
        break;
      case 3587:
        if (!str.equals("ps"))
          break; 
        s = 182;
        break;
      case 3586:
        if (!str.equals("pr"))
          break; 
        s = 181;
        break;
      case 3582:
        if (!str.equals("pn"))
          break; 
        s = 180;
        break;
      case 3581:
        if (!str.equals("pm"))
          break; 
        s = 179;
        break;
      case 3580:
        if (!str.equals("pl"))
          break; 
        s = 178;
        break;
      case 3579:
        if (!str.equals("pk"))
          break; 
        s = 177;
        break;
      case 3576:
        if (!str.equals("ph"))
          break; 
        s = 176;
        break;
      case 3575:
        if (!str.equals("pg"))
          break; 
        s = 175;
        break;
      case 3574:
        if (!str.equals("pf"))
          break; 
        s = 174;
        break;
      case 3573:
        if (!str.equals("pe"))
          break; 
        s = 173;
        break;
      case 3569:
        if (!str.equals("pa"))
          break; 
        s = 172;
        break;
      case 3550:
        if (!str.equals("om"))
          break; 
        s = 171;
        break;
      case 3532:
        if (!str.equals("nz"))
          break; 
        s = 170;
        break;
      case 3527:
        if (!str.equals("nu"))
          break; 
        s = 169;
        break;
      case 3524:
        if (!str.equals("nr"))
          break; 
        s = 168;
        break;
      case 3522:
        if (!str.equals("np"))
          break; 
        s = 167;
        break;
      case 3521:
        if (!str.equals("no"))
          break; 
        s = 166;
        break;
      case 3518:
        if (!str.equals("nl"))
          break; 
        s = 165;
        break;
      case 3515:
        if (!str.equals("ni"))
          break; 
        s = 164;
        break;
      case 3513:
        if (!str.equals("ng"))
          break; 
        s = 163;
        break;
      case 3512:
        if (!str.equals("nf"))
          break; 
        s = 162;
        break;
      case 3511:
        if (!str.equals("ne"))
          break; 
        s = 161;
        break;
      case 3509:
        if (!str.equals("nc"))
          break; 
        s = 160;
        break;
      case 3507:
        if (!str.equals("na"))
          break; 
        s = 159;
        break;
      case 3501:
        if (!str.equals("mz"))
          break; 
        s = 158;
        break;
      case 3500:
        if (!str.equals("my"))
          break; 
        s = 157;
        break;
      case 3499:
        if (!str.equals("mx"))
          break; 
        s = 156;
        break;
      case 3498:
        if (!str.equals("mw"))
          break; 
        s = 155;
        break;
      case 3497:
        if (!str.equals("mv"))
          break; 
        s = 154;
        break;
      case 3496:
        if (!str.equals("mu"))
          break; 
        s = 153;
        break;
      case 3495:
        if (!str.equals("mt"))
          break; 
        s = 152;
        break;
      case 3494:
        if (!str.equals("ms"))
          break; 
        s = 151;
        break;
      case 3493:
        if (!str.equals("mr"))
          break; 
        s = 150;
        break;
      case 3492:
        if (!str.equals("mq"))
          break; 
        s = 149;
        break;
      case 3491:
        if (!str.equals("mp"))
          break; 
        s = 148;
        break;
      case 3490:
        if (!str.equals("mo"))
          break; 
        s = 147;
        break;
      case 3489:
        if (!str.equals("mn"))
          break; 
        s = 146;
        break;
      case 3488:
        if (!str.equals("mm"))
          break; 
        s = 145;
        break;
      case 3487:
        if (!str.equals("ml"))
          break; 
        s = 144;
        break;
      case 3486:
        if (!str.equals("mk"))
          break; 
        s = 143;
        break;
      case 3483:
        if (!str.equals("mh"))
          break; 
        s = 142;
        break;
      case 3482:
        if (!str.equals("mg"))
          break; 
        s = 141;
        break;
      case 3481:
        if (!str.equals("mf"))
          break; 
        s = 140;
        break;
      case 3480:
        if (!str.equals("me"))
          break; 
        s = 139;
        break;
      case 3479:
        if (!str.equals("md"))
          break; 
        s = 138;
        break;
      case 3478:
        if (!str.equals("mc"))
          break; 
        s = 137;
        break;
      case 3476:
        if (!str.equals("ma"))
          break; 
        s = 136;
        break;
      case 3469:
        if (!str.equals("ly"))
          break; 
        s = 135;
        break;
      case 3466:
        if (!str.equals("lv"))
          break; 
        s = 134;
        break;
      case 3465:
        if (!str.equals("lu"))
          break; 
        s = 133;
        break;
      case 3464:
        if (!str.equals("lt"))
          break; 
        s = 132;
        break;
      case 3463:
        if (!str.equals("ls"))
          break; 
        s = 131;
        break;
      case 3462:
        if (!str.equals("lr"))
          break; 
        s = 130;
        break;
      case 3455:
        if (!str.equals("lk"))
          break; 
        s = 129;
        break;
      case 3453:
        if (!str.equals("li"))
          break; 
        s = 128;
        break;
      case 3447:
        if (!str.equals("lc"))
          break; 
        s = 127;
        break;
      case 3446:
        if (!str.equals("lb"))
          break; 
        s = 126;
        break;
      case 3445:
        if (!str.equals("la"))
          break; 
        s = 125;
        break;
      case 3439:
        if (!str.equals("kz"))
          break; 
        s = 124;
        break;
      case 3438:
        if (!str.equals("ky"))
          break; 
        s = 123;
        break;
      case 3436:
        if (!str.equals("kw"))
          break; 
        s = 122;
        break;
      case 3431:
        if (!str.equals("kr"))
          break; 
        s = 121;
        break;
      case 3429:
        if (!str.equals("kp"))
          break; 
        s = 120;
        break;
      case 3427:
        if (!str.equals("kn"))
          break; 
        s = 119;
        break;
      case 3426:
        if (!str.equals("km"))
          break; 
        s = 118;
        break;
      case 3422:
        if (!str.equals("ki"))
          break; 
        s = 117;
        break;
      case 3421:
        if (!str.equals("kh"))
          break; 
        s = 116;
        break;
      case 3420:
        if (!str.equals("kg"))
          break; 
        s = 115;
        break;
      case 3418:
        if (!str.equals("ke"))
          break; 
        s = 114;
        break;
      case 3398:
        if (!str.equals("jp"))
          break; 
        s = 113;
        break;
      case 3397:
        if (!str.equals("jo"))
          break; 
        s = 112;
        break;
      case 3395:
        if (!str.equals("jm"))
          break; 
        s = 111;
        break;
      case 3387:
        if (!str.equals("je"))
          break; 
        s = 110;
        break;
      case 3371:
        if (!str.equals("it"))
          break; 
        s = 109;
        break;
      case 3370:
        if (!str.equals("is"))
          break; 
        s = 108;
        break;
      case 3369:
        if (!str.equals("ir"))
          break; 
        s = 107;
        break;
      case 3368:
        if (!str.equals("iq"))
          break; 
        s = 106;
        break;
      case 3366:
        if (!str.equals("io"))
          break; 
        s = 105;
        break;
      case 3365:
        if (!str.equals("in"))
          break; 
        s = 104;
        break;
      case 3364:
        if (!str.equals("im"))
          break; 
        s = 103;
        break;
      case 3363:
        if (!str.equals("il"))
          break; 
        s = 102;
        break;
      case 3356:
        if (!str.equals("ie"))
          break; 
        s = 101;
        break;
      case 3355:
        if (!str.equals("id"))
          break; 
        s = 100;
        break;
      case 3341:
        if (!str.equals("hu"))
          break; 
        s = 99;
        break;
      case 3340:
        if (!str.equals("ht"))
          break; 
        s = 98;
        break;
      case 3338:
        if (!str.equals("hr"))
          break; 
        s = 97;
        break;
      case 3334:
        if (!str.equals("hn"))
          break; 
        s = 96;
        break;
      case 3333:
        if (!str.equals("hm"))
          break; 
        s = 95;
        break;
      case 3331:
        if (!str.equals("hk"))
          break; 
        s = 94;
        break;
      case 3314:
        if (!str.equals("gy"))
          break; 
        s = 93;
        break;
      case 3312:
        if (!str.equals("gw"))
          break; 
        s = 92;
        break;
      case 3310:
        if (!str.equals("gu"))
          break; 
        s = 91;
        break;
      case 3309:
        if (!str.equals("gt"))
          break; 
        s = 90;
        break;
      case 3308:
        if (!str.equals("gs"))
          break; 
        s = 89;
        break;
      case 3307:
        if (!str.equals("gr"))
          break; 
        s = 88;
        break;
      case 3306:
        if (!str.equals("gq"))
          break; 
        s = 87;
        break;
      case 3305:
        if (!str.equals("gp"))
          break; 
        s = 86;
        break;
      case 3303:
        if (!str.equals("gn"))
          break; 
        s = 85;
        break;
      case 3302:
        if (!str.equals("gm"))
          break; 
        s = 84;
        break;
      case 3301:
        if (!str.equals("gl"))
          break; 
        s = 83;
        break;
      case 3298:
        if (!str.equals("gi"))
          break; 
        s = 82;
        break;
      case 3297:
        if (!str.equals("gh"))
          break; 
        s = 81;
        break;
      case 3296:
        if (!str.equals("gg"))
          break; 
        s = 80;
        break;
      case 3295:
        if (!str.equals("gf"))
          break; 
        s = 79;
        break;
      case 3294:
        if (!str.equals("ge"))
          break; 
        s = 78;
        break;
      case 3293:
        if (!str.equals("gd"))
          break; 
        s = 77;
        break;
      case 3291:
        if (!str.equals("gb"))
          break; 
        s = 76;
        break;
      case 3290:
        if (!str.equals("ga"))
          break; 
        s = 75;
        break;
      case 3276:
        if (!str.equals("fr"))
          break; 
        s = 74;
        break;
      case 3273:
        if (!str.equals("fo"))
          break; 
        s = 73;
        break;
      case 3271:
        if (!str.equals("fm"))
          break; 
        s = 72;
        break;
      case 3269:
        if (!str.equals("fk"))
          break; 
        s = 71;
        break;
      case 3268:
        if (!str.equals("fj"))
          break; 
        s = 70;
        break;
      case 3267:
        if (!str.equals("fi"))
          break; 
        s = 69;
        break;
      case 3247:
        if (!str.equals("et"))
          break; 
        s = 68;
        break;
      case 3246:
        if (!str.equals("es"))
          break; 
        s = 67;
        break;
      case 3245:
        if (!str.equals("er"))
          break; 
        s = 66;
        break;
      case 3235:
        if (!str.equals("eh"))
          break; 
        s = 65;
        break;
      case 3234:
        if (!str.equals("eg"))
          break; 
        s = 64;
        break;
      case 3232:
        if (!str.equals("ee"))
          break; 
        s = 63;
        break;
      case 3230:
        if (!str.equals("ec"))
          break; 
        s = 62;
        break;
      case 3222:
        if (!str.equals("dz"))
          break; 
        s = 61;
        break;
      case 3211:
        if (!str.equals("do"))
          break; 
        s = 60;
        break;
      case 3209:
        if (!str.equals("dm"))
          break; 
        s = 59;
        break;
      case 3207:
        if (!str.equals("dk"))
          break; 
        s = 58;
        break;
      case 3206:
        if (!str.equals("dj"))
          break; 
        s = 57;
        break;
      case 3201:
        if (!str.equals("de"))
          break; 
        s = 56;
        break;
      case 3191:
        if (!str.equals("cz"))
          break; 
        s = 55;
        break;
      case 3190:
        if (!str.equals("cy"))
          break; 
        s = 54;
        break;
      case 3189:
        if (!str.equals("cx"))
          break; 
        s = 53;
        break;
      case 3188:
        if (!str.equals("cw"))
          break; 
        s = 52;
        break;
      case 3187:
        if (!str.equals("cv"))
          break; 
        s = 51;
        break;
      case 3186:
        if (!str.equals("cu"))
          break; 
        s = 50;
        break;
      case 3183:
        if (!str.equals("cr"))
          break; 
        s = 49;
        break;
      case 3180:
        if (!str.equals("co"))
          break; 
        s = 48;
        break;
      case 3179:
        if (!str.equals("cn"))
          break; 
        s = 47;
        break;
      case 3178:
        if (!str.equals("cm"))
          break; 
        s = 46;
        break;
      case 3177:
        if (!str.equals("cl"))
          break; 
        s = 45;
        break;
      case 3176:
        if (!str.equals("ck"))
          break; 
        s = 44;
        break;
      case 3174:
        if (!str.equals("ci"))
          break; 
        s = 43;
        break;
      case 3173:
        if (!str.equals("ch"))
          break; 
        s = 42;
        break;
      case 3172:
        if (!str.equals("cg"))
          break; 
        s = 41;
        break;
      case 3171:
        if (!str.equals("cf"))
          break; 
        s = 40;
        break;
      case 3169:
        if (!str.equals("cd"))
          break; 
        s = 39;
        break;
      case 3168:
        if (!str.equals("cc"))
          break; 
        s = 38;
        break;
      case 3166:
        if (!str.equals("ca"))
          break; 
        s = 37;
        break;
      case 3160:
        if (!str.equals("bz"))
          break; 
        s = 36;
        break;
      case 3159:
        if (!str.equals("by"))
          break; 
        s = 35;
        break;
      case 3157:
        if (!str.equals("bw"))
          break; 
        s = 34;
        break;
      case 3156:
        if (!str.equals("bv"))
          break; 
        s = 33;
        break;
      case 3154:
        if (!str.equals("bt"))
          break; 
        s = 32;
        break;
      case 3153:
        if (!str.equals("bs"))
          break; 
        s = 31;
        break;
      case 3152:
        if (!str.equals("br"))
          break; 
        s = 30;
        break;
      case 3151:
        if (!str.equals("bq"))
          break; 
        s = 29;
        break;
      case 3149:
        if (!str.equals("bo"))
          break; 
        s = 28;
        break;
      case 3148:
        if (!str.equals("bn"))
          break; 
        s = 27;
        break;
      case 3147:
        if (!str.equals("bm"))
          break; 
        s = 26;
        break;
      case 3146:
        if (!str.equals("bl"))
          break; 
        s = 25;
        break;
      case 3144:
        if (!str.equals("bj"))
          break; 
        s = 24;
        break;
      case 3143:
        if (!str.equals("bi"))
          break; 
        s = 23;
        break;
      case 3142:
        if (!str.equals("bh"))
          break; 
        s = 22;
        break;
      case 3141:
        if (!str.equals("bg"))
          break; 
        s = 21;
        break;
      case 3140:
        if (!str.equals("bf"))
          break; 
        s = 20;
        break;
      case 3139:
        if (!str.equals("be"))
          break; 
        s = 19;
        break;
      case 3138:
        if (!str.equals("bd"))
          break; 
        s = 18;
        break;
      case 3136:
        if (!str.equals("bb"))
          break; 
        s = 17;
        break;
      case 3135:
        if (!str.equals("ba"))
          break; 
        s = 16;
        break;
      case 3129:
        if (!str.equals("az"))
          break; 
        s = 15;
        break;
      case 3127:
        if (!str.equals("ax"))
          break; 
        s = 14;
        break;
      case 3126:
        if (!str.equals("aw"))
          break; 
        s = 13;
        break;
      case 3124:
        if (!str.equals("au"))
          break; 
        s = 12;
        break;
      case 3123:
        if (!str.equals("at"))
          break; 
        s = 11;
        break;
      case 3122:
        if (!str.equals("as"))
          break; 
        s = 10;
        break;
      case 3121:
        if (!str.equals("ar"))
          break; 
        s = 9;
        break;
      case 3120:
        if (!str.equals("aq"))
          break; 
        s = 8;
        break;
      case 3118:
        if (!str.equals("ao"))
          break; 
        s = 7;
        break;
      case 3116:
        if (!str.equals("am"))
          break; 
        s = 6;
        break;
      case 3115:
        if (!str.equals("al"))
          break; 
        s = 5;
        break;
      case 3112:
        if (!str.equals("ai"))
          break; 
        s = 4;
        break;
      case 3110:
        if (!str.equals("ag"))
          break; 
        s = 3;
        break;
      case 3109:
        if (!str.equals("af"))
          break; 
        s = 2;
        break;
      case 3108:
        if (!str.equals("ae"))
          break; 
        s = 1;
        break;
      case 3107:
        if (!str.equals("ad"))
          break; 
        s = 0;
        break;
    } 
    switch (s) {
      default:
        return " ";
      case 249:
        return "🇿🇼";
      case 248:
        return "🇿🇲";
      case 247:
        return "🇿🇦";
      case 246:
        return "🇾🇹";
      case 245:
        return "🇾🇪";
      case 244:
        return "🇽🇰";
      case 243:
        return "🇼🇸";
      case 242:
        return "🇼🇫";
      case 241:
        return "🇻🇺";
      case 240:
        return "🇻🇳";
      case 239:
        return "🇻🇮";
      case 238:
        return "🇻🇬";
      case 237:
        return "🇻🇪";
      case 236:
        return "🇻🇨";
      case 235:
        return "🇻🇦";
      case 234:
        return "🇺🇿";
      case 233:
        return "🇺🇾";
      case 232:
        return "🇺🇸";
      case 231:
        return "🇺🇲";
      case 230:
        return "🇺🇬";
      case 229:
        return "🇺🇦";
      case 228:
        return "🇹🇿";
      case 227:
        return "🇹🇼";
      case 226:
        return "🇹🇻";
      case 225:
        return "🇹🇹";
      case 224:
        return "🇹🇷";
      case 223:
        return "🇹🇴";
      case 222:
        return "🇹🇳";
      case 221:
        return "🇹🇲";
      case 220:
        return "🇹🇱";
      case 219:
        return "🇹🇰";
      case 218:
        return "🇹🇯";
      case 217:
        return "🇹🇭";
      case 216:
        return "🇹🇬";
      case 215:
        return "🇹🇫";
      case 214:
        return "🇹🇩";
      case 213:
        return "🇹🇨";
      case 212:
        return "🇸🇿";
      case 211:
        return "🇸🇾";
      case 210:
        return "🇸🇽";
      case 209:
        return "🇸🇻";
      case 208:
        return "🇸🇹";
      case 207:
        return "🇸🇸";
      case 206:
        return "🇸🇷";
      case 205:
        return "🇸🇴";
      case 204:
        return "🇸🇳";
      case 203:
        return "🇸🇲";
      case 202:
        return "🇸🇱";
      case 201:
        return "🇸🇰";
      case 200:
        return "🇸🇯";
      case 199:
        return "🇸🇮";
      case 198:
        return "🇸🇭";
      case 197:
        return "🇸🇬";
      case 196:
        return "🇸🇪";
      case 195:
        return "🇸🇩";
      case 194:
        return "🇸🇨";
      case 193:
        return "🇸🇧";
      case 192:
        return "🇸🇦";
      case 191:
        return "🇷🇼";
      case 190:
        return "🇷🇺";
      case 189:
        return "🇷🇸";
      case 188:
        return "🇷🇴";
      case 187:
        return "🇷🇪";
      case 186:
        return "🇶🇦";
      case 185:
        return "🇵🇾";
      case 184:
        return "🇵🇼";
      case 183:
        return "🇵🇹";
      case 182:
        return "🇵🇸";
      case 181:
        return "🇵🇷";
      case 180:
        return "🇵🇳";
      case 179:
        return "🇵🇲";
      case 178:
        return "🇵🇱";
      case 177:
        return "🇵🇰";
      case 176:
        return "🇵🇭";
      case 175:
        return "🇵🇬";
      case 174:
        return "🇵🇫";
      case 173:
        return "🇵🇪";
      case 172:
        return "🇵🇦";
      case 171:
        return "🇴🇲";
      case 170:
        return "🇳🇿";
      case 169:
        return "🇳🇺";
      case 168:
        return "🇳🇷";
      case 167:
        return "🇳🇵";
      case 166:
        return "🇳🇴";
      case 165:
        return "🇳🇱";
      case 164:
        return "🇳🇮";
      case 163:
        return "🇳🇬";
      case 162:
        return "🇳🇫";
      case 161:
        return "🇳🇪";
      case 160:
        return "🇳🇨";
      case 159:
        return "🇳🇦";
      case 158:
        return "🇲🇿";
      case 157:
        return "🇲🇾";
      case 156:
        return "🇲🇽";
      case 155:
        return "🇲🇼";
      case 154:
        return "🇲🇻";
      case 153:
        return "🇲🇺";
      case 152:
        return "🇲🇹";
      case 151:
        return "🇲🇸";
      case 150:
        return "🇲🇷";
      case 149:
        return "🇲🇶";
      case 148:
        return "🇲🇵";
      case 147:
        return "🇲🇴";
      case 146:
        return "🇲🇳";
      case 145:
        return "🇲🇲";
      case 144:
        return "🇲🇱";
      case 143:
        return "🇲🇰";
      case 142:
        return "🇲🇭";
      case 141:
        return "🇲🇬";
      case 140:
        return "🇲🇫";
      case 139:
        return "🇲🇪";
      case 138:
        return "🇲🇩";
      case 137:
        return "🇲🇨";
      case 136:
        return "🇲🇦";
      case 135:
        return "🇱🇾";
      case 134:
        return "🇱🇻";
      case 133:
        return "🇱🇺";
      case 132:
        return "🇱🇹";
      case 131:
        return "🇱🇸";
      case 130:
        return "🇱🇷";
      case 129:
        return "🇱🇰";
      case 128:
        return "🇱🇮";
      case 127:
        return "🇱🇨";
      case 126:
        return "🇱🇧";
      case 125:
        return "🇱🇦";
      case 124:
        return "🇰🇿";
      case 123:
        return "🇰🇾";
      case 122:
        return "🇰🇼";
      case 121:
        return "🇰🇷";
      case 120:
        return "🇰🇵";
      case 119:
        return "🇰🇳";
      case 118:
        return "🇰🇲";
      case 117:
        return "🇰🇮";
      case 116:
        return "🇰🇭";
      case 115:
        return "🇰🇬";
      case 114:
        return "🇰🇪";
      case 113:
        return "🇯🇵";
      case 112:
        return "🇯🇴";
      case 111:
        return "🇯🇲";
      case 110:
        return "🇯🇪";
      case 109:
        return "🇮🇹";
      case 108:
        return "🇮🇸";
      case 107:
        return "🇮🇷";
      case 106:
        return "🇮🇶";
      case 105:
        return "🇮🇴";
      case 104:
        return "🇮🇳";
      case 103:
        return "🇮🇲";
      case 102:
        return "🇮🇱";
      case 101:
        return "🇮🇪";
      case 100:
        return "🇮🇩";
      case 99:
        return "🇭🇺";
      case 98:
        return "🇭🇹";
      case 97:
        return "🇭🇷";
      case 96:
        return "🇭🇳";
      case 95:
        return "🇭🇲";
      case 94:
        return "🇭🇰";
      case 93:
        return "🇬🇾";
      case 92:
        return "🇬🇼";
      case 91:
        return "🇬🇺";
      case 90:
        return "🇬🇹";
      case 89:
        return "🇬🇸";
      case 88:
        return "🇬🇷";
      case 87:
        return "🇬🇶";
      case 86:
        return "🇬🇵";
      case 85:
        return "🇬🇳";
      case 84:
        return "🇬🇲";
      case 83:
        return "🇬🇱";
      case 82:
        return "🇬🇮";
      case 81:
        return "🇬🇭";
      case 80:
        return "🇬🇬";
      case 79:
        return "🇬🇫";
      case 78:
        return "🇬🇪";
      case 77:
        return "🇬🇩";
      case 76:
        return "🇬🇧";
      case 75:
        return "🇬🇦";
      case 74:
        return "🇫🇷";
      case 73:
        return "🇫🇴";
      case 72:
        return "🇫🇲";
      case 71:
        return "🇫🇰";
      case 70:
        return "🇫🇯";
      case 69:
        return "🇫🇮";
      case 68:
        return "🇪🇹";
      case 67:
        return "🇪🇸";
      case 66:
        return "🇪🇷";
      case 65:
        return "🇪🇭";
      case 64:
        return "🇪🇬";
      case 63:
        return "🇪🇪";
      case 62:
        return "🇪🇨";
      case 61:
        return "🇩🇿";
      case 60:
        return "🇩🇴";
      case 59:
        return "🇩🇲";
      case 58:
        return "🇩🇰";
      case 57:
        return "🇩🇯";
      case 56:
        return "🇩🇪";
      case 55:
        return "🇨🇿";
      case 54:
        return "🇨🇾";
      case 53:
        return "🇨🇽";
      case 52:
        return "🇨🇼";
      case 51:
        return "🇨🇻";
      case 50:
        return "🇨🇺";
      case 49:
        return "🇨🇷";
      case 48:
        return "🇨🇴";
      case 47:
        return "🇨🇳";
      case 46:
        return "🇨🇲";
      case 45:
        return "🇨🇱";
      case 44:
        return "🇨🇰";
      case 43:
        return "🇨🇮";
      case 42:
        return "🇨🇭";
      case 41:
        return "🇨🇬";
      case 40:
        return "🇨🇫";
      case 39:
        return "🇨🇩";
      case 38:
        return "🇨🇨";
      case 37:
        return "🇨🇦";
      case 36:
        return "🇧🇿";
      case 35:
        return "🇧🇾";
      case 34:
        return "🇧🇼";
      case 33:
        return "🇧🇻";
      case 32:
        return "🇧🇹";
      case 31:
        return "🇧🇸";
      case 30:
        return "🇧🇷";
      case 29:
        return "🇧🇶";
      case 28:
        return "🇧🇴";
      case 27:
        return "🇧🇳";
      case 26:
        return "🇧🇲";
      case 25:
        return "🇧🇱";
      case 24:
        return "🇧🇯";
      case 23:
        return "🇧🇮";
      case 22:
        return "🇧🇭";
      case 21:
        return "🇧🇬";
      case 20:
        return "🇧🇫";
      case 19:
        return "🇧🇪";
      case 18:
        return "🇧🇩";
      case 17:
        return "🇧🇧";
      case 16:
        return "🇧🇦";
      case 15:
        return "🇦🇿";
      case 14:
        return "🇦🇽";
      case 13:
        return "🇦🇼";
      case 12:
        return "🇦🇺";
      case 11:
        return "🇦🇹";
      case 10:
        return "🇦🇸";
      case 9:
        return "🇦🇷";
      case 8:
        return "🇦🇶";
      case 7:
        return "🇦🇴";
      case 6:
        return "🇦🇲";
      case 5:
        return "🇦🇱";
      case 4:
        return "🇦🇮";
      case 3:
        return "🇦🇬";
      case 2:
        return "🇦🇫";
      case 1:
        return "🇦🇪";
      case 0:
        break;
    } 
    return "🇦🇩";
  }
  
  static int getFlagMasterResID(CCPCountry paramCCPCountry) {
    String str = paramCCPCountry.getNameCode().toLowerCase();
    str.hashCode();
    int i = str.hashCode();
    short s = -1;
    switch (i) {
      case 3901:
        if (!str.equals("zw"))
          break; 
        s = 241;
        break;
      case 3891:
        if (!str.equals("zm"))
          break; 
        s = 240;
        break;
      case 3879:
        if (!str.equals("za"))
          break; 
        s = 239;
        break;
      case 3867:
        if (!str.equals("yt"))
          break; 
        s = 238;
        break;
      case 3852:
        if (!str.equals("ye"))
          break; 
        s = 237;
        break;
      case 3827:
        if (!str.equals("xk"))
          break; 
        s = 236;
        break;
      case 3804:
        if (!str.equals("ws"))
          break; 
        s = 235;
        break;
      case 3791:
        if (!str.equals("wf"))
          break; 
        s = 234;
        break;
      case 3775:
        if (!str.equals("vu"))
          break; 
        s = 233;
        break;
      case 3768:
        if (!str.equals("vn"))
          break; 
        s = 232;
        break;
      case 3763:
        if (!str.equals("vi"))
          break; 
        s = 231;
        break;
      case 3761:
        if (!str.equals("vg"))
          break; 
        s = 230;
        break;
      case 3759:
        if (!str.equals("ve"))
          break; 
        s = 229;
        break;
      case 3757:
        if (!str.equals("vc"))
          break; 
        s = 228;
        break;
      case 3755:
        if (!str.equals("va"))
          break; 
        s = 227;
        break;
      case 3749:
        if (!str.equals("uz"))
          break; 
        s = 226;
        break;
      case 3748:
        if (!str.equals("uy"))
          break; 
        s = 225;
        break;
      case 3742:
        if (!str.equals("us"))
          break; 
        s = 224;
        break;
      case 3730:
        if (!str.equals("ug"))
          break; 
        s = 223;
        break;
      case 3724:
        if (!str.equals("ua"))
          break; 
        s = 222;
        break;
      case 3718:
        if (!str.equals("tz"))
          break; 
        s = 221;
        break;
      case 3715:
        if (!str.equals("tw"))
          break; 
        s = 220;
        break;
      case 3714:
        if (!str.equals("tv"))
          break; 
        s = 219;
        break;
      case 3712:
        if (!str.equals("tt"))
          break; 
        s = 218;
        break;
      case 3710:
        if (!str.equals("tr"))
          break; 
        s = 217;
        break;
      case 3707:
        if (!str.equals("to"))
          break; 
        s = 216;
        break;
      case 3706:
        if (!str.equals("tn"))
          break; 
        s = 215;
        break;
      case 3705:
        if (!str.equals("tm"))
          break; 
        s = 214;
        break;
      case 3704:
        if (!str.equals("tl"))
          break; 
        s = 213;
        break;
      case 3703:
        if (!str.equals("tk"))
          break; 
        s = 212;
        break;
      case 3702:
        if (!str.equals("tj"))
          break; 
        s = 211;
        break;
      case 3700:
        if (!str.equals("th"))
          break; 
        s = 210;
        break;
      case 3699:
        if (!str.equals("tg"))
          break; 
        s = 209;
        break;
      case 3696:
        if (!str.equals("td"))
          break; 
        s = 208;
        break;
      case 3695:
        if (!str.equals("tc"))
          break; 
        s = 207;
        break;
      case 3687:
        if (!str.equals("sz"))
          break; 
        s = 206;
        break;
      case 3686:
        if (!str.equals("sy"))
          break; 
        s = 205;
        break;
      case 3685:
        if (!str.equals("sx"))
          break; 
        s = 204;
        break;
      case 3683:
        if (!str.equals("sv"))
          break; 
        s = 203;
        break;
      case 3681:
        if (!str.equals("st"))
          break; 
        s = 202;
        break;
      case 3680:
        if (!str.equals("ss"))
          break; 
        s = 201;
        break;
      case 3679:
        if (!str.equals("sr"))
          break; 
        s = 200;
        break;
      case 3676:
        if (!str.equals("so"))
          break; 
        s = 199;
        break;
      case 3675:
        if (!str.equals("sn"))
          break; 
        s = 198;
        break;
      case 3674:
        if (!str.equals("sm"))
          break; 
        s = 197;
        break;
      case 3673:
        if (!str.equals("sl"))
          break; 
        s = 196;
        break;
      case 3672:
        if (!str.equals("sk"))
          break; 
        s = 195;
        break;
      case 3670:
        if (!str.equals("si"))
          break; 
        s = 194;
        break;
      case 3669:
        if (!str.equals("sh"))
          break; 
        s = 193;
        break;
      case 3668:
        if (!str.equals("sg"))
          break; 
        s = 192;
        break;
      case 3666:
        if (!str.equals("se"))
          break; 
        s = 191;
        break;
      case 3665:
        if (!str.equals("sd"))
          break; 
        s = 190;
        break;
      case 3664:
        if (!str.equals("sc"))
          break; 
        s = 189;
        break;
      case 3663:
        if (!str.equals("sb"))
          break; 
        s = 188;
        break;
      case 3662:
        if (!str.equals("sa"))
          break; 
        s = 187;
        break;
      case 3653:
        if (!str.equals("rw"))
          break; 
        s = 186;
        break;
      case 3651:
        if (!str.equals("ru"))
          break; 
        s = 185;
        break;
      case 3649:
        if (!str.equals("rs"))
          break; 
        s = 184;
        break;
      case 3645:
        if (!str.equals("ro"))
          break; 
        s = 183;
        break;
      case 3635:
        if (!str.equals("re"))
          break; 
        s = 182;
        break;
      case 3600:
        if (!str.equals("qa"))
          break; 
        s = 181;
        break;
      case 3593:
        if (!str.equals("py"))
          break; 
        s = 180;
        break;
      case 3591:
        if (!str.equals("pw"))
          break; 
        s = 179;
        break;
      case 3588:
        if (!str.equals("pt"))
          break; 
        s = 178;
        break;
      case 3587:
        if (!str.equals("ps"))
          break; 
        s = 177;
        break;
      case 3586:
        if (!str.equals("pr"))
          break; 
        s = 176;
        break;
      case 3582:
        if (!str.equals("pn"))
          break; 
        s = 175;
        break;
      case 3581:
        if (!str.equals("pm"))
          break; 
        s = 174;
        break;
      case 3580:
        if (!str.equals("pl"))
          break; 
        s = 173;
        break;
      case 3579:
        if (!str.equals("pk"))
          break; 
        s = 172;
        break;
      case 3576:
        if (!str.equals("ph"))
          break; 
        s = 171;
        break;
      case 3575:
        if (!str.equals("pg"))
          break; 
        s = 170;
        break;
      case 3574:
        if (!str.equals("pf"))
          break; 
        s = 169;
        break;
      case 3573:
        if (!str.equals("pe"))
          break; 
        s = 168;
        break;
      case 3569:
        if (!str.equals("pa"))
          break; 
        s = 167;
        break;
      case 3550:
        if (!str.equals("om"))
          break; 
        s = 166;
        break;
      case 3532:
        if (!str.equals("nz"))
          break; 
        s = 165;
        break;
      case 3527:
        if (!str.equals("nu"))
          break; 
        s = 164;
        break;
      case 3524:
        if (!str.equals("nr"))
          break; 
        s = 163;
        break;
      case 3522:
        if (!str.equals("np"))
          break; 
        s = 162;
        break;
      case 3521:
        if (!str.equals("no"))
          break; 
        s = 161;
        break;
      case 3518:
        if (!str.equals("nl"))
          break; 
        s = 160;
        break;
      case 3515:
        if (!str.equals("ni"))
          break; 
        s = 159;
        break;
      case 3513:
        if (!str.equals("ng"))
          break; 
        s = 158;
        break;
      case 3512:
        if (!str.equals("nf"))
          break; 
        s = 157;
        break;
      case 3511:
        if (!str.equals("ne"))
          break; 
        s = 156;
        break;
      case 3509:
        if (!str.equals("nc"))
          break; 
        s = 155;
        break;
      case 3507:
        if (!str.equals("na"))
          break; 
        s = 154;
        break;
      case 3501:
        if (!str.equals("mz"))
          break; 
        s = 153;
        break;
      case 3500:
        if (!str.equals("my"))
          break; 
        s = 152;
        break;
      case 3499:
        if (!str.equals("mx"))
          break; 
        s = 151;
        break;
      case 3498:
        if (!str.equals("mw"))
          break; 
        s = 150;
        break;
      case 3497:
        if (!str.equals("mv"))
          break; 
        s = 149;
        break;
      case 3496:
        if (!str.equals("mu"))
          break; 
        s = 148;
        break;
      case 3495:
        if (!str.equals("mt"))
          break; 
        s = 147;
        break;
      case 3494:
        if (!str.equals("ms"))
          break; 
        s = 146;
        break;
      case 3493:
        if (!str.equals("mr"))
          break; 
        s = 145;
        break;
      case 3492:
        if (!str.equals("mq"))
          break; 
        s = 144;
        break;
      case 3491:
        if (!str.equals("mp"))
          break; 
        s = 143;
        break;
      case 3490:
        if (!str.equals("mo"))
          break; 
        s = 142;
        break;
      case 3489:
        if (!str.equals("mn"))
          break; 
        s = 141;
        break;
      case 3488:
        if (!str.equals("mm"))
          break; 
        s = 140;
        break;
      case 3487:
        if (!str.equals("ml"))
          break; 
        s = 139;
        break;
      case 3486:
        if (!str.equals("mk"))
          break; 
        s = 138;
        break;
      case 3483:
        if (!str.equals("mh"))
          break; 
        s = 137;
        break;
      case 3482:
        if (!str.equals("mg"))
          break; 
        s = 136;
        break;
      case 3481:
        if (!str.equals("mf"))
          break; 
        s = 135;
        break;
      case 3480:
        if (!str.equals("me"))
          break; 
        s = 134;
        break;
      case 3479:
        if (!str.equals("md"))
          break; 
        s = 133;
        break;
      case 3478:
        if (!str.equals("mc"))
          break; 
        s = 132;
        break;
      case 3476:
        if (!str.equals("ma"))
          break; 
        s = 131;
        break;
      case 3469:
        if (!str.equals("ly"))
          break; 
        s = 130;
        break;
      case 3466:
        if (!str.equals("lv"))
          break; 
        s = 129;
        break;
      case 3465:
        if (!str.equals("lu"))
          break; 
        s = 128;
        break;
      case 3464:
        if (!str.equals("lt"))
          break; 
        s = 127;
        break;
      case 3463:
        if (!str.equals("ls"))
          break; 
        s = 126;
        break;
      case 3462:
        if (!str.equals("lr"))
          break; 
        s = 125;
        break;
      case 3455:
        if (!str.equals("lk"))
          break; 
        s = 124;
        break;
      case 3453:
        if (!str.equals("li"))
          break; 
        s = 123;
        break;
      case 3447:
        if (!str.equals("lc"))
          break; 
        s = 122;
        break;
      case 3446:
        if (!str.equals("lb"))
          break; 
        s = 121;
        break;
      case 3445:
        if (!str.equals("la"))
          break; 
        s = 120;
        break;
      case 3439:
        if (!str.equals("kz"))
          break; 
        s = 119;
        break;
      case 3438:
        if (!str.equals("ky"))
          break; 
        s = 118;
        break;
      case 3436:
        if (!str.equals("kw"))
          break; 
        s = 117;
        break;
      case 3431:
        if (!str.equals("kr"))
          break; 
        s = 116;
        break;
      case 3429:
        if (!str.equals("kp"))
          break; 
        s = 115;
        break;
      case 3427:
        if (!str.equals("kn"))
          break; 
        s = 114;
        break;
      case 3426:
        if (!str.equals("km"))
          break; 
        s = 113;
        break;
      case 3422:
        if (!str.equals("ki"))
          break; 
        s = 112;
        break;
      case 3421:
        if (!str.equals("kh"))
          break; 
        s = 111;
        break;
      case 3420:
        if (!str.equals("kg"))
          break; 
        s = 110;
        break;
      case 3418:
        if (!str.equals("ke"))
          break; 
        s = 109;
        break;
      case 3398:
        if (!str.equals("jp"))
          break; 
        s = 108;
        break;
      case 3397:
        if (!str.equals("jo"))
          break; 
        s = 107;
        break;
      case 3395:
        if (!str.equals("jm"))
          break; 
        s = 106;
        break;
      case 3387:
        if (!str.equals("je"))
          break; 
        s = 105;
        break;
      case 3371:
        if (!str.equals("it"))
          break; 
        s = 104;
        break;
      case 3370:
        if (!str.equals("is"))
          break; 
        s = 103;
        break;
      case 3369:
        if (!str.equals("ir"))
          break; 
        s = 102;
        break;
      case 3368:
        if (!str.equals("iq"))
          break; 
        s = 101;
        break;
      case 3366:
        if (!str.equals("io"))
          break; 
        s = 100;
        break;
      case 3365:
        if (!str.equals("in"))
          break; 
        s = 99;
        break;
      case 3364:
        if (!str.equals("im"))
          break; 
        s = 98;
        break;
      case 3363:
        if (!str.equals("il"))
          break; 
        s = 97;
        break;
      case 3356:
        if (!str.equals("ie"))
          break; 
        s = 96;
        break;
      case 3355:
        if (!str.equals("id"))
          break; 
        s = 95;
        break;
      case 3341:
        if (!str.equals("hu"))
          break; 
        s = 94;
        break;
      case 3340:
        if (!str.equals("ht"))
          break; 
        s = 93;
        break;
      case 3338:
        if (!str.equals("hr"))
          break; 
        s = 92;
        break;
      case 3334:
        if (!str.equals("hn"))
          break; 
        s = 91;
        break;
      case 3331:
        if (!str.equals("hk"))
          break; 
        s = 90;
        break;
      case 3314:
        if (!str.equals("gy"))
          break; 
        s = 89;
        break;
      case 3312:
        if (!str.equals("gw"))
          break; 
        s = 88;
        break;
      case 3310:
        if (!str.equals("gu"))
          break; 
        s = 87;
        break;
      case 3309:
        if (!str.equals("gt"))
          break; 
        s = 86;
        break;
      case 3307:
        if (!str.equals("gr"))
          break; 
        s = 85;
        break;
      case 3306:
        if (!str.equals("gq"))
          break; 
        s = 84;
        break;
      case 3305:
        if (!str.equals("gp"))
          break; 
        s = 83;
        break;
      case 3303:
        if (!str.equals("gn"))
          break; 
        s = 82;
        break;
      case 3302:
        if (!str.equals("gm"))
          break; 
        s = 81;
        break;
      case 3301:
        if (!str.equals("gl"))
          break; 
        s = 80;
        break;
      case 3298:
        if (!str.equals("gi"))
          break; 
        s = 79;
        break;
      case 3297:
        if (!str.equals("gh"))
          break; 
        s = 78;
        break;
      case 3296:
        if (!str.equals("gg"))
          break; 
        s = 77;
        break;
      case 3295:
        if (!str.equals("gf"))
          break; 
        s = 76;
        break;
      case 3294:
        if (!str.equals("ge"))
          break; 
        s = 75;
        break;
      case 3293:
        if (!str.equals("gd"))
          break; 
        s = 74;
        break;
      case 3291:
        if (!str.equals("gb"))
          break; 
        s = 73;
        break;
      case 3290:
        if (!str.equals("ga"))
          break; 
        s = 72;
        break;
      case 3276:
        if (!str.equals("fr"))
          break; 
        s = 71;
        break;
      case 3273:
        if (!str.equals("fo"))
          break; 
        s = 70;
        break;
      case 3271:
        if (!str.equals("fm"))
          break; 
        s = 69;
        break;
      case 3269:
        if (!str.equals("fk"))
          break; 
        s = 68;
        break;
      case 3268:
        if (!str.equals("fj"))
          break; 
        s = 67;
        break;
      case 3267:
        if (!str.equals("fi"))
          break; 
        s = 66;
        break;
      case 3247:
        if (!str.equals("et"))
          break; 
        s = 65;
        break;
      case 3246:
        if (!str.equals("es"))
          break; 
        s = 64;
        break;
      case 3245:
        if (!str.equals("er"))
          break; 
        s = 63;
        break;
      case 3234:
        if (!str.equals("eg"))
          break; 
        s = 62;
        break;
      case 3232:
        if (!str.equals("ee"))
          break; 
        s = 61;
        break;
      case 3230:
        if (!str.equals("ec"))
          break; 
        s = 60;
        break;
      case 3222:
        if (!str.equals("dz"))
          break; 
        s = 59;
        break;
      case 3211:
        if (!str.equals("do"))
          break; 
        s = 58;
        break;
      case 3209:
        if (!str.equals("dm"))
          break; 
        s = 57;
        break;
      case 3207:
        if (!str.equals("dk"))
          break; 
        s = 56;
        break;
      case 3206:
        if (!str.equals("dj"))
          break; 
        s = 55;
        break;
      case 3201:
        if (!str.equals("de"))
          break; 
        s = 54;
        break;
      case 3191:
        if (!str.equals("cz"))
          break; 
        s = 53;
        break;
      case 3190:
        if (!str.equals("cy"))
          break; 
        s = 52;
        break;
      case 3189:
        if (!str.equals("cx"))
          break; 
        s = 51;
        break;
      case 3188:
        if (!str.equals("cw"))
          break; 
        s = 50;
        break;
      case 3187:
        if (!str.equals("cv"))
          break; 
        s = 49;
        break;
      case 3186:
        if (!str.equals("cu"))
          break; 
        s = 48;
        break;
      case 3183:
        if (!str.equals("cr"))
          break; 
        s = 47;
        break;
      case 3180:
        if (!str.equals("co"))
          break; 
        s = 46;
        break;
      case 3179:
        if (!str.equals("cn"))
          break; 
        s = 45;
        break;
      case 3178:
        if (!str.equals("cm"))
          break; 
        s = 44;
        break;
      case 3177:
        if (!str.equals("cl"))
          break; 
        s = 43;
        break;
      case 3176:
        if (!str.equals("ck"))
          break; 
        s = 42;
        break;
      case 3174:
        if (!str.equals("ci"))
          break; 
        s = 41;
        break;
      case 3173:
        if (!str.equals("ch"))
          break; 
        s = 40;
        break;
      case 3172:
        if (!str.equals("cg"))
          break; 
        s = 39;
        break;
      case 3171:
        if (!str.equals("cf"))
          break; 
        s = 38;
        break;
      case 3169:
        if (!str.equals("cd"))
          break; 
        s = 37;
        break;
      case 3168:
        if (!str.equals("cc"))
          break; 
        s = 36;
        break;
      case 3166:
        if (!str.equals("ca"))
          break; 
        s = 35;
        break;
      case 3160:
        if (!str.equals("bz"))
          break; 
        s = 34;
        break;
      case 3159:
        if (!str.equals("by"))
          break; 
        s = 33;
        break;
      case 3157:
        if (!str.equals("bw"))
          break; 
        s = 32;
        break;
      case 3154:
        if (!str.equals("bt"))
          break; 
        s = 31;
        break;
      case 3153:
        if (!str.equals("bs"))
          break; 
        s = 30;
        break;
      case 3152:
        if (!str.equals("br"))
          break; 
        s = 29;
        break;
      case 3149:
        if (!str.equals("bo"))
          break; 
        s = 28;
        break;
      case 3148:
        if (!str.equals("bn"))
          break; 
        s = 27;
        break;
      case 3147:
        if (!str.equals("bm"))
          break; 
        s = 26;
        break;
      case 3146:
        if (!str.equals("bl"))
          break; 
        s = 25;
        break;
      case 3144:
        if (!str.equals("bj"))
          break; 
        s = 24;
        break;
      case 3143:
        if (!str.equals("bi"))
          break; 
        s = 23;
        break;
      case 3142:
        if (!str.equals("bh"))
          break; 
        s = 22;
        break;
      case 3141:
        if (!str.equals("bg"))
          break; 
        s = 21;
        break;
      case 3140:
        if (!str.equals("bf"))
          break; 
        s = 20;
        break;
      case 3139:
        if (!str.equals("be"))
          break; 
        s = 19;
        break;
      case 3138:
        if (!str.equals("bd"))
          break; 
        s = 18;
        break;
      case 3136:
        if (!str.equals("bb"))
          break; 
        s = 17;
        break;
      case 3135:
        if (!str.equals("ba"))
          break; 
        s = 16;
        break;
      case 3129:
        if (!str.equals("az"))
          break; 
        s = 15;
        break;
      case 3127:
        if (!str.equals("ax"))
          break; 
        s = 14;
        break;
      case 3126:
        if (!str.equals("aw"))
          break; 
        s = 13;
        break;
      case 3124:
        if (!str.equals("au"))
          break; 
        s = 12;
        break;
      case 3123:
        if (!str.equals("at"))
          break; 
        s = 11;
        break;
      case 3122:
        if (!str.equals("as"))
          break; 
        s = 10;
        break;
      case 3121:
        if (!str.equals("ar"))
          break; 
        s = 9;
        break;
      case 3120:
        if (!str.equals("aq"))
          break; 
        s = 8;
        break;
      case 3118:
        if (!str.equals("ao"))
          break; 
        s = 7;
        break;
      case 3116:
        if (!str.equals("am"))
          break; 
        s = 6;
        break;
      case 3115:
        if (!str.equals("al"))
          break; 
        s = 5;
        break;
      case 3112:
        if (!str.equals("ai"))
          break; 
        s = 4;
        break;
      case 3110:
        if (!str.equals("ag"))
          break; 
        s = 3;
        break;
      case 3109:
        if (!str.equals("af"))
          break; 
        s = 2;
        break;
      case 3108:
        if (!str.equals("ae"))
          break; 
        s = 1;
        break;
      case 3107:
        if (!str.equals("ad"))
          break; 
        s = 0;
        break;
    } 
    switch (s) {
      default:
        return R.drawable.flag_transparent;
      case 241:
        return R.drawable.flag_zimbabwe;
      case 240:
        return R.drawable.flag_zambia;
      case 239:
        return R.drawable.flag_south_africa;
      case 238:
        return R.drawable.flag_martinique;
      case 237:
        return R.drawable.flag_yemen;
      case 236:
        return R.drawable.flag_kosovo;
      case 235:
        return R.drawable.flag_samoa;
      case 234:
        return R.drawable.flag_wallis_and_futuna;
      case 233:
        return R.drawable.flag_vanuatu;
      case 232:
        return R.drawable.flag_vietnam;
      case 231:
        return R.drawable.flag_us_virgin_islands;
      case 230:
        return R.drawable.flag_british_virgin_islands;
      case 229:
        return R.drawable.flag_venezuela;
      case 228:
        return R.drawable.flag_saint_vicent_and_the_grenadines;
      case 227:
        return R.drawable.flag_vatican_city;
      case 226:
        return R.drawable.flag_uzbekistan;
      case 225:
        return R.drawable.flag_uruguay;
      case 224:
        return R.drawable.flag_united_states_of_america;
      case 223:
        return R.drawable.flag_uganda;
      case 222:
        return R.drawable.flag_ukraine;
      case 221:
        return R.drawable.flag_tanzania;
      case 220:
        return R.drawable.flag_taiwan;
      case 219:
        return R.drawable.flag_tuvalu;
      case 218:
        return R.drawable.flag_trinidad_and_tobago;
      case 217:
        return R.drawable.flag_turkey;
      case 216:
        return R.drawable.flag_tonga;
      case 215:
        return R.drawable.flag_tunisia;
      case 214:
        return R.drawable.flag_turkmenistan;
      case 213:
        return R.drawable.flag_timor_leste;
      case 212:
        return R.drawable.flag_tokelau;
      case 211:
        return R.drawable.flag_tajikistan;
      case 210:
        return R.drawable.flag_thailand;
      case 209:
        return R.drawable.flag_togo;
      case 208:
        return R.drawable.flag_chad;
      case 207:
        return R.drawable.flag_turks_and_caicos_islands;
      case 206:
        return R.drawable.flag_swaziland;
      case 205:
        return R.drawable.flag_syria;
      case 204:
        return R.drawable.flag_sint_maarten;
      case 203:
        return R.drawable.flag_el_salvador;
      case 202:
        return R.drawable.flag_sao_tome_and_principe;
      case 201:
        return R.drawable.flag_south_sudan;
      case 200:
        return R.drawable.flag_suriname;
      case 199:
        return R.drawable.flag_somalia;
      case 198:
        return R.drawable.flag_senegal;
      case 197:
        return R.drawable.flag_san_marino;
      case 196:
        return R.drawable.flag_sierra_leone;
      case 195:
        return R.drawable.flag_slovakia;
      case 194:
        return R.drawable.flag_slovenia;
      case 193:
        return R.drawable.flag_saint_helena;
      case 192:
        return R.drawable.flag_singapore;
      case 191:
        return R.drawable.flag_sweden;
      case 190:
        return R.drawable.flag_sudan;
      case 189:
        return R.drawable.flag_seychelles;
      case 188:
        return R.drawable.flag_soloman_islands;
      case 187:
        return R.drawable.flag_saudi_arabia;
      case 186:
        return R.drawable.flag_rwanda;
      case 185:
        return R.drawable.flag_russian_federation;
      case 184:
        return R.drawable.flag_serbia;
      case 183:
        return R.drawable.flag_romania;
      case 182:
        return R.drawable.flag_martinique;
      case 181:
        return R.drawable.flag_qatar;
      case 180:
        return R.drawable.flag_paraguay;
      case 179:
        return R.drawable.flag_palau;
      case 178:
        return R.drawable.flag_portugal;
      case 177:
        return R.drawable.flag_palestine;
      case 176:
        return R.drawable.flag_puerto_rico;
      case 175:
        return R.drawable.flag_pitcairn_islands;
      case 174:
        return R.drawable.flag_saint_pierre;
      case 173:
        return R.drawable.flag_poland;
      case 172:
        return R.drawable.flag_pakistan;
      case 171:
        return R.drawable.flag_philippines;
      case 170:
        return R.drawable.flag_papua_new_guinea;
      case 169:
        return R.drawable.flag_french_polynesia;
      case 168:
        return R.drawable.flag_peru;
      case 167:
        return R.drawable.flag_panama;
      case 166:
        return R.drawable.flag_oman;
      case 165:
        return R.drawable.flag_new_zealand;
      case 164:
        return R.drawable.flag_niue;
      case 163:
        return R.drawable.flag_nauru;
      case 162:
        return R.drawable.flag_nepal;
      case 161:
        return R.drawable.flag_norway;
      case 160:
        return R.drawable.flag_netherlands;
      case 159:
        return R.drawable.flag_nicaragua;
      case 158:
        return R.drawable.flag_nigeria;
      case 157:
        return R.drawable.flag_norfolk_island;
      case 156:
        return R.drawable.flag_niger;
      case 155:
        return R.drawable.flag_new_caledonia;
      case 154:
        return R.drawable.flag_namibia;
      case 153:
        return R.drawable.flag_mozambique;
      case 152:
        return R.drawable.flag_malaysia;
      case 151:
        return R.drawable.flag_mexico;
      case 150:
        return R.drawable.flag_malawi;
      case 149:
        return R.drawable.flag_maldives;
      case 148:
        return R.drawable.flag_mauritius;
      case 147:
        return R.drawable.flag_malta;
      case 146:
        return R.drawable.flag_montserrat;
      case 145:
        return R.drawable.flag_mauritania;
      case 144:
        return R.drawable.flag_martinique;
      case 143:
        return R.drawable.flag_northern_mariana_islands;
      case 142:
        return R.drawable.flag_macao;
      case 141:
        return R.drawable.flag_mongolia;
      case 140:
        return R.drawable.flag_myanmar;
      case 139:
        return R.drawable.flag_mali;
      case 138:
        return R.drawable.flag_macedonia;
      case 137:
        return R.drawable.flag_marshall_islands;
      case 136:
        return R.drawable.flag_madagascar;
      case 135:
        return R.drawable.flag_saint_martin;
      case 134:
        return R.drawable.flag_of_montenegro;
      case 133:
        return R.drawable.flag_moldova;
      case 132:
        return R.drawable.flag_monaco;
      case 131:
        return R.drawable.flag_morocco;
      case 130:
        return R.drawable.flag_libya;
      case 129:
        return R.drawable.flag_latvia;
      case 128:
        return R.drawable.flag_luxembourg;
      case 127:
        return R.drawable.flag_lithuania;
      case 126:
        return R.drawable.flag_lesotho;
      case 125:
        return R.drawable.flag_liberia;
      case 124:
        return R.drawable.flag_sri_lanka;
      case 123:
        return R.drawable.flag_liechtenstein;
      case 122:
        return R.drawable.flag_saint_lucia;
      case 121:
        return R.drawable.flag_lebanon;
      case 120:
        return R.drawable.flag_laos;
      case 119:
        return R.drawable.flag_kazakhstan;
      case 118:
        return R.drawable.flag_cayman_islands;
      case 117:
        return R.drawable.flag_kuwait;
      case 116:
        return R.drawable.flag_south_korea;
      case 115:
        return R.drawable.flag_north_korea;
      case 114:
        return R.drawable.flag_saint_kitts_and_nevis;
      case 113:
        return R.drawable.flag_comoros;
      case 112:
        return R.drawable.flag_kiribati;
      case 111:
        return R.drawable.flag_cambodia;
      case 110:
        return R.drawable.flag_kyrgyzstan;
      case 109:
        return R.drawable.flag_kenya;
      case 108:
        return R.drawable.flag_japan;
      case 107:
        return R.drawable.flag_jordan;
      case 106:
        return R.drawable.flag_jamaica;
      case 105:
        return R.drawable.flag_jersey;
      case 104:
        return R.drawable.flag_italy;
      case 103:
        return R.drawable.flag_iceland;
      case 102:
        return R.drawable.flag_iran;
      case 101:
        return R.drawable.flag_iraq_new;
      case 100:
        return R.drawable.flag_british_indian_ocean_territory;
      case 99:
        return R.drawable.flag_india;
      case 98:
        return R.drawable.flag_isleof_man;
      case 97:
        return R.drawable.flag_israel;
      case 96:
        return R.drawable.flag_ireland;
      case 95:
        return R.drawable.flag_indonesia;
      case 94:
        return R.drawable.flag_hungary;
      case 93:
        return R.drawable.flag_haiti;
      case 92:
        return R.drawable.flag_croatia;
      case 91:
        return R.drawable.flag_honduras;
      case 90:
        return R.drawable.flag_hong_kong;
      case 89:
        return R.drawable.flag_guyana;
      case 88:
        return R.drawable.flag_guinea_bissau;
      case 87:
        return R.drawable.flag_guam;
      case 86:
        return R.drawable.flag_guatemala;
      case 85:
        return R.drawable.flag_greece;
      case 84:
        return R.drawable.flag_equatorial_guinea;
      case 83:
        return R.drawable.flag_guadeloupe;
      case 82:
        return R.drawable.flag_guinea;
      case 81:
        return R.drawable.flag_gambia;
      case 80:
        return R.drawable.flag_greenland;
      case 79:
        return R.drawable.flag_gibraltar;
      case 78:
        return R.drawable.flag_ghana;
      case 77:
        return R.drawable.flag_guernsey;
      case 76:
        return R.drawable.flag_guyane;
      case 75:
        return R.drawable.flag_georgia;
      case 74:
        return R.drawable.flag_grenada;
      case 73:
        return R.drawable.flag_united_kingdom;
      case 72:
        return R.drawable.flag_gabon;
      case 71:
        return R.drawable.flag_france;
      case 70:
        return R.drawable.flag_faroe_islands;
      case 69:
        return R.drawable.flag_micronesia;
      case 68:
        return R.drawable.flag_falkland_islands;
      case 67:
        return R.drawable.flag_fiji;
      case 66:
        return R.drawable.flag_finland;
      case 65:
        return R.drawable.flag_ethiopia;
      case 64:
        return R.drawable.flag_spain;
      case 63:
        return R.drawable.flag_eritrea;
      case 62:
        return R.drawable.flag_egypt;
      case 61:
        return R.drawable.flag_estonia;
      case 60:
        return R.drawable.flag_ecuador;
      case 59:
        return R.drawable.flag_algeria;
      case 58:
        return R.drawable.flag_dominican_republic;
      case 57:
        return R.drawable.flag_dominica;
      case 56:
        return R.drawable.flag_denmark;
      case 55:
        return R.drawable.flag_djibouti;
      case 54:
        return R.drawable.flag_germany;
      case 53:
        return R.drawable.flag_czech_republic;
      case 52:
        return R.drawable.flag_cyprus;
      case 51:
        return R.drawable.flag_christmas_island;
      case 50:
        return R.drawable.flag_curacao;
      case 49:
        return R.drawable.flag_cape_verde;
      case 48:
        return R.drawable.flag_cuba;
      case 47:
        return R.drawable.flag_costa_rica;
      case 46:
        return R.drawable.flag_colombia;
      case 45:
        return R.drawable.flag_china;
      case 44:
        return R.drawable.flag_cameroon;
      case 43:
        return R.drawable.flag_chile;
      case 42:
        return R.drawable.flag_cook_islands;
      case 41:
        return R.drawable.flag_cote_divoire;
      case 40:
        return R.drawable.flag_switzerland;
      case 39:
        return R.drawable.flag_republic_of_the_congo;
      case 38:
        return R.drawable.flag_central_african_republic;
      case 37:
        return R.drawable.flag_democratic_republic_of_the_congo;
      case 36:
        return R.drawable.flag_cocos;
      case 35:
        return R.drawable.flag_canada;
      case 34:
        return R.drawable.flag_belize;
      case 33:
        return R.drawable.flag_belarus;
      case 32:
        return R.drawable.flag_botswana;
      case 31:
        return R.drawable.flag_bhutan;
      case 30:
        return R.drawable.flag_bahamas;
      case 29:
        return R.drawable.flag_brazil;
      case 28:
        return R.drawable.flag_bolivia;
      case 27:
        return R.drawable.flag_brunei;
      case 26:
        return R.drawable.flag_bermuda;
      case 25:
        return R.drawable.flag_saint_barthelemy;
      case 24:
        return R.drawable.flag_benin;
      case 23:
        return R.drawable.flag_burundi;
      case 22:
        return R.drawable.flag_bahrain;
      case 21:
        return R.drawable.flag_bulgaria;
      case 20:
        return R.drawable.flag_burkina_faso;
      case 19:
        return R.drawable.flag_belgium;
      case 18:
        return R.drawable.flag_bangladesh;
      case 17:
        return R.drawable.flag_barbados;
      case 16:
        return R.drawable.flag_bosnia;
      case 15:
        return R.drawable.flag_azerbaijan;
      case 14:
        return R.drawable.flag_aland;
      case 13:
        return R.drawable.flag_aruba;
      case 12:
        return R.drawable.flag_australia;
      case 11:
        return R.drawable.flag_austria;
      case 10:
        return R.drawable.flag_american_samoa;
      case 9:
        return R.drawable.flag_argentina;
      case 8:
        return R.drawable.flag_antarctica;
      case 7:
        return R.drawable.flag_angola;
      case 6:
        return R.drawable.flag_armenia;
      case 5:
        return R.drawable.flag_albania;
      case 4:
        return R.drawable.flag_anguilla;
      case 3:
        return R.drawable.flag_antigua_and_barbuda;
      case 2:
        return R.drawable.flag_afghanistan;
      case 1:
        return R.drawable.flag_uae;
      case 0:
        break;
    } 
    return R.drawable.flag_andorra;
  }
  
  public static List<CCPCountry> getLibraryMasterCountriesEnglish() {
    ArrayList<CCPCountry> arrayList = new ArrayList();
    arrayList.add(new CCPCountry("ad", "376", "Andorra", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ae", "971", "United Arab Emirates (UAE)", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("af", "93", "Afghanistan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ag", "1", "Antigua and Barbuda", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ai", "1", "Anguilla", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("al", "355", "Albania", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("am", "374", "Armenia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ao", "244", "Angola", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("aq", "672", "Antarctica", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ar", "54", "Argentina", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("as", "1", "American Samoa", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("at", "43", "Austria", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("au", "61", "Australia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("aw", "297", "Aruba", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ax", "358", "Åland Islands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("az", "994", "Azerbaijan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ba", "387", "Bosnia And Herzegovina", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bb", "1", "Barbados", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bd", "880", "Bangladesh", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("be", "32", "Belgium", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bf", "226", "Burkina Faso", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bg", "359", "Bulgaria", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bh", "973", "Bahrain", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bi", "257", "Burundi", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bj", "229", "Benin", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bl", "590", "Saint Barthélemy", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bm", "1", "Bermuda", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bn", "673", "Brunei Darussalam", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bo", "591", "Bolivia, Plurinational State Of", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("br", "55", "Brazil", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bs", "1", "Bahamas", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bt", "975", "Bhutan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bw", "267", "Botswana", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("by", "375", "Belarus", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("bz", "501", "Belize", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ca", "1", "Canada", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cc", "61", "Cocos (keeling) Islands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cd", "243", "Congo, The Democratic Republic Of The", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cf", "236", "Central African Republic", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cg", "242", "Congo", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ch", "41", "Switzerland", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ci", "225", "Côte D'ivoire", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ck", "682", "Cook Islands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cl", "56", "Chile", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cm", "237", "Cameroon", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cn", "86", "China", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("co", "57", "Colombia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cr", "506", "Costa Rica", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cu", "53", "Cuba", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cv", "238", "Cape Verde", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cw", "599", "Curaçao", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cx", "61", "Christmas Island", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cy", "357", "Cyprus", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("cz", "420", "Czech Republic", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("de", "49", "Germany", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("dj", "253", "Djibouti", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("dk", "45", "Denmark", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("dm", "1", "Dominica", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("do", "1", "Dominican Republic", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("dz", "213", "Algeria", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ec", "593", "Ecuador", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ee", "372", "Estonia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("eg", "20", "Egypt", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("er", "291", "Eritrea", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("es", "34", "Spain", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("et", "251", "Ethiopia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("fi", "358", "Finland", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("fj", "679", "Fiji", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("fk", "500", "Falkland Islands (malvinas)", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("fm", "691", "Micronesia, Federated States Of", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("fo", "298", "Faroe Islands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("fr", "33", "France", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ga", "241", "Gabon", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gb", "44", "United Kingdom", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gd", "1", "Grenada", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ge", "995", "Georgia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gf", "594", "French Guyana", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gh", "233", "Ghana", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gi", "350", "Gibraltar", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gl", "299", "Greenland", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gm", "220", "Gambia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gn", "224", "Guinea", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gp", "450", "Guadeloupe", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gq", "240", "Equatorial Guinea", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gr", "30", "Greece", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gt", "502", "Guatemala", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gu", "1", "Guam", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gw", "245", "Guinea-bissau", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("gy", "592", "Guyana", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("hk", "852", "Hong Kong", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("hn", "504", "Honduras", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("hr", "385", "Croatia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ht", "509", "Haiti", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("hu", "36", "Hungary", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("id", "62", "Indonesia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ie", "353", "Ireland", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("il", "972", "Israel", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("im", "44", "Isle Of Man", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("is", "354", "Iceland", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("in", "91", "India", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("io", "246", "British Indian Ocean Territory", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("iq", "964", "Iraq", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ir", "98", "Iran, Islamic Republic Of", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("it", "39", "Italy", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("je", "44", "Jersey ", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("jm", "1", "Jamaica", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("jo", "962", "Jordan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("jp", "81", "Japan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ke", "254", "Kenya", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("kg", "996", "Kyrgyzstan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("kh", "855", "Cambodia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ki", "686", "Kiribati", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("km", "269", "Comoros", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("kn", "1", "Saint Kitts and Nevis", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("kp", "850", "North Korea", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("kr", "82", "South Korea", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("kw", "965", "Kuwait", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ky", "1", "Cayman Islands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("kz", "7", "Kazakhstan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("la", "856", "Lao People's Democratic Republic", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("lb", "961", "Lebanon", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("lc", "1", "Saint Lucia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("li", "423", "Liechtenstein", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("lk", "94", "Sri Lanka", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("lr", "231", "Liberia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ls", "266", "Lesotho", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("lt", "370", "Lithuania", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("lu", "352", "Luxembourg", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("lv", "371", "Latvia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ly", "218", "Libya", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ma", "212", "Morocco", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mc", "377", "Monaco", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("md", "373", "Moldova, Republic Of", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("me", "382", "Montenegro", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mf", "590", "Saint Martin", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mg", "261", "Madagascar", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mh", "692", "Marshall Islands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mk", "389", "Macedonia (FYROM)", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ml", "223", "Mali", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mm", "95", "Myanmar", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mn", "976", "Mongolia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mo", "853", "Macau", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mp", "1", "Northern Mariana Islands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mq", "596", "Martinique", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mr", "222", "Mauritania", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ms", "1", "Montserrat", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mt", "356", "Malta", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mu", "230", "Mauritius", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mv", "960", "Maldives", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mw", "265", "Malawi", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mx", "52", "Mexico", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("my", "60", "Malaysia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("mz", "258", "Mozambique", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("na", "264", "Namibia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("nc", "687", "New Caledonia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ne", "227", "Niger", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("nf", "672", "Norfolk Islands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ng", "234", "Nigeria", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ni", "505", "Nicaragua", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("nl", "31", "Netherlands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("no", "47", "Norway", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("np", "977", "Nepal", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("nr", "674", "Nauru", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("nu", "683", "Niue", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("nz", "64", "New Zealand", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("om", "968", "Oman", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("pa", "507", "Panama", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("pe", "51", "Peru", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("pf", "689", "French Polynesia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("pg", "675", "Papua New Guinea", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ph", "63", "Philippines", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("pk", "92", "Pakistan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("pl", "48", "Poland", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("pm", "508", "Saint Pierre And Miquelon", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("pn", "870", "Pitcairn Islands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("pr", "1", "Puerto Rico", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ps", "970", "Palestine", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("pt", "351", "Portugal", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("pw", "680", "Palau", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("py", "595", "Paraguay", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("qa", "974", "Qatar", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("re", "262", "Réunion", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ro", "40", "Romania", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("rs", "381", "Serbia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ru", "7", "Russian Federation", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("rw", "250", "Rwanda", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sa", "966", "Saudi Arabia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sb", "677", "Solomon Islands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sc", "248", "Seychelles", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sd", "249", "Sudan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("se", "46", "Sweden", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sg", "65", "Singapore", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sh", "290", "Saint Helena, Ascension And Tristan Da Cunha", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("si", "386", "Slovenia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sk", "421", "Slovakia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sl", "232", "Sierra Leone", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sm", "378", "San Marino", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sn", "221", "Senegal", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("so", "252", "Somalia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sr", "597", "Suriname", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ss", "211", "South Sudan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("st", "239", "Sao Tome And Principe", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sv", "503", "El Salvador", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sx", "1", "Sint Maarten", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sy", "963", "Syrian Arab Republic", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("sz", "268", "Swaziland", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("tc", "1", "Turks and Caicos Islands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("td", "235", "Chad", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("tg", "228", "Togo", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("th", "66", "Thailand", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("tj", "992", "Tajikistan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("tk", "690", "Tokelau", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("tl", "670", "Timor-leste", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("tm", "993", "Turkmenistan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("tn", "216", "Tunisia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("to", "676", "Tonga", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("tr", "90", "Turkey", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("tt", "1", "Trinidad &amp; Tobago", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("tv", "688", "Tuvalu", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("tw", "886", "Taiwan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("tz", "255", "Tanzania, United Republic Of", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ua", "380", "Ukraine", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ug", "256", "Uganda", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("us", "1", "United States", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("uy", "598", "Uruguay", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("uz", "998", "Uzbekistan", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("va", "379", "Holy See (vatican City State)", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("vc", "1", "Saint Vincent &amp; The Grenadines", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ve", "58", "Venezuela, Bolivarian Republic Of", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("vg", "1", "British Virgin Islands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("vi", "1", "US Virgin Islands", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("vn", "84", "Vietnam", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("vu", "678", "Vanuatu", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("wf", "681", "Wallis And Futuna", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ws", "685", "Samoa", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("xk", "383", "Kosovo", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("ye", "967", "Yemen", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("yt", "262", "Mayotte", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("za", "27", "South Africa", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("zm", "260", "Zambia", DEFAULT_FLAG_RES));
    arrayList.add(new CCPCountry("zw", "263", "Zimbabwe", DEFAULT_FLAG_RES));
    return arrayList;
  }
  
  public static List<CCPCountry> getLibraryMasterCountryList(Context paramContext, CountryCodePicker.Language paramLanguage) {
    CountryCodePicker.Language language = loadedLibraryMasterListLanguage;
    if (language != null && paramLanguage == language) {
      List<CCPCountry> list = loadedLibraryMaterList;
      if (list == null || list.size() == 0) {
        loadDataFromXML(paramContext, paramLanguage);
        return loadedLibraryMaterList;
      } 
      return loadedLibraryMaterList;
    } 
    loadDataFromXML(paramContext, paramLanguage);
    return loadedLibraryMaterList;
  }
  
  static CountryCodePicker.Language getLoadedLibraryMasterListLanguage() {
    return loadedLibraryMasterListLanguage;
  }
  
  public static List<CCPCountry> getLoadedLibraryMaterList() {
    return loadedLibraryMaterList;
  }
  
  public static String getNoResultFoundAckMessage(Context paramContext, CountryCodePicker.Language paramLanguage) {
    CountryCodePicker.Language language = loadedLibraryMasterListLanguage;
    if (language != null && language == paramLanguage) {
      String str = noResultFoundAckMessage;
      if (str == null || str.length() == 0) {
        loadDataFromXML(paramContext, paramLanguage);
        return noResultFoundAckMessage;
      } 
      return noResultFoundAckMessage;
    } 
    loadDataFromXML(paramContext, paramLanguage);
    return noResultFoundAckMessage;
  }
  
  public static String getSearchHintMessage(Context paramContext, CountryCodePicker.Language paramLanguage) {
    CountryCodePicker.Language language = loadedLibraryMasterListLanguage;
    if (language != null && language == paramLanguage) {
      String str = searchHintMessage;
      if (str == null || str.length() == 0) {
        loadDataFromXML(paramContext, paramLanguage);
        return searchHintMessage;
      } 
      return searchHintMessage;
    } 
    loadDataFromXML(paramContext, paramLanguage);
    return searchHintMessage;
  }
  
  static void loadDataFromXML(Context paramContext, CountryCodePicker.Language paramLanguage) {
    String str1;
    String str3;
    ArrayList<CCPCountry> arrayList = new ArrayList();
    String str2 = "";
    try {
      XmlPullParser xmlPullParser = XmlPullParserFactory.newInstance().newPullParser();
      Resources resources2 = paramContext.getResources();
      Resources resources1 = paramContext.getResources();
      StringBuilder stringBuilder = new StringBuilder();
      this("ccp_");
      xmlPullParser.setInput(resources2.openRawResource(resources1.getIdentifier(stringBuilder.append(paramLanguage.toString().toLowerCase(Locale.ROOT)).toString(), "raw", paramContext.getPackageName())), "UTF-8");
      int i = xmlPullParser.getEventType();
      str3 = "";
      str1 = "";
      while (true) {
        if (i != 1) {
          String str19 = str3;
          String str16 = str2;
          String str15 = str1;
          String str21 = str3;
          String str18 = str2;
          String str13 = str1;
          String str20 = str3;
          String str17 = str2;
          String str14 = str1;
          try {
            String str22;
            String str23;
            String str24;
            String str25 = xmlPullParser.getName();
            if (i != 3) {
              str22 = str3;
              str23 = str2;
              str24 = str1;
            } else {
              str19 = str3;
              str16 = str2;
              str15 = str1;
              str21 = str3;
              str18 = str2;
              str13 = str1;
              str20 = str3;
              str17 = str2;
              str14 = str1;
              if (str25.equals("country")) {
                str19 = str3;
                str16 = str2;
                str15 = str1;
                str21 = str3;
                str18 = str2;
                str13 = str1;
                str20 = str3;
                str17 = str2;
                str14 = str1;
                CCPCountry cCPCountry = new CCPCountry();
                str19 = str3;
                str16 = str2;
                str15 = str1;
                str21 = str3;
                str18 = str2;
                str13 = str1;
                str20 = str3;
                str17 = str2;
                str14 = str1;
                this();
                str19 = str3;
                str16 = str2;
                str15 = str1;
                str21 = str3;
                str18 = str2;
                str13 = str1;
                str20 = str3;
                str17 = str2;
                str14 = str1;
                cCPCountry.setNameCode(xmlPullParser.getAttributeValue(null, "name_code").toUpperCase());
                str19 = str3;
                str16 = str2;
                str15 = str1;
                str21 = str3;
                str18 = str2;
                str13 = str1;
                str20 = str3;
                str17 = str2;
                str14 = str1;
                cCPCountry.setPhoneCode(xmlPullParser.getAttributeValue(null, "phone_code"));
                str19 = str3;
                str16 = str2;
                str15 = str1;
                str21 = str3;
                str18 = str2;
                str13 = str1;
                str20 = str3;
                str17 = str2;
                str14 = str1;
                cCPCountry.setEnglishName(xmlPullParser.getAttributeValue(null, "english_name"));
                str19 = str3;
                str16 = str2;
                str15 = str1;
                str21 = str3;
                str18 = str2;
                str13 = str1;
                str20 = str3;
                str17 = str2;
                str14 = str1;
                cCPCountry.setName(xmlPullParser.getAttributeValue(null, "name"));
                str19 = str3;
                str16 = str2;
                str15 = str1;
                str21 = str3;
                str18 = str2;
                str13 = str1;
                str20 = str3;
                str17 = str2;
                str14 = str1;
                arrayList.add(cCPCountry);
                str22 = str3;
                str23 = str2;
                str24 = str1;
              } else {
                str19 = str3;
                str16 = str2;
                str15 = str1;
                str21 = str3;
                str18 = str2;
                str13 = str1;
                str20 = str3;
                str17 = str2;
                str14 = str1;
                boolean bool = str25.equals("ccp_dialog_title");
                if (bool) {
                  str19 = str3;
                  str16 = str2;
                  str15 = str1;
                  str21 = str3;
                  str18 = str2;
                  str13 = str1;
                  str20 = str3;
                  str17 = str2;
                  str14 = str1;
                  str23 = xmlPullParser.getAttributeValue(null, "translation");
                  str22 = str3;
                  str24 = str1;
                } else {
                  str19 = str3;
                  str16 = str2;
                  str15 = str1;
                  str21 = str3;
                  str18 = str2;
                  str13 = str1;
                  str20 = str3;
                  str17 = str2;
                  str14 = str1;
                  if (str25.equals("ccp_dialog_search_hint_message")) {
                    str19 = str3;
                    str16 = str2;
                    str15 = str1;
                    str21 = str3;
                    str18 = str2;
                    str13 = str1;
                    str20 = str3;
                    str17 = str2;
                    str14 = str1;
                    str22 = xmlPullParser.getAttributeValue(null, "translation");
                    str23 = str2;
                    str24 = str1;
                  } else {
                    str22 = str3;
                    str23 = str2;
                    str24 = str1;
                    str19 = str3;
                    str16 = str2;
                    str15 = str1;
                    str21 = str3;
                    str18 = str2;
                    str13 = str1;
                    str20 = str3;
                    str17 = str2;
                    str14 = str1;
                    if (str25.equals("ccp_dialog_no_result_ack_message")) {
                      str19 = str3;
                      str16 = str2;
                      str15 = str1;
                      str21 = str3;
                      str18 = str2;
                      str13 = str1;
                      str20 = str3;
                      str17 = str2;
                      str14 = str1;
                      str24 = xmlPullParser.getAttributeValue(null, "translation");
                      str23 = str2;
                      str22 = str3;
                    } 
                  } 
                } 
              } 
            } 
            str19 = str22;
            str16 = str23;
            str15 = str24;
            str21 = str22;
            str18 = str23;
            str13 = str24;
            str20 = str22;
            str17 = str23;
            str14 = str24;
            i = xmlPullParser.next();
            str3 = str22;
            str2 = str23;
            str1 = str24;
            continue;
          } catch (XmlPullParserException xmlPullParserException) {
            str3 = str20;
            str2 = str17;
            str1 = str14;
            // Byte code: goto -> 1043
          } catch (IOException null) {
            str3 = str21;
            str2 = str18;
            str1 = str13;
            // Byte code: goto -> 1028
          } catch (Exception exception) {
            str3 = str19;
            str2 = str16;
            str1 = str15;
            // Byte code: goto -> 1013
          } 
        } 
        String str10 = str3;
        String str7 = str2;
        String str6 = str1;
        String str12 = str3;
        String str9 = str2;
        String str4 = str1;
        String str11 = str3;
        String str8 = str2;
        String str5 = str1;
        loadedLibraryMasterListLanguage = (CountryCodePicker.Language)exception;
        break;
      } 
    } catch (XmlPullParserException xmlPullParserException) {
      str3 = "";
      str1 = "";
      xmlPullParserException.printStackTrace();
    } catch (IOException iOException) {
      str3 = "";
      str1 = "";
      iOException.printStackTrace();
    } catch (Exception exception) {
      str3 = "";
      str1 = "";
      exception.printStackTrace();
    } finally {}
    List<CCPCountry> list = arrayList;
    if (arrayList.size() == 0) {
      loadedLibraryMasterListLanguage = CountryCodePicker.Language.ENGLISH;
      list = getLibraryMasterCountriesEnglish();
    } 
    if (str2.length() <= 0)
      str2 = "Select a country"; 
    dialogTitle = str2;
    if (str3.length() <= 0)
      str3 = "Search..."; 
    searchHintMessage = str3;
    if (paramContext.length() <= 0)
      str1 = "Results not found"; 
    noResultFoundAckMessage = str1;
    loadedLibraryMaterList = list;
    Collections.sort(list);
  }
  
  public static void setDialogTitle(String paramString) {
    dialogTitle = paramString;
  }
  
  static void setLoadedLibraryMasterListLanguage(CountryCodePicker.Language paramLanguage) {
    loadedLibraryMasterListLanguage = paramLanguage;
  }
  
  static void setLoadedLibraryMaterList(List<CCPCountry> paramList) {
    loadedLibraryMaterList = paramList;
  }
  
  public static void setNoResultFoundAckMessage(String paramString) {
    noResultFoundAckMessage = paramString;
  }
  
  public static void setSearchHintMessage(String paramString) {
    searchHintMessage = paramString;
  }
  
  public int compareTo(CCPCountry paramCCPCountry) {
    return Collator.getInstance().compare(getName(), paramCCPCountry.getName());
  }
  
  public String getEnglishName() {
    return this.englishName;
  }
  
  public int getFlagID() {
    if (this.flagResID == -99)
      this.flagResID = getFlagMasterResID(this); 
    return this.flagResID;
  }
  
  public String getName() {
    return this.name;
  }
  
  public String getNameCode() {
    return this.nameCode;
  }
  
  public String getPhoneCode() {
    return this.phoneCode;
  }
  
  boolean isEligibleForQuery(String paramString) {
    paramString = paramString.toLowerCase();
    return (containsQueryWord("Name", getName(), paramString) || containsQueryWord("NameCode", getNameCode(), paramString) || containsQueryWord("PhoneCode", getPhoneCode(), paramString) || containsQueryWord("EnglishName", getEnglishName(), paramString));
  }
  
  public void log() {
    try {
      String str = TAG;
      StringBuilder stringBuilder = new StringBuilder();
      this("Country->");
      Log.d(str, stringBuilder.append(this.nameCode).append(":").append(this.phoneCode).append(":").append(this.name).toString());
    } catch (NullPointerException nullPointerException) {
      Log.d(TAG, "Null");
    } 
  }
  
  String logString() {
    return this.nameCode.toUpperCase() + " +" + this.phoneCode + "(" + this.name + ")";
  }
  
  public void setEnglishName(String paramString) {
    this.englishName = paramString;
  }
  
  public void setName(String paramString) {
    this.name = paramString;
  }
  
  public void setNameCode(String paramString) {
    this.nameCode = paramString;
  }
  
  public void setPhoneCode(String paramString) {
    this.phoneCode = paramString;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\hbb20\CCPCountry.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */