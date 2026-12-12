package com.hbb20;

import android.app.Dialog;
import android.content.Context;
import android.content.DialogInterface;
import android.content.SharedPreferences;
import android.graphics.PorterDuff;
import android.graphics.Typeface;
import android.telephony.PhoneNumberUtils;
import android.telephony.TelephonyManager;
import android.text.Editable;
import android.text.Selection;
import android.text.TextWatcher;
import android.util.AttributeSet;
import android.util.Log;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.EditText;
import android.widget.ImageView;
import android.widget.LinearLayout;
import android.widget.RelativeLayout;
import android.widget.TextView;
import android.widget.Toast;
import io.michaelrocks.libphonenumber.android.NumberParseException;
import io.michaelrocks.libphonenumber.android.PhoneNumberUtil;
import io.michaelrocks.libphonenumber.android.Phonenumber;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;

public class CountryCodePicker extends RelativeLayout {
  private static String ANDROID_NAME_SPACE = "http://schemas.android.com/apk/res/android";
  
  static String BUNDLE_SELECTED_CODE = "selectedCode";
  
  static final int DEFAULT_UNSET = -99;
  
  static int LIB_DEFAULT_COUNTRY_CODE = 91;
  
  static String TAG = "CCP";
  
  private static int TEXT_GRAVITY_CENTER = 0;
  
  private static int TEXT_GRAVITY_LEFT = -1;
  
  private static int TEXT_GRAVITY_RIGHT = 1;
  
  String CCP_PREF_FILE = "CCP_PREF_FILE";
  
  TextWatcher areaCodeCountryDetectorTextWatcher;
  
  int arrowColor = -99;
  
  boolean autoDetectCountryEnabled = false;
  
  boolean autoDetectLanguageEnabled = false;
  
  int borderFlagColor;
  
  boolean ccpClickable = true;
  
  boolean ccpDialogInitialScrollToSelection = false;
  
  boolean ccpDialogShowFlag = true;
  
  boolean ccpDialogShowNameCode = true;
  
  boolean ccpDialogShowPhoneCode = true;
  
  boolean ccpDialogShowTitle = true;
  
  int ccpPadding;
  
  int ccpTextgGravity = TEXT_GRAVITY_CENTER;
  
  boolean ccpUseDummyEmojiForPreview = false;
  
  boolean ccpUseEmoji = false;
  
  CountryCodePicker codePicker;
  
  int contentColor = -99;
  
  Context context;
  
  boolean countryChangedDueToAreaCode = false;
  
  View.OnClickListener countryCodeHolderClickListener = new View.OnClickListener() {
      final CountryCodePicker this$0;
      
      public void onClick(View param1View) {
        CountryCodePicker countryCodePicker;
        if (CountryCodePicker.this.customClickListener == null) {
          if (CountryCodePicker.this.isCcpClickable())
            if (CountryCodePicker.this.ccpDialogInitialScrollToSelection) {
              countryCodePicker = CountryCodePicker.this;
              countryCodePicker.launchCountrySelectionDialog(countryCodePicker.getSelectedCountryNameCode());
            } else {
              CountryCodePicker.this.launchCountrySelectionDialog();
            }  
        } else {
          CountryCodePicker.this.customClickListener.onClick((View)countryCodePicker);
        } 
      }
    };
  
  boolean countryDetectionBasedOnAreaAllowed;
  
  String countryPreference;
  
  private CCPCountryGroup currentCountryGroup;
  
  TextGravity currentTextGravity;
  
  private View.OnClickListener customClickListener;
  
  Language customDefaultLanguage = Language.ENGLISH;
  
  private CustomDialogTextProvider customDialogTextProvider;
  
  List<CCPCountry> customMasterCountriesList;
  
  String customMasterCountriesParam;
  
  CCPCountry defaultCCPCountry;
  
  int defaultCountryCode;
  
  String defaultCountryNameCode;
  
  boolean detectCountryWithAreaCode = true;
  
  private int dialogBackgroundColor;
  
  private int dialogBackgroundResId;
  
  private float dialogCornerRadius;
  
  private DialogEventsListener dialogEventsListener;
  
  boolean dialogKeyboardAutoPopup = true;
  
  private int dialogSearchEditTextTintColor;
  
  private int dialogTextColor;
  
  Typeface dialogTypeFace;
  
  int dialogTypeFaceStyle;
  
  EditText editText_registeredCarrierNumber;
  
  String excludedCountriesParam;
  
  private FailureListener failureListener;
  
  int fastScrollerBubbleColor = 0;
  
  private int fastScrollerBubbleTextAppearance = 0;
  
  private int fastScrollerHandleColor = 0;
  
  InternationalPhoneTextWatcher formattingTextWatcher;
  
  boolean hintExampleNumberEnabled = false;
  
  PhoneNumberType hintExampleNumberType = PhoneNumberType.MOBILE;
  
  RelativeLayout holder;
  
  View holderView;
  
  ImageView imageViewArrow;
  
  ImageView imageViewFlag;
  
  boolean internationalFormattingOnly = true;
  
  Language languageToApply = Language.ENGLISH;
  
  String lastCheckedAreaCode = null;
  
  int lastCursorPosition = 0;
  
  LinearLayout linearFlagBorder;
  
  LinearLayout linearFlagHolder;
  
  LayoutInflater mInflater;
  
  boolean numberAutoFormattingEnabled = true;
  
  private OnCountryChangeListener onCountryChangeListener;
  
  String originalHint = "";
  
  private PhoneNumberValidityChangeListener phoneNumberValidityChangeListener;
  
  PhoneNumberUtil phoneUtil;
  
  List<CCPCountry> preferredCountries;
  
  RelativeLayout relativeClickConsumer;
  
  boolean rememberLastSelection = false;
  
  boolean reportedValidity;
  
  boolean searchAllowed = true;
  
  AutoDetectionPref selectedAutoDetectionPref = AutoDetectionPref.SIM_NETWORK_LOCALE;
  
  CCPCountry selectedCCPCountry;
  
  String selectionMemoryTag = "ccp_last_selection";
  
  boolean showArrow = true;
  
  boolean showCloseIcon = false;
  
  boolean showFastScroller = true;
  
  boolean showFlag = true;
  
  boolean showFullName = false;
  
  boolean showNameCode = true;
  
  boolean showPhoneCode = true;
  
  private CCPTalkBackTextProvider talkBackTextProvider = new InternalTalkBackTextProvider();
  
  TextView textView_selectedCountry;
  
  TextWatcher validityTextWatcher;
  
  String xmlWidth = "notSet";
  
  public CountryCodePicker(Context paramContext) {
    super(paramContext);
    this.context = paramContext;
    init((AttributeSet)null);
  }
  
  public CountryCodePicker(Context paramContext, AttributeSet paramAttributeSet) {
    super(paramContext, paramAttributeSet);
    this.context = paramContext;
    init(paramAttributeSet);
  }
  
  public CountryCodePicker(Context paramContext, AttributeSet paramAttributeSet, int paramInt) {
    super(paramContext, paramAttributeSet, paramInt);
    this.context = paramContext;
    init(paramAttributeSet);
  }
  
  private void applyCustomProperty(AttributeSet paramAttributeSet) {
    // Byte code:
    //   0: aload_0
    //   1: getfield context : Landroid/content/Context;
    //   4: invokevirtual getTheme : ()Landroid/content/res/Resources$Theme;
    //   7: aload_1
    //   8: getstatic com/hbb20/R$styleable.CountryCodePicker : [I
    //   11: iconst_0
    //   12: iconst_0
    //   13: invokevirtual obtainStyledAttributes : (Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;
    //   16: astore #5
    //   18: aload_0
    //   19: aload #5
    //   21: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_showNameCode : I
    //   24: iconst_1
    //   25: invokevirtual getBoolean : (IZ)Z
    //   28: putfield showNameCode : Z
    //   31: aload_0
    //   32: aload #5
    //   34: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_autoFormatNumber : I
    //   37: iconst_1
    //   38: invokevirtual getBoolean : (IZ)Z
    //   41: putfield numberAutoFormattingEnabled : Z
    //   44: aload_0
    //   45: aload #5
    //   47: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_showPhoneCode : I
    //   50: iconst_1
    //   51: invokevirtual getBoolean : (IZ)Z
    //   54: putfield showPhoneCode : Z
    //   57: aload_0
    //   58: aload #5
    //   60: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_showPhoneCode : I
    //   63: aload_0
    //   64: getfield showPhoneCode : Z
    //   67: invokevirtual getBoolean : (IZ)Z
    //   70: putfield ccpDialogShowPhoneCode : Z
    //   73: aload_0
    //   74: aload #5
    //   76: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_showNameCode : I
    //   79: iconst_1
    //   80: invokevirtual getBoolean : (IZ)Z
    //   83: putfield ccpDialogShowNameCode : Z
    //   86: aload_0
    //   87: aload #5
    //   89: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_showTitle : I
    //   92: iconst_1
    //   93: invokevirtual getBoolean : (IZ)Z
    //   96: putfield ccpDialogShowTitle : Z
    //   99: aload_0
    //   100: aload #5
    //   102: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_useFlagEmoji : I
    //   105: iconst_0
    //   106: invokevirtual getBoolean : (IZ)Z
    //   109: putfield ccpUseEmoji : Z
    //   112: aload_0
    //   113: aload #5
    //   115: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_useDummyEmojiForPreview : I
    //   118: iconst_0
    //   119: invokevirtual getBoolean : (IZ)Z
    //   122: putfield ccpUseDummyEmojiForPreview : Z
    //   125: aload_0
    //   126: aload #5
    //   128: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_showFlag : I
    //   131: iconst_1
    //   132: invokevirtual getBoolean : (IZ)Z
    //   135: putfield ccpDialogShowFlag : Z
    //   138: aload_0
    //   139: aload #5
    //   141: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_initialScrollToSelection : I
    //   144: iconst_0
    //   145: invokevirtual getBoolean : (IZ)Z
    //   148: putfield ccpDialogInitialScrollToSelection : Z
    //   151: aload_0
    //   152: aload #5
    //   154: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_showFullName : I
    //   157: iconst_0
    //   158: invokevirtual getBoolean : (IZ)Z
    //   161: putfield showFullName : Z
    //   164: aload_0
    //   165: aload #5
    //   167: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_showFastScroller : I
    //   170: iconst_1
    //   171: invokevirtual getBoolean : (IZ)Z
    //   174: putfield showFastScroller : Z
    //   177: aload_0
    //   178: aload #5
    //   180: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_fastScroller_bubbleColor : I
    //   183: iconst_0
    //   184: invokevirtual getColor : (II)I
    //   187: putfield fastScrollerBubbleColor : I
    //   190: aload_0
    //   191: aload #5
    //   193: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_fastScroller_handleColor : I
    //   196: iconst_0
    //   197: invokevirtual getColor : (II)I
    //   200: putfield fastScrollerHandleColor : I
    //   203: aload_0
    //   204: aload #5
    //   206: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_fastScroller_bubbleTextAppearance : I
    //   209: iconst_0
    //   210: invokevirtual getResourceId : (II)I
    //   213: putfield fastScrollerBubbleTextAppearance : I
    //   216: aload_0
    //   217: aload #5
    //   219: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_autoDetectLanguage : I
    //   222: iconst_0
    //   223: invokevirtual getBoolean : (IZ)Z
    //   226: putfield autoDetectLanguageEnabled : Z
    //   229: aload_0
    //   230: aload #5
    //   232: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_areaCodeDetectedCountry : I
    //   235: iconst_1
    //   236: invokevirtual getBoolean : (IZ)Z
    //   239: putfield detectCountryWithAreaCode : Z
    //   242: aload_0
    //   243: aload #5
    //   245: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_rememberLastSelection : I
    //   248: iconst_0
    //   249: invokevirtual getBoolean : (IZ)Z
    //   252: putfield rememberLastSelection : Z
    //   255: aload_0
    //   256: aload #5
    //   258: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_hintExampleNumber : I
    //   261: iconst_0
    //   262: invokevirtual getBoolean : (IZ)Z
    //   265: putfield hintExampleNumberEnabled : Z
    //   268: aload_0
    //   269: aload #5
    //   271: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_internationalFormattingOnly : I
    //   274: iconst_1
    //   275: invokevirtual getBoolean : (IZ)Z
    //   278: putfield internationalFormattingOnly : Z
    //   281: aload #5
    //   283: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_padding : I
    //   286: aload_0
    //   287: getfield context : Landroid/content/Context;
    //   290: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   293: getstatic com/hbb20/R$dimen.ccp_padding : I
    //   296: invokevirtual getDimension : (I)F
    //   299: invokevirtual getDimension : (IF)F
    //   302: f2i
    //   303: istore_2
    //   304: aload_0
    //   305: iload_2
    //   306: putfield ccpPadding : I
    //   309: aload_0
    //   310: getfield relativeClickConsumer : Landroid/widget/RelativeLayout;
    //   313: iload_2
    //   314: iload_2
    //   315: iload_2
    //   316: iload_2
    //   317: invokevirtual setPadding : (IIII)V
    //   320: aload #5
    //   322: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_hintExampleNumberType : I
    //   325: iconst_0
    //   326: invokevirtual getInt : (II)I
    //   329: istore_2
    //   330: aload_0
    //   331: invokestatic values : ()[Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    //   334: iload_2
    //   335: aaload
    //   336: putfield hintExampleNumberType : Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    //   339: aload #5
    //   341: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_selectionMemoryTag : I
    //   344: invokevirtual getString : (I)Ljava/lang/String;
    //   347: astore_1
    //   348: aload_0
    //   349: aload_1
    //   350: putfield selectionMemoryTag : Ljava/lang/String;
    //   353: aload_1
    //   354: ifnonnull -> 364
    //   357: aload_0
    //   358: ldc_w 'CCP_last_selection'
    //   361: putfield selectionMemoryTag : Ljava/lang/String;
    //   364: aload_0
    //   365: aload #5
    //   367: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_countryAutoDetectionPref : I
    //   370: bipush #123
    //   372: invokevirtual getInt : (II)I
    //   375: invokestatic valueOf : (I)Ljava/lang/String;
    //   378: invokestatic getPrefForValue : (Ljava/lang/String;)Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    //   381: putfield selectedAutoDetectionPref : Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    //   384: aload_0
    //   385: aload #5
    //   387: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_autoDetectCountry : I
    //   390: iconst_0
    //   391: invokevirtual getBoolean : (IZ)Z
    //   394: putfield autoDetectCountryEnabled : Z
    //   397: aload_0
    //   398: aload #5
    //   400: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_showArrow : I
    //   403: iconst_1
    //   404: invokevirtual getBoolean : (IZ)Z
    //   407: putfield showArrow : Z
    //   410: aload_0
    //   411: invokespecial refreshArrowViewVisibility : ()V
    //   414: aload_0
    //   415: aload #5
    //   417: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_showCloseIcon : I
    //   420: iconst_0
    //   421: invokevirtual getBoolean : (IZ)Z
    //   424: putfield showCloseIcon : Z
    //   427: aload_0
    //   428: aload #5
    //   430: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_showFlag : I
    //   433: iconst_1
    //   434: invokevirtual getBoolean : (IZ)Z
    //   437: invokevirtual showFlag : (Z)V
    //   440: aload_0
    //   441: aload #5
    //   443: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_keyboardAutoPopup : I
    //   446: iconst_1
    //   447: invokevirtual getBoolean : (IZ)Z
    //   450: invokevirtual setDialogKeyboardAutoPopup : (Z)V
    //   453: aload_0
    //   454: aload_0
    //   455: aload #5
    //   457: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_defaultLanguage : I
    //   460: getstatic com/hbb20/CountryCodePicker$Language.ENGLISH : Lcom/hbb20/CountryCodePicker$Language;
    //   463: invokevirtual ordinal : ()I
    //   466: invokevirtual getInt : (II)I
    //   469: invokespecial getLanguageEnum : (I)Lcom/hbb20/CountryCodePicker$Language;
    //   472: putfield customDefaultLanguage : Lcom/hbb20/CountryCodePicker$Language;
    //   475: aload_0
    //   476: invokespecial updateLanguageToApply : ()V
    //   479: aload_0
    //   480: aload #5
    //   482: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_customMasterCountries : I
    //   485: invokevirtual getString : (I)Ljava/lang/String;
    //   488: putfield customMasterCountriesParam : Ljava/lang/String;
    //   491: aload_0
    //   492: aload #5
    //   494: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_excludedCountries : I
    //   497: invokevirtual getString : (I)Ljava/lang/String;
    //   500: putfield excludedCountriesParam : Ljava/lang/String;
    //   503: aload_0
    //   504: invokevirtual isInEditMode : ()Z
    //   507: ifne -> 514
    //   510: aload_0
    //   511: invokevirtual refreshCustomMasterList : ()V
    //   514: aload_0
    //   515: aload #5
    //   517: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_countryPreference : I
    //   520: invokevirtual getString : (I)Ljava/lang/String;
    //   523: putfield countryPreference : Ljava/lang/String;
    //   526: aload_0
    //   527: invokevirtual isInEditMode : ()Z
    //   530: ifne -> 537
    //   533: aload_0
    //   534: invokevirtual refreshPreferredCountries : ()V
    //   537: aload #5
    //   539: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_textGravity : I
    //   542: invokevirtual hasValue : (I)Z
    //   545: ifeq -> 563
    //   548: aload_0
    //   549: aload #5
    //   551: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_textGravity : I
    //   554: getstatic com/hbb20/CountryCodePicker.TEXT_GRAVITY_CENTER : I
    //   557: invokevirtual getInt : (II)I
    //   560: putfield ccpTextgGravity : I
    //   563: aload_0
    //   564: aload_0
    //   565: getfield ccpTextgGravity : I
    //   568: invokespecial applyTextGravity : (I)V
    //   571: aload #5
    //   573: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_defaultNameCode : I
    //   576: invokevirtual getString : (I)Ljava/lang/String;
    //   579: astore_1
    //   580: aload_0
    //   581: aload_1
    //   582: putfield defaultCountryNameCode : Ljava/lang/String;
    //   585: aload_1
    //   586: ifnull -> 716
    //   589: aload_1
    //   590: invokevirtual length : ()I
    //   593: ifeq -> 716
    //   596: aload_0
    //   597: invokevirtual isInEditMode : ()Z
    //   600: ifne -> 651
    //   603: aload_0
    //   604: invokevirtual getContext : ()Landroid/content/Context;
    //   607: aload_0
    //   608: invokevirtual getLanguageToApply : ()Lcom/hbb20/CountryCodePicker$Language;
    //   611: aload_0
    //   612: getfield defaultCountryNameCode : Ljava/lang/String;
    //   615: invokestatic getCountryForNameCodeFromLibraryMasterList : (Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    //   618: ifnull -> 685
    //   621: aload_0
    //   622: aload_0
    //   623: invokevirtual getContext : ()Landroid/content/Context;
    //   626: aload_0
    //   627: invokevirtual getLanguageToApply : ()Lcom/hbb20/CountryCodePicker$Language;
    //   630: aload_0
    //   631: getfield defaultCountryNameCode : Ljava/lang/String;
    //   634: invokestatic getCountryForNameCodeFromLibraryMasterList : (Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    //   637: invokespecial setDefaultCountry : (Lcom/hbb20/CCPCountry;)V
    //   640: aload_0
    //   641: aload_0
    //   642: getfield defaultCCPCountry : Lcom/hbb20/CCPCountry;
    //   645: invokevirtual setSelectedCountry : (Lcom/hbb20/CCPCountry;)V
    //   648: goto -> 680
    //   651: aload_0
    //   652: getfield defaultCountryNameCode : Ljava/lang/String;
    //   655: invokestatic getCountryForNameCodeFromEnglishList : (Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    //   658: ifnull -> 685
    //   661: aload_0
    //   662: aload_0
    //   663: getfield defaultCountryNameCode : Ljava/lang/String;
    //   666: invokestatic getCountryForNameCodeFromEnglishList : (Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    //   669: invokespecial setDefaultCountry : (Lcom/hbb20/CCPCountry;)V
    //   672: aload_0
    //   673: aload_0
    //   674: getfield defaultCCPCountry : Lcom/hbb20/CCPCountry;
    //   677: invokevirtual setSelectedCountry : (Lcom/hbb20/CCPCountry;)V
    //   680: iconst_1
    //   681: istore_3
    //   682: goto -> 687
    //   685: iconst_0
    //   686: istore_3
    //   687: iload_3
    //   688: istore_2
    //   689: iload_3
    //   690: ifne -> 718
    //   693: aload_0
    //   694: ldc_w 'IN'
    //   697: invokestatic getCountryForNameCodeFromEnglishList : (Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    //   700: invokespecial setDefaultCountry : (Lcom/hbb20/CCPCountry;)V
    //   703: aload_0
    //   704: aload_0
    //   705: getfield defaultCCPCountry : Lcom/hbb20/CCPCountry;
    //   708: invokevirtual setSelectedCountry : (Lcom/hbb20/CCPCountry;)V
    //   711: iconst_1
    //   712: istore_2
    //   713: goto -> 718
    //   716: iconst_0
    //   717: istore_2
    //   718: aload #5
    //   720: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_defaultPhoneCode : I
    //   723: iconst_m1
    //   724: invokevirtual getInteger : (II)I
    //   727: istore_3
    //   728: iload_2
    //   729: ifne -> 863
    //   732: iload_3
    //   733: iconst_m1
    //   734: if_icmpeq -> 863
    //   737: aload_0
    //   738: invokevirtual isInEditMode : ()Z
    //   741: ifne -> 792
    //   744: iload_3
    //   745: istore_2
    //   746: iload_3
    //   747: iconst_m1
    //   748: if_icmpeq -> 776
    //   751: iload_3
    //   752: istore_2
    //   753: aload_0
    //   754: invokevirtual getContext : ()Landroid/content/Context;
    //   757: aload_0
    //   758: invokevirtual getLanguageToApply : ()Lcom/hbb20/CountryCodePicker$Language;
    //   761: aload_0
    //   762: getfield preferredCountries : Ljava/util/List;
    //   765: iload_3
    //   766: invokestatic getCountryForCode : (Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;I)Lcom/hbb20/CCPCountry;
    //   769: ifnonnull -> 776
    //   772: getstatic com/hbb20/CountryCodePicker.LIB_DEFAULT_COUNTRY_CODE : I
    //   775: istore_2
    //   776: aload_0
    //   777: iload_2
    //   778: invokevirtual setDefaultCountryUsingPhoneCode : (I)V
    //   781: aload_0
    //   782: aload_0
    //   783: getfield defaultCCPCountry : Lcom/hbb20/CCPCountry;
    //   786: invokevirtual setSelectedCountry : (Lcom/hbb20/CCPCountry;)V
    //   789: goto -> 863
    //   792: new java/lang/StringBuilder
    //   795: astore_1
    //   796: aload_1
    //   797: invokespecial <init> : ()V
    //   800: aload_1
    //   801: iload_3
    //   802: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   805: ldc ''
    //   807: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   810: invokevirtual toString : ()Ljava/lang/String;
    //   813: invokestatic getCountryForCodeFromEnglishList : (Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    //   816: astore #4
    //   818: aload #4
    //   820: astore_1
    //   821: aload #4
    //   823: ifnonnull -> 853
    //   826: new java/lang/StringBuilder
    //   829: astore_1
    //   830: aload_1
    //   831: invokespecial <init> : ()V
    //   834: aload_1
    //   835: getstatic com/hbb20/CountryCodePicker.LIB_DEFAULT_COUNTRY_CODE : I
    //   838: invokevirtual append : (I)Ljava/lang/StringBuilder;
    //   841: ldc ''
    //   843: invokevirtual append : (Ljava/lang/String;)Ljava/lang/StringBuilder;
    //   846: invokevirtual toString : ()Ljava/lang/String;
    //   849: invokestatic getCountryForCodeFromEnglishList : (Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    //   852: astore_1
    //   853: aload_0
    //   854: aload_1
    //   855: invokespecial setDefaultCountry : (Lcom/hbb20/CCPCountry;)V
    //   858: aload_0
    //   859: aload_1
    //   860: invokevirtual setSelectedCountry : (Lcom/hbb20/CCPCountry;)V
    //   863: aload_0
    //   864: invokespecial getDefaultCountry : ()Lcom/hbb20/CCPCountry;
    //   867: ifnonnull -> 895
    //   870: aload_0
    //   871: ldc_w 'IN'
    //   874: invokestatic getCountryForNameCodeFromEnglishList : (Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    //   877: invokespecial setDefaultCountry : (Lcom/hbb20/CCPCountry;)V
    //   880: aload_0
    //   881: invokespecial getSelectedCountry : ()Lcom/hbb20/CCPCountry;
    //   884: ifnonnull -> 895
    //   887: aload_0
    //   888: aload_0
    //   889: getfield defaultCCPCountry : Lcom/hbb20/CCPCountry;
    //   892: invokevirtual setSelectedCountry : (Lcom/hbb20/CCPCountry;)V
    //   895: aload_0
    //   896: invokevirtual isAutoDetectCountryEnabled : ()Z
    //   899: ifeq -> 914
    //   902: aload_0
    //   903: invokevirtual isInEditMode : ()Z
    //   906: ifne -> 914
    //   909: aload_0
    //   910: iconst_1
    //   911: invokevirtual setAutoDetectedCountry : (Z)V
    //   914: aload_0
    //   915: getfield rememberLastSelection : Z
    //   918: ifeq -> 932
    //   921: aload_0
    //   922: invokevirtual isInEditMode : ()Z
    //   925: ifne -> 932
    //   928: aload_0
    //   929: invokespecial loadLastSelectedCountryInCCP : ()V
    //   932: aload_0
    //   933: aload #5
    //   935: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_arrowColor : I
    //   938: bipush #-99
    //   940: invokevirtual getColor : (II)I
    //   943: invokevirtual setArrowColor : (I)V
    //   946: aload_0
    //   947: invokevirtual isInEditMode : ()Z
    //   950: ifeq -> 967
    //   953: aload #5
    //   955: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_contentColor : I
    //   958: bipush #-99
    //   960: invokevirtual getColor : (II)I
    //   963: istore_2
    //   964: goto -> 989
    //   967: aload #5
    //   969: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_contentColor : I
    //   972: aload_0
    //   973: getfield context : Landroid/content/Context;
    //   976: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   979: getstatic com/hbb20/R$color.defaultContentColor : I
    //   982: invokevirtual getColor : (I)I
    //   985: invokevirtual getColor : (II)I
    //   988: istore_2
    //   989: iload_2
    //   990: bipush #-99
    //   992: if_icmpeq -> 1000
    //   995: aload_0
    //   996: iload_2
    //   997: invokevirtual setContentColor : (I)V
    //   1000: aload_0
    //   1001: invokevirtual isInEditMode : ()Z
    //   1004: ifeq -> 1020
    //   1007: aload #5
    //   1009: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_flagBorderColor : I
    //   1012: iconst_0
    //   1013: invokevirtual getColor : (II)I
    //   1016: istore_2
    //   1017: goto -> 1042
    //   1020: aload #5
    //   1022: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_flagBorderColor : I
    //   1025: aload_0
    //   1026: getfield context : Landroid/content/Context;
    //   1029: invokevirtual getResources : ()Landroid/content/res/Resources;
    //   1032: getstatic com/hbb20/R$color.defaultBorderFlagColor : I
    //   1035: invokevirtual getColor : (I)I
    //   1038: invokevirtual getColor : (II)I
    //   1041: istore_2
    //   1042: iload_2
    //   1043: ifeq -> 1051
    //   1046: aload_0
    //   1047: iload_2
    //   1048: invokevirtual setFlagBorderColor : (I)V
    //   1051: aload_0
    //   1052: aload #5
    //   1054: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_backgroundColor : I
    //   1057: iconst_0
    //   1058: invokevirtual getColor : (II)I
    //   1061: invokevirtual setDialogBackgroundColor : (I)V
    //   1064: aload_0
    //   1065: aload #5
    //   1067: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_background : I
    //   1070: iconst_0
    //   1071: invokevirtual getResourceId : (II)I
    //   1074: invokevirtual setDialogBackground : (I)V
    //   1077: aload_0
    //   1078: aload #5
    //   1080: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_textColor : I
    //   1083: iconst_0
    //   1084: invokevirtual getColor : (II)I
    //   1087: invokevirtual setDialogTextColor : (I)V
    //   1090: aload_0
    //   1091: aload #5
    //   1093: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_searchEditTextTint : I
    //   1096: iconst_0
    //   1097: invokevirtual getColor : (II)I
    //   1100: invokevirtual setDialogSearchEditTextTintColor : (I)V
    //   1103: aload_0
    //   1104: aload #5
    //   1106: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_cornerRadius : I
    //   1109: fconst_0
    //   1110: invokevirtual getDimension : (IF)F
    //   1113: invokevirtual setDialogCornerRaius : (F)V
    //   1116: aload #5
    //   1118: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_textSize : I
    //   1121: iconst_0
    //   1122: invokevirtual getDimensionPixelSize : (II)I
    //   1125: istore_2
    //   1126: iload_2
    //   1127: ifle -> 1150
    //   1130: aload_0
    //   1131: getfield textView_selectedCountry : Landroid/widget/TextView;
    //   1134: iconst_0
    //   1135: iload_2
    //   1136: i2f
    //   1137: invokevirtual setTextSize : (IF)V
    //   1140: aload_0
    //   1141: iload_2
    //   1142: invokevirtual setFlagSize : (I)V
    //   1145: aload_0
    //   1146: iload_2
    //   1147: invokevirtual setArrowSize : (I)V
    //   1150: aload #5
    //   1152: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_arrowSize : I
    //   1155: iconst_0
    //   1156: invokevirtual getDimensionPixelSize : (II)I
    //   1159: istore_2
    //   1160: iload_2
    //   1161: ifle -> 1169
    //   1164: aload_0
    //   1165: iload_2
    //   1166: invokevirtual setArrowSize : (I)V
    //   1169: aload_0
    //   1170: aload #5
    //   1172: getstatic com/hbb20/R$styleable.CountryCodePicker_ccpDialog_allowSearch : I
    //   1175: iconst_1
    //   1176: invokevirtual getBoolean : (IZ)Z
    //   1179: putfield searchAllowed : Z
    //   1182: aload_0
    //   1183: aload #5
    //   1185: getstatic com/hbb20/R$styleable.CountryCodePicker_ccp_clickable : I
    //   1188: iconst_1
    //   1189: invokevirtual getBoolean : (IZ)Z
    //   1192: invokevirtual setCcpClickable : (Z)V
    //   1195: goto -> 1207
    //   1198: astore_1
    //   1199: goto -> 1213
    //   1202: astore_1
    //   1203: aload_1
    //   1204: invokevirtual printStackTrace : ()V
    //   1207: aload #5
    //   1209: invokevirtual recycle : ()V
    //   1212: return
    //   1213: aload #5
    //   1215: invokevirtual recycle : ()V
    //   1218: aload_1
    //   1219: athrow
    // Exception table:
    //   from	to	target	type
    //   18	353	1202	java/lang/Exception
    //   18	353	1198	finally
    //   357	364	1202	java/lang/Exception
    //   357	364	1198	finally
    //   364	514	1202	java/lang/Exception
    //   364	514	1198	finally
    //   514	537	1202	java/lang/Exception
    //   514	537	1198	finally
    //   537	563	1202	java/lang/Exception
    //   537	563	1198	finally
    //   563	585	1202	java/lang/Exception
    //   563	585	1198	finally
    //   589	648	1202	java/lang/Exception
    //   589	648	1198	finally
    //   651	680	1202	java/lang/Exception
    //   651	680	1198	finally
    //   693	711	1202	java/lang/Exception
    //   693	711	1198	finally
    //   718	728	1202	java/lang/Exception
    //   718	728	1198	finally
    //   737	744	1202	java/lang/Exception
    //   737	744	1198	finally
    //   753	776	1202	java/lang/Exception
    //   753	776	1198	finally
    //   776	789	1202	java/lang/Exception
    //   776	789	1198	finally
    //   792	818	1202	java/lang/Exception
    //   792	818	1198	finally
    //   826	853	1202	java/lang/Exception
    //   826	853	1198	finally
    //   853	863	1202	java/lang/Exception
    //   853	863	1198	finally
    //   863	895	1202	java/lang/Exception
    //   863	895	1198	finally
    //   895	914	1202	java/lang/Exception
    //   895	914	1198	finally
    //   914	932	1202	java/lang/Exception
    //   914	932	1198	finally
    //   932	964	1202	java/lang/Exception
    //   932	964	1198	finally
    //   967	989	1202	java/lang/Exception
    //   967	989	1198	finally
    //   995	1000	1202	java/lang/Exception
    //   995	1000	1198	finally
    //   1000	1017	1202	java/lang/Exception
    //   1000	1017	1198	finally
    //   1020	1042	1202	java/lang/Exception
    //   1020	1042	1198	finally
    //   1046	1051	1202	java/lang/Exception
    //   1046	1051	1198	finally
    //   1051	1126	1202	java/lang/Exception
    //   1051	1126	1198	finally
    //   1130	1150	1202	java/lang/Exception
    //   1130	1150	1198	finally
    //   1150	1160	1202	java/lang/Exception
    //   1150	1160	1198	finally
    //   1164	1169	1202	java/lang/Exception
    //   1164	1169	1198	finally
    //   1169	1195	1202	java/lang/Exception
    //   1169	1195	1198	finally
    //   1203	1207	1198	finally
  }
  
  private void applyTextGravity(int paramInt) {
    if (paramInt == TextGravity.LEFT.enumIndex) {
      this.textView_selectedCountry.setGravity(3);
    } else if (paramInt == TextGravity.CENTER.enumIndex) {
      this.textView_selectedCountry.setGravity(17);
    } else {
      this.textView_selectedCountry.setGravity(5);
    } 
  }
  
  private String detectCarrierNumber(String paramString, CCPCountry paramCCPCountry) {
    String str = paramString;
    if (paramCCPCountry != null) {
      str = paramString;
      if (paramString != null)
        if (paramString.isEmpty()) {
          str = paramString;
        } else {
          int i = paramString.indexOf(paramCCPCountry.getPhoneCode());
          if (i == -1) {
            str = paramString;
          } else {
            str = paramString.substring(i + paramCCPCountry.getPhoneCode().length());
          } 
        }  
    } 
    return str;
  }
  
  private Language getCCPLanguageFromLocale() {
    Locale locale = (this.context.getResources().getConfiguration()).locale;
    for (Language language : Language.values()) {
      if (language.getCode().equalsIgnoreCase(locale.getLanguage()) && (language.getCountry() == null || language.getCountry().equalsIgnoreCase(locale.getCountry()) || language.getScript() == null || language.getScript().equalsIgnoreCase(locale.getScript())))
        return language; 
    } 
    return null;
  }
  
  private View.OnClickListener getCountryCodeHolderClickListener() {
    return this.countryCodeHolderClickListener;
  }
  
  private TextWatcher getCountryDetectorTextWatcher() {
    if (this.editText_registeredCarrierNumber != null && this.areaCodeCountryDetectorTextWatcher == null)
      this.areaCodeCountryDetectorTextWatcher = new TextWatcher() {
          String lastCheckedNumber = null;
          
          final CountryCodePicker this$0;
          
          public void afterTextChanged(Editable param1Editable) {}
          
          public void beforeTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {}
          
          public void onTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {
            CCPCountry cCPCountry = CountryCodePicker.this.getSelectedCountry();
            if (cCPCountry != null) {
              String str = this.lastCheckedNumber;
              if ((str == null || !str.equals(param1CharSequence.toString())) && CountryCodePicker.this.countryDetectionBasedOnAreaAllowed) {
                if (CountryCodePicker.this.currentCountryGroup != null) {
                  str = CountryCodePicker.this.getEditText_registeredCarrierNumber().getText().toString();
                  if (str.length() >= CountryCodePicker.this.currentCountryGroup.areaCodeLength) {
                    str = PhoneNumberUtil.normalizeDigitsOnly(str);
                    if (str.length() >= CountryCodePicker.this.currentCountryGroup.areaCodeLength) {
                      str = str.substring(0, CountryCodePicker.this.currentCountryGroup.areaCodeLength);
                      if (!str.equals(CountryCodePicker.this.lastCheckedAreaCode)) {
                        CCPCountry cCPCountry1 = CountryCodePicker.this.currentCountryGroup.getCountryForAreaCode(CountryCodePicker.this.context, CountryCodePicker.this.getLanguageToApply(), str);
                        if (!cCPCountry1.equals(cCPCountry)) {
                          CountryCodePicker.this.countryChangedDueToAreaCode = true;
                          CountryCodePicker.this.lastCursorPosition = Selection.getSelectionEnd(param1CharSequence);
                          CountryCodePicker.this.setSelectedCountry(cCPCountry1);
                        } 
                        CountryCodePicker.this.lastCheckedAreaCode = str;
                      } 
                    } 
                  } 
                } 
                this.lastCheckedNumber = param1CharSequence.toString();
              } 
            } 
          }
        }; 
    return this.areaCodeCountryDetectorTextWatcher;
  }
  
  private CCPCountry getDefaultCountry() {
    return this.defaultCCPCountry;
  }
  
  private Phonenumber.PhoneNumber getEnteredPhoneNumber() throws NumberParseException {
    String str;
    EditText editText = this.editText_registeredCarrierNumber;
    if (editText != null) {
      str = PhoneNumberUtil.normalizeDigitsOnly(editText.getText().toString());
    } else {
      str = "";
    } 
    return getPhoneUtil().parse(str, getSelectedCountryNameCode());
  }
  
  private View getHolderView() {
    return this.holderView;
  }
  
  private Language getLanguageEnum(int paramInt) {
    return (paramInt < (Language.values()).length) ? Language.values()[paramInt] : Language.ENGLISH;
  }
  
  private PhoneNumberUtil getPhoneUtil() {
    if (this.phoneUtil == null)
      this.phoneUtil = PhoneNumberUtil.createInstance(this.context); 
    return this.phoneUtil;
  }
  
  private CCPCountry getSelectedCountry() {
    if (this.selectedCCPCountry == null)
      setSelectedCountry(getDefaultCountry()); 
    return this.selectedCCPCountry;
  }
  
  private PhoneNumberUtil.PhoneNumberType getSelectedHintNumberType() {
    switch (this.hintExampleNumberType) {
      default:
        return PhoneNumberUtil.PhoneNumberType.MOBILE;
      case null:
        return PhoneNumberUtil.PhoneNumberType.UNKNOWN;
      case null:
        return PhoneNumberUtil.PhoneNumberType.VOICEMAIL;
      case null:
        return PhoneNumberUtil.PhoneNumberType.UAN;
      case null:
        return PhoneNumberUtil.PhoneNumberType.PAGER;
      case null:
        return PhoneNumberUtil.PhoneNumberType.PERSONAL_NUMBER;
      case null:
        return PhoneNumberUtil.PhoneNumberType.VOIP;
      case null:
        return PhoneNumberUtil.PhoneNumberType.SHARED_COST;
      case null:
        return PhoneNumberUtil.PhoneNumberType.PREMIUM_RATE;
      case null:
        return PhoneNumberUtil.PhoneNumberType.TOLL_FREE;
      case null:
        return PhoneNumberUtil.PhoneNumberType.FIXED_LINE_OR_MOBILE;
      case null:
        return PhoneNumberUtil.PhoneNumberType.FIXED_LINE;
      case null:
        break;
    } 
    return PhoneNumberUtil.PhoneNumberType.MOBILE;
  }
  
  private LayoutInflater getmInflater() {
    return this.mInflater;
  }
  
  private void init(AttributeSet paramAttributeSet) {
    // Byte code:
    //   0: aload_0
    //   1: aload_0
    //   2: getfield context : Landroid/content/Context;
    //   5: invokestatic from : (Landroid/content/Context;)Landroid/view/LayoutInflater;
    //   8: putfield mInflater : Landroid/view/LayoutInflater;
    //   11: aload_1
    //   12: ifnull -> 31
    //   15: aload_0
    //   16: aload_1
    //   17: getstatic com/hbb20/CountryCodePicker.ANDROID_NAME_SPACE : Ljava/lang/String;
    //   20: ldc_w 'layout_width'
    //   23: invokeinterface getAttributeValue : (Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    //   28: putfield xmlWidth : Ljava/lang/String;
    //   31: aload_0
    //   32: invokevirtual removeAllViewsInLayout : ()V
    //   35: aload_1
    //   36: ifnull -> 116
    //   39: aload_0
    //   40: getfield xmlWidth : Ljava/lang/String;
    //   43: astore_2
    //   44: aload_2
    //   45: ifnull -> 116
    //   48: aload_2
    //   49: ldc_w '-1'
    //   52: invokevirtual equals : (Ljava/lang/Object;)Z
    //   55: ifne -> 97
    //   58: aload_0
    //   59: getfield xmlWidth : Ljava/lang/String;
    //   62: ldc_w '-1'
    //   65: invokevirtual equals : (Ljava/lang/Object;)Z
    //   68: ifne -> 97
    //   71: aload_0
    //   72: getfield xmlWidth : Ljava/lang/String;
    //   75: ldc_w 'fill_parent'
    //   78: invokevirtual equals : (Ljava/lang/Object;)Z
    //   81: ifne -> 97
    //   84: aload_0
    //   85: getfield xmlWidth : Ljava/lang/String;
    //   88: ldc_w 'match_parent'
    //   91: invokevirtual equals : (Ljava/lang/Object;)Z
    //   94: ifeq -> 116
    //   97: aload_0
    //   98: aload_0
    //   99: getfield mInflater : Landroid/view/LayoutInflater;
    //   102: getstatic com/hbb20/R$layout.layout_full_width_code_picker : I
    //   105: aload_0
    //   106: iconst_1
    //   107: invokevirtual inflate : (ILandroid/view/ViewGroup;Z)Landroid/view/View;
    //   110: putfield holderView : Landroid/view/View;
    //   113: goto -> 132
    //   116: aload_0
    //   117: aload_0
    //   118: getfield mInflater : Landroid/view/LayoutInflater;
    //   121: getstatic com/hbb20/R$layout.layout_code_picker : I
    //   124: aload_0
    //   125: iconst_1
    //   126: invokevirtual inflate : (ILandroid/view/ViewGroup;Z)Landroid/view/View;
    //   129: putfield holderView : Landroid/view/View;
    //   132: aload_0
    //   133: aload_0
    //   134: getfield holderView : Landroid/view/View;
    //   137: getstatic com/hbb20/R$id.textView_selectedCountry : I
    //   140: invokevirtual findViewById : (I)Landroid/view/View;
    //   143: checkcast android/widget/TextView
    //   146: putfield textView_selectedCountry : Landroid/widget/TextView;
    //   149: aload_0
    //   150: aload_0
    //   151: getfield holderView : Landroid/view/View;
    //   154: getstatic com/hbb20/R$id.countryCodeHolder : I
    //   157: invokevirtual findViewById : (I)Landroid/view/View;
    //   160: checkcast android/widget/RelativeLayout
    //   163: putfield holder : Landroid/widget/RelativeLayout;
    //   166: aload_0
    //   167: aload_0
    //   168: getfield holderView : Landroid/view/View;
    //   171: getstatic com/hbb20/R$id.imageView_arrow : I
    //   174: invokevirtual findViewById : (I)Landroid/view/View;
    //   177: checkcast android/widget/ImageView
    //   180: putfield imageViewArrow : Landroid/widget/ImageView;
    //   183: aload_0
    //   184: aload_0
    //   185: getfield holderView : Landroid/view/View;
    //   188: getstatic com/hbb20/R$id.image_flag : I
    //   191: invokevirtual findViewById : (I)Landroid/view/View;
    //   194: checkcast android/widget/ImageView
    //   197: putfield imageViewFlag : Landroid/widget/ImageView;
    //   200: aload_0
    //   201: aload_0
    //   202: getfield holderView : Landroid/view/View;
    //   205: getstatic com/hbb20/R$id.linear_flag_holder : I
    //   208: invokevirtual findViewById : (I)Landroid/view/View;
    //   211: checkcast android/widget/LinearLayout
    //   214: putfield linearFlagHolder : Landroid/widget/LinearLayout;
    //   217: aload_0
    //   218: aload_0
    //   219: getfield holderView : Landroid/view/View;
    //   222: getstatic com/hbb20/R$id.linear_flag_border : I
    //   225: invokevirtual findViewById : (I)Landroid/view/View;
    //   228: checkcast android/widget/LinearLayout
    //   231: putfield linearFlagBorder : Landroid/widget/LinearLayout;
    //   234: aload_0
    //   235: aload_0
    //   236: getfield holderView : Landroid/view/View;
    //   239: getstatic com/hbb20/R$id.rlClickConsumer : I
    //   242: invokevirtual findViewById : (I)Landroid/view/View;
    //   245: checkcast android/widget/RelativeLayout
    //   248: putfield relativeClickConsumer : Landroid/widget/RelativeLayout;
    //   251: aload_0
    //   252: aload_0
    //   253: putfield codePicker : Lcom/hbb20/CountryCodePicker;
    //   256: aload_1
    //   257: ifnull -> 265
    //   260: aload_0
    //   261: aload_1
    //   262: invokespecial applyCustomProperty : (Landroid/util/AttributeSet;)V
    //   265: aload_0
    //   266: getfield relativeClickConsumer : Landroid/widget/RelativeLayout;
    //   269: aload_0
    //   270: getfield countryCodeHolderClickListener : Landroid/view/View$OnClickListener;
    //   273: invokevirtual setOnClickListener : (Landroid/view/View$OnClickListener;)V
    //   276: return
  }
  
  private boolean isAlreadyInList(CCPCountry paramCCPCountry, List<CCPCountry> paramList) {
    if (paramCCPCountry != null && paramList != null) {
      Iterator<CCPCountry> iterator = paramList.iterator();
      while (iterator.hasNext()) {
        if (((CCPCountry)iterator.next()).getNameCode().equalsIgnoreCase(paramCCPCountry.getNameCode()))
          return true; 
      } 
    } 
    return false;
  }
  
  private boolean isInternationalFormattingOnlyEnabled() {
    return this.internationalFormattingOnly;
  }
  
  private boolean isNameCodeInCustomMasterList(String paramString) {
    Iterator<CCPCountry> iterator = CCPCountry.getCustomMasterCountryList(this.context, this).iterator();
    while (iterator.hasNext()) {
      if (((CCPCountry)iterator.next()).nameCode.equalsIgnoreCase(paramString))
        return true; 
    } 
    return false;
  }
  
  private boolean isNumberAutoFormattingEnabled() {
    return this.numberAutoFormattingEnabled;
  }
  
  private void loadLastSelectedCountryInCCP() {
    String str = this.context.getSharedPreferences(this.CCP_PREF_FILE, 0).getString(this.selectionMemoryTag, null);
    if (str != null)
      setCountryForNameCode(str); 
  }
  
  private void refreshArrowViewVisibility() {
    if (this.showArrow) {
      this.imageViewArrow.setVisibility(0);
    } else {
      this.imageViewArrow.setVisibility(8);
    } 
  }
  
  private void refreshFlagVisibility() {
    if (this.showFlag) {
      if (this.ccpUseEmoji) {
        this.linearFlagHolder.setVisibility(8);
      } else {
        this.linearFlagHolder.setVisibility(0);
      } 
    } else {
      this.linearFlagHolder.setVisibility(8);
    } 
  }
  
  private void setCustomDefaultLanguage(Language paramLanguage) {
    this.customDefaultLanguage = paramLanguage;
    updateLanguageToApply();
    if (this.selectedCCPCountry != null) {
      CCPCountry cCPCountry = CCPCountry.getCountryForNameCodeFromLibraryMasterList(this.context, getLanguageToApply(), this.selectedCCPCountry.getNameCode());
      if (cCPCountry != null)
        setSelectedCountry(cCPCountry); 
    } 
  }
  
  private void setDefaultCountry(CCPCountry paramCCPCountry) {
    this.defaultCCPCountry = paramCCPCountry;
  }
  
  private void setHolder(RelativeLayout paramRelativeLayout) {
    this.holder = paramRelativeLayout;
  }
  
  private void setHolderView(View paramView) {
    this.holderView = paramView;
  }
  
  private void updateCountryGroup() {
    this.currentCountryGroup = CCPCountryGroup.getCountryGroupForPhoneCode(getSelectedCountryCodeAsInt());
  }
  
  private void updateFormattingTextWatcher() {
    EditText editText = this.editText_registeredCarrierNumber;
    if (editText != null && this.selectedCCPCountry != null) {
      String str = PhoneNumberUtil.normalizeDigitsOnly(getEditText_registeredCarrierNumber().getText().toString());
      InternationalPhoneTextWatcher internationalPhoneTextWatcher = this.formattingTextWatcher;
      if (internationalPhoneTextWatcher != null)
        this.editText_registeredCarrierNumber.removeTextChangedListener(internationalPhoneTextWatcher); 
      TextWatcher textWatcher = this.areaCodeCountryDetectorTextWatcher;
      if (textWatcher != null)
        this.editText_registeredCarrierNumber.removeTextChangedListener(textWatcher); 
      if (this.numberAutoFormattingEnabled) {
        textWatcher = new InternationalPhoneTextWatcher(this.context, getSelectedCountryNameCode(), getSelectedCountryCodeAsInt(), this.internationalFormattingOnly);
        this.formattingTextWatcher = (InternationalPhoneTextWatcher)textWatcher;
        this.editText_registeredCarrierNumber.addTextChangedListener(textWatcher);
      } 
      if (this.detectCountryWithAreaCode) {
        textWatcher = getCountryDetectorTextWatcher();
        this.areaCodeCountryDetectorTextWatcher = textWatcher;
        this.editText_registeredCarrierNumber.addTextChangedListener(textWatcher);
      } 
      this.editText_registeredCarrierNumber.setText("");
      this.editText_registeredCarrierNumber.setText(str);
      editText = this.editText_registeredCarrierNumber;
      editText.setSelection(editText.getText().length());
    } else if (editText == null) {
      Log.v(TAG, "updateFormattingTextWatcher: EditText not registered " + this.selectionMemoryTag);
    } else {
      Log.v(TAG, "updateFormattingTextWatcher: selected country is null " + this.selectionMemoryTag);
    } 
  }
  
  private void updateHint() {
    if (this.editText_registeredCarrierNumber != null && this.hintExampleNumberEnabled) {
      Phonenumber.PhoneNumber phoneNumber = getPhoneUtil().getExampleNumberForType(getSelectedCountryNameCode(), getSelectedHintNumberType());
      String str1 = "";
      if (phoneNumber != null) {
        str1 = phoneNumber.getNationalNumber() + "";
        String str = PhoneNumberUtils.formatNumber(getSelectedCountryCodeWithPlus() + str1, getSelectedCountryNameCode());
        str1 = str;
        if (str != null)
          str1 = str.substring(getSelectedCountryCodeWithPlus().length()).trim(); 
      } 
      String str2 = str1;
      if (str1 == null)
        str2 = this.originalHint; 
      this.editText_registeredCarrierNumber.setHint(str2);
    } 
  }
  
  private void updateLanguageToApply() {
    if (isInEditMode()) {
      Language language = this.customDefaultLanguage;
      if (language != null) {
        this.languageToApply = language;
      } else {
        this.languageToApply = Language.ENGLISH;
      } 
    } else if (isAutoDetectLanguageEnabled()) {
      Language language = getCCPLanguageFromLocale();
      if (language == null) {
        if (getCustomDefaultLanguage() != null) {
          this.languageToApply = getCustomDefaultLanguage();
        } else {
          this.languageToApply = Language.ENGLISH;
        } 
      } else {
        this.languageToApply = language;
      } 
    } else if (getCustomDefaultLanguage() != null) {
      this.languageToApply = this.customDefaultLanguage;
    } else {
      this.languageToApply = Language.ENGLISH;
    } 
  }
  
  private void updateValidityTextWatcher() {
    try {
      this.editText_registeredCarrierNumber.removeTextChangedListener(this.validityTextWatcher);
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
    boolean bool = isValidFullNumber();
    this.reportedValidity = bool;
    PhoneNumberValidityChangeListener phoneNumberValidityChangeListener = this.phoneNumberValidityChangeListener;
    if (phoneNumberValidityChangeListener != null)
      phoneNumberValidityChangeListener.onValidityChanged(bool); 
    TextWatcher textWatcher = new TextWatcher() {
        final CountryCodePicker this$0;
        
        public void afterTextChanged(Editable param1Editable) {
          if (CountryCodePicker.this.phoneNumberValidityChangeListener != null) {
            boolean bool = CountryCodePicker.this.isValidFullNumber();
            if (bool != CountryCodePicker.this.reportedValidity) {
              CountryCodePicker.this.reportedValidity = bool;
              CountryCodePicker.this.phoneNumberValidityChangeListener.onValidityChanged(CountryCodePicker.this.reportedValidity);
            } 
          } 
        }
        
        public void beforeTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {}
        
        public void onTextChanged(CharSequence param1CharSequence, int param1Int1, int param1Int2, int param1Int3) {}
      };
    this.validityTextWatcher = textWatcher;
    this.editText_registeredCarrierNumber.addTextChangedListener(textWatcher);
  }
  
  public void changeDefaultLanguage(Language paramLanguage) {
    setCustomDefaultLanguage(paramLanguage);
  }
  
  public void deregisterCarrierNumberEditText() {
    EditText editText = this.editText_registeredCarrierNumber;
    if (editText != null) {
      try {
        editText.removeTextChangedListener(this.validityTextWatcher);
      } catch (Exception exception) {}
      try {
        this.editText_registeredCarrierNumber.removeTextChangedListener(this.formattingTextWatcher);
      } catch (Exception exception) {}
      this.editText_registeredCarrierNumber.setHint("");
      this.editText_registeredCarrierNumber = null;
    } 
  }
  
  public boolean detectLocaleCountry(boolean paramBoolean) {
    try {
      String str = (this.context.getResources().getConfiguration()).locale.getCountry();
      if (str == null || str.isEmpty() || !isNameCodeInCustomMasterList(str)) {
        if (paramBoolean)
          resetToDefaultCountry(); 
        return false;
      } 
      setSelectedCountry(CCPCountry.getCountryForNameCodeFromLibraryMasterList(getContext(), getLanguageToApply(), str));
      return true;
    } catch (Exception exception) {
      exception.printStackTrace();
      if (paramBoolean)
        resetToDefaultCountry(); 
      return false;
    } 
  }
  
  public boolean detectNetworkCountry(boolean paramBoolean) {
    try {
      String str = ((TelephonyManager)this.context.getSystemService("phone")).getNetworkCountryIso();
      if (str == null || str.isEmpty() || !isNameCodeInCustomMasterList(str)) {
        if (paramBoolean)
          resetToDefaultCountry(); 
        return false;
      } 
      setSelectedCountry(CCPCountry.getCountryForNameCodeFromLibraryMasterList(getContext(), getLanguageToApply(), str));
      return true;
    } catch (Exception exception) {
      exception.printStackTrace();
      if (paramBoolean)
        resetToDefaultCountry(); 
      return false;
    } 
  }
  
  public boolean detectSIMCountry(boolean paramBoolean) {
    try {
      String str = ((TelephonyManager)this.context.getSystemService("phone")).getSimCountryIso();
      if (str == null || str.isEmpty() || !isNameCodeInCustomMasterList(str)) {
        if (paramBoolean)
          resetToDefaultCountry(); 
        return false;
      } 
      setSelectedCountry(CCPCountry.getCountryForNameCodeFromLibraryMasterList(getContext(), getLanguageToApply(), str));
      return true;
    } catch (Exception exception) {
      exception.printStackTrace();
      if (paramBoolean)
        resetToDefaultCountry(); 
      return false;
    } 
  }
  
  public void enableDialogInitialScrollToSelection(boolean paramBoolean) {
    this.ccpDialogInitialScrollToSelection = this.ccpDialogInitialScrollToSelection;
  }
  
  public boolean getCcpDialogShowFlag() {
    return this.ccpDialogShowFlag;
  }
  
  public boolean getCcpDialogShowNameCode() {
    return this.ccpDialogShowNameCode;
  }
  
  public boolean getCcpDialogShowTitle() {
    return this.ccpDialogShowTitle;
  }
  
  public int getContentColor() {
    return this.contentColor;
  }
  
  TextGravity getCurrentTextGravity() {
    return this.currentTextGravity;
  }
  
  Language getCustomDefaultLanguage() {
    return this.customDefaultLanguage;
  }
  
  List<CCPCountry> getCustomMasterCountriesList() {
    return this.customMasterCountriesList;
  }
  
  String getCustomMasterCountriesParam() {
    return this.customMasterCountriesParam;
  }
  
  public String getDefaultCountryCode() {
    return this.defaultCCPCountry.phoneCode;
  }
  
  public int getDefaultCountryCodeAsInt() {
    boolean bool;
    try {
      bool = Integer.parseInt(getDefaultCountryCode());
    } catch (Exception exception) {
      exception.printStackTrace();
      bool = false;
    } 
    return bool;
  }
  
  public String getDefaultCountryCodeWithPlus() {
    return "+" + getDefaultCountryCode();
  }
  
  public String getDefaultCountryName() {
    CCPCountry cCPCountry = getDefaultCountry();
    return (cCPCountry == null) ? "" : cCPCountry.name;
  }
  
  public String getDefaultCountryNameCode() {
    CCPCountry cCPCountry = getDefaultCountry();
    return (cCPCountry == null) ? "" : cCPCountry.nameCode.toUpperCase();
  }
  
  int getDialogBackgroundColor() {
    return this.dialogBackgroundColor;
  }
  
  int getDialogBackgroundResId() {
    return this.dialogBackgroundResId;
  }
  
  public float getDialogCornerRadius() {
    return this.dialogCornerRadius;
  }
  
  protected DialogEventsListener getDialogEventsListener() {
    return this.dialogEventsListener;
  }
  
  int getDialogSearchEditTextTintColor() {
    return this.dialogSearchEditTextTintColor;
  }
  
  int getDialogTextColor() {
    return this.dialogTextColor;
  }
  
  String getDialogTitle() {
    String str2 = CCPCountry.getDialogTitle(this.context, getLanguageToApply());
    CustomDialogTextProvider customDialogTextProvider = this.customDialogTextProvider;
    String str1 = str2;
    if (customDialogTextProvider != null)
      str1 = customDialogTextProvider.getCCPDialogTitle(getLanguageToApply(), str2); 
    return str1;
  }
  
  Typeface getDialogTypeFace() {
    return this.dialogTypeFace;
  }
  
  int getDialogTypeFaceStyle() {
    return this.dialogTypeFaceStyle;
  }
  
  EditText getEditText_registeredCarrierNumber() {
    return this.editText_registeredCarrierNumber;
  }
  
  int getFastScrollerBubbleColor() {
    return this.fastScrollerBubbleColor;
  }
  
  int getFastScrollerBubbleTextAppearance() {
    return this.fastScrollerBubbleTextAppearance;
  }
  
  int getFastScrollerHandleColor() {
    return this.fastScrollerHandleColor;
  }
  
  public String getFormattedFullNumber() {
    try {
      Phonenumber.PhoneNumber phoneNumber = getEnteredPhoneNumber();
      StringBuilder stringBuilder = new StringBuilder();
      this("+");
      return stringBuilder.append(getPhoneUtil().format(phoneNumber, PhoneNumberUtil.PhoneNumberFormat.INTERNATIONAL).substring(1)).toString();
    } catch (NumberParseException numberParseException) {
      Log.e(TAG, "getFullNumber: Could not parse number");
      return getFullNumberWithPlus();
    } 
  }
  
  public String getFullNumber() {
    try {
      Phonenumber.PhoneNumber phoneNumber = getEnteredPhoneNumber();
      return getPhoneUtil().format(phoneNumber, PhoneNumberUtil.PhoneNumberFormat.E164).substring(1);
    } catch (NumberParseException numberParseException) {
      Log.e(TAG, "getFullNumber: Could not parse number");
      return getSelectedCountryCode() + PhoneNumberUtil.normalizeDigitsOnly(this.editText_registeredCarrierNumber.getText().toString());
    } 
  }
  
  public String getFullNumberWithPlus() {
    return "+" + getFullNumber();
  }
  
  public RelativeLayout getHolder() {
    return this.holder;
  }
  
  public ImageView getImageViewFlag() {
    return this.imageViewFlag;
  }
  
  public Language getLanguageToApply() {
    if (this.languageToApply == null)
      updateLanguageToApply(); 
    return this.languageToApply;
  }
  
  String getNoResultACK() {
    String str2 = CCPCountry.getNoResultFoundAckMessage(this.context, getLanguageToApply());
    CustomDialogTextProvider customDialogTextProvider = this.customDialogTextProvider;
    String str1 = str2;
    if (customDialogTextProvider != null)
      str1 = customDialogTextProvider.getCCPDialogNoResultACK(getLanguageToApply(), str2); 
    return str1;
  }
  
  String getSearchHintText() {
    String str2 = CCPCountry.getSearchHintMessage(this.context, getLanguageToApply());
    CustomDialogTextProvider customDialogTextProvider = this.customDialogTextProvider;
    String str1 = str2;
    if (customDialogTextProvider != null)
      str1 = customDialogTextProvider.getCCPDialogSearchHintText(getLanguageToApply(), str2); 
    return str1;
  }
  
  public String getSelectedCountryCode() {
    return (getSelectedCountry()).phoneCode;
  }
  
  public int getSelectedCountryCodeAsInt() {
    boolean bool;
    try {
      bool = Integer.parseInt(getSelectedCountryCode());
    } catch (Exception exception) {
      exception.printStackTrace();
      bool = false;
    } 
    return bool;
  }
  
  public String getSelectedCountryCodeWithPlus() {
    return "+" + getSelectedCountryCode();
  }
  
  public String getSelectedCountryEnglishName() {
    return getSelectedCountry().getEnglishName();
  }
  
  public int getSelectedCountryFlagResourceId() {
    return (getSelectedCountry()).flagResID;
  }
  
  public String getSelectedCountryName() {
    return (getSelectedCountry()).name;
  }
  
  public String getSelectedCountryNameCode() {
    return (getSelectedCountry()).nameCode.toUpperCase();
  }
  
  public TextView getTextView_selectedCountry() {
    return this.textView_selectedCountry;
  }
  
  boolean isAutoDetectCountryEnabled() {
    return this.autoDetectCountryEnabled;
  }
  
  boolean isAutoDetectLanguageEnabled() {
    return this.autoDetectLanguageEnabled;
  }
  
  boolean isCcpClickable() {
    return this.ccpClickable;
  }
  
  boolean isCcpDialogShowPhoneCode() {
    return this.ccpDialogShowPhoneCode;
  }
  
  public boolean isDialogInitialScrollToSelectionEnabled() {
    return this.ccpDialogInitialScrollToSelection;
  }
  
  boolean isDialogKeyboardAutoPopup() {
    return this.dialogKeyboardAutoPopup;
  }
  
  public boolean isSearchAllowed() {
    return this.searchAllowed;
  }
  
  protected boolean isShowCloseIcon() {
    return this.showCloseIcon;
  }
  
  boolean isShowFastScroller() {
    return this.showFastScroller;
  }
  
  boolean isShowPhoneCode() {
    return this.showPhoneCode;
  }
  
  public boolean isValidFullNumber() {
    try {
      if (getEditText_registeredCarrierNumber() != null && getEditText_registeredCarrierNumber().getText().length() != 0) {
        PhoneNumberUtil phoneNumberUtil = getPhoneUtil();
        StringBuilder stringBuilder = new StringBuilder();
        this("+");
        Phonenumber.PhoneNumber phoneNumber = phoneNumberUtil.parse(stringBuilder.append(this.selectedCCPCountry.getPhoneCode()).append(getEditText_registeredCarrierNumber().getText().toString()).toString(), this.selectedCCPCountry.getNameCode());
        return getPhoneUtil().isValidNumber(phoneNumber);
      } 
      if (getEditText_registeredCarrierNumber() == null)
        Toast.makeText(this.context, "No editText for Carrier number found.", 0).show(); 
    } catch (NumberParseException numberParseException) {}
    return false;
  }
  
  public void launchCountrySelectionDialog() {
    launchCountrySelectionDialog((String)null);
  }
  
  public void launchCountrySelectionDialog(String paramString) {
    CountryCodeDialog.openCountryCodeDialog(this.codePicker, paramString);
  }
  
  protected void onDetachedFromWindow() {
    CountryCodeDialog.clear();
    super.onDetachedFromWindow();
  }
  
  protected void onUserTappedCountry(CCPCountry paramCCPCountry) {
    CountryCodePicker countryCodePicker = this.codePicker;
    if (countryCodePicker.rememberLastSelection)
      countryCodePicker.storeSelectedCountryNameCode(paramCCPCountry.getNameCode()); 
    setSelectedCountry(paramCCPCountry);
  }
  
  public void overrideClickListener(View.OnClickListener paramOnClickListener) {
    this.customClickListener = paramOnClickListener;
  }
  
  void refreshCustomMasterList() {
    String str = this.customMasterCountriesParam;
    if (str == null || str.length() == 0) {
      str = this.excludedCountriesParam;
      if (str != null && str.length() != 0) {
        this.excludedCountriesParam = this.excludedCountriesParam.toLowerCase();
        List<CCPCountry> list1 = CCPCountry.getLibraryMasterCountryList(this.context, getLanguageToApply());
        ArrayList<CCPCountry> arrayList = new ArrayList();
        for (CCPCountry cCPCountry : list1) {
          if (!this.excludedCountriesParam.contains(cCPCountry.getNameCode().toLowerCase()))
            arrayList.add(cCPCountry); 
        } 
        if (arrayList.size() > 0) {
          this.customMasterCountriesList = arrayList;
        } else {
          this.customMasterCountriesList = null;
        } 
      } else {
        this.customMasterCountriesList = null;
      } 
    } else {
      ArrayList<CCPCountry> arrayList = new ArrayList();
      for (String str1 : this.customMasterCountriesParam.split(",")) {
        CCPCountry cCPCountry = CCPCountry.getCountryForNameCodeFromLibraryMasterList(getContext(), getLanguageToApply(), str1);
        if (cCPCountry != null && !isAlreadyInList(cCPCountry, arrayList))
          arrayList.add(cCPCountry); 
      } 
      if (arrayList.size() == 0) {
        this.customMasterCountriesList = null;
      } else {
        this.customMasterCountriesList = arrayList;
      } 
    } 
    List<CCPCountry> list = this.customMasterCountriesList;
    if (list != null) {
      Iterator<CCPCountry> iterator = list.iterator();
      while (iterator.hasNext())
        ((CCPCountry)iterator.next()).log(); 
    } 
  }
  
  void refreshPreferredCountries() {
    String str = this.countryPreference;
    if (str == null || str.length() == 0) {
      this.preferredCountries = null;
    } else {
      ArrayList<CCPCountry> arrayList = new ArrayList();
      for (String str1 : this.countryPreference.split(",")) {
        CCPCountry cCPCountry = CCPCountry.getCountryForNameCodeFromCustomMasterList(getContext(), this.customMasterCountriesList, getLanguageToApply(), str1);
        if (cCPCountry != null && !isAlreadyInList(cCPCountry, arrayList))
          arrayList.add(cCPCountry); 
      } 
      if (arrayList.size() == 0) {
        this.preferredCountries = null;
      } else {
        this.preferredCountries = arrayList;
      } 
    } 
    List<CCPCountry> list = this.preferredCountries;
    if (list != null) {
      Iterator<CCPCountry> iterator = list.iterator();
      while (iterator.hasNext())
        ((CCPCountry)iterator.next()).log(); 
    } 
  }
  
  public void registerCarrierNumberEditText(EditText paramEditText) {
    setEditText_registeredCarrierNumber(paramEditText);
  }
  
  public void resetToDefaultCountry() {
    CCPCountry cCPCountry = CCPCountry.getCountryForNameCodeFromLibraryMasterList(getContext(), getLanguageToApply(), getDefaultCountryNameCode());
    this.defaultCCPCountry = cCPCountry;
    setSelectedCountry(cCPCountry);
  }
  
  public void setArrowColor(int paramInt) {
    this.arrowColor = paramInt;
    if (paramInt == -99) {
      paramInt = this.contentColor;
      if (paramInt != -99)
        this.imageViewArrow.setColorFilter(paramInt, PorterDuff.Mode.SRC_IN); 
    } else {
      this.imageViewArrow.setColorFilter(paramInt, PorterDuff.Mode.SRC_IN);
    } 
  }
  
  public void setArrowSize(int paramInt) {
    if (paramInt > 0) {
      RelativeLayout.LayoutParams layoutParams = (RelativeLayout.LayoutParams)this.imageViewArrow.getLayoutParams();
      layoutParams.width = paramInt;
      layoutParams.height = paramInt;
      this.imageViewArrow.setLayoutParams((ViewGroup.LayoutParams)layoutParams);
    } 
  }
  
  public void setAutoDetectedCountry(boolean paramBoolean) {
    byte b = 0;
    boolean bool = false;
    while (true) {
      boolean bool1 = bool;
      try {
        if (b < this.selectedAutoDetectionPref.representation.length()) {
          switch (this.selectedAutoDetectionPref.representation.charAt(b)) {
            case '3':
              bool = detectLocaleCountry(false);
              break;
            case '2':
              bool = detectNetworkCountry(false);
              break;
            case '1':
              bool = detectSIMCountry(false);
              break;
          } 
          if (bool) {
            bool1 = bool;
          } else {
            FailureListener failureListener = this.failureListener;
            if (failureListener != null)
              failureListener.onCountryAutoDetectionFailed(); 
            b++;
            continue;
          } 
        } 
        if (!bool1 && paramBoolean)
          resetToDefaultCountry(); 
        break;
      } catch (Exception exception) {
        exception.printStackTrace();
        Log.w(TAG, "setAutoDetectCountry: Exception" + exception.getMessage());
        if (paramBoolean)
          resetToDefaultCountry(); 
      } 
      return;
    } 
  }
  
  public void setAutoDetectionFailureListener(FailureListener paramFailureListener) {
    this.failureListener = paramFailureListener;
  }
  
  public void setCcpClickable(boolean paramBoolean) {
    this.ccpClickable = paramBoolean;
    if (!paramBoolean) {
      this.relativeClickConsumer.setOnClickListener(null);
      this.relativeClickConsumer.setClickable(false);
      this.relativeClickConsumer.setEnabled(false);
    } else {
      this.relativeClickConsumer.setOnClickListener(this.countryCodeHolderClickListener);
      this.relativeClickConsumer.setClickable(true);
      this.relativeClickConsumer.setEnabled(true);
    } 
  }
  
  public void setCcpDialogShowFlag(boolean paramBoolean) {
    this.ccpDialogShowFlag = paramBoolean;
  }
  
  public void setCcpDialogShowNameCode(boolean paramBoolean) {
    this.ccpDialogShowNameCode = paramBoolean;
  }
  
  public void setCcpDialogShowPhoneCode(boolean paramBoolean) {
    this.ccpDialogShowPhoneCode = paramBoolean;
  }
  
  public void setCcpDialogShowTitle(boolean paramBoolean) {
    this.ccpDialogShowTitle = paramBoolean;
  }
  
  public void setContentColor(int paramInt) {
    this.contentColor = paramInt;
    this.textView_selectedCountry.setTextColor(paramInt);
    if (this.arrowColor == -99)
      this.imageViewArrow.setColorFilter(this.contentColor, PorterDuff.Mode.SRC_IN); 
  }
  
  public void setCountryAutoDetectionPref(AutoDetectionPref paramAutoDetectionPref) {
    this.selectedAutoDetectionPref = paramAutoDetectionPref;
  }
  
  public void setCountryForNameCode(String paramString) {
    CCPCountry cCPCountry = CCPCountry.getCountryForNameCodeFromLibraryMasterList(getContext(), getLanguageToApply(), paramString);
    if (cCPCountry == null) {
      if (this.defaultCCPCountry == null)
        this.defaultCCPCountry = CCPCountry.getCountryForCode(getContext(), getLanguageToApply(), this.preferredCountries, this.defaultCountryCode); 
      setSelectedCountry(this.defaultCCPCountry);
    } else {
      setSelectedCountry(cCPCountry);
    } 
  }
  
  public void setCountryForPhoneCode(int paramInt) {
    CCPCountry cCPCountry = CCPCountry.getCountryForCode(getContext(), getLanguageToApply(), this.preferredCountries, paramInt);
    if (cCPCountry == null) {
      if (this.defaultCCPCountry == null)
        this.defaultCCPCountry = CCPCountry.getCountryForCode(getContext(), getLanguageToApply(), this.preferredCountries, this.defaultCountryCode); 
      setSelectedCountry(this.defaultCCPCountry);
    } else {
      setSelectedCountry(cCPCountry);
    } 
  }
  
  public void setCountryPreference(String paramString) {
    this.countryPreference = paramString;
  }
  
  public void setCurrentTextGravity(TextGravity paramTextGravity) {
    this.currentTextGravity = paramTextGravity;
    applyTextGravity(paramTextGravity.enumIndex);
  }
  
  public void setCustomDialogTextProvider(CustomDialogTextProvider paramCustomDialogTextProvider) {
    this.customDialogTextProvider = paramCustomDialogTextProvider;
  }
  
  public void setCustomMasterCountries(String paramString) {
    this.customMasterCountriesParam = paramString;
  }
  
  void setCustomMasterCountriesList(List<CCPCountry> paramList) {
    this.customMasterCountriesList = paramList;
  }
  
  public void setDefaultCountryUsingNameCode(String paramString) {
    CCPCountry cCPCountry = CCPCountry.getCountryForNameCodeFromLibraryMasterList(getContext(), getLanguageToApply(), paramString);
    if (cCPCountry != null) {
      this.defaultCountryNameCode = cCPCountry.getNameCode();
      setDefaultCountry(cCPCountry);
    } 
  }
  
  @Deprecated
  public void setDefaultCountryUsingPhoneCode(int paramInt) {
    CCPCountry cCPCountry = CCPCountry.getCountryForCode(getContext(), getLanguageToApply(), this.preferredCountries, paramInt);
    if (cCPCountry != null) {
      this.defaultCountryCode = paramInt;
      setDefaultCountry(cCPCountry);
    } 
  }
  
  public void setDetectCountryWithAreaCode(boolean paramBoolean) {
    this.detectCountryWithAreaCode = paramBoolean;
    updateFormattingTextWatcher();
  }
  
  public void setDialogBackground(int paramInt) {
    this.dialogBackgroundResId = paramInt;
  }
  
  public void setDialogBackgroundColor(int paramInt) {
    this.dialogBackgroundColor = paramInt;
  }
  
  public void setDialogCornerRaius(float paramFloat) {
    this.dialogCornerRadius = paramFloat;
  }
  
  public void setDialogEventsListener(DialogEventsListener paramDialogEventsListener) {
    this.dialogEventsListener = paramDialogEventsListener;
  }
  
  public void setDialogKeyboardAutoPopup(boolean paramBoolean) {
    this.dialogKeyboardAutoPopup = paramBoolean;
  }
  
  public void setDialogSearchEditTextTintColor(int paramInt) {
    this.dialogSearchEditTextTintColor = paramInt;
  }
  
  public void setDialogTextColor(int paramInt) {
    this.dialogTextColor = paramInt;
  }
  
  public void setDialogTypeFace(Typeface paramTypeface) {
    try {
      this.dialogTypeFace = paramTypeface;
      this.dialogTypeFaceStyle = -99;
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public void setDialogTypeFace(Typeface paramTypeface, int paramInt) {
    try {
      this.dialogTypeFace = paramTypeface;
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  void setEditText_registeredCarrierNumber(EditText paramEditText) {
    this.editText_registeredCarrierNumber = paramEditText;
    if (paramEditText.getHint() != null)
      this.originalHint = this.editText_registeredCarrierNumber.getHint().toString(); 
    updateValidityTextWatcher();
    updateFormattingTextWatcher();
    updateHint();
  }
  
  public void setExcludedCountries(String paramString) {
    this.excludedCountriesParam = paramString;
    refreshCustomMasterList();
  }
  
  public void setFastScrollerBubbleColor(int paramInt) {
    this.fastScrollerBubbleColor = paramInt;
  }
  
  public void setFastScrollerBubbleTextAppearance(int paramInt) {
    this.fastScrollerBubbleTextAppearance = paramInt;
  }
  
  public void setFastScrollerHandleColor(int paramInt) {
    this.fastScrollerHandleColor = paramInt;
  }
  
  public void setFlagBorderColor(int paramInt) {
    this.borderFlagColor = paramInt;
    this.linearFlagBorder.setBackgroundColor(paramInt);
  }
  
  public void setFlagSize(int paramInt) {
    (this.imageViewFlag.getLayoutParams()).height = paramInt;
    this.imageViewFlag.requestLayout();
  }
  
  public void setFullNumber(String paramString) {
    CCPCountry cCPCountry2 = CCPCountry.getCountryForNumber(getContext(), getLanguageToApply(), this.preferredCountries, paramString);
    CCPCountry cCPCountry1 = cCPCountry2;
    if (cCPCountry2 == null)
      cCPCountry1 = getDefaultCountry(); 
    setSelectedCountry(cCPCountry1);
    paramString = detectCarrierNumber(paramString, cCPCountry1);
    if (getEditText_registeredCarrierNumber() != null) {
      getEditText_registeredCarrierNumber().setText(paramString);
      updateFormattingTextWatcher();
    } else {
      Log.w(TAG, "EditText for carrier number is not registered. Register it using registerCarrierNumberEditText() before getFullNumber() or setFullNumber().");
    } 
  }
  
  public void setHintExampleNumberEnabled(boolean paramBoolean) {
    this.hintExampleNumberEnabled = paramBoolean;
    updateHint();
  }
  
  public void setHintExampleNumberType(PhoneNumberType paramPhoneNumberType) {
    this.hintExampleNumberType = paramPhoneNumberType;
    updateHint();
  }
  
  public void setImageViewFlag(ImageView paramImageView) {
    this.imageViewFlag = paramImageView;
  }
  
  public void setInternationalFormattingOnly(boolean paramBoolean) {
    this.internationalFormattingOnly = paramBoolean;
    if (this.editText_registeredCarrierNumber != null)
      updateFormattingTextWatcher(); 
  }
  
  void setLanguageToApply(Language paramLanguage) {
    this.languageToApply = paramLanguage;
  }
  
  public void setNumberAutoFormattingEnabled(boolean paramBoolean) {
    this.numberAutoFormattingEnabled = paramBoolean;
    if (this.editText_registeredCarrierNumber != null)
      updateFormattingTextWatcher(); 
  }
  
  public void setOnCountryChangeListener(OnCountryChangeListener paramOnCountryChangeListener) {
    this.onCountryChangeListener = paramOnCountryChangeListener;
  }
  
  public void setPhoneNumberValidityChangeListener(PhoneNumberValidityChangeListener paramPhoneNumberValidityChangeListener) {
    this.phoneNumberValidityChangeListener = paramPhoneNumberValidityChangeListener;
    if (this.editText_registeredCarrierNumber != null && paramPhoneNumberValidityChangeListener != null) {
      boolean bool = isValidFullNumber();
      this.reportedValidity = bool;
      paramPhoneNumberValidityChangeListener.onValidityChanged(bool);
    } 
  }
  
  public void setSearchAllowed(boolean paramBoolean) {
    this.searchAllowed = paramBoolean;
  }
  
  void setSelectedCountry(CCPCountry paramCCPCountry) {
    CCPTalkBackTextProvider cCPTalkBackTextProvider = this.talkBackTextProvider;
    if (cCPTalkBackTextProvider != null && cCPTalkBackTextProvider.getTalkBackTextForCountry(paramCCPCountry) != null)
      this.textView_selectedCountry.setContentDescription(this.talkBackTextProvider.getTalkBackTextForCountry(paramCCPCountry)); 
    this.countryDetectionBasedOnAreaAllowed = false;
    String str2 = "";
    this.lastCheckedAreaCode = "";
    CCPCountry cCPCountry = paramCCPCountry;
    if (paramCCPCountry == null) {
      paramCCPCountry = CCPCountry.getCountryForCode(getContext(), getLanguageToApply(), this.preferredCountries, this.defaultCountryCode);
      cCPCountry = paramCCPCountry;
      if (paramCCPCountry == null)
        return; 
    } 
    this.selectedCCPCountry = cCPCountry;
    String str1 = str2;
    if (this.showFlag) {
      str1 = str2;
      if (this.ccpUseEmoji)
        if (isInEditMode()) {
          if (this.ccpUseDummyEmojiForPreview) {
            str1 = "🏁​ ";
          } else {
            str1 = "" + CCPCountry.getFlagEmoji(cCPCountry) + "​ ";
          } 
        } else {
          str1 = "" + CCPCountry.getFlagEmoji(cCPCountry) + "  ";
        }  
    } 
    str2 = str1;
    if (this.showFullName)
      str2 = str1 + cCPCountry.getName(); 
    str1 = str2;
    if (this.showNameCode)
      if (this.showFullName) {
        str1 = str2 + " (" + cCPCountry.getNameCode().toUpperCase() + ")";
      } else {
        str1 = str2 + " " + cCPCountry.getNameCode().toUpperCase();
      }  
    str2 = str1;
    if (this.showPhoneCode) {
      str2 = str1;
      if (str1.length() > 0)
        str2 = str1 + "  "; 
      str2 = str2 + "+" + cCPCountry.getPhoneCode();
    } 
    this.textView_selectedCountry.setText(str2);
    if (!this.showFlag && str2.length() == 0) {
      str1 = str2 + "+" + cCPCountry.getPhoneCode();
      this.textView_selectedCountry.setText(str1);
    } 
    this.imageViewFlag.setImageResource(cCPCountry.getFlagID());
    OnCountryChangeListener onCountryChangeListener = this.onCountryChangeListener;
    if (onCountryChangeListener != null)
      onCountryChangeListener.onCountrySelected(); 
    updateFormattingTextWatcher();
    updateHint();
    if (this.editText_registeredCarrierNumber != null && this.phoneNumberValidityChangeListener != null) {
      boolean bool = isValidFullNumber();
      this.reportedValidity = bool;
      this.phoneNumberValidityChangeListener.onValidityChanged(bool);
    } 
    this.countryDetectionBasedOnAreaAllowed = true;
    if (this.countryChangedDueToAreaCode)
      try {
        this.editText_registeredCarrierNumber.setSelection(this.lastCursorPosition);
        this.countryChangedDueToAreaCode = false;
      } catch (Exception exception) {
        exception.printStackTrace();
      }  
    updateCountryGroup();
  }
  
  public void setShowFastScroller(boolean paramBoolean) {
    this.showFastScroller = paramBoolean;
  }
  
  public void setShowPhoneCode(boolean paramBoolean) {
    this.showPhoneCode = paramBoolean;
    setSelectedCountry(this.selectedCCPCountry);
  }
  
  public void setTalkBackTextProvider(CCPTalkBackTextProvider paramCCPTalkBackTextProvider) {
    this.talkBackTextProvider = paramCCPTalkBackTextProvider;
    setSelectedCountry(this.selectedCCPCountry);
  }
  
  public void setTextSize(int paramInt) {
    if (paramInt > 0) {
      this.textView_selectedCountry.setTextSize(0, paramInt);
      setArrowSize(paramInt);
      setFlagSize(paramInt);
    } 
  }
  
  public void setTextView_selectedCountry(TextView paramTextView) {
    this.textView_selectedCountry = paramTextView;
  }
  
  public void setTypeFace(Typeface paramTypeface) {
    try {
      this.textView_selectedCountry.setTypeface(paramTypeface);
      setDialogTypeFace(paramTypeface);
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public void setTypeFace(Typeface paramTypeface, int paramInt) {
    try {
      this.textView_selectedCountry.setTypeface(paramTypeface, paramInt);
      setDialogTypeFace(paramTypeface, paramInt);
    } catch (Exception exception) {
      exception.printStackTrace();
    } 
  }
  
  public void showArrow(boolean paramBoolean) {
    this.showArrow = paramBoolean;
    refreshArrowViewVisibility();
  }
  
  public void showCloseIcon(boolean paramBoolean) {
    this.showCloseIcon = paramBoolean;
  }
  
  public void showFlag(boolean paramBoolean) {
    this.showFlag = paramBoolean;
    refreshFlagVisibility();
    if (!isInEditMode())
      setSelectedCountry(this.selectedCCPCountry); 
  }
  
  public void showFullName(boolean paramBoolean) {
    this.showFullName = paramBoolean;
    setSelectedCountry(this.selectedCCPCountry);
  }
  
  public void showNameCode(boolean paramBoolean) {
    this.showNameCode = paramBoolean;
    setSelectedCountry(this.selectedCCPCountry);
  }
  
  void storeSelectedCountryNameCode(String paramString) {
    SharedPreferences.Editor editor = this.context.getSharedPreferences(this.CCP_PREF_FILE, 0).edit();
    editor.putString(this.selectionMemoryTag, paramString);
    editor.apply();
  }
  
  public void useFlagEmoji(boolean paramBoolean) {
    this.ccpUseEmoji = paramBoolean;
    refreshFlagVisibility();
    setSelectedCountry(this.selectedCCPCountry);
  }
  
  public enum AutoDetectionPref {
    LOCALE_NETWORK, LOCALE_NETWORK_SIM, LOCALE_ONLY, LOCALE_SIM, LOCALE_SIM_NETWORK, NETWORK_LOCALE, NETWORK_LOCALE_SIM, NETWORK_ONLY, NETWORK_SIM, NETWORK_SIM_LOCALE, SIM_LOCALE, SIM_LOCALE_NETWORK, SIM_NETWORK, SIM_NETWORK_LOCALE, SIM_ONLY;
    
    private static final AutoDetectionPref[] $VALUES;
    
    String representation;
    
    static {
      AutoDetectionPref autoDetectionPref1 = new AutoDetectionPref("SIM_ONLY", 0, "1");
      SIM_ONLY = autoDetectionPref1;
      AutoDetectionPref autoDetectionPref11 = new AutoDetectionPref("NETWORK_ONLY", 1, "2");
      NETWORK_ONLY = autoDetectionPref11;
      AutoDetectionPref autoDetectionPref9 = new AutoDetectionPref("LOCALE_ONLY", 2, "3");
      LOCALE_ONLY = autoDetectionPref9;
      AutoDetectionPref autoDetectionPref15 = new AutoDetectionPref("SIM_NETWORK", 3, "12");
      SIM_NETWORK = autoDetectionPref15;
      AutoDetectionPref autoDetectionPref10 = new AutoDetectionPref("NETWORK_SIM", 4, "21");
      NETWORK_SIM = autoDetectionPref10;
      AutoDetectionPref autoDetectionPref7 = new AutoDetectionPref("SIM_LOCALE", 5, "13");
      SIM_LOCALE = autoDetectionPref7;
      AutoDetectionPref autoDetectionPref12 = new AutoDetectionPref("LOCALE_SIM", 6, "31");
      LOCALE_SIM = autoDetectionPref12;
      AutoDetectionPref autoDetectionPref14 = new AutoDetectionPref("NETWORK_LOCALE", 7, "23");
      NETWORK_LOCALE = autoDetectionPref14;
      AutoDetectionPref autoDetectionPref8 = new AutoDetectionPref("LOCALE_NETWORK", 8, "32");
      LOCALE_NETWORK = autoDetectionPref8;
      AutoDetectionPref autoDetectionPref5 = new AutoDetectionPref("SIM_NETWORK_LOCALE", 9, "123");
      SIM_NETWORK_LOCALE = autoDetectionPref5;
      AutoDetectionPref autoDetectionPref6 = new AutoDetectionPref("SIM_LOCALE_NETWORK", 10, "132");
      SIM_LOCALE_NETWORK = autoDetectionPref6;
      AutoDetectionPref autoDetectionPref2 = new AutoDetectionPref("NETWORK_SIM_LOCALE", 11, "213");
      NETWORK_SIM_LOCALE = autoDetectionPref2;
      AutoDetectionPref autoDetectionPref4 = new AutoDetectionPref("NETWORK_LOCALE_SIM", 12, "231");
      NETWORK_LOCALE_SIM = autoDetectionPref4;
      AutoDetectionPref autoDetectionPref3 = new AutoDetectionPref("LOCALE_SIM_NETWORK", 13, "312");
      LOCALE_SIM_NETWORK = autoDetectionPref3;
      AutoDetectionPref autoDetectionPref13 = new AutoDetectionPref("LOCALE_NETWORK_SIM", 14, "321");
      LOCALE_NETWORK_SIM = autoDetectionPref13;
      $VALUES = new AutoDetectionPref[] { 
          autoDetectionPref1, autoDetectionPref11, autoDetectionPref9, autoDetectionPref15, autoDetectionPref10, autoDetectionPref7, autoDetectionPref12, autoDetectionPref14, autoDetectionPref8, autoDetectionPref5, 
          autoDetectionPref6, autoDetectionPref2, autoDetectionPref4, autoDetectionPref3, autoDetectionPref13 };
    }
    
    AutoDetectionPref(String param1String1) {
      this.representation = param1String1;
    }
    
    public static AutoDetectionPref getPrefForValue(String param1String) {
      for (AutoDetectionPref autoDetectionPref : values()) {
        if (autoDetectionPref.representation.equals(param1String))
          return autoDetectionPref; 
      } 
      return SIM_NETWORK_LOCALE;
    }
  }
  
  public static interface CustomDialogTextProvider {
    String getCCPDialogNoResultACK(CountryCodePicker.Language param1Language, String param1String);
    
    String getCCPDialogSearchHintText(CountryCodePicker.Language param1Language, String param1String);
    
    String getCCPDialogTitle(CountryCodePicker.Language param1Language, String param1String);
  }
  
  public static interface DialogEventsListener {
    void onCcpDialogCancel(DialogInterface param1DialogInterface);
    
    void onCcpDialogDismiss(DialogInterface param1DialogInterface);
    
    void onCcpDialogOpen(Dialog param1Dialog);
  }
  
  public static interface FailureListener {
    void onCountryAutoDetectionFailed();
  }
  
  public enum Language {
    AFRIKAANS, ARABIC, BENGALI, CHINESE_SIMPLIFIED, CHINESE_TRADITIONAL, CZECH, DANISH, DUTCH, ENGLISH, FARSI, FRENCH, GERMAN, GREEK, GUJARATI, HEBREW, HINDI, INDONESIA, ITALIAN, JAPANESE, KAZAKH, KOREAN, MARATHI, POLISH, PORTUGUESE, PUNJABI, RUSSIAN, SLOVAK, SLOVENIAN, SPANISH, SWEDISH, TAGALOG, THAI, TURKISH, UKRAINIAN, URDU, UZBEK, VIETNAMESE;
    
    private static final Language[] $VALUES;
    
    private String code;
    
    private String country;
    
    private String script;
    
    static {
      Language language15 = new Language("AFRIKAANS", 0, "af");
      AFRIKAANS = language15;
      Language language6 = new Language("ARABIC", 1, "ar");
      ARABIC = language6;
      Language language19 = new Language("BENGALI", 2, "bn");
      BENGALI = language19;
      Language language36 = new Language("CHINESE_SIMPLIFIED", 3, "zh", "CN", "Hans");
      CHINESE_SIMPLIFIED = language36;
      Language language4 = new Language("CHINESE_TRADITIONAL", 4, "zh", "TW", "Hant");
      CHINESE_TRADITIONAL = language4;
      Language language18 = new Language("CZECH", 5, "cs");
      CZECH = language18;
      Language language32 = new Language("DANISH", 6, "da");
      DANISH = language32;
      Language language25 = new Language("DUTCH", 7, "nl");
      DUTCH = language25;
      Language language1 = new Language("ENGLISH", 8, "en");
      ENGLISH = language1;
      Language language11 = new Language("FARSI", 9, "fa");
      FARSI = language11;
      Language language28 = new Language("FRENCH", 10, "fr");
      FRENCH = language28;
      Language language20 = new Language("GERMAN", 11, "de");
      GERMAN = language20;
      Language language7 = new Language("GREEK", 12, "el");
      GREEK = language7;
      Language language16 = new Language("GUJARATI", 13, "gu");
      GUJARATI = language16;
      Language language21 = new Language("HEBREW", 14, "iw");
      HEBREW = language21;
      Language language3 = new Language("HINDI", 15, "hi");
      HINDI = language3;
      Language language17 = new Language("INDONESIA", 16, "in");
      INDONESIA = language17;
      Language language2 = new Language("ITALIAN", 17, "it");
      ITALIAN = language2;
      Language language8 = new Language("JAPANESE", 18, "ja");
      JAPANESE = language8;
      Language language13 = new Language("KAZAKH", 19, "kk");
      KAZAKH = language13;
      Language language24 = new Language("KOREAN", 20, "ko");
      KOREAN = language24;
      Language language31 = new Language("MARATHI", 21, "mr");
      MARATHI = language31;
      Language language9 = new Language("POLISH", 22, "pl");
      POLISH = language9;
      Language language10 = new Language("PORTUGUESE", 23, "pt");
      PORTUGUESE = language10;
      Language language30 = new Language("PUNJABI", 24, "pa");
      PUNJABI = language30;
      Language language33 = new Language("RUSSIAN", 25, "ru");
      RUSSIAN = language33;
      Language language12 = new Language("SLOVAK", 26, "sk");
      SLOVAK = language12;
      Language language37 = new Language("SLOVENIAN", 27, "si");
      SLOVENIAN = language37;
      Language language34 = new Language("SPANISH", 28, "es");
      SPANISH = language34;
      Language language23 = new Language("SWEDISH", 29, "sv");
      SWEDISH = language23;
      Language language26 = new Language("TAGALOG", 30, "tl");
      TAGALOG = language26;
      Language language5 = new Language("THAI", 31, "th");
      THAI = language5;
      Language language22 = new Language("TURKISH", 32, "tr");
      TURKISH = language22;
      Language language35 = new Language("UKRAINIAN", 33, "uk");
      UKRAINIAN = language35;
      Language language29 = new Language("URDU", 34, "ur");
      URDU = language29;
      Language language27 = new Language("UZBEK", 35, "uz");
      UZBEK = language27;
      Language language14 = new Language("VIETNAMESE", 36, "vi");
      VIETNAMESE = language14;
      $VALUES = new Language[] { 
          language15, language6, language19, language36, language4, language18, language32, language25, language1, language11, 
          language28, language20, language7, language16, language21, language3, language17, language2, language8, language13, 
          language24, language31, language9, language10, language30, language33, language12, language37, language34, language23, 
          language26, language5, language22, language35, language29, language27, language14 };
    }
    
    Language(String param1String1) {
      this.code = param1String1;
    }
    
    Language(String param1String1, String param1String2, String param1String3) {
      this.code = param1String1;
      this.country = param1String2;
      this.script = param1String3;
    }
    
    public static Language forCountryNameCode(String param1String) {
      Language language = ENGLISH;
      for (Language language1 : values()) {
        if (language1.code.equals(param1String))
          language = language1; 
      } 
      return language;
    }
    
    public String getCode() {
      return this.code;
    }
    
    public String getCountry() {
      return this.country;
    }
    
    public String getScript() {
      return this.script;
    }
    
    public void setCode(String param1String) {
      this.code = param1String;
    }
    
    public void setCountry(String param1String) {
      this.country = param1String;
    }
    
    public void setScript(String param1String) {
      this.script = param1String;
    }
  }
  
  public static interface OnCountryChangeListener {
    void onCountrySelected();
  }
  
  public enum PhoneNumberType {
    FIXED_LINE, FIXED_LINE_OR_MOBILE, MOBILE, PAGER, PERSONAL_NUMBER, PREMIUM_RATE, SHARED_COST, TOLL_FREE, UAN, UNKNOWN, VOICEMAIL, VOIP;
    
    private static final PhoneNumberType[] $VALUES;
    
    static {
      PhoneNumberType phoneNumberType6 = new PhoneNumberType("MOBILE", 0);
      MOBILE = phoneNumberType6;
      PhoneNumberType phoneNumberType7 = new PhoneNumberType("FIXED_LINE", 1);
      FIXED_LINE = phoneNumberType7;
      PhoneNumberType phoneNumberType8 = new PhoneNumberType("FIXED_LINE_OR_MOBILE", 2);
      FIXED_LINE_OR_MOBILE = phoneNumberType8;
      PhoneNumberType phoneNumberType11 = new PhoneNumberType("TOLL_FREE", 3);
      TOLL_FREE = phoneNumberType11;
      PhoneNumberType phoneNumberType4 = new PhoneNumberType("PREMIUM_RATE", 4);
      PREMIUM_RATE = phoneNumberType4;
      PhoneNumberType phoneNumberType12 = new PhoneNumberType("SHARED_COST", 5);
      SHARED_COST = phoneNumberType12;
      PhoneNumberType phoneNumberType1 = new PhoneNumberType("VOIP", 6);
      VOIP = phoneNumberType1;
      PhoneNumberType phoneNumberType2 = new PhoneNumberType("PERSONAL_NUMBER", 7);
      PERSONAL_NUMBER = phoneNumberType2;
      PhoneNumberType phoneNumberType5 = new PhoneNumberType("PAGER", 8);
      PAGER = phoneNumberType5;
      PhoneNumberType phoneNumberType10 = new PhoneNumberType("UAN", 9);
      UAN = phoneNumberType10;
      PhoneNumberType phoneNumberType9 = new PhoneNumberType("VOICEMAIL", 10);
      VOICEMAIL = phoneNumberType9;
      PhoneNumberType phoneNumberType3 = new PhoneNumberType("UNKNOWN", 11);
      UNKNOWN = phoneNumberType3;
      $VALUES = new PhoneNumberType[] { 
          phoneNumberType6, phoneNumberType7, phoneNumberType8, phoneNumberType11, phoneNumberType4, phoneNumberType12, phoneNumberType1, phoneNumberType2, phoneNumberType5, phoneNumberType10, 
          phoneNumberType9, phoneNumberType3 };
    }
  }
  
  public static interface PhoneNumberValidityChangeListener {
    void onValidityChanged(boolean param1Boolean);
  }
  
  public enum TextGravity {
    CENTER, LEFT, RIGHT;
    
    private static final TextGravity[] $VALUES;
    
    int enumIndex;
    
    static {
      TextGravity textGravity1 = new TextGravity("LEFT", 0, -1);
      LEFT = textGravity1;
      TextGravity textGravity2 = new TextGravity("CENTER", 1, 0);
      CENTER = textGravity2;
      TextGravity textGravity3 = new TextGravity("RIGHT", 2, 1);
      RIGHT = textGravity3;
      $VALUES = new TextGravity[] { textGravity1, textGravity2, textGravity3 };
    }
    
    TextGravity(int param1Int1) {
      this.enumIndex = param1Int1;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\hbb20\CountryCodePicker.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */