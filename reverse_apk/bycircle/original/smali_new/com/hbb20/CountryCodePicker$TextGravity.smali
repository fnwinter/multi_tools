.class public final enum Lcom/hbb20/CountryCodePicker$TextGravity;
.super Ljava/lang/Enum;
.source "CountryCodePicker.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/hbb20/CountryCodePicker;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "TextGravity"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/hbb20/CountryCodePicker$TextGravity;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/hbb20/CountryCodePicker$TextGravity;

.field public final static enum CENTER:Lcom/hbb20/CountryCodePicker$TextGravity;

.field public final static enum LEFT:Lcom/hbb20/CountryCodePicker$TextGravity;

.field public final static enum RIGHT:Lcom/hbb20/CountryCodePicker$TextGravity;

.field enumIndex:I

.method static constructor <clinit>()V
  .registers 6
  .line 2571
    new-instance v0, Lcom/hbb20/CountryCodePicker$TextGravity;
    const/4 v1, -1
    const-string v2, "LEFT"
    const/4 v3, 0
    invoke-direct { v0, v2, v3, v1 }, Lcom/hbb20/CountryCodePicker$TextGravity;-><init>(Ljava/lang/String;II)V
    sput-object v0, Lcom/hbb20/CountryCodePicker$TextGravity;->LEFT:Lcom/hbb20/CountryCodePicker$TextGravity;
    new-instance v1, Lcom/hbb20/CountryCodePicker$TextGravity;
    const-string v2, "CENTER"
    const/4 v4, 1
    invoke-direct { v1, v2, v4, v3 }, Lcom/hbb20/CountryCodePicker$TextGravity;-><init>(Ljava/lang/String;II)V
    sput-object v1, Lcom/hbb20/CountryCodePicker$TextGravity;->CENTER:Lcom/hbb20/CountryCodePicker$TextGravity;
    new-instance v2, Lcom/hbb20/CountryCodePicker$TextGravity;
    const-string v3, "RIGHT"
    const/4 v5, 2
    invoke-direct { v2, v3, v5, v4 }, Lcom/hbb20/CountryCodePicker$TextGravity;-><init>(Ljava/lang/String;II)V
    sput-object v2, Lcom/hbb20/CountryCodePicker$TextGravity;->RIGHT:Lcom/hbb20/CountryCodePicker$TextGravity;
  .line 2570
    filled-new-array { v0, v1, v2 }, [Lcom/hbb20/CountryCodePicker$TextGravity;
    move-result-object v0
    sput-object v0, Lcom/hbb20/CountryCodePicker$TextGravity;->$VALUES:[Lcom/hbb20/CountryCodePicker$TextGravity;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096,
      4096,
      0
    }
    names = {
      "$enum$name",
      "$enum$ordinal",
      "i"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)V"
    }
  .end annotation
  .registers 4
  .line 2575
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
  .line 2576
    iput p3, p0, Lcom/hbb20/CountryCodePicker$TextGravity;->enumIndex:I
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/hbb20/CountryCodePicker$TextGravity;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32768
    }
    names = {
      "name"
    }
  .end annotation
  .registers 2
  .line 2570
    const-class v0, Lcom/hbb20/CountryCodePicker$TextGravity;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/hbb20/CountryCodePicker$TextGravity;
    return-object p0
.end method

.method public static values()[Lcom/hbb20/CountryCodePicker$TextGravity;
  .registers 1
  .line 2570
    sget-object v0, Lcom/hbb20/CountryCodePicker$TextGravity;->$VALUES:[Lcom/hbb20/CountryCodePicker$TextGravity;
    invoke-virtual { v0 }, [Lcom/hbb20/CountryCodePicker$TextGravity;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/hbb20/CountryCodePicker$TextGravity;
    return-object v0
.end method
