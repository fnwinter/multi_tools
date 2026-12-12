.class public final enum Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
.super Ljava/lang/Enum;
.source "GPreviewBuilder.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/previewlibrary/GPreviewBuilder;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 16409
  name = "IndicatorType"
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "Ljava/lang/Enum<",
    "Lcom/previewlibrary/GPreviewBuilder$IndicatorType;",
    ">;"
  }
.end annotation

.field private final static synthetic $VALUES:[Lcom/previewlibrary/GPreviewBuilder$IndicatorType;

.field public final static enum Dot:Lcom/previewlibrary/GPreviewBuilder$IndicatorType;

.field public final static enum Number:Lcom/previewlibrary/GPreviewBuilder$IndicatorType;

.method static constructor <clinit>()V
  .registers 4
  .line 226
    new-instance v0, Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
    const-string v1, "Dot"
    const/4 v2, 0
    invoke-direct { v0, v1, v2 }, Lcom/previewlibrary/GPreviewBuilder$IndicatorType;-><init>(Ljava/lang/String;I)V
    sput-object v0, Lcom/previewlibrary/GPreviewBuilder$IndicatorType;->Dot:Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
    new-instance v1, Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
    const-string v2, "Number"
    const/4 v3, 1
    invoke-direct { v1, v2, v3 }, Lcom/previewlibrary/GPreviewBuilder$IndicatorType;-><init>(Ljava/lang/String;I)V
    sput-object v1, Lcom/previewlibrary/GPreviewBuilder$IndicatorType;->Number:Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
  .line 225
    filled-new-array { v0, v1 }, [Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
    move-result-object v0
    sput-object v0, Lcom/previewlibrary/GPreviewBuilder$IndicatorType;->$VALUES:[Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 3
  .line 225
    invoke-direct { p0, p1, p2 }, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V
    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
  .registers 2
  .line 225
    const-class v0, Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
    invoke-static { v0, p0 }, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;
    move-result-object p0
    check-cast p0, Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
    return-object p0
.end method

.method public static values()[Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
  .registers 1
  .line 225
    sget-object v0, Lcom/previewlibrary/GPreviewBuilder$IndicatorType;->$VALUES:[Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
    invoke-virtual { v0 }, [Lcom/previewlibrary/GPreviewBuilder$IndicatorType;->clone()Ljava/lang/Object;
    move-result-object v0
    check-cast v0, [Lcom/previewlibrary/GPreviewBuilder$IndicatorType;
    return-object v0
.end method
