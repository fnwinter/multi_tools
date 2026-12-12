.class public final enum Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
.super Ljava/lang/Enum;
.source "VerificationCodeInputView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/wynsbin/vciv/VerificationCodeInputView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "VCInputType"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;

.field public final static enum NUMBER:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;

.field public final static enum NUMBERPASSWORD:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;

.field public final static enum TEXT:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;

.field public final static enum TEXTPASSWORD:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;

.method static constructor <clinit>()V
  .registers 6
  .line 133
    new-instance v0, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    const-string v1, "NUMBER"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->NUMBER:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
  .line 137
    new-instance v1, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    const-string v2, "NUMBERPASSWORD"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->NUMBERPASSWORD:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
  .line 141
    new-instance v2, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    const-string v3, "TEXT"
    const/4 v4, 2
    invoke-direct { v2, v3, v4 }, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;-><init>(Ljava/lang/String;I)V
    sput-object v2, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->TEXT:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
  .line 145
    new-instance v3, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    const-string v4, "TEXTPASSWORD"
    const/4 v5, 3
    invoke-direct { v3, v4, v5 }, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;-><init>(Ljava/lang/String;I)V
    sput-object v3, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->TEXTPASSWORD:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
  .line 129
    filled-new-array { v0, v1, v2, v3 }, [Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    move-result-object v0
    sput-object v0, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->$VALUES:[Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 129
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
  .registers 2
  .line 129
    const-class v0, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    return-object p0
.end method

.method public static values()[Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
  .registers 1
  .line 129
    sget-object v0, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->$VALUES:[Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    invoke-virtual { v0 }, [Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    return-object v0
.end method
