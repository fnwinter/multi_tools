.class synthetic Lcom/hbb20/CountryCodePicker$4;
.super Ljava/lang/Object;
.source "CountryCodePicker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/hbb20/CountryCodePicker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .catch Ljava/lang/NoSuchFieldError; { :L3 .. :L4 } :L4
  .catch Ljava/lang/NoSuchFieldError; { :L4 .. :L5 } :L5
  .catch Ljava/lang/NoSuchFieldError; { :L5 .. :L6 } :L6
  .catch Ljava/lang/NoSuchFieldError; { :L6 .. :L7 } :L7
  .catch Ljava/lang/NoSuchFieldError; { :L7 .. :L8 } :L8
  .catch Ljava/lang/NoSuchFieldError; { :L8 .. :L9 } :L9
  .catch Ljava/lang/NoSuchFieldError; { :L9 .. :L10 } :L10
  .catch Ljava/lang/NoSuchFieldError; { :L10 .. :L11 } :L11
  .catch Ljava/lang/NoSuchFieldError; { :L11 .. :L12 } :L12
  .registers 3
  .line 925
    invoke-static { }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->values()[Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/hbb20/CountryCodePicker$4;->$SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I
  :L0
    sget-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->MOBILE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lcom/hbb20/CountryCodePicker$4;->$SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I
    sget-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->FIXED_LINE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lcom/hbb20/CountryCodePicker$4;->$SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I
    sget-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->FIXED_LINE_OR_MOBILE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    sget-object v0, Lcom/hbb20/CountryCodePicker$4;->$SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I
    sget-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->TOLL_FREE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->ordinal()I
    move-result v1
    const/4 v2, 4
    aput v2, v0, v1
  :L4
    sget-object v0, Lcom/hbb20/CountryCodePicker$4;->$SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I
    sget-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->PREMIUM_RATE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->ordinal()I
    move-result v1
    const/4 v2, 5
    aput v2, v0, v1
  :L5
    sget-object v0, Lcom/hbb20/CountryCodePicker$4;->$SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I
    sget-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->SHARED_COST:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->ordinal()I
    move-result v1
    const/4 v2, 6
    aput v2, v0, v1
  :L6
    sget-object v0, Lcom/hbb20/CountryCodePicker$4;->$SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I
    sget-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->VOIP:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->ordinal()I
    move-result v1
    const/4 v2, 7
    aput v2, v0, v1
  :L7
    sget-object v0, Lcom/hbb20/CountryCodePicker$4;->$SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I
    sget-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->PERSONAL_NUMBER:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->ordinal()I
    move-result v1
    const/16 v2, 8
    aput v2, v0, v1
  :L8
    sget-object v0, Lcom/hbb20/CountryCodePicker$4;->$SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I
    sget-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->PAGER:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->ordinal()I
    move-result v1
    const/16 v2, 9
    aput v2, v0, v1
  :L9
    sget-object v0, Lcom/hbb20/CountryCodePicker$4;->$SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I
    sget-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->UAN:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->ordinal()I
    move-result v1
    const/16 v2, 10
    aput v2, v0, v1
  :L10
    sget-object v0, Lcom/hbb20/CountryCodePicker$4;->$SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I
    sget-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->VOICEMAIL:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->ordinal()I
    move-result v1
    const/16 v2, 11
    aput v2, v0, v1
  :L11
    sget-object v0, Lcom/hbb20/CountryCodePicker$4;->$SwitchMap$com$hbb20$CountryCodePicker$PhoneNumberType:[I
    sget-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->UNKNOWN:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v1 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->ordinal()I
    move-result v1
    const/16 v2, 12
    aput v2, v0, v1
  :L12
    return-void
.end method
