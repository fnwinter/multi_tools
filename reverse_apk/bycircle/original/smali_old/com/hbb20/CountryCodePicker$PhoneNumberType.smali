.class public final enum Lcom/hbb20/CountryCodePicker$PhoneNumberType;
.super Ljava/lang/Enum;
.source "CountryCodePicker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/hbb20/CountryCodePicker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "PhoneNumberType"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/hbb20/CountryCodePicker$PhoneNumberType;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.field public final static enum FIXED_LINE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.field public final static enum FIXED_LINE_OR_MOBILE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.field public final static enum MOBILE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.field public final static enum PAGER:Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.field public final static enum PERSONAL_NUMBER:Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.field public final static enum PREMIUM_RATE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.field public final static enum SHARED_COST:Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.field public final static enum TOLL_FREE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.field public final static enum UAN:Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.field public final static enum UNKNOWN:Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.field public final static enum VOICEMAIL:Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.field public final static enum VOIP:Lcom/hbb20/CountryCodePicker$PhoneNumberType;

.method static constructor <clinit>()V
  .registers 14
  .line 2505
    new-instance v0, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    const-string v1, "MOBILE"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->MOBILE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 2506
    new-instance v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    const-string v2, "FIXED_LINE"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->FIXED_LINE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 2509
    new-instance v2, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    const-string v3, "FIXED_LINE_OR_MOBILE"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->FIXED_LINE_OR_MOBILE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 2511
    new-instance v3, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    const-string v4, "TOLL_FREE"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->TOLL_FREE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 2512
    new-instance v4, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    const-string v5, "PREMIUM_RATE"
    const/4 v6, 4
    invoke-direct { v4, v5, v6 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;-><init>(Ljava/lang/String;I)V
    sput-object v4, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->PREMIUM_RATE:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 2516
    new-instance v5, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    const-string v6, "SHARED_COST"
    const/4 v7, 5
    invoke-direct { v5, v6, v7 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;-><init>(Ljava/lang/String;I)V
    sput-object v5, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->SHARED_COST:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 2518
    new-instance v6, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    const-string v7, "VOIP"
    const/4 v8, 6
    invoke-direct { v6, v7, v8 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;-><init>(Ljava/lang/String;I)V
    sput-object v6, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->VOIP:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 2522
    new-instance v7, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    const-string v8, "PERSONAL_NUMBER"
    const/4 v9, 7
    invoke-direct { v7, v8, v9 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;-><init>(Ljava/lang/String;I)V
    sput-object v7, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->PERSONAL_NUMBER:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 2523
    new-instance v8, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    const-string v9, "PAGER"
    const/16 v10, 8
    invoke-direct { v8, v9, v10 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;-><init>(Ljava/lang/String;I)V
    sput-object v8, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->PAGER:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 2526
    new-instance v9, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    const-string v10, "UAN"
    const/16 v11, 9
    invoke-direct { v9, v10, v11 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;-><init>(Ljava/lang/String;I)V
    sput-object v9, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->UAN:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 2528
    new-instance v10, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    const-string v11, "VOICEMAIL"
    const/16 v12, 10
    invoke-direct { v10, v11, v12 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;-><init>(Ljava/lang/String;I)V
    sput-object v10, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->VOICEMAIL:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 2531
    new-instance v11, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    const-string v12, "UNKNOWN"
    const/16 v13, 11
    invoke-direct { v11, v12, v13 }, Lcom/hbb20/CountryCodePicker$PhoneNumberType;-><init>(Ljava/lang/String;I)V
    sput-object v11, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->UNKNOWN:Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .line 2504
    filled-new-array/range { v0 .. v11 }, [Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    move-result-object v0
    sput-object v0, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->$VALUES:[Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096
    }
    names = {
      "$enum$name",
      "$enum$ordinal"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 2504
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 2504
    const-class v0, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    return-object p0
.end method

.method public static values()[Lcom/hbb20/CountryCodePicker$PhoneNumberType;
  .registers 1
  .line 2504
    sget-object v0, Lcom/hbb20/CountryCodePicker$PhoneNumberType;->$VALUES:[Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    invoke-virtual { v0 }, [Lcom/hbb20/CountryCodePicker$PhoneNumberType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/hbb20/CountryCodePicker$PhoneNumberType;
    return-object v0
.end method
