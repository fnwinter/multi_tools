.class public Lcom/hbb20/CountryCodePicker;
.super Landroid/widget/RelativeLayout;
.source "CountryCodePicker.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/hbb20/CountryCodePicker$CustomDialogTextProvider;,
    Lcom/hbb20/CountryCodePicker$DialogEventsListener;,
    Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;,
    Lcom/hbb20/CountryCodePicker$FailureListener;,
    Lcom/hbb20/CountryCodePicker$OnCountryChangeListener;,
    Lcom/hbb20/CountryCodePicker$TextGravity;,
    Lcom/hbb20/CountryCodePicker$AutoDetectionPref;,
    Lcom/hbb20/CountryCodePicker$PhoneNumberType;,
    Lcom/hbb20/CountryCodePicker$Language;
  }
.end annotation

.field private static ANDROID_NAME_SPACE:Ljava/lang/String; = "http://schemas.android.com/apk/res/android"

.field static BUNDLE_SELECTED_CODE:Ljava/lang/String; = "selectedCode"

.field final static DEFAULT_UNSET:I = -99

.field static LIB_DEFAULT_COUNTRY_CODE:I = 91

.field static TAG:Ljava/lang/String; = "CCP"

.field private static TEXT_GRAVITY_CENTER:I = 0

.field private static TEXT_GRAVITY_LEFT:I = -1

.field private static TEXT_GRAVITY_RIGHT:I = 1

.field CCP_PREF_FILE:Ljava/lang/String;

.field areaCodeCountryDetectorTextWatcher:Landroid/text/TextWatcher;

.field arrowColor:I

.field autoDetectCountryEnabled:Z

.field autoDetectLanguageEnabled:Z

.field borderFlagColor:I

.field ccpClickable:Z

.field ccpDialogInitialScrollToSelection:Z

.field ccpDialogShowFlag:Z

.field ccpDialogShowNameCode:Z

.field ccpDialogShowPhoneCode:Z

.field ccpDialogShowTitle:Z

.field ccpPadding:I

.field ccpTextgGravity:I

.field ccpUseDummyEmojiForPreview:Z

.field ccpUseEmoji:Z

.field codePicker:Lcom/hbb20/CountryCodePicker;

.field contentColor:I

.field context:Landroid/content/Context;

.field countryChangedDueToAreaCode:Z

.field countryCodeHolderClickListener:Landroid/view/View$OnClickListener;

.field countryDetectionBasedOnAreaAllowed:Z

.field countryPreference:Ljava/lang/String;

.field private currentCountryGroup:Lcom/hbb20/CCPCountryGroup;

.field currentTextGravity:Lcom/hbb20/CountryCodePicker$TextGravity;

.field private customClickListener:Landroid/view/View$OnClickListener;

.field customDefaultLanguage:Lcom/hbb20/CountryCodePicker$Language;

.field private customDialogTextProvider:Lcom/hbb20/CountryCodePicker$CustomDialogTextProvider;

.field customMasterCountriesList:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;"
    }
  .end annotation
.end field

.field customMasterCountriesParam:Ljava/lang/String;

.field defaultCCPCountry:Lcom/hbb20/CCPCountry;

.field defaultCountryCode:I

.field defaultCountryNameCode:Ljava/lang/String;

.field detectCountryWithAreaCode:Z

.field private dialogBackgroundColor:I

.field private dialogBackgroundResId:I

.field private dialogCornerRadius:F

.field private dialogEventsListener:Lcom/hbb20/CountryCodePicker$DialogEventsListener;

.field dialogKeyboardAutoPopup:Z

.field private dialogSearchEditTextTintColor:I

.field private dialogTextColor:I

.field dialogTypeFace:Landroid/graphics/Typeface;

.field dialogTypeFaceStyle:I

.field editText_registeredCarrierNumber:Landroid/widget/EditText;

.field excludedCountriesParam:Ljava/lang/String;

.field private failureListener:Lcom/hbb20/CountryCodePicker$FailureListener;

.field fastScrollerBubbleColor:I

.field private fastScrollerBubbleTextAppearance:I

.field private fastScrollerHandleColor:I

.field formattingTextWatcher:Lcom/hbb20/InternationalPhoneTextWatcher;

.field hintExampleNumberEnabled:Z

.field hintExampleNumberType:Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.field holder:Landroid/widget/RelativeLayout;

.field holderView:Landroid/view/View;

.field imageViewArrow:Landroid/widget/ImageView;

.field imageViewFlag:Landroid/widget/ImageView;

.field internationalFormattingOnly:Z

.field languageToApply:Lcom/hbb20/CountryCodePicker$Language;

.field lastCheckedAreaCode:Ljava/lang/String;

.field lastCursorPosition:I

.field linearFlagBorder:Landroid/widget/LinearLayout;

.field linearFlagHolder:Landroid/widget/LinearLayout;

.field mInflater:Landroid/view/LayoutInflater;

.field numberAutoFormattingEnabled:Z

.field private onCountryChangeListener:Lcom/hbb20/CountryCodePicker$OnCountryChangeListener;

.field originalHint:Ljava/lang/String;

.field private phoneNumberValidityChangeListener:Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;

.field phoneUtil:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;

.field preferredCountries:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;"
    }
  .end annotation
.end field

.field relativeClickConsumer:Landroid/widget/RelativeLayout;

.field rememberLastSelection:Z

.field reportedValidity:Z

.field searchAllowed:Z

.field selectedAutoDetectionPref:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;

.field selectedCCPCountry:Lcom/hbb20/CCPCountry;

.field selectionMemoryTag:Ljava/lang/String;

.field showArrow:Z

.field showCloseIcon:Z

.field showFastScroller:Z

.field showFlag:Z

.field showFullName:Z

.field showNameCode:Z

.field showPhoneCode:Z

.field private talkBackTextProvider:Lcom/hbb20/CCPTalkBackTextProvider;

.field textView_selectedCountry:Landroid/widget/TextView;

.field validityTextWatcher:Landroid/text/TextWatcher;

.field xmlWidth:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 5
  .line 155
    invoke-direct { p0, p1 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V
  .line 54
    new-instance v0, Lcom/hbb20/InternalTalkBackTextProvider;
    invoke-direct { v0 }, Lcom/hbb20/InternalTalkBackTextProvider;-><init>()V
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->talkBackTextProvider:Lcom/hbb20/CCPTalkBackTextProvider;
  .line 55
    const-string v0, "CCP_PREF_FILE"
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->CCP_PREF_FILE:Ljava/lang/String;
  .line 73
    const-string v0, ""
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->originalHint:Ljava/lang/String;
  .line 76
    sget-object v0, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->SIM_NETWORK_LOCALE:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->selectedAutoDetectionPref:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/4 v0, 1
  .line 78
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showNameCode:Z
  .line 79
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showPhoneCode:Z
  .line 80
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowPhoneCode:Z
  .line 81
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showFlag:Z
    const/4 v1, 0
  .line 82
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->showFullName:Z
  .line 83
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showFastScroller:Z
  .line 84
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowTitle:Z
  .line 85
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowFlag:Z
  .line 86
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->searchAllowed:Z
  .line 87
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showArrow:Z
  .line 88
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->showCloseIcon:Z
  .line 89
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->rememberLastSelection:Z
  .line 90
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->detectCountryWithAreaCode:Z
  .line 91
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowNameCode:Z
  .line 92
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogInitialScrollToSelection:Z
  .line 93
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->ccpUseEmoji:Z
  .line 94
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->ccpUseDummyEmojiForPreview:Z
  .line 95
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->internationalFormattingOnly:Z
  .line 96
    sget-object v2, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->MOBILE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    iput-object v2, p0, Lcom/hbb20/CountryCodePicker;->hintExampleNumberType:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 97
    const-string v2, "ccp_last_selection"
    iput-object v2, p0, Lcom/hbb20/CountryCodePicker;->selectionMemoryTag:Ljava/lang/String;
    const/16 v2, -99
  .line 98
    iput v2, p0, Lcom/hbb20/CountryCodePicker;->contentColor:I
  .line 99
    iput v2, p0, Lcom/hbb20/CountryCodePicker;->arrowColor:I
  .line 104
    sget v2, Lcom/hbb20/CountryCodePicker;->TEXT_GRAVITY_CENTER:I
    iput v2, p0, Lcom/hbb20/CountryCodePicker;->ccpTextgGravity:I
  .line 107
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerBubbleColor:I
  .line 111
    sget-object v2, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    iput-object v2, p0, Lcom/hbb20/CountryCodePicker;->customDefaultLanguage:Lcom/hbb20/CountryCodePicker$Language;
  .line 112
    sget-object v2, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    iput-object v2, p0, Lcom/hbb20/CountryCodePicker;->languageToApply:Lcom/hbb20/CountryCodePicker$Language;
  .line 114
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->dialogKeyboardAutoPopup:Z
  .line 115
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpClickable:Z
  .line 116
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->autoDetectLanguageEnabled:Z
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->autoDetectCountryEnabled:Z
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->numberAutoFormattingEnabled:Z
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->hintExampleNumberEnabled:Z
  .line 117
    const-string v0, "notSet"
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->xmlWidth:Ljava/lang/String;
    const/4 v0, 0
  .line 123
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->lastCheckedAreaCode:Ljava/lang/String;
  .line 124
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->lastCursorPosition:I
  .line 125
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->countryChangedDueToAreaCode:Z
  .line 131
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerHandleColor:I
  .line 133
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerBubbleTextAppearance:I
  .line 137
    new-instance v1, Lcom/hbb20/CountryCodePicker$1;
    invoke-direct { v1, p0 }, Lcom/hbb20/CountryCodePicker$1;-><init>(Lcom/hbb20/CountryCodePicker;)V
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->countryCodeHolderClickListener:Landroid/view/View$OnClickListener;
  .line 156
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
  .line 157
    invoke-direct { p0, v0 }, Lcom/hbb20/CountryCodePicker;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 6
  .line 161
    invoke-direct { p0, p1, p2 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 54
    new-instance v0, Lcom/hbb20/InternalTalkBackTextProvider;
    invoke-direct { v0 }, Lcom/hbb20/InternalTalkBackTextProvider;-><init>()V
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->talkBackTextProvider:Lcom/hbb20/CCPTalkBackTextProvider;
  .line 55
    const-string v0, "CCP_PREF_FILE"
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->CCP_PREF_FILE:Ljava/lang/String;
  .line 73
    const-string v0, ""
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->originalHint:Ljava/lang/String;
  .line 76
    sget-object v0, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->SIM_NETWORK_LOCALE:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->selectedAutoDetectionPref:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/4 v0, 1
  .line 78
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showNameCode:Z
  .line 79
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showPhoneCode:Z
  .line 80
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowPhoneCode:Z
  .line 81
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showFlag:Z
    const/4 v1, 0
  .line 82
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->showFullName:Z
  .line 83
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showFastScroller:Z
  .line 84
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowTitle:Z
  .line 85
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowFlag:Z
  .line 86
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->searchAllowed:Z
  .line 87
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showArrow:Z
  .line 88
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->showCloseIcon:Z
  .line 89
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->rememberLastSelection:Z
  .line 90
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->detectCountryWithAreaCode:Z
  .line 91
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowNameCode:Z
  .line 92
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogInitialScrollToSelection:Z
  .line 93
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->ccpUseEmoji:Z
  .line 94
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->ccpUseDummyEmojiForPreview:Z
  .line 95
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->internationalFormattingOnly:Z
  .line 96
    sget-object v2, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->MOBILE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    iput-object v2, p0, Lcom/hbb20/CountryCodePicker;->hintExampleNumberType:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 97
    const-string v2, "ccp_last_selection"
    iput-object v2, p0, Lcom/hbb20/CountryCodePicker;->selectionMemoryTag:Ljava/lang/String;
    const/16 v2, -99
  .line 98
    iput v2, p0, Lcom/hbb20/CountryCodePicker;->contentColor:I
  .line 99
    iput v2, p0, Lcom/hbb20/CountryCodePicker;->arrowColor:I
  .line 104
    sget v2, Lcom/hbb20/CountryCodePicker;->TEXT_GRAVITY_CENTER:I
    iput v2, p0, Lcom/hbb20/CountryCodePicker;->ccpTextgGravity:I
  .line 107
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerBubbleColor:I
  .line 111
    sget-object v2, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    iput-object v2, p0, Lcom/hbb20/CountryCodePicker;->customDefaultLanguage:Lcom/hbb20/CountryCodePicker$Language;
  .line 112
    sget-object v2, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    iput-object v2, p0, Lcom/hbb20/CountryCodePicker;->languageToApply:Lcom/hbb20/CountryCodePicker$Language;
  .line 114
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->dialogKeyboardAutoPopup:Z
  .line 115
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpClickable:Z
  .line 116
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->autoDetectLanguageEnabled:Z
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->autoDetectCountryEnabled:Z
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->numberAutoFormattingEnabled:Z
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->hintExampleNumberEnabled:Z
  .line 117
    const-string v0, "notSet"
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->xmlWidth:Ljava/lang/String;
    const/4 v0, 0
  .line 123
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->lastCheckedAreaCode:Ljava/lang/String;
  .line 124
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->lastCursorPosition:I
  .line 125
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->countryChangedDueToAreaCode:Z
  .line 131
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerHandleColor:I
  .line 133
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerBubbleTextAppearance:I
  .line 137
    new-instance v0, Lcom/hbb20/CountryCodePicker$1;
    invoke-direct { v0, p0 }, Lcom/hbb20/CountryCodePicker$1;-><init>(Lcom/hbb20/CountryCodePicker;)V
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->countryCodeHolderClickListener:Landroid/view/View$OnClickListener;
  .line 162
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
  .line 163
    invoke-direct { p0, p2 }, Lcom/hbb20/CountryCodePicker;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "attrs",
      "defStyleAttr"
    }
  .end annotation
  .registers 6
  .line 167
    invoke-direct { p0, p1, p2, p3 }, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 54
    new-instance p3, Lcom/hbb20/InternalTalkBackTextProvider;
    invoke-direct { p3 }, Lcom/hbb20/InternalTalkBackTextProvider;-><init>()V
    iput-object p3, p0, Lcom/hbb20/CountryCodePicker;->talkBackTextProvider:Lcom/hbb20/CCPTalkBackTextProvider;
  .line 55
    const-string p3, "CCP_PREF_FILE"
    iput-object p3, p0, Lcom/hbb20/CountryCodePicker;->CCP_PREF_FILE:Ljava/lang/String;
  .line 73
    const-string p3, ""
    iput-object p3, p0, Lcom/hbb20/CountryCodePicker;->originalHint:Ljava/lang/String;
  .line 76
    sget-object p3, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->SIM_NETWORK_LOCALE:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    iput-object p3, p0, Lcom/hbb20/CountryCodePicker;->selectedAutoDetectionPref:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    const/4 p3, 1
  .line 78
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->showNameCode:Z
  .line 79
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->showPhoneCode:Z
  .line 80
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowPhoneCode:Z
  .line 81
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->showFlag:Z
    const/4 v0, 0
  .line 82
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showFullName:Z
  .line 83
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->showFastScroller:Z
  .line 84
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowTitle:Z
  .line 85
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowFlag:Z
  .line 86
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->searchAllowed:Z
  .line 87
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->showArrow:Z
  .line 88
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showCloseIcon:Z
  .line 89
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->rememberLastSelection:Z
  .line 90
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->detectCountryWithAreaCode:Z
  .line 91
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowNameCode:Z
  .line 92
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogInitialScrollToSelection:Z
  .line 93
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpUseEmoji:Z
  .line 94
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpUseDummyEmojiForPreview:Z
  .line 95
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->internationalFormattingOnly:Z
  .line 96
    sget-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->MOBILE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->hintExampleNumberType:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 97
    const-string v1, "ccp_last_selection"
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->selectionMemoryTag:Ljava/lang/String;
    const/16 v1, -99
  .line 98
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->contentColor:I
  .line 99
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->arrowColor:I
  .line 104
    sget v1, Lcom/hbb20/CountryCodePicker;->TEXT_GRAVITY_CENTER:I
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->ccpTextgGravity:I
  .line 107
    iput v0, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerBubbleColor:I
  .line 111
    sget-object v1, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->customDefaultLanguage:Lcom/hbb20/CountryCodePicker$Language;
  .line 112
    sget-object v1, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->languageToApply:Lcom/hbb20/CountryCodePicker$Language;
  .line 114
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->dialogKeyboardAutoPopup:Z
  .line 115
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->ccpClickable:Z
  .line 116
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->autoDetectLanguageEnabled:Z
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->autoDetectCountryEnabled:Z
    iput-boolean p3, p0, Lcom/hbb20/CountryCodePicker;->numberAutoFormattingEnabled:Z
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->hintExampleNumberEnabled:Z
  .line 117
    const-string p3, "notSet"
    iput-object p3, p0, Lcom/hbb20/CountryCodePicker;->xmlWidth:Ljava/lang/String;
    const/4 p3, 0
  .line 123
    iput-object p3, p0, Lcom/hbb20/CountryCodePicker;->lastCheckedAreaCode:Ljava/lang/String;
  .line 124
    iput v0, p0, Lcom/hbb20/CountryCodePicker;->lastCursorPosition:I
  .line 125
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->countryChangedDueToAreaCode:Z
  .line 131
    iput v0, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerHandleColor:I
  .line 133
    iput v0, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerBubbleTextAppearance:I
  .line 137
    new-instance p3, Lcom/hbb20/CountryCodePicker$1;
    invoke-direct { p3, p0 }, Lcom/hbb20/CountryCodePicker$1;-><init>(Lcom/hbb20/CountryCodePicker;)V
    iput-object p3, p0, Lcom/hbb20/CountryCodePicker;->countryCodeHolderClickListener:Landroid/view/View$OnClickListener;
  .line 168
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
  .line 169
    invoke-direct { p0, p2 }, Lcom/hbb20/CountryCodePicker;->init(Landroid/util/AttributeSet;)V
    return-void
.end method

.method static synthetic access$000(Lcom/hbb20/CountryCodePicker;)Landroid/view/View$OnClickListener;
  .registers 1
  .line 46
    iget-object p0, p0, Lcom/hbb20/CountryCodePicker;->customClickListener:Landroid/view/View$OnClickListener;
    return-object p0
.end method

.method static synthetic access$100(Lcom/hbb20/CountryCodePicker;)Lcom/hbb20/CCPCountry;
  .registers 1
  .line 46
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountry()Lcom/hbb20/CCPCountry;
    move-result-object p0
    return-object p0
.end method

.method static synthetic access$200(Lcom/hbb20/CountryCodePicker;)Lcom/hbb20/CCPCountryGroup;
  .registers 1
  .line 46
    iget-object p0, p0, Lcom/hbb20/CountryCodePicker;->currentCountryGroup:Lcom/hbb20/CCPCountryGroup;
    return-object p0
.end method

.method static synthetic access$300(Lcom/hbb20/CountryCodePicker;)Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;
  .registers 1
  .line 46
    iget-object p0, p0, Lcom/hbb20/CountryCodePicker;->phoneNumberValidityChangeListener:Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;
    return-object p0
.end method

.method private applyCustomProperty(Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "attrs"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L5 } :L30
  .catchall { :L0 .. :L5 } :L29
  .catch Ljava/lang/Exception; { :L6 .. :L28 } :L30
  .catchall { :L6 .. :L28 } :L29
  .catchall { :L31 .. :L32 } :L29
  .registers 9
  .line 234
    const-string v0, ""
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;
    move-result-object v1
    sget-object v2, Lcom/hbb20/R$styleable;->CountryCodePicker:[I
    const/4 v3, 0
    invoke-virtual { v1, p1, v2, v3, v3 }, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;
    move-result-object p1
  :L0
  .line 238
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_showNameCode:I
    const/4 v2, 1
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->showNameCode:Z
  .line 241
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_autoFormatNumber:I
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->numberAutoFormattingEnabled:Z
  .line 244
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_showPhoneCode:I
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->showPhoneCode:Z
  .line 247
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_showPhoneCode:I
    iget-boolean v4, p0, Lcom/hbb20/CountryCodePicker;->showPhoneCode:Z
    invoke-virtual { p1, v1, v4 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowPhoneCode:Z
  .line 250
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_showNameCode:I
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowNameCode:Z
  .line 253
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_showTitle:I
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowTitle:Z
  .line 256
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_useFlagEmoji:I
    invoke-virtual { p1, v1, v3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->ccpUseEmoji:Z
  .line 259
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_useDummyEmojiForPreview:I
    invoke-virtual { p1, v1, v3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->ccpUseDummyEmojiForPreview:Z
  .line 262
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_showFlag:I
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowFlag:Z
  .line 265
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_initialScrollToSelection:I
    invoke-virtual { p1, v1, v3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogInitialScrollToSelection:Z
  .line 268
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_showFullName:I
    invoke-virtual { p1, v1, v3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->showFullName:Z
  .line 271
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_showFastScroller:I
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->showFastScroller:Z
  .line 274
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_fastScroller_bubbleColor:I
    invoke-virtual { p1, v1, v3 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v1
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerBubbleColor:I
  .line 277
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_fastScroller_handleColor:I
    invoke-virtual { p1, v1, v3 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v1
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerHandleColor:I
  .line 280
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_fastScroller_bubbleTextAppearance:I
    invoke-virtual { p1, v1, v3 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v1
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerBubbleTextAppearance:I
  .line 283
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_autoDetectLanguage:I
    invoke-virtual { p1, v1, v3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->autoDetectLanguageEnabled:Z
  .line 286
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_areaCodeDetectedCountry:I
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->detectCountryWithAreaCode:Z
  .line 289
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_rememberLastSelection:I
    invoke-virtual { p1, v1, v3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->rememberLastSelection:Z
  .line 292
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_hintExampleNumber:I
    invoke-virtual { p1, v1, v3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->hintExampleNumberEnabled:Z
  .line 295
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_internationalFormattingOnly:I
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->internationalFormattingOnly:Z
  .line 298
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_padding:I
    iget-object v4, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-virtual { v4 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    sget v5, Lcom/hbb20/R$dimen;->ccp_padding:I
    invoke-virtual { v4, v5 }, Landroid/content/res/Resources;->getDimension(I)F
    move-result v4
    invoke-virtual { p1, v1, v4 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v1
    float-to-int v1, v1
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->ccpPadding:I
  .line 299
    iget-object v4, p0, Lcom/hbb20/CountryCodePicker;->relativeClickConsumer:Landroid/widget/RelativeLayout;
    invoke-virtual { v4, v1, v1, v1, v1 }, Landroid/widget/RelativeLayout;->setPadding(IIII)V
  .line 302
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_hintExampleNumberType:I
    invoke-virtual { p1, v1, v3 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
  .line 303
    invoke-static { }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->values()[Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    move-result-object v4
    aget-object v1, v4, v1
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->hintExampleNumberType:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 306
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_selectionMemoryTag:I
    invoke-virtual { p1, v1 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v1
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->selectionMemoryTag:Ljava/lang/String;
    if-nez v1, :L1
  .line 308
    const-string v1, "CCP_last_selection"
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->selectionMemoryTag:Ljava/lang/String;
  :L1
  .line 312
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_countryAutoDetectionPref:I
    const/16 v4, 123
    invoke-virtual { p1, v1, v4 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
  .line 313
    invoke-static { v1 }, Ljava/lang/String;->valueOf(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->getPrefForValue(Ljava/lang/String;)Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    move-result-object v1
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->selectedAutoDetectionPref:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
  .line 316
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_autoDetectCountry:I
    invoke-virtual { p1, v1, v3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->autoDetectCountryEnabled:Z
  .line 319
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_showArrow:I
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->showArrow:Z
  .line 320
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->refreshArrowViewVisibility()V
  .line 323
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_showCloseIcon:I
    invoke-virtual { p1, v1, v3 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    iput-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->showCloseIcon:Z
  .line 326
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_showFlag:I
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/hbb20/CountryCodePicker;->showFlag(Z)V
  .line 329
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_keyboardAutoPopup:I
    invoke-virtual { p1, v1, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v1
    invoke-virtual { p0, v1 }, Lcom/hbb20/CountryCodePicker;->setDialogKeyboardAutoPopup(Z)V
  .line 333
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_defaultLanguage:I
    sget-object v4, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    invoke-virtual { v4 }, Lcom/hbb20/CountryCodePicker$Language;->ordinal()I
    move-result v4
    invoke-virtual { p1, v1, v4 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
  .line 334
    invoke-direct { p0, v1 }, Lcom/hbb20/CountryCodePicker;->getLanguageEnum(I)Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v1
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->customDefaultLanguage:Lcom/hbb20/CountryCodePicker$Language;
  .line 335
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateLanguageToApply()V
  .line 338
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_customMasterCountries:I
    invoke-virtual { p1, v1 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v1
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesParam:Ljava/lang/String;
  .line 339
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_excludedCountries:I
    invoke-virtual { p1, v1 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v1
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->excludedCountriesParam:Ljava/lang/String;
  .line 340
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isInEditMode()Z
    move-result v1
    if-nez v1, :L2
  .line 341
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->refreshCustomMasterList()V
  :L2
  .line 345
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_countryPreference:I
    invoke-virtual { p1, v1 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v1
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->countryPreference:Ljava/lang/String;
  .line 347
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isInEditMode()Z
    move-result v1
    if-nez v1, :L3
  .line 348
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->refreshPreferredCountries()V
  :L3
  .line 352
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_textGravity:I
    invoke-virtual { p1, v1 }, Landroid/content/res/TypedArray;->hasValue(I)Z
    move-result v1
    if-eqz v1, :L4
  .line 353
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_textGravity:I
    sget v4, Lcom/hbb20/CountryCodePicker;->TEXT_GRAVITY_CENTER:I
    invoke-virtual { p1, v1, v4 }, Landroid/content/res/TypedArray;->getInt(II)I
    move-result v1
    iput v1, p0, Lcom/hbb20/CountryCodePicker;->ccpTextgGravity:I
  :L4
  .line 355
    iget v1, p0, Lcom/hbb20/CountryCodePicker;->ccpTextgGravity:I
    invoke-direct { p0, v1 }, Lcom/hbb20/CountryCodePicker;->applyTextGravity(I)V
  .line 359
    sget v1, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_defaultNameCode:I
    invoke-virtual { p1, v1 }, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;
    move-result-object v1
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->defaultCountryNameCode:Ljava/lang/String;
  :L5
  .line 361
    const-string v4, "IN"
    if-eqz v1, :L11
  :L6
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    if-eqz v1, :L11
  .line 362
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isInEditMode()Z
    move-result v1
    if-nez v1, :L7
  .line 363
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v5
    iget-object v6, p0, Lcom/hbb20/CountryCodePicker;->defaultCountryNameCode:Ljava/lang/String;
    invoke-static { v1, v5, v6 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromLibraryMasterList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v1
    if-eqz v1, :L9
  .line 365
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v5
    iget-object v6, p0, Lcom/hbb20/CountryCodePicker;->defaultCountryNameCode:Ljava/lang/String;
    invoke-static { v1, v5, v6 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromLibraryMasterList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/hbb20/CountryCodePicker;->setDefaultCountry(Lcom/hbb20/CCPCountry;)V
  .line 366
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, v1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    goto :L8
  :L7
  .line 369
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->defaultCountryNameCode:Ljava/lang/String;
    invoke-static { v1 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromEnglishList(Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v1
    if-eqz v1, :L9
  .line 371
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->defaultCountryNameCode:Ljava/lang/String;
    invoke-static { v1 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromEnglishList(Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/hbb20/CountryCodePicker;->setDefaultCountry(Lcom/hbb20/CCPCountry;)V
  .line 372
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, v1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
  :L8
    move v1, v2
    goto :L10
  :L9
    move v1, v3
  :L10
    if-nez v1, :L12
  .line 378
    invoke-static { v4 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromEnglishList(Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v1
    invoke-direct { p0, v1 }, Lcom/hbb20/CountryCodePicker;->setDefaultCountry(Lcom/hbb20/CCPCountry;)V
  .line 379
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, v1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    move v1, v2
    goto :L12
  :L11
    move v1, v3
  :L12
  .line 385
    sget v5, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_defaultPhoneCode:I
    const/4 v6, -1
    invoke-virtual { p1, v5, v6 }, Landroid/content/res/TypedArray;->getInteger(II)I
    move-result v5
    if-nez v1, :L16
    if-eq v5, v6, :L16
  .line 387
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isInEditMode()Z
    move-result v1
    if-nez v1, :L14
    if-eq v5, v6, :L13
  .line 389
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v1
    iget-object v6, p0, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    invoke-static { v0, v1, v6, v5 }, Lcom/hbb20/CCPCountry;->getCountryForCode(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;I)Lcom/hbb20/CCPCountry;
    move-result-object v0
    if-nez v0, :L13
  .line 390
    sget v5, Lcom/hbb20/CountryCodePicker;->LIB_DEFAULT_COUNTRY_CODE:I
  :L13
  .line 392
    invoke-virtual { p0, v5 }, Lcom/hbb20/CountryCodePicker;->setDefaultCountryUsingPhoneCode(I)V
  .line 393
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    goto :L16
  :L14
  .line 396
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/hbb20/CCPCountry;->getCountryForCodeFromEnglishList(Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v1
    if-nez v1, :L15
  .line 398
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    sget v5, Lcom/hbb20/CountryCodePicker;->LIB_DEFAULT_COUNTRY_CODE:I
    invoke-virtual { v1, v5 }, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lcom/hbb20/CCPCountry;->getCountryForCodeFromEnglishList(Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v1
  :L15
  .line 400
    invoke-direct { p0, v1 }, Lcom/hbb20/CountryCodePicker;->setDefaultCountry(Lcom/hbb20/CCPCountry;)V
  .line 401
    invoke-virtual { p0, v1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
  :L16
  .line 406
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getDefaultCountry()Lcom/hbb20/CCPCountry;
    move-result-object v0
    if-nez v0, :L17
  .line 407
    invoke-static { v4 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromEnglishList(Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v0
    invoke-direct { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setDefaultCountry(Lcom/hbb20/CCPCountry;)V
  .line 408
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountry()Lcom/hbb20/CCPCountry;
    move-result-object v0
    if-nez v0, :L17
  .line 409
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
  :L17
  .line 415
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isAutoDetectCountryEnabled()Z
    move-result v0
    if-eqz v0, :L18
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isInEditMode()Z
    move-result v0
    if-nez v0, :L18
  .line 416
    invoke-virtual { p0, v2 }, Lcom/hbb20/CountryCodePicker;->setAutoDetectedCountry(Z)V
  :L18
  .line 420
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->rememberLastSelection:Z
    if-eqz v0, :L19
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isInEditMode()Z
    move-result v0
    if-nez v0, :L19
  .line 421
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->loadLastSelectedCountryInCCP()V
  :L19
  .line 425
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_arrowColor:I
    const/16 v1, -99
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
  .line 426
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setArrowColor(I)V
  .line 430
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isInEditMode()Z
    move-result v0
    if-eqz v0, :L20
  .line 431
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_contentColor:I
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    goto :L21
  :L20
  .line 433
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_contentColor:I
    iget-object v4, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-virtual { v4 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v4
    sget v5, Lcom/hbb20/R$color;->defaultContentColor:I
    invoke-virtual { v4, v5 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v4
    invoke-virtual { p1, v0, v4 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
  :L21
    if-eq v0, v1, :L22
  .line 436
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setContentColor(I)V
  :L22
  .line 441
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isInEditMode()Z
    move-result v0
    if-eqz v0, :L23
  .line 442
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_flagBorderColor:I
    invoke-virtual { p1, v0, v3 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    goto :L24
  :L23
  .line 444
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_flagBorderColor:I
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    sget v4, Lcom/hbb20/R$color;->defaultBorderFlagColor:I
    invoke-virtual { v1, v4 }, Landroid/content/res/Resources;->getColor(I)I
    move-result v1
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
  :L24
    if-eqz v0, :L25
  .line 447
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setFlagBorderColor(I)V
  :L25
  .line 451
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_backgroundColor:I
    invoke-virtual { p1, v0, v3 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setDialogBackgroundColor(I)V
  .line 452
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_background:I
    invoke-virtual { p1, v0, v3 }, Landroid/content/res/TypedArray;->getResourceId(II)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setDialogBackground(I)V
  .line 453
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_textColor:I
    invoke-virtual { p1, v0, v3 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setDialogTextColor(I)V
  .line 454
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_searchEditTextTint:I
    invoke-virtual { p1, v0, v3 }, Landroid/content/res/TypedArray;->getColor(II)I
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setDialogSearchEditTextTintColor(I)V
  .line 455
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_cornerRadius:I
    const/4 v1, 0
    invoke-virtual { p1, v0, v1 }, Landroid/content/res/TypedArray;->getDimension(IF)F
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setDialogCornerRaius(F)V
  .line 458
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_textSize:I
    invoke-virtual { p1, v0, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
    if-lez v0, :L26
  .line 460
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
    int-to-float v4, v0
    invoke-virtual { v1, v3, v4 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 461
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setFlagSize(I)V
  .line 462
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setArrowSize(I)V
  :L26
  .line 466
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_arrowSize:I
    invoke-virtual { p1, v0, v3 }, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I
    move-result v0
    if-lez v0, :L27
  .line 468
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setArrowSize(I)V
  :L27
  .line 471
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccpDialog_allowSearch:I
    invoke-virtual { p1, v0, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v0
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->searchAllowed:Z
  .line 472
    sget v0, Lcom/hbb20/R$styleable;->CountryCodePicker_ccp_clickable:I
    invoke-virtual { p1, v0, v2 }, Landroid/content/res/TypedArray;->getBoolean(IZ)Z
    move-result v0
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setCcpClickable(Z)V
  :L28
  .line 485
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
  :L29
    move-exception v0
    goto :L33
  :L30
    move-exception v0
  :L31
  .line 483
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L32
  .line 485
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
    return-void
  :L33
    invoke-virtual { p1 }, Landroid/content/res/TypedArray;->recycle()V
  .line 486
    throw v0
.end method

.method private applyTextGravity(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "enumIndex"
    }
  .end annotation
  .registers 3
  .line 681
    sget-object v0, Lcom/hbb20/CountryCodePicker$TextGravity;->LEFT:Lcom/hbb20/CountryCodePicker$TextGravity;
    iget v0, v0, Lcom/hbb20/CountryCodePicker$TextGravity;->enumIndex:I
    if-ne p1, v0, :L0
  .line 682
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
    const/4 v0, 3
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setGravity(I)V
    return-void
  :L0
  .line 683
    sget-object v0, Lcom/hbb20/CountryCodePicker$TextGravity;->CENTER:Lcom/hbb20/CountryCodePicker$TextGravity;
    iget v0, v0, Lcom/hbb20/CountryCodePicker$TextGravity;->enumIndex:I
    if-ne p1, v0, :L1
  .line 684
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
    const/16 v0, 17
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setGravity(I)V
    return-void
  :L1
  .line 686
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
    const/4 v0, 5
    invoke-virtual { p1, v0 }, Landroid/widget/TextView;->setGravity(I)V
    return-void
.end method

.method private detectCarrierNumber(Ljava/lang/String;Lcom/hbb20/CCPCountry;)Ljava/lang/String;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "fullNumber",
      "CCPCountry"
    }
  .end annotation
  .registers 5
    if-eqz p2, :L2
    if-eqz p1, :L2
  .line 1489
    invoke-virtual { p1 }, Ljava/lang/String;->isEmpty()Z
    move-result v0
    if-eqz v0, :L0
    goto :L2
  :L0
  .line 1492
    invoke-virtual { p2 }, Lcom/hbb20/CCPCountry;->getPhoneCode()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/lang/String;->indexOf(Ljava/lang/String;)I
    move-result v0
    const/4 v1, -1
    if-ne v0, v1, :L1
    goto :L2
  :L1
  .line 1496
    invoke-virtual { p2 }, Lcom/hbb20/CCPCountry;->getPhoneCode()Ljava/lang/String;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/String;->length()I
    move-result p2
    add-int/2addr v0, p2
    invoke-virtual { p1, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object p1
  :L2
    return-object p1
.end method

.method private getCCPLanguageFromLocale()Lcom/hbb20/CountryCodePicker$Language;
  .registers 8
  .line 729
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-virtual { v0 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v0
    iget-object v0, v0, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;
  .line 731
    invoke-static { }, Lcom/hbb20/CountryCodePicker$Language;->values()[Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v1
    array-length v2, v1
    const/4 v3, 0
  :L0
    if-ge v3, v2, :L4
    aget-object v4, v1, v3
  .line 732
    invoke-virtual { v4 }, Lcom/hbb20/CountryCodePicker$Language;->getCode()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v0 }, Ljava/util/Locale;->getLanguage()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L3
  .line 734
    invoke-virtual { v4 }, Lcom/hbb20/CountryCodePicker$Language;->getCountry()Ljava/lang/String;
    move-result-object v5
    if-eqz v5, :L2
  .line 735
    invoke-virtual { v4 }, Lcom/hbb20/CountryCodePicker$Language;->getCountry()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v0 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L1
    goto :L2
  :L1
  .line 739
    invoke-virtual { v4 }, Lcom/hbb20/CountryCodePicker$Language;->getScript()Ljava/lang/String;
    move-result-object v5
    if-eqz v5, :L2
  .line 740
    invoke-virtual { v4 }, Lcom/hbb20/CountryCodePicker$Language;->getScript()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v0 }, Ljava/util/Locale;->getScript()Ljava/lang/String;
    move-result-object v6
    invoke-virtual { v5, v6 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v5
    if-eqz v5, :L3
  :L2
    return-object v4
  :L3
    add-int/lit8 v3, v3, 1
    goto :L0
  :L4
    const/4 v0, 0
    return-object v0
.end method

.method private getCountryCodeHolderClickListener()Landroid/view/View$OnClickListener;
  .registers 2
  .line 1211
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->countryCodeHolderClickListener:Landroid/view/View$OnClickListener;
    return-object v0
.end method

.method private getCountryDetectorTextWatcher()Landroid/text/TextWatcher;
  .registers 2
  .line 1011
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    if-eqz v0, :L0
  .line 1012
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->areaCodeCountryDetectorTextWatcher:Landroid/text/TextWatcher;
    if-nez v0, :L0
  .line 1013
    new-instance v0, Lcom/hbb20/CountryCodePicker$2;
    invoke-direct { v0, p0 }, Lcom/hbb20/CountryCodePicker$2;-><init>(Lcom/hbb20/CountryCodePicker;)V
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->areaCodeCountryDetectorTextWatcher:Landroid/text/TextWatcher;
  :L0
  .line 1057
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->areaCodeCountryDetectorTextWatcher:Landroid/text/TextWatcher;
    return-object v0
.end method

.method private getDefaultCountry()Lcom/hbb20/CCPCountry;
  .registers 2
  .line 750
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
    return-object v0
.end method

.method private getEnteredPhoneNumber()Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Lio/michaelrocks/libphonenumber/android/NumberParseException;
    }
  .end annotation
  .registers 4
  .line 1826
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    if-eqz v0, :L0
  .line 1827
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeDigitsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
    goto :L1
  :L0
  .line 1826
    const-string v0, ""
  :L1
  .line 1829
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getPhoneUtil()Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryNameCode()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v0, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object v0
    return-object v0
.end method

.method private getHolderView()Landroid/view/View;
  .registers 2
  .line 1076
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->holderView:Landroid/view/View;
    return-object v0
.end method

.method private getLanguageEnum(I)Lcom/hbb20/CountryCodePicker$Language;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "index"
    }
  .end annotation
  .registers 3
  .line 1508
    invoke-static { }, Lcom/hbb20/CountryCodePicker$Language;->values()[Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v0
    array-length v0, v0
    if-ge p1, v0, :L0
  .line 1509
    invoke-static { }, Lcom/hbb20/CountryCodePicker$Language;->values()[Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v0
    aget-object p1, v0, p1
    return-object p1
  :L0
  .line 1511
    sget-object p1, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    return-object p1
.end method

.method private getPhoneUtil()Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
  .registers 2
  .line 2198
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->phoneUtil:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    if-nez v0, :L0
  .line 2199
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-static { v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->createInstance(Landroid/content/Context;)Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    move-result-object v0
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->phoneUtil:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
  :L0
  .line 2201
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->phoneUtil:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    return-object v0
.end method

.method private getSelectedCountry()Lcom/hbb20/CCPCountry;
  .registers 2
  .line 775
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
    if-nez v0, :L0
  .line 776
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getDefaultCountry()Lcom/hbb20/CCPCountry;
    move-result-object v0
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
  :L0
  .line 778
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
    return-object v0
.end method

.method private getSelectedHintNumberType()Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
  .registers 3
  .line 925
    sget-object v0, Lcom/hbb20/CountryCodePicker$4;->$SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->hintExampleNumberType:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->ordinal()I
    move-result v1
    aget v0, v0, v1
    packed-switch v0, :L12
  .line 952
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object v0
  :L0
  .line 950
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->UNKNOWN:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object v0
  :L1
  .line 947
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->VOICEMAIL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object v0
  :L2
  .line 945
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->UAN:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object v0
  :L3
  .line 943
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->PAGER:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object v0
  :L4
  .line 941
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->PERSONAL_NUMBER:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object v0
  :L5
  .line 939
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->VOIP:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object v0
  :L6
  .line 937
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->SHARED_COST:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object v0
  :L7
  .line 935
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->PREMIUM_RATE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object v0
  :L8
  .line 933
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->TOLL_FREE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object v0
  :L9
  .line 931
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE_OR_MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object v0
  :L10
  .line 929
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->FIXED_LINE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object v0
  :L11
  .line 927
    sget-object v0, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;->MOBILE:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    return-object v0
  :L12
  .packed-switch 1
    :L11
    :L10
    :L9
    :L8
    :L7
    :L6
    :L5
    :L4
    :L3
    :L2
    :L1
    :L0
  .end packed-switch
.end method

.method private getmInflater()Landroid/view/LayoutInflater;
  .registers 2
  .line 1207
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->mInflater:Landroid/view/LayoutInflater;
    return-object v0
.end method

.method private init(Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "attrs"
    }
  .end annotation
  .registers 5
  .line 205
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-static { v0 }, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;
    move-result-object v0
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->mInflater:Landroid/view/LayoutInflater;
    if-eqz p1, :L0
  .line 208
    sget-object v0, Lcom/hbb20/CountryCodePicker;->ANDROID_NAME_SPACE:Ljava/lang/String;
    const-string v1, "layout_width"
    invoke-interface { p1, v0, v1 }, Landroid/util/AttributeSet;->getAttributeValue(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->xmlWidth:Ljava/lang/String;
  :L0
  .line 210
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->removeAllViewsInLayout()V
    const/4 v0, 1
    if-eqz p1, :L2
  .line 212
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->xmlWidth:Ljava/lang/String;
    if-eqz v1, :L2
    const-string v2, "-1"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->xmlWidth:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->xmlWidth:Ljava/lang/String;
    const-string v2, "fill_parent"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L1
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->xmlWidth:Ljava/lang/String;
    const-string v2, "match_parent"
    invoke-virtual { v1, v2 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L2
  :L1
  .line 213
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->mInflater:Landroid/view/LayoutInflater;
    sget v2, Lcom/hbb20/R$layout;->layout_full_width_code_picker:I
    invoke-virtual { v1, v2, p0, v0 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->holderView:Landroid/view/View;
    goto :L3
  :L2
  .line 215
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->mInflater:Landroid/view/LayoutInflater;
    sget v2, Lcom/hbb20/R$layout;->layout_code_picker:I
    invoke-virtual { v1, v2, p0, v0 }, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;
    move-result-object v0
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->holderView:Landroid/view/View;
  :L3
  .line 218
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->holderView:Landroid/view/View;
    sget v1, Lcom/hbb20/R$id;->textView_selectedCountry:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/TextView;
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
  .line 219
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->holderView:Landroid/view/View;
    sget v1, Lcom/hbb20/R$id;->countryCodeHolder:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout;
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->holder:Landroid/widget/RelativeLayout;
  .line 220
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->holderView:Landroid/view/View;
    sget v1, Lcom/hbb20/R$id;->imageView_arrow:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->imageViewArrow:Landroid/widget/ImageView;
  .line 221
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->holderView:Landroid/view/View;
    sget v1, Lcom/hbb20/R$id;->image_flag:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/ImageView;
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->imageViewFlag:Landroid/widget/ImageView;
  .line 222
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->holderView:Landroid/view/View;
    sget v1, Lcom/hbb20/R$id;->linear_flag_holder:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->linearFlagHolder:Landroid/widget/LinearLayout;
  .line 223
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->holderView:Landroid/view/View;
    sget v1, Lcom/hbb20/R$id;->linear_flag_border:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/LinearLayout;
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->linearFlagBorder:Landroid/widget/LinearLayout;
  .line 224
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->holderView:Landroid/view/View;
    sget v1, Lcom/hbb20/R$id;->rlClickConsumer:I
    invoke-virtual { v0, v1 }, Landroid/view/View;->findViewById(I)Landroid/view/View;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout;
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->relativeClickConsumer:Landroid/widget/RelativeLayout;
  .line 225
    iput-object p0, p0, Lcom/hbb20/CountryCodePicker;->codePicker:Lcom/hbb20/CountryCodePicker;
    if-eqz p1, :L4
  .line 227
    invoke-direct { p0, p1 }, Lcom/hbb20/CountryCodePicker;->applyCustomProperty(Landroid/util/AttributeSet;)V
  :L4
  .line 229
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->relativeClickConsumer:Landroid/widget/RelativeLayout;
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->countryCodeHolderClickListener:Landroid/view/View$OnClickListener;
    invoke-virtual { p1, v0 }, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
    return-void
.end method

.method private isAlreadyInList(Lcom/hbb20/CCPCountry;Ljava/util/List;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "CCPCountry",
      "CCPCountryList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/hbb20/CCPCountry;",
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;)Z"
    }
  .end annotation
  .registers 5
    if-eqz p1, :L1
    if-eqz p2, :L1
  .line 1472
    invoke-interface { p2 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object p2
  :L0
    invoke-interface { p2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v0
    if-eqz v0, :L1
    invoke-interface { p2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/hbb20/CCPCountry;
  .line 1473
    invoke-virtual { v0 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L0
    const/4 p1, 1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method

.method private isInternationalFormattingOnlyEnabled()Z
  .registers 2
  .line 189
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->internationalFormattingOnly:Z
    return v0
.end method

.method private isNameCodeInCustomMasterList(Ljava/lang/String;)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "nameCode"
    }
  .end annotation
  .registers 4
  .line 2276
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-static { v0, p0 }, Lcom/hbb20/CCPCountry;->getCustomMasterCountryList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker;)Ljava/util/List;
    move-result-object v0
  .line 2277
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L0
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L1
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/hbb20/CCPCountry;
  .line 2278
    iget-object v1, v1, Lcom/hbb20/CCPCountry;->nameCode:Ljava/lang/String;
    invoke-virtual { v1, p1 }, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L0
    const/4 p1, 1
    return p1
  :L1
    const/4 p1, 0
    return p1
.end method

.method private isNumberAutoFormattingEnabled()Z
  .registers 2
  .line 173
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->numberAutoFormattingEnabled:Z
    return v0
.end method

.method private loadLastSelectedCountryInCCP()V
  .registers 4
  .line 504
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->CCP_PREF_FILE:Ljava/lang/String;
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
  .line 508
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->selectionMemoryTag:Ljava/lang/String;
    const/4 v2, 0
    invoke-interface { v0, v1, v2 }, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L0
  .line 512
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setCountryForNameCode(Ljava/lang/String;)V
  :L0
    return-void
.end method

.method private refreshArrowViewVisibility()V
  .registers 3
  .line 490
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showArrow:Z
    if-eqz v0, :L0
  .line 491
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->imageViewArrow:Landroid/widget/ImageView;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
    return-void
  :L0
  .line 493
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->imageViewArrow:Landroid/widget/ImageView;
    const/16 v1, 8
    invoke-virtual { v0, v1 }, Landroid/widget/ImageView;->setVisibility(I)V
    return-void
.end method

.method private refreshFlagVisibility()V
  .registers 3
  .line 2084
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showFlag:Z
    const/16 v1, 8
    if-eqz v0, :L1
  .line 2085
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpUseEmoji:Z
    if-eqz v0, :L0
  .line 2086
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->linearFlagHolder:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    return-void
  :L0
  .line 2088
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->linearFlagHolder:Landroid/widget/LinearLayout;
    const/4 v1, 0
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    return-void
  :L1
  .line 2091
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->linearFlagHolder:Landroid/widget/LinearLayout;
    invoke-virtual { v0, v1 }, Landroid/widget/LinearLayout;->setVisibility(I)V
    return-void
.end method

.method private setCustomDefaultLanguage(Lcom/hbb20/CountryCodePicker$Language;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "customDefaultLanguage"
    }
  .end annotation
  .registers 4
  .line 1065
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->customDefaultLanguage:Lcom/hbb20/CountryCodePicker$Language;
  .line 1066
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateLanguageToApply()V
  .line 1067
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
    if-eqz p1, :L0
  .line 1068
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v0
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { v1 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object v1
    invoke-static { p1, v0, v1 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromLibraryMasterList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object p1
    if-eqz p1, :L0
  .line 1070
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
  :L0
    return-void
.end method

.method private setDefaultCountry(Lcom/hbb20/CCPCountry;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "defaultCCPCountry"
    }
  .end annotation
  .registers 2
  .line 754
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
    return-void
.end method

.method private setHolder(Landroid/widget/RelativeLayout;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "holder"
    }
  .end annotation
  .registers 2
  .line 1088
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->holder:Landroid/widget/RelativeLayout;
    return-void
.end method

.method private setHolderView(Landroid/view/View;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "holderView"
    }
  .end annotation
  .registers 2
  .line 1080
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->holderView:Landroid/view/View;
    return-void
.end method

.method private updateCountryGroup()V
  .registers 2
  .line 884
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryCodeAsInt()I
    move-result v0
    invoke-static { v0 }, Lcom/hbb20/CCPCountryGroup;->getCountryGroupForPhoneCode(I)Lcom/hbb20/CCPCountryGroup;
    move-result-object v0
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->currentCountryGroup:Lcom/hbb20/CCPCountryGroup;
    return-void
.end method

.method private updateFormattingTextWatcher()V
  .registers 7
  .line 968
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    if-eqz v0, :L4
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
    if-eqz v1, :L4
  .line 969
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getEditText_registeredCarrierNumber()Landroid/widget/EditText;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
  .line 970
    invoke-static { v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeDigitsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v0
  .line 972
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->formattingTextWatcher:Lcom/hbb20/InternationalPhoneTextWatcher;
    if-eqz v1, :L0
  .line 973
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    invoke-virtual { v2, v1 }, Landroid/widget/EditText;->removeTextChangedListener(Landroid/text/TextWatcher;)V
  :L0
  .line 976
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->areaCodeCountryDetectorTextWatcher:Landroid/text/TextWatcher;
    if-eqz v1, :L1
  .line 977
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    invoke-virtual { v2, v1 }, Landroid/widget/EditText;->removeTextChangedListener(Landroid/text/TextWatcher;)V
  :L1
  .line 980
    iget-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->numberAutoFormattingEnabled:Z
    if-eqz v1, :L2
  .line 981
    new-instance v1, Lcom/hbb20/InternationalPhoneTextWatcher;
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryNameCode()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryCodeAsInt()I
    move-result v4
    iget-boolean v5, p0, Lcom/hbb20/CountryCodePicker;->internationalFormattingOnly:Z
    invoke-direct { v1, v2, v3, v4, v5 }, Lcom/hbb20/InternationalPhoneTextWatcher;-><init>(Landroid/content/Context;Ljava/lang/String;IZ)V
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->formattingTextWatcher:Lcom/hbb20/InternationalPhoneTextWatcher;
  .line 982
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    invoke-virtual { v2, v1 }, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
  :L2
  .line 986
    iget-boolean v1, p0, Lcom/hbb20/CountryCodePicker;->detectCountryWithAreaCode:Z
    if-eqz v1, :L3
  .line 987
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getCountryDetectorTextWatcher()Landroid/text/TextWatcher;
    move-result-object v1
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->areaCodeCountryDetectorTextWatcher:Landroid/text/TextWatcher;
  .line 988
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    invoke-virtual { v2, v1 }, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
  :L3
  .line 992
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    const-string v2, ""
    invoke-virtual { v1, v2 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 993
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    invoke-virtual { v1, v0 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 994
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    invoke-virtual { v0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-interface { v1 }, Landroid/text/Editable;->length()I
    move-result v1
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setSelection(I)V
    return-void
  :L4
    if-nez v0, :L5
  .line 997
    sget-object v0, Lcom/hbb20/CountryCodePicker;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string/jumbo v2, "updateFormattingTextWatcher: EditText not registered "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->selectionMemoryTag:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    return-void
  :L5
  .line 999
    sget-object v0, Lcom/hbb20/CountryCodePicker;->TAG:Ljava/lang/String;
    new-instance v1, Ljava/lang/StringBuilder;
    const-string/jumbo v2, "updateFormattingTextWatcher: selected country is null "
    invoke-direct { v1, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->selectionMemoryTag:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method private updateHint()V
  .registers 6
  .line 891
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    if-eqz v0, :L2
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->hintExampleNumberEnabled:Z
    if-eqz v0, :L2
  .line 893
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getPhoneUtil()Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryNameCode()Ljava/lang/String;
    move-result-object v1
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedHintNumberType()Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;
    move-result-object v2
    invoke-virtual { v0, v1, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->getExampleNumberForType(Ljava/lang/String;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberType;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object v0
  .line 894
    const-string v1, ""
    if-eqz v0, :L0
  .line 895
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v0 }, Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;->getNationalNumber()J
    move-result-wide v3
    invoke-virtual { v2, v3, v4 }, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  .line 898
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryCodeWithPlus()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryNameCode()Ljava/lang/String;
    move-result-object v1
    invoke-static { v0, v1 }, Landroid/telephony/PhoneNumberUtils;->formatNumber(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L0
  .line 903
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryCodeWithPlus()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    invoke-virtual { v1, v0 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/String;->trim()Ljava/lang/String;
    move-result-object v1
  :L0
    if-nez v1, :L1
  .line 912
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->originalHint:Ljava/lang/String;
  :L1
  .line 915
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
  :L2
    return-void
.end method

.method private updateLanguageToApply()V
  .registers 2
  .line 700
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isInEditMode()Z
    move-result v0
    if-eqz v0, :L1
  .line 701
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->customDefaultLanguage:Lcom/hbb20/CountryCodePicker$Language;
    if-eqz v0, :L0
  .line 702
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->languageToApply:Lcom/hbb20/CountryCodePicker$Language;
    return-void
  :L0
  .line 704
    sget-object v0, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->languageToApply:Lcom/hbb20/CountryCodePicker$Language;
    return-void
  :L1
  .line 707
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isAutoDetectLanguageEnabled()Z
    move-result v0
    if-eqz v0, :L4
  .line 708
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getCCPLanguageFromLocale()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v0
    if-nez v0, :L3
  .line 710
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getCustomDefaultLanguage()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v0
    if-eqz v0, :L2
  .line 711
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getCustomDefaultLanguage()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v0
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->languageToApply:Lcom/hbb20/CountryCodePicker$Language;
    return-void
  :L2
  .line 713
    sget-object v0, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->languageToApply:Lcom/hbb20/CountryCodePicker$Language;
    return-void
  :L3
  .line 716
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->languageToApply:Lcom/hbb20/CountryCodePicker$Language;
    return-void
  :L4
  .line 719
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getCustomDefaultLanguage()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v0
    if-eqz v0, :L5
  .line 720
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->customDefaultLanguage:Lcom/hbb20/CountryCodePicker$Language;
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->languageToApply:Lcom/hbb20/CountryCodePicker$Language;
    return-void
  :L5
  .line 722
    sget-object v0, Lcom/hbb20/CountryCodePicker$Language;->ENGLISH:Lcom/hbb20/CountryCodePicker$Language;
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->languageToApply:Lcom/hbb20/CountryCodePicker$Language;
    return-void
.end method

.method private updateValidityTextWatcher()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 1168
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->validityTextWatcher:Landroid/text/TextWatcher;
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->removeTextChangedListener(Landroid/text/TextWatcher;)V
  :L1
    goto :L3
  :L2
    move-exception v0
  .line 1170
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  :L3
  .line 1174
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isValidFullNumber()Z
    move-result v0
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->reportedValidity:Z
  .line 1175
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->phoneNumberValidityChangeListener:Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;
    if-eqz v1, :L4
  .line 1176
    invoke-interface { v1, v0 }, Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;->onValidityChanged(Z)V
  :L4
  .line 1179
    new-instance v0, Lcom/hbb20/CountryCodePicker$3;
    invoke-direct { v0, p0 }, Lcom/hbb20/CountryCodePicker$3;-><init>(Lcom/hbb20/CountryCodePicker;)V
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->validityTextWatcher:Landroid/text/TextWatcher;
  .line 1203
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    invoke-virtual { v1, v0 }, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V
    return-void
.end method

.method public changeDefaultLanguage(Lcom/hbb20/CountryCodePicker$Language;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "language"
    }
  .end annotation
  .registers 2
  .line 2008
    invoke-direct { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setCustomDefaultLanguage(Lcom/hbb20/CountryCodePicker$Language;)V
    return-void
.end method

.method public deregisterCarrierNumberEditText()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L1
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L2
  .registers 3
  .line 1803
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    if-eqz v0, :L3
  :L0
  .line 1806
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->validityTextWatcher:Landroid/text/TextWatcher;
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->removeTextChangedListener(Landroid/text/TextWatcher;)V
  :L1
  .line 1813
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->formattingTextWatcher:Lcom/hbb20/InternationalPhoneTextWatcher;
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->removeTextChangedListener(Landroid/text/TextWatcher;)V
  :L2
  .line 1818
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    const-string v1, ""
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setHint(Ljava/lang/CharSequence;)V
    const/4 v0, 0
  .line 1820
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
  :L3
    return-void
.end method

.method public detectLocaleCountry(Z)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "loadDefaultWhenFails"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L4
  .registers 6
    const/4 v0, 0
  :L0
  .line 2322
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getResources()Landroid/content/res/Resources;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;
    move-result-object v1
    iget-object v1, v1, Landroid/content/res/Configuration;->locale:Ljava/util/Locale;
    invoke-virtual { v1 }, Ljava/util/Locale;->getCountry()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L2
  .line 2323
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-nez v2, :L2
    invoke-direct { p0, v1 }, Lcom/hbb20/CountryCodePicker;->isNameCodeInCustomMasterList(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :L1
    goto :L2
  :L1
  .line 2329
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v3
    invoke-static { v2, v3, v1 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromLibraryMasterList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    const/4 p1, 1
    return p1
  :L2
    if-eqz p1, :L3
  .line 2325
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->resetToDefaultCountry()V
  :L3
    return v0
  :L4
    move-exception v1
  .line 2332
    invoke-virtual { v1 }, Ljava/lang/Exception;->printStackTrace()V
    if-eqz p1, :L5
  .line 2334
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->resetToDefaultCountry()V
  :L5
    return v0
.end method

.method public detectNetworkCountry(Z)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "loadDefaultWhenFails"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L4
  .registers 6
    const/4 v0, 0
  :L0
  .line 2294
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    const-string v2, "phone"
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/telephony/TelephonyManager;
  .line 2295
    invoke-virtual { v1 }, Landroid/telephony/TelephonyManager;->getNetworkCountryIso()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L2
  .line 2296
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-nez v2, :L2
    invoke-direct { p0, v1 }, Lcom/hbb20/CountryCodePicker;->isNameCodeInCustomMasterList(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :L1
    goto :L2
  :L1
  .line 2302
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v3
    invoke-static { v2, v3, v1 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromLibraryMasterList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    const/4 p1, 1
    return p1
  :L2
    if-eqz p1, :L3
  .line 2298
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->resetToDefaultCountry()V
  :L3
    return v0
  :L4
    move-exception v1
  .line 2305
    invoke-virtual { v1 }, Ljava/lang/Exception;->printStackTrace()V
    if-eqz p1, :L5
  .line 2307
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->resetToDefaultCountry()V
  :L5
    return v0
.end method

.method public detectSIMCountry(Z)Z
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "loadDefaultWhenFails"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L3 } :L4
  .registers 6
    const/4 v0, 0
  :L0
  .line 2256
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    const-string v2, "phone"
    invoke-virtual { v1, v2 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Landroid/telephony/TelephonyManager;
  .line 2257
    invoke-virtual { v1 }, Landroid/telephony/TelephonyManager;->getSimCountryIso()Ljava/lang/String;
    move-result-object v1
    if-eqz v1, :L2
  .line 2258
    invoke-virtual { v1 }, Ljava/lang/String;->isEmpty()Z
    move-result v2
    if-nez v2, :L2
    invoke-direct { p0, v1 }, Lcom/hbb20/CountryCodePicker;->isNameCodeInCustomMasterList(Ljava/lang/String;)Z
    move-result v2
    if-nez v2, :L1
    goto :L2
  :L1
  .line 2264
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v2
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v3
    invoke-static { v2, v3, v1 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromLibraryMasterList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v1
    invoke-virtual { p0, v1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    const/4 p1, 1
    return p1
  :L2
    if-eqz p1, :L3
  .line 2260
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->resetToDefaultCountry()V
  :L3
    return v0
  :L4
    move-exception v1
  .line 2267
    invoke-virtual { v1 }, Ljava/lang/Exception;->printStackTrace()V
    if-eqz p1, :L5
  .line 2269
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->resetToDefaultCountry()V
  :L5
    return v0
.end method

.method public enableDialogInitialScrollToSelection(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "initialScrollToSelection"
    }
  .end annotation
  .registers 2
  .line 2390
    iget-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogInitialScrollToSelection:Z
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogInitialScrollToSelection:Z
    return-void
.end method

.method public getCcpDialogShowFlag()Z
  .registers 2
  .line 585
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowFlag:Z
    return v0
.end method

.method public getCcpDialogShowNameCode()Z
  .registers 2
  .line 553
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowNameCode:Z
    return v0
.end method

.method public getCcpDialogShowTitle()Z
  .registers 2
  .line 569
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowTitle:Z
    return v0
.end method

.method public getContentColor()I
  .registers 2
  .line 1897
    iget v0, p0, Lcom/hbb20/CountryCodePicker;->contentColor:I
    return v0
.end method

.method getCurrentTextGravity()Lcom/hbb20/CountryCodePicker$TextGravity;
  .registers 2
  .line 667
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->currentTextGravity:Lcom/hbb20/CountryCodePicker$TextGravity;
    return-object v0
.end method

.method getCustomDefaultLanguage()Lcom/hbb20/CountryCodePicker$Language;
  .registers 2
  .line 1061
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->customDefaultLanguage:Lcom/hbb20/CountryCodePicker$Language;
    return-object v0
.end method

.method getCustomMasterCountriesList()Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 1395
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesList:Ljava/util/List;
    return-object v0
.end method

.method getCustomMasterCountriesParam()Ljava/lang/String;
  .registers 2
  .line 1409
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesParam:Ljava/lang/String;
    return-object v0
.end method

.method public getDefaultCountryCode()Ljava/lang/String;
  .registers 2
  .line 1602
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
    iget-object v0, v0, Lcom/hbb20/CCPCountry;->phoneCode:Ljava/lang/String;
    return-object v0
.end method

.method public getDefaultCountryCodeAsInt()I
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 1615
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getDefaultCountryCode()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  :L1
    return v0
  :L2
    move-exception v0
  .line 1617
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
    const/4 v0, 0
    return v0
.end method

.method public getDefaultCountryCodeWithPlus()Ljava/lang/String;
  .registers 3
  .line 1630
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "+"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getDefaultCountryCode()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getDefaultCountryName()Ljava/lang/String;
  .registers 2
  .line 1641
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getDefaultCountry()Lcom/hbb20/CCPCountry;
    move-result-object v0
    if-nez v0, :L0
  .line 1642
    const-string v0, ""
    return-object v0
  :L0
  .line 1643
    iget-object v0, v0, Lcom/hbb20/CCPCountry;->name:Ljava/lang/String;
    return-object v0
.end method

.method public getDefaultCountryNameCode()Ljava/lang/String;
  .registers 2
  .line 1654
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getDefaultCountry()Lcom/hbb20/CCPCountry;
    move-result-object v0
    if-nez v0, :L0
  .line 1655
    const-string v0, ""
    return-object v0
  :L0
  .line 1656
    iget-object v0, v0, Lcom/hbb20/CCPCountry;->nameCode:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method getDialogBackgroundColor()I
  .registers 2
  .line 1215
    iget v0, p0, Lcom/hbb20/CountryCodePicker;->dialogBackgroundColor:I
    return v0
.end method

.method getDialogBackgroundResId()I
  .registers 2
  .line 1228
    iget v0, p0, Lcom/hbb20/CountryCodePicker;->dialogBackgroundResId:I
    return v0
.end method

.method public getDialogCornerRadius()F
  .registers 2
  .line 1254
    iget v0, p0, Lcom/hbb20/CountryCodePicker;->dialogCornerRadius:F
    return v0
.end method

.method protected getDialogEventsListener()Lcom/hbb20/CountryCodePicker$DialogEventsListener;
  .registers 2
  .line 615
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->dialogEventsListener:Lcom/hbb20/CountryCodePicker$DialogEventsListener;
    return-object v0
.end method

.method getDialogSearchEditTextTintColor()I
  .registers 2
  .line 1241
    iget v0, p0, Lcom/hbb20/CountryCodePicker;->dialogSearchEditTextTintColor:I
    return v0
.end method

.method getDialogTextColor()I
  .registers 2
  .line 1262
    iget v0, p0, Lcom/hbb20/CountryCodePicker;->dialogTextColor:I
    return v0
.end method

.method getDialogTitle()Ljava/lang/String;
  .registers 4
  .line 1519
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/hbb20/CCPCountry;->getDialogTitle(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)Ljava/lang/String;
    move-result-object v0
  .line 1520
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->customDialogTextProvider:Lcom/hbb20/CountryCodePicker$CustomDialogTextProvider;
    if-eqz v1, :L0
  .line 1521
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v2
    invoke-interface { v1, v2, v0 }, Lcom/hbb20/CountryCodePicker$CustomDialogTextProvider;->getCCPDialogTitle(Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  :L0
    return-object v0
.end method

.method getDialogTypeFace()Landroid/graphics/Typeface;
  .registers 2
  .line 1288
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->dialogTypeFace:Landroid/graphics/Typeface;
    return-object v0
.end method

.method getDialogTypeFaceStyle()I
  .registers 2
  .line 1280
    iget v0, p0, Lcom/hbb20/CountryCodePicker;->dialogTypeFaceStyle:I
    return v0
.end method

.method getEditText_registeredCarrierNumber()Landroid/widget/EditText;
  .registers 2
  .line 1141
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    return-object v0
.end method

.method getFastScrollerBubbleColor()I
  .registers 2
  .line 654
    iget v0, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerBubbleColor:I
    return v0
.end method

.method getFastScrollerBubbleTextAppearance()I
  .registers 2
  .line 628
    iget v0, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerBubbleTextAppearance:I
    return v0
.end method

.method getFastScrollerHandleColor()I
  .registers 2
  .line 641
    iget v0, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerHandleColor:I
    return v0
.end method

.method public getFormattedFullNumber()Ljava/lang/String;
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L0 .. :L1 } :L2
  .registers 5
    const-string v0, "+"
  :L0
  .line 1876
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getEnteredPhoneNumber()Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object v1
  .line 1877
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getPhoneUtil()Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    move-result-object v0
    sget-object v3, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->INTERNATIONAL:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { v0, v1, v3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
  .line 1879
    sget-object v0, Lcom/hbb20/CountryCodePicker;->TAG:Ljava/lang/String;
    const-string v1, "getFullNumber: Could not parse number"
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 1880
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getFullNumberWithPlus()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getFullNumber()Ljava/lang/String;
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 1839
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getEnteredPhoneNumber()Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object v0
  .line 1840
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getPhoneUtil()Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    move-result-object v1
    sget-object v2, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;->E164:Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;
    invoke-virtual { v1, v0, v2 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->format(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil$PhoneNumberFormat;)Ljava/lang/String;
    move-result-object v0
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
  .line 1842
    sget-object v0, Lcom/hbb20/CountryCodePicker;->TAG:Ljava/lang/String;
    const-string v1, "getFullNumber: Could not parse number"
    invoke-static { v0, v1 }, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I
  .line 1843
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryCode()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    invoke-virtual { v1 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->normalizeDigitsOnly(Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getFullNumberWithPlus()Ljava/lang/String;
  .registers 3
  .line 1890
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "+"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getFullNumber()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getHolder()Landroid/widget/RelativeLayout;
  .registers 2
  .line 1084
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->holder:Landroid/widget/RelativeLayout;
    return-object v0
.end method

.method public getImageViewFlag()Landroid/widget/ImageView;
  .registers 2
  .line 767
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->imageViewFlag:Landroid/widget/ImageView;
    return-object v0
.end method

.method public getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
  .registers 2
  .line 957
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->languageToApply:Lcom/hbb20/CountryCodePicker$Language;
    if-nez v0, :L0
  .line 958
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateLanguageToApply()V
  :L0
  .line 960
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->languageToApply:Lcom/hbb20/CountryCodePicker$Language;
    return-object v0
.end method

.method getNoResultACK()Ljava/lang/String;
  .registers 4
  .line 1543
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/hbb20/CCPCountry;->getNoResultFoundAckMessage(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)Ljava/lang/String;
    move-result-object v0
  .line 1544
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->customDialogTextProvider:Lcom/hbb20/CountryCodePicker$CustomDialogTextProvider;
    if-eqz v1, :L0
  .line 1545
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v2
    invoke-interface { v1, v2, v0 }, Lcom/hbb20/CountryCodePicker$CustomDialogTextProvider;->getCCPDialogNoResultACK(Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  :L0
    return-object v0
.end method

.method getSearchHintText()Ljava/lang/String;
  .registers 4
  .line 1531
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v1
    invoke-static { v0, v1 }, Lcom/hbb20/CCPCountry;->getSearchHintMessage(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)Ljava/lang/String;
    move-result-object v0
  .line 1532
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->customDialogTextProvider:Lcom/hbb20/CountryCodePicker$CustomDialogTextProvider;
    if-eqz v1, :L0
  .line 1533
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v2
    invoke-interface { v1, v2, v0 }, Lcom/hbb20/CountryCodePicker$CustomDialogTextProvider;->getCCPDialogSearchHintText(Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Ljava/lang/String;
    move-result-object v0
  :L0
    return-object v0
.end method

.method public getSelectedCountryCode()Ljava/lang/String;
  .registers 2
  .line 1675
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountry()Lcom/hbb20/CCPCountry;
    move-result-object v0
    iget-object v0, v0, Lcom/hbb20/CCPCountry;->phoneCode:Ljava/lang/String;
    return-object v0
.end method

.method public getSelectedCountryCodeAsInt()I
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 1699
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryCode()Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
  :L1
    return v0
  :L2
    move-exception v0
  .line 1701
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
    const/4 v0, 0
    return v0
.end method

.method public getSelectedCountryCodeWithPlus()Ljava/lang/String;
  .registers 3
  .line 1686
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "+"
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountryCode()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getSelectedCountryEnglishName()Ljava/lang/String;
  .registers 2
  .line 1725
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountry()Lcom/hbb20/CCPCountry;
    move-result-object v0
    invoke-virtual { v0 }, Lcom/hbb20/CCPCountry;->getEnglishName()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getSelectedCountryFlagResourceId()I
  .registers 2
  .line 1747
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountry()Lcom/hbb20/CCPCountry;
    move-result-object v0
    iget v0, v0, Lcom/hbb20/CCPCountry;->flagResID:I
    return v0
.end method

.method public getSelectedCountryName()Ljava/lang/String;
  .registers 2
  .line 1714
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountry()Lcom/hbb20/CCPCountry;
    move-result-object v0
    iget-object v0, v0, Lcom/hbb20/CCPCountry;->name:Ljava/lang/String;
    return-object v0
.end method

.method public getSelectedCountryNameCode()Ljava/lang/String;
  .registers 2
  .line 1736
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getSelectedCountry()Lcom/hbb20/CCPCountry;
    move-result-object v0
    iget-object v0, v0, Lcom/hbb20/CCPCountry;->nameCode:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getTextView_selectedCountry()Landroid/widget/TextView;
  .registers 2
  .line 759
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
    return-object v0
.end method

.method isAutoDetectCountryEnabled()Z
  .registers 2
  .line 1096
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->autoDetectCountryEnabled:Z
    return v0
.end method

.method isAutoDetectLanguageEnabled()Z
  .registers 2
  .line 1092
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->autoDetectLanguageEnabled:Z
    return v0
.end method

.method isCcpClickable()Z
  .registers 2
  .line 1442
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpClickable:Z
    return v0
.end method

.method isCcpDialogShowPhoneCode()Z
  .registers 2
  .line 537
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowPhoneCode:Z
    return v0
.end method

.method public isDialogInitialScrollToSelectionEnabled()Z
  .registers 2
  .line 2373
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogInitialScrollToSelection:Z
    return v0
.end method

.method isDialogKeyboardAutoPopup()Z
  .registers 2
  .line 1100
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->dialogKeyboardAutoPopup:Z
    return v0
.end method

.method public isSearchAllowed()Z
  .registers 2
  .line 2112
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->searchAllowed:Z
    return v0
.end method

.method protected isShowCloseIcon()Z
  .registers 2
  .line 1127
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showCloseIcon:Z
    return v0
.end method

.method isShowFastScroller()Z
  .registers 2
  .line 1114
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showFastScroller:Z
    return v0
.end method

.method isShowPhoneCode()Z
  .registers 2
  .line 598
    iget-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->showPhoneCode:Z
    return v0
.end method

.method public isValidFullNumber()Z
  .catch Lio/michaelrocks/libphonenumber/android/NumberParseException; { :L0 .. :L2 } :L2
  .registers 5
    const-string v0, "+"
    const/4 v1, 0
  :L0
  .line 2182
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getEditText_registeredCarrierNumber()Landroid/widget/EditText;
    move-result-object v2
    if-eqz v2, :L1
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getEditText_registeredCarrierNumber()Landroid/widget/EditText;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v2
    invoke-interface { v2 }, Landroid/text/Editable;->length()I
    move-result v2
    if-eqz v2, :L1
  .line 2183
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getPhoneUtil()Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    move-result-object v2
    new-instance v3, Ljava/lang/StringBuilder;
    invoke-direct { v3, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { v0 }, Lcom/hbb20/CCPCountry;->getPhoneCode()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v3, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getEditText_registeredCarrierNumber()Landroid/widget/EditText;
    move-result-object v3
    invoke-virtual { v3 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v3
    invoke-virtual { v3 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v0, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    iget-object v3, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { v3 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object v3
    invoke-virtual { v2, v0, v3 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->parse(Ljava/lang/CharSequence;Ljava/lang/String;)Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;
    move-result-object v0
  .line 2184
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getPhoneUtil()Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;
    move-result-object v2
    invoke-virtual { v2, v0 }, Lio/michaelrocks/libphonenumber/android/PhoneNumberUtil;->isValidNumber(Lio/michaelrocks/libphonenumber/android/Phonenumber$PhoneNumber;)Z
    move-result v0
    return v0
  :L1
  .line 2185
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getEditText_registeredCarrierNumber()Landroid/widget/EditText;
    move-result-object v0
    if-nez v0, :L2
  .line 2186
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    const-string v2, "No editText for Carrier number found."
    invoke-static { v0, v2, v1 }, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/widget/Toast;->show()V
  :L2
    return v1
.end method

.method public launchCountrySelectionDialog()V
  .registers 2
    const/4 v0, 0
  .line 2163
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->launchCountrySelectionDialog(Ljava/lang/String;)V
    return-void
.end method

.method public launchCountrySelectionDialog(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      16
    }
    names = {
      "countryNameCode"
    }
  .end annotation
  .registers 3
  .line 2171
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->codePicker:Lcom/hbb20/CountryCodePicker;
    invoke-static { v0, p1 }, Lcom/hbb20/CountryCodeDialog;->openCountryCodeDialog(Lcom/hbb20/CountryCodePicker;Ljava/lang/String;)V
    return-void
.end method

.method protected onDetachedFromWindow()V
  .registers 1
  .line 2407
    invoke-static { }, Lcom/hbb20/CountryCodeDialog;->clear()V
  .line 2408
    invoke-super { p0 }, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V
    return-void
.end method

.method protected onUserTappedCountry(Lcom/hbb20/CCPCountry;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "CCPCountry"
    }
  .end annotation
  .registers 4
  .line 2351
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->codePicker:Lcom/hbb20/CountryCodePicker;
    iget-boolean v1, v0, Lcom/hbb20/CountryCodePicker;->rememberLastSelection:Z
    if-eqz v1, :L0
  .line 2352
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Lcom/hbb20/CountryCodePicker;->storeSelectedCountryNameCode(Ljava/lang/String;)V
  :L0
  .line 2354
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    return-void
.end method

.method public overrideClickListener(Landroid/view/View$OnClickListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "clickListener"
    }
  .end annotation
  .registers 2
  .line 2402
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->customClickListener:Landroid/view/View$OnClickListener;
    return-void
.end method

.method refreshCustomMasterList()V
  .registers 9
  .line 1343
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesParam:Ljava/lang/String;
    const/4 v1, 0
    if-eqz v0, :L5
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L5
  :L0
  .line 1367
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 1368
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesParam:Ljava/lang/String;
    const-string v3, ","
    invoke-virtual { v2, v3 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v2
    array-length v3, v2
    const/4 v4, 0
  :L1
    if-ge v4, v3, :L3
    aget-object v5, v2, v4
  .line 1369
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v6
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v7
    invoke-static { v6, v7, v5 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromLibraryMasterList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v5
    if-eqz v5, :L2
  .line 1371
    invoke-direct { p0, v5, v0 }, Lcom/hbb20/CountryCodePicker;->isAlreadyInList(Lcom/hbb20/CCPCountry;Ljava/util/List;)Z
    move-result v6
    if-nez v6, :L2
  .line 1372
    invoke-interface { v0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    add-int/lit8 v4, v4, 1
    goto :L1
  :L3
  .line 1377
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v2
    if-nez v2, :L4
  .line 1378
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesList:Ljava/util/List;
    goto :L10
  :L4
  .line 1380
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesList:Ljava/util/List;
    goto :L10
  :L5
  .line 1345
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->excludedCountriesParam:Ljava/lang/String;
    if-eqz v0, :L9
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-eqz v0, :L9
  .line 1346
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->excludedCountriesParam:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->excludedCountriesParam:Ljava/lang/String;
  .line 1347
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v2
    invoke-static { v0, v2 }, Lcom/hbb20/CCPCountry;->getLibraryMasterCountryList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;)Ljava/util/List;
    move-result-object v0
  .line 1348
    new-instance v2, Ljava/util/ArrayList;
    invoke-direct { v2 }, Ljava/util/ArrayList;-><init>()V
  .line 1349
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L6
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v3
    if-eqz v3, :L7
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v3
    check-cast v3, Lcom/hbb20/CCPCountry;
  .line 1351
    iget-object v4, p0, Lcom/hbb20/CountryCodePicker;->excludedCountriesParam:Ljava/lang/String;
    invoke-virtual { v3 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v5 }, Ljava/lang/String;->toLowerCase()Ljava/lang/String;
    move-result-object v5
    invoke-virtual { v4, v5 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v4
    if-nez v4, :L6
  .line 1352
    invoke-interface { v2, v3 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
    goto :L6
  :L7
  .line 1356
    invoke-interface { v2 }, Ljava/util/List;->size()I
    move-result v0
    if-lez v0, :L8
  .line 1357
    iput-object v2, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesList:Ljava/util/List;
    goto :L10
  :L8
  .line 1359
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesList:Ljava/util/List;
    goto :L10
  :L9
  .line 1363
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesList:Ljava/util/List;
  :L10
  .line 1384
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesList:Ljava/util/List;
    if-eqz v0, :L12
  .line 1386
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L11
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L12
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/hbb20/CCPCountry;
  .line 1387
    invoke-virtual { v1 }, Lcom/hbb20/CCPCountry;->log()V
    goto :L11
  :L12
    return-void
.end method

.method refreshPreferredCountries()V
  .registers 10
  .line 1309
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->countryPreference:Ljava/lang/String;
    const/4 v1, 0
    if-eqz v0, :L5
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-nez v0, :L0
    goto :L5
  :L0
  .line 1312
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
  .line 1313
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->countryPreference:Ljava/lang/String;
    const-string v3, ","
    invoke-virtual { v2, v3 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v2
    array-length v3, v2
    const/4 v4, 0
  :L1
    if-ge v4, v3, :L3
    aget-object v5, v2, v4
  .line 1314
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v6
    iget-object v7, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesList:Ljava/util/List;
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v8
    invoke-static { v6, v7, v8, v5 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromCustomMasterList(Landroid/content/Context;Ljava/util/List;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v5
    if-eqz v5, :L2
  .line 1316
    invoke-direct { p0, v5, v0 }, Lcom/hbb20/CountryCodePicker;->isAlreadyInList(Lcom/hbb20/CCPCountry;Ljava/util/List;)Z
    move-result v6
    if-nez v6, :L2
  .line 1317
    invoke-interface { v0, v5 }, Ljava/util/List;->add(Ljava/lang/Object;)Z
  :L2
    add-int/lit8 v4, v4, 1
    goto :L1
  :L3
  .line 1322
    invoke-interface { v0 }, Ljava/util/List;->size()I
    move-result v2
    if-nez v2, :L4
  .line 1323
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    goto :L6
  :L4
  .line 1325
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    goto :L6
  :L5
  .line 1310
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
  :L6
  .line 1328
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    if-eqz v0, :L8
  .line 1330
    invoke-interface { v0 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v0
  :L7
    invoke-interface { v0 }, Ljava/util/Iterator;->hasNext()Z
    move-result v1
    if-eqz v1, :L8
    invoke-interface { v0 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v1
    check-cast v1, Lcom/hbb20/CCPCountry;
  .line 1331
    invoke-virtual { v1 }, Lcom/hbb20/CCPCountry;->log()V
    goto :L7
  :L8
    return-void
.end method

.method public registerCarrierNumberEditText(Landroid/widget/EditText;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "editTextCarrierNumber"
    }
  .end annotation
  .registers 2
  .line 1795
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setEditText_registeredCarrierNumber(Landroid/widget/EditText;)V
    return-void
.end method

.method public resetToDefaultCountry()V
  .registers 4
  .line 1663
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v1
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getDefaultCountryNameCode()Ljava/lang/String;
    move-result-object v2
    invoke-static { v0, v1, v2 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromLibraryMasterList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v0
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
  .line 1664
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    return-void
.end method

.method public setArrowColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "arrowColor"
    }
  .end annotation
  .registers 4
  .line 1921
    iput p1, p0, Lcom/hbb20/CountryCodePicker;->arrowColor:I
    const/16 v0, -99
    if-ne p1, v0, :L1
  .line 1923
    iget p1, p0, Lcom/hbb20/CountryCodePicker;->contentColor:I
    if-eq p1, v0, :L0
  .line 1924
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->imageViewArrow:Landroid/widget/ImageView;
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v0, p1, v1 }, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  :L0
    return-void
  :L1
  .line 1927
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->imageViewArrow:Landroid/widget/ImageView;
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { v0, p1, v1 }, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
    return-void
.end method

.method public setArrowSize(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "arrowSize"
    }
  .end annotation
  .registers 3
    if-lez p1, :L0
  .line 1961
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->imageViewArrow:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;
  .line 1962
    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->width:I
  .line 1963
    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->height:I
  .line 1964
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->imageViewArrow:Landroid/widget/ImageView;
    invoke-virtual { p1, v0 }, Landroid/widget/ImageView;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V
  :L0
    return-void
.end method

.method public setAutoDetectedCountry(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "loadDefaultWhenFails"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L8 } :L9
  .registers 6
    const/4 v0, 0
    move v1, v0
    move v2, v1
  :L0
  .line 2214
    iget-object v3, p0, Lcom/hbb20/CountryCodePicker;->selectedAutoDetectionPref:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    iget-object v3, v3, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->representation:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v3
    if-ge v1, v3, :L7
  .line 2215
    iget-object v3, p0, Lcom/hbb20/CountryCodePicker;->selectedAutoDetectionPref:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    iget-object v3, v3, Lcom/hbb20/CountryCodePicker$AutoDetectionPref;->representation:Ljava/lang/String;
    invoke-virtual { v3, v1 }, Ljava/lang/String;->charAt(I)C
    move-result v3
    packed-switch v3, :L11
    goto :L4
  :L1
  .line 2223
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->detectLocaleCountry(Z)Z
    move-result v2
    goto :L4
  :L2
  .line 2220
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->detectNetworkCountry(Z)Z
    move-result v2
    goto :L4
  :L3
  .line 2217
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->detectSIMCountry(Z)Z
    move-result v2
  :L4
    if-eqz v2, :L5
    goto :L7
  :L5
  .line 2229
    iget-object v3, p0, Lcom/hbb20/CountryCodePicker;->failureListener:Lcom/hbb20/CountryCodePicker$FailureListener;
    if-eqz v3, :L6
  .line 2230
    invoke-interface { v3 }, Lcom/hbb20/CountryCodePicker$FailureListener;->onCountryAutoDetectionFailed()V
  :L6
    add-int/lit8 v1, v1, 1
    goto :L0
  :L7
    if-nez v2, :L10
    if-eqz p1, :L10
  .line 2236
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->resetToDefaultCountry()V
  :L8
    return-void
  :L9
    move-exception v0
  .line 2239
    invoke-virtual { v0 }, Ljava/lang/Exception;->printStackTrace()V
  .line 2240
    sget-object v1, Lcom/hbb20/CountryCodePicker;->TAG:Ljava/lang/String;
    new-instance v2, Ljava/lang/StringBuilder;
    const-string v3, "setAutoDetectCountry: Exception"
    invoke-direct { v2, v3 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0 }, Ljava/lang/Exception;->getMessage()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { v2, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-static { v1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    if-eqz p1, :L10
  .line 2242
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->resetToDefaultCountry()V
  :L10
    return-void
  :L11
  .packed-switch 49
    :L3
    :L2
    :L1
  .end packed-switch
.end method

.method public setAutoDetectionFailureListener(Lcom/hbb20/CountryCodePicker$FailureListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "failureListener"
    }
  .end annotation
  .registers 2
  .line 2144
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->failureListener:Lcom/hbb20/CountryCodePicker$FailureListener;
    return-void
.end method

.method public setCcpClickable(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ccpClickable"
    }
  .end annotation
  .registers 3
  .line 1451
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->ccpClickable:Z
    if-nez p1, :L0
  .line 1453
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->relativeClickConsumer:Landroid/widget/RelativeLayout;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 1454
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->relativeClickConsumer:Landroid/widget/RelativeLayout;
    const/4 v0, 0
    invoke-virtual { p1, v0 }, Landroid/widget/RelativeLayout;->setClickable(Z)V
  .line 1455
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->relativeClickConsumer:Landroid/widget/RelativeLayout;
    invoke-virtual { p1, v0 }, Landroid/widget/RelativeLayout;->setEnabled(Z)V
    return-void
  :L0
  .line 1457
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->relativeClickConsumer:Landroid/widget/RelativeLayout;
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->countryCodeHolderClickListener:Landroid/view/View$OnClickListener;
    invoke-virtual { p1, v0 }, Landroid/widget/RelativeLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V
  .line 1458
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->relativeClickConsumer:Landroid/widget/RelativeLayout;
    const/4 v0, 1
    invoke-virtual { p1, v0 }, Landroid/widget/RelativeLayout;->setClickable(Z)V
  .line 1459
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->relativeClickConsumer:Landroid/widget/RelativeLayout;
    invoke-virtual { p1, v0 }, Landroid/widget/RelativeLayout;->setEnabled(Z)V
    return-void
.end method

.method public setCcpDialogShowFlag(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ccpDialogShowFlag"
    }
  .end annotation
  .registers 2
  .line 594
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowFlag:Z
    return-void
.end method

.method public setCcpDialogShowNameCode(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ccpDialogShowNameCode"
    }
  .end annotation
  .registers 2
  .line 562
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowNameCode:Z
    return-void
.end method

.method public setCcpDialogShowPhoneCode(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ccpDialogShowPhoneCode"
    }
  .end annotation
  .registers 2
  .line 546
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowPhoneCode:Z
    return-void
.end method

.method public setCcpDialogShowTitle(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "ccpDialogShowTitle"
    }
  .end annotation
  .registers 2
  .line 578
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->ccpDialogShowTitle:Z
    return-void
.end method

.method public setContentColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "contentColor"
    }
  .end annotation
  .registers 4
  .line 1906
    iput p1, p0, Lcom/hbb20/CountryCodePicker;->contentColor:I
  .line 1907
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTextColor(I)V
  .line 1910
    iget p1, p0, Lcom/hbb20/CountryCodePicker;->arrowColor:I
    const/16 v0, -99
    if-ne p1, v0, :L0
  .line 1911
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->imageViewArrow:Landroid/widget/ImageView;
    iget v0, p0, Lcom/hbb20/CountryCodePicker;->contentColor:I
    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;
    invoke-virtual { p1, v0, v1 }, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V
  :L0
    return-void
.end method

.method public setCountryAutoDetectionPref(Lcom/hbb20/CountryCodePicker$AutoDetectionPref;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "selectedAutoDetectionPref"
    }
  .end annotation
  .registers 2
  .line 2347
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->selectedAutoDetectionPref:Lcom/hbb20/CountryCodePicker$AutoDetectionPref;
    return-void
.end method

.method public setCountryForNameCode(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "countryNameCode"
    }
  .end annotation
  .registers 5
  .line 1777
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v1
    invoke-static { v0, v1, p1 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromLibraryMasterList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object p1
    if-nez p1, :L1
  .line 1779
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
    if-nez p1, :L0
  .line 1780
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v0
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    iget v2, p0, Lcom/hbb20/CountryCodePicker;->defaultCountryCode:I
    invoke-static { p1, v0, v1, v2 }, Lcom/hbb20/CCPCountry;->getCountryForCode(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;I)Lcom/hbb20/CCPCountry;
    move-result-object p1
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
  :L0
  .line 1782
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    return-void
  :L1
  .line 1784
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    return-void
.end method

.method public setCountryForPhoneCode(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "countryCode"
    }
  .end annotation
  .registers 5
  .line 1758
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v1
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    invoke-static { v0, v1, v2, p1 }, Lcom/hbb20/CCPCountry;->getCountryForCode(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;I)Lcom/hbb20/CCPCountry;
    move-result-object p1
    if-nez p1, :L1
  .line 1760
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
    if-nez p1, :L0
  .line 1761
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v0
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    iget v2, p0, Lcom/hbb20/CountryCodePicker;->defaultCountryCode:I
    invoke-static { p1, v0, v1, v2 }, Lcom/hbb20/CCPCountry;->getCountryForCode(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;I)Lcom/hbb20/CCPCountry;
    move-result-object p1
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
  :L0
  .line 1763
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->defaultCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    return-void
  :L1
  .line 1765
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    return-void
.end method

.method public setCountryPreference(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "countryPreference"
    }
  .end annotation
  .registers 2
  .line 1997
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->countryPreference:Ljava/lang/String;
    return-void
.end method

.method public setCurrentTextGravity(Lcom/hbb20/CountryCodePicker$TextGravity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "textGravity"
    }
  .end annotation
  .registers 2
  .line 676
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->currentTextGravity:Lcom/hbb20/CountryCodePicker$TextGravity;
  .line 677
    iget p1, p1, Lcom/hbb20/CountryCodePicker$TextGravity;->enumIndex:I
    invoke-direct { p0, p1 }, Lcom/hbb20/CountryCodePicker;->applyTextGravity(I)V
    return-void
.end method

.method public setCustomDialogTextProvider(Lcom/hbb20/CountryCodePicker$CustomDialogTextProvider;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "customDialogTextProvider"
    }
  .end annotation
  .registers 2
  .line 2154
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->customDialogTextProvider:Lcom/hbb20/CountryCodePicker$CustomDialogTextProvider;
    return-void
.end method

.method public setCustomMasterCountries(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "customMasterCountriesParam"
    }
  .end annotation
  .registers 2
  .line 1423
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesParam:Ljava/lang/String;
    return-void
.end method

.method setCustomMasterCountriesList(Ljava/util/List;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "customMasterCountriesList"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/List<",
      "Lcom/hbb20/CCPCountry;",
      ">;)V"
    }
  .end annotation
  .registers 2
  .line 1402
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->customMasterCountriesList:Ljava/util/List;
    return-void
.end method

.method public setDefaultCountryUsingNameCode(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "defaultCountryNameCode"
    }
  .end annotation
  .registers 4
  .line 1587
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v1
    invoke-static { v0, v1, p1 }, Lcom/hbb20/CCPCountry;->getCountryForNameCodeFromLibraryMasterList(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object p1
    if-nez p1, :L0
    return-void
  :L0
  .line 1591
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/hbb20/CountryCodePicker;->defaultCountryNameCode:Ljava/lang/String;
  .line 1592
    invoke-direct { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setDefaultCountry(Lcom/hbb20/CCPCountry;)V
    return-void
.end method

.method public setDefaultCountryUsingPhoneCode(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "defaultCountryCode"
    }
  .end annotation
  .annotation runtime Ljava/lang/Deprecated;
  .end annotation
  .registers 5
  .line 1567
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v1
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    invoke-static { v0, v1, v2, p1 }, Lcom/hbb20/CCPCountry;->getCountryForCode(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;I)Lcom/hbb20/CCPCountry;
    move-result-object v0
    if-nez v0, :L0
    return-void
  :L0
  .line 1571
    iput p1, p0, Lcom/hbb20/CountryCodePicker;->defaultCountryCode:I
  .line 1572
    invoke-direct { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setDefaultCountry(Lcom/hbb20/CCPCountry;)V
    return-void
.end method

.method public setDetectCountryWithAreaCode(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "detectCountryWithAreaCode"
    }
  .end annotation
  .registers 2
  .line 2358
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->detectCountryWithAreaCode:Z
  .line 2359
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateFormattingTextWatcher()V
    return-void
.end method

.method public setDialogBackground(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogBackgroundResId"
    }
  .end annotation
  .registers 2
  .line 1237
    iput p1, p0, Lcom/hbb20/CountryCodePicker;->dialogBackgroundResId:I
    return-void
.end method

.method public setDialogBackgroundColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogBackgroundColor"
    }
  .end annotation
  .registers 2
  .line 1224
    iput p1, p0, Lcom/hbb20/CountryCodePicker;->dialogBackgroundColor:I
    return-void
.end method

.method public setDialogCornerRaius(F)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogCornerRadius"
    }
  .end annotation
  .registers 2
  .line 1258
    iput p1, p0, Lcom/hbb20/CountryCodePicker;->dialogCornerRadius:F
    return-void
.end method

.method public setDialogEventsListener(Lcom/hbb20/CountryCodePicker$DialogEventsListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogEventsListener"
    }
  .end annotation
  .registers 2
  .line 624
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->dialogEventsListener:Lcom/hbb20/CountryCodePicker$DialogEventsListener;
    return-void
.end method

.method public setDialogKeyboardAutoPopup(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogKeyboardAutoPopup"
    }
  .end annotation
  .registers 2
  .line 1110
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->dialogKeyboardAutoPopup:Z
    return-void
.end method

.method public setDialogSearchEditTextTintColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogSearchEditTextTintColor"
    }
  .end annotation
  .registers 2
  .line 1250
    iput p1, p0, Lcom/hbb20/CountryCodePicker;->dialogSearchEditTextTintColor:I
    return-void
.end method

.method public setDialogTextColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogTextColor"
    }
  .end annotation
  .registers 2
  .line 1276
    iput p1, p0, Lcom/hbb20/CountryCodePicker;->dialogTextColor:I
    return-void
.end method

.method public setDialogTypeFace(Landroid/graphics/Typeface;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "typeFace"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 2
  :L0
  .line 1298
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->dialogTypeFace:Landroid/graphics/Typeface;
    const/16 p1, -99
  .line 1299
    iput p1, p0, Lcom/hbb20/CountryCodePicker;->dialogTypeFaceStyle:I
  :L1
    return-void
  :L2
    move-exception p1
  .line 1301
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
    return-void
.end method

.method public setDialogTypeFace(Landroid/graphics/Typeface;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "typeFace",
      "style"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 2033
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->dialogTypeFace:Landroid/graphics/Typeface;
  :L1
    return-void
  :L2
    move-exception p1
  .line 2038
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
    return-void
.end method

.method setEditText_registeredCarrierNumber(Landroid/widget/EditText;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "editText_registeredCarrierNumber"
    }
  .end annotation
  .registers 2
  .line 1150
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
  .line 1151
    invoke-virtual { p1 }, Landroid/widget/EditText;->getHint()Ljava/lang/CharSequence;
    move-result-object p1
    if-eqz p1, :L0
  .line 1152
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    invoke-virtual { p1 }, Landroid/widget/EditText;->getHint()Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->originalHint:Ljava/lang/String;
  :L0
  .line 1154
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateValidityTextWatcher()V
  .line 1155
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateFormattingTextWatcher()V
  .line 1156
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateHint()V
    return-void
.end method

.method public setExcludedCountries(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "excludedCountries"
    }
  .end annotation
  .registers 2
  .line 1434
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->excludedCountriesParam:Ljava/lang/String;
  .line 1435
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->refreshCustomMasterList()V
    return-void
.end method

.method public setFastScrollerBubbleColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fastScrollerBubbleColor"
    }
  .end annotation
  .registers 2
  .line 663
    iput p1, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerBubbleColor:I
    return-void
.end method

.method public setFastScrollerBubbleTextAppearance(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fastScrollerBubbleTextAppearance"
    }
  .end annotation
  .registers 2
  .line 637
    iput p1, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerBubbleTextAppearance:I
    return-void
.end method

.method public setFastScrollerHandleColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fastScrollerHandleColor"
    }
  .end annotation
  .registers 2
  .line 650
    iput p1, p0, Lcom/hbb20/CountryCodePicker;->fastScrollerHandleColor:I
    return-void
.end method

.method public setFlagBorderColor(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "borderFlagColor"
    }
  .end annotation
  .registers 3
  .line 1937
    iput p1, p0, Lcom/hbb20/CountryCodePicker;->borderFlagColor:I
  .line 1938
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->linearFlagBorder:Landroid/widget/LinearLayout;
    invoke-virtual { v0, p1 }, Landroid/widget/LinearLayout;->setBackgroundColor(I)V
    return-void
.end method

.method public setFlagSize(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "flagSize"
    }
  .end annotation
  .registers 3
  .line 2072
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->imageViewFlag:Landroid/widget/ImageView;
    invoke-virtual { v0 }, Landroid/widget/ImageView;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;
    move-result-object v0
    iput p1, v0, Landroid/view/ViewGroup$LayoutParams;->height:I
  .line 2073
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->imageViewFlag:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Landroid/widget/ImageView;->requestLayout()V
    return-void
.end method

.method public setFullNumber(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "fullNumber"
    }
  .end annotation
  .registers 5
  .line 1855
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object v0
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v1
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    invoke-static { v0, v1, v2, p1 }, Lcom/hbb20/CCPCountry;->getCountryForNumber(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;Ljava/lang/String;)Lcom/hbb20/CCPCountry;
    move-result-object v0
    if-nez v0, :L0
  .line 1857
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->getDefaultCountry()Lcom/hbb20/CCPCountry;
    move-result-object v0
  :L0
  .line 1858
    invoke-virtual { p0, v0 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
  .line 1859
    invoke-direct { p0, p1, v0 }, Lcom/hbb20/CountryCodePicker;->detectCarrierNumber(Ljava/lang/String;Lcom/hbb20/CCPCountry;)Ljava/lang/String;
    move-result-object p1
  .line 1860
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getEditText_registeredCarrierNumber()Landroid/widget/EditText;
    move-result-object v0
    if-eqz v0, :L1
  .line 1861
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getEditText_registeredCarrierNumber()Landroid/widget/EditText;
    move-result-object v0
    invoke-virtual { v0, p1 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 1862
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateFormattingTextWatcher()V
    return-void
  :L1
  .line 1864
    sget-object p1, Lcom/hbb20/CountryCodePicker;->TAG:Ljava/lang/String;
    const-string v0, "EditText for carrier number is not registered. Register it using registerCarrierNumberEditText() before getFullNumber() or setFullNumber()."
    invoke-static { p1, v0 }, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    return-void
.end method

.method public setHintExampleNumberEnabled(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "hintExampleNumberEnabled"
    }
  .end annotation
  .registers 2
  .line 2363
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->hintExampleNumberEnabled:Z
  .line 2364
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateHint()V
    return-void
.end method

.method public setHintExampleNumberType(Lcom/hbb20/CountryCodePicker$PhoneNumberType;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "hintExampleNumberType"
    }
  .end annotation
  .registers 2
  .line 2368
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->hintExampleNumberType:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 2369
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateHint()V
    return-void
.end method

.method public setImageViewFlag(Landroid/widget/ImageView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "imageViewFlag"
    }
  .end annotation
  .registers 2
  .line 771
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->imageViewFlag:Landroid/widget/ImageView;
    return-void
.end method

.method public setInternationalFormattingOnly(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "internationalFormattingOnly"
    }
  .end annotation
  .registers 2
  .line 198
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->internationalFormattingOnly:Z
  .line 199
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    if-eqz p1, :L0
  .line 200
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateFormattingTextWatcher()V
  :L0
    return-void
.end method

.method setLanguageToApply(Lcom/hbb20/CountryCodePicker$Language;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "languageToApply"
    }
  .end annotation
  .registers 2
  .line 964
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->languageToApply:Lcom/hbb20/CountryCodePicker$Language;
    return-void
.end method

.method public setNumberAutoFormattingEnabled(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "numberAutoFormattingEnabled"
    }
  .end annotation
  .registers 2
  .line 182
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->numberAutoFormattingEnabled:Z
  .line 183
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    if-eqz p1, :L0
  .line 184
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateFormattingTextWatcher()V
  :L0
    return-void
.end method

.method public setOnCountryChangeListener(Lcom/hbb20/CountryCodePicker$OnCountryChangeListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onCountryChangeListener"
    }
  .end annotation
  .registers 2
  .line 2063
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->onCountryChangeListener:Lcom/hbb20/CountryCodePicker$OnCountryChangeListener;
    return-void
.end method

.method public setPhoneNumberValidityChangeListener(Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "phoneNumberValidityChangeListener"
    }
  .end annotation
  .registers 3
  .line 2131
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->phoneNumberValidityChangeListener:Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;
  .line 2132
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    if-eqz v0, :L0
    if-eqz p1, :L0
  .line 2133
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isValidFullNumber()Z
    move-result v0
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->reportedValidity:Z
  .line 2134
    invoke-interface { p1, v0 }, Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;->onValidityChanged(Z)V
  :L0
    return-void
.end method

.method public setSearchAllowed(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "searchAllowed"
    }
  .end annotation
  .registers 2
  .line 2121
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->searchAllowed:Z
    return-void
.end method

.method setSelectedCountry(Lcom/hbb20/CCPCountry;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "selectedCCPCountry"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L13 .. :L14 } :L15
  .registers 7
  .line 782
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->talkBackTextProvider:Lcom/hbb20/CCPTalkBackTextProvider;
    if-eqz v0, :L0
    invoke-interface { v0, p1 }, Lcom/hbb20/CCPTalkBackTextProvider;->getTalkBackTextForCountry(Lcom/hbb20/CCPCountry;)Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L0
  .line 783
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->talkBackTextProvider:Lcom/hbb20/CCPTalkBackTextProvider;
    invoke-interface { v1, p1 }, Lcom/hbb20/CCPTalkBackTextProvider;->getTalkBackTextForCountry(Lcom/hbb20/CCPCountry;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Landroid/widget/TextView;->setContentDescription(Ljava/lang/CharSequence;)V
  :L0
    const/4 v0, 0
  .line 787
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->countryDetectionBasedOnAreaAllowed:Z
  .line 788
    const-string v1, ""
    iput-object v1, p0, Lcom/hbb20/CountryCodePicker;->lastCheckedAreaCode:Ljava/lang/String;
    if-nez p1, :L1
  .line 792
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getContext()Landroid/content/Context;
    move-result-object p1
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->getLanguageToApply()Lcom/hbb20/CountryCodePicker$Language;
    move-result-object v2
    iget-object v3, p0, Lcom/hbb20/CountryCodePicker;->preferredCountries:Ljava/util/List;
    iget v4, p0, Lcom/hbb20/CountryCodePicker;->defaultCountryCode:I
    invoke-static { p1, v2, v3, v4 }, Lcom/hbb20/CCPCountry;->getCountryForCode(Landroid/content/Context;Lcom/hbb20/CountryCodePicker$Language;Ljava/util/List;I)Lcom/hbb20/CCPCountry;
    move-result-object p1
    if-nez p1, :L1
    return-void
  :L1
  .line 798
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
  .line 803
    iget-boolean v2, p0, Lcom/hbb20/CountryCodePicker;->showFlag:Z
    const-string v3, "  "
    if-eqz v2, :L4
    iget-boolean v2, p0, Lcom/hbb20/CountryCodePicker;->ccpUseEmoji:Z
    if-eqz v2, :L4
  .line 804
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isInEditMode()Z
    move-result v2
    if-eqz v2, :L3
  .line 806
    iget-boolean v2, p0, Lcom/hbb20/CountryCodePicker;->ccpUseDummyEmojiForPreview:Z
    if-eqz v2, :L2
  .line 808
    const-string/jumbo v1, "\ud83c\udfc1\u200b "
    goto :L4
  :L2
  .line 810
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { p1 }, Lcom/hbb20/CCPCountry;->getFlagEmoji(Lcom/hbb20/CCPCountry;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string/jumbo v2, "\u200b "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto :L4
  :L3
  .line 814
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-static { p1 }, Lcom/hbb20/CCPCountry;->getFlagEmoji(Lcom/hbb20/CCPCountry;)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  :L4
  .line 819
    iget-boolean v2, p0, Lcom/hbb20/CountryCodePicker;->showFullName:Z
    if-eqz v2, :L5
  .line 820
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getName()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  :L5
  .line 824
    iget-boolean v2, p0, Lcom/hbb20/CountryCodePicker;->showNameCode:Z
    if-eqz v2, :L7
  .line 825
    iget-boolean v2, p0, Lcom/hbb20/CountryCodePicker;->showFullName:Z
    if-eqz v2, :L6
  .line 826
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " ("
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, ")"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
    goto :L7
  :L6
  .line 828
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    const-string v2, " "
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getNameCode()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v2 }, Ljava/lang/String;->toUpperCase()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  :L7
  .line 833
    iget-boolean v2, p0, Lcom/hbb20/CountryCodePicker;->showPhoneCode:Z
    const-string v4, "+"
    if-eqz v2, :L9
  .line 834
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v2
    if-lez v2, :L8
  .line 835
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v3 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  :L8
  .line 837
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getPhoneCode()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  :L9
  .line 840
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  .line 843
    iget-boolean v2, p0, Lcom/hbb20/CountryCodePicker;->showFlag:Z
    if-nez v2, :L10
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v2
    if-nez v2, :L10
  .line 844
    new-instance v2, Ljava/lang/StringBuilder;
    invoke-direct { v2 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v2, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1, v4 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getPhoneCode()Ljava/lang/String;
    move-result-object v2
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v1
  .line 845
    iget-object v2, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
    invoke-virtual { v2, v1 }, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
  :L10
  .line 848
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->imageViewFlag:Landroid/widget/ImageView;
    invoke-virtual { p1 }, Lcom/hbb20/CCPCountry;->getFlagID()I
    move-result p1
    invoke-virtual { v1, p1 }, Landroid/widget/ImageView;->setImageResource(I)V
  .line 850
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->onCountryChangeListener:Lcom/hbb20/CountryCodePicker$OnCountryChangeListener;
    if-eqz p1, :L11
  .line 851
    invoke-interface { p1 }, Lcom/hbb20/CountryCodePicker$OnCountryChangeListener;->onCountrySelected()V
  :L11
  .line 853
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateFormattingTextWatcher()V
  .line 855
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateHint()V
  .line 858
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    if-eqz p1, :L12
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->phoneNumberValidityChangeListener:Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;
    if-eqz p1, :L12
  .line 859
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isValidFullNumber()Z
    move-result p1
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->reportedValidity:Z
  .line 860
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->phoneNumberValidityChangeListener:Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;
    invoke-interface { v1, p1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberValidityChangeListener;->onValidityChanged(Z)V
  :L12
    const/4 p1, 1
  .line 864
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->countryDetectionBasedOnAreaAllowed:Z
  .line 867
    iget-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->countryChangedDueToAreaCode:Z
    if-eqz p1, :L16
  :L13
  .line 869
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->editText_registeredCarrierNumber:Landroid/widget/EditText;
    iget v1, p0, Lcom/hbb20/CountryCodePicker;->lastCursorPosition:I
    invoke-virtual { p1, v1 }, Landroid/widget/EditText;->setSelection(I)V
  .line 870
    iput-boolean v0, p0, Lcom/hbb20/CountryCodePicker;->countryChangedDueToAreaCode:Z
  :L14
    goto :L16
  :L15
    move-exception p1
  .line 872
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
  :L16
  .line 877
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->updateCountryGroup()V
    return-void
.end method

.method public setShowFastScroller(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "showFastScroller"
    }
  .end annotation
  .registers 2
  .line 1123
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->showFastScroller:Z
    return-void
.end method

.method public setShowPhoneCode(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "showPhoneCode"
    }
  .end annotation
  .registers 2
  .line 607
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->showPhoneCode:Z
  .line 608
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    return-void
.end method

.method public setTalkBackTextProvider(Lcom/hbb20/CCPTalkBackTextProvider;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "talkBackTextProvider"
    }
  .end annotation
  .registers 2
  .line 2377
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->talkBackTextProvider:Lcom/hbb20/CCPTalkBackTextProvider;
  .line 2378
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    return-void
.end method

.method public setTextSize(I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "textSize"
    }
  .end annotation
  .registers 5
    if-lez p1, :L0
  .line 1948
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
    const/4 v1, 0
    int-to-float v2, p1
    invoke-virtual { v0, v1, v2 }, Landroid/widget/TextView;->setTextSize(IF)V
  .line 1949
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setArrowSize(I)V
  .line 1950
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setFlagSize(I)V
  :L0
    return-void
.end method

.method public setTextView_selectedCountry(Landroid/widget/TextView;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "textView_selectedCountry"
    }
  .end annotation
  .registers 2
  .line 763
    iput-object p1, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
    return-void
.end method

.method public setTypeFace(Landroid/graphics/Typeface;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "typeFace"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 2018
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
    invoke-virtual { v0, p1 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
  .line 2019
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setDialogTypeFace(Landroid/graphics/Typeface;)V
  :L1
    return-void
  :L2
    move-exception p1
  .line 2021
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
    return-void
.end method

.method public setTypeFace(Landroid/graphics/Typeface;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "typeFace",
      "style"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
  :L0
  .line 2050
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->textView_selectedCountry:Landroid/widget/TextView;
    invoke-virtual { v0, p1, p2 }, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V
  .line 2051
    invoke-virtual { p0, p1, p2 }, Lcom/hbb20/CountryCodePicker;->setDialogTypeFace(Landroid/graphics/Typeface;I)V
  :L1
    return-void
  :L2
    move-exception p1
  .line 2053
    invoke-virtual { p1 }, Ljava/lang/Exception;->printStackTrace()V
    return-void
.end method

.method public showArrow(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "showArrow"
    }
  .end annotation
  .registers 2
  .line 1985
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->showArrow:Z
  .line 1986
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->refreshArrowViewVisibility()V
    return-void
.end method

.method public showCloseIcon(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "showCloseIcon"
    }
  .end annotation
  .registers 2
  .line 1136
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->showCloseIcon:Z
    return-void
.end method

.method public showFlag(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "showFlag"
    }
  .end annotation
  .registers 2
  .line 2077
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->showFlag:Z
  .line 2078
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->refreshFlagVisibility()V
  .line 2079
    invoke-virtual { p0 }, Lcom/hbb20/CountryCodePicker;->isInEditMode()Z
    move-result p1
    if-nez p1, :L0
  .line 2080
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
  :L0
    return-void
.end method

.method public showFullName(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "showFullName"
    }
  .end annotation
  .registers 2
  .line 2102
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->showFullName:Z
  .line 2103
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    return-void
.end method

.method public showNameCode(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "showNameCode"
    }
  .end annotation
  .registers 2
  .line 1975
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->showNameCode:Z
  .line 1976
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    return-void
.end method

.method storeSelectedCountryNameCode(Ljava/lang/String;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "selectedCountryNameCode"
    }
  .end annotation
  .registers 5
  .line 523
    iget-object v0, p0, Lcom/hbb20/CountryCodePicker;->context:Landroid/content/Context;
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->CCP_PREF_FILE:Ljava/lang/String;
    const/4 v2, 0
    invoke-virtual { v0, v1, v2 }, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;
    move-result-object v0
  .line 527
    invoke-interface { v0 }, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;
    move-result-object v0
  .line 530
    iget-object v1, p0, Lcom/hbb20/CountryCodePicker;->selectionMemoryTag:Ljava/lang/String;
    invoke-interface { v0, v1, p1 }, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;
  .line 533
    invoke-interface { v0 }, Landroid/content/SharedPreferences$Editor;->apply()V
    return-void
.end method

.method public useFlagEmoji(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "useFlagEmoji"
    }
  .end annotation
  .registers 2
  .line 2096
    iput-boolean p1, p0, Lcom/hbb20/CountryCodePicker;->ccpUseEmoji:Z
  .line 2097
    invoke-direct { p0 }, Lcom/hbb20/CountryCodePicker;->refreshFlagVisibility()V
  .line 2098
    iget-object p1, p0, Lcom/hbb20/CountryCodePicker;->selectedCCPCountry:Lcom/hbb20/CCPCountry;
    invoke-virtual { p0, p1 }, Lcom/hbb20/CountryCodePicker;->setSelectedCountry(Lcom/hbb20/CCPCountry;)V
    return-void
.end method
