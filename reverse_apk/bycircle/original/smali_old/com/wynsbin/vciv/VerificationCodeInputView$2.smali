.class synthetic Lcom/wynsbin/vciv/VerificationCodeInputView$2;
.super Ljava/lang/Object;
.source "VerificationCodeInputView.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/wynsbin/vciv/VerificationCodeInputView;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 4104
  name = null
.end annotation

.field final static synthetic $SwitchMap$com$wynsbin$vciv$VerificationCodeInputView$VCInputType:[I

.method static constructor <clinit>()V
  .catch Ljava/lang/NoSuchFieldError; { :L0 .. :L1 } :L1
  .catch Ljava/lang/NoSuchFieldError; { :L1 .. :L2 } :L2
  .catch Ljava/lang/NoSuchFieldError; { :L2 .. :L3 } :L3
  .registers 3
  .line 375
    invoke-static { }, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->values()[Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    move-result-object v0
    array-length v0, v0
    new-array v0, v0, [I
    sput-object v0, Lcom/wynsbin/vciv/VerificationCodeInputView$2;->$SwitchMap$com$wynsbin$vciv$VerificationCodeInputView$VCInputType:[I
  :L0
    sget-object v1, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->NUMBERPASSWORD:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    invoke-virtual { v1 }, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->ordinal()I
    move-result v1
    const/4 v2, 1
    aput v2, v0, v1
  :L1
    sget-object v0, Lcom/wynsbin/vciv/VerificationCodeInputView$2;->$SwitchMap$com$wynsbin$vciv$VerificationCodeInputView$VCInputType:[I
    sget-object v1, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->TEXT:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    invoke-virtual { v1 }, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->ordinal()I
    move-result v1
    const/4 v2, 2
    aput v2, v0, v1
  :L2
    sget-object v0, Lcom/wynsbin/vciv/VerificationCodeInputView$2;->$SwitchMap$com$wynsbin$vciv$VerificationCodeInputView$VCInputType:[I
    sget-object v1, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->TEXTPASSWORD:Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;
    invoke-virtual { v1 }, Lcom/wynsbin/vciv/VerificationCodeInputView$VCInputType;->ordinal()I
    move-result v1
    const/4 v2, 3
    aput v2, v0, v1
  :L3
    return-void
.end method
