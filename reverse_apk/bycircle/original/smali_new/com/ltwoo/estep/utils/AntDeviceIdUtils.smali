.class public final Lcom/ltwoo/estep/utils/AntDeviceIdUtils;
.super Ljava/lang/Object;
.source "AntDeviceIdUtils.kt"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/ltwoo/estep/utils/AntDeviceIdUtils$AntIdException;
  }
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u0008\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0003\u0008\u00c6\u0002\u0018\u00002\u00020\u0001:\u0001\tB\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u000e\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007J\u000e\u0010\u0008\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007\u00a8\u0006\n"
  }
  d2 = {
    "Lcom/ltwoo/estep/utils/AntDeviceIdUtils;",
    "",
    "<init>",
    "()V",
    "antDeviceNumber",
    "",
    "sn",
    "",
    "antDeviceNumberForDisplay",
    "AntIdException",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    3,
    0
  }
  xi = 48
.end annotation

.field public final static INSTANCE:Lcom/ltwoo/estep/utils/AntDeviceIdUtils;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/ltwoo/estep/utils/AntDeviceIdUtils;
    invoke-direct { v0 }, Lcom/ltwoo/estep/utils/AntDeviceIdUtils;-><init>()V
    sput-object v0, Lcom/ltwoo/estep/utils/AntDeviceIdUtils;->INSTANCE:Lcom/ltwoo/estep/utils/AntDeviceIdUtils;
    return-void
.end method

.method private constructor <init>()V
  .registers 1
  .line 9
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public final antDeviceNumber(Ljava/lang/String;)I
  .registers 11
    const-string v0, "sn"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 16
    check-cast p1, Ljava/lang/CharSequence;
    invoke-static { p1 }, Lkotlin/text/StringsKt;->trim(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;
    invoke-virtual { p1, v0 }, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object p1
    const-string/jumbo v0, "toUpperCase(...)"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 17
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v1, 6
    if-ne v0, v1, :L7
  .line 22
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v0
    const-wide/16 v1, 0
    const/4 v3, 0
    move-wide v4, v1
  :L0
    if-ge v3, v0, :L4
    invoke-virtual { p1, v3 }, Ljava/lang/String;->charAt(I)C
    move-result v6
    const/16 v7, 48
    if-gt v7, v6, :L1
    const/16 v7, 58
    if-ge v6, v7, :L1
    add-int/lit8 v6, v6, -48
    goto :L2
  :L1
    const/16 v7, 65
    if-gt v7, v6, :L3
    const/16 v7, 91
    if-ge v6, v7, :L3
    add-int/lit8 v6, v6, -55
  :L2
    const/16 v7, 36
    int-to-long v7, v7
    mul-long/2addr v4, v7
    int-to-long v6, v6
    add-long/2addr v4, v6
    add-int/lit8 v3, v3, 1
    goto :L0
  :L3
  .line 26
    new-instance p1, Lcom/ltwoo/estep/utils/AntDeviceIdUtils$AntIdException;
    new-instance v0, Ljava/lang/StringBuilder;
    const-string v1, "Invalid SN char: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, v6 }, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-direct { p1, v0 }, Lcom/ltwoo/estep/utils/AntDeviceIdUtils$AntIdException;-><init>(Ljava/lang/String;)V
    throw p1
  :L4
    cmp-long p1, v4, v1
    if-eqz p1, :L6
    const-wide/32 v0, 65535
    and-long/2addr v0, v4
    long-to-int p1, v0
    if-nez p1, :L5
    const/4 p1, 1
  :L5
    return p1
  :L6
  .line 31
    new-instance p1, Lcom/ltwoo/estep/utils/AntDeviceIdUtils$AntIdException;
    const-string v0, "SN decodes to 0"
    invoke-direct { p1, v0 }, Lcom/ltwoo/estep/utils/AntDeviceIdUtils$AntIdException;-><init>(Ljava/lang/String;)V
    throw p1
  :L7
  .line 18
    new-instance p1, Lcom/ltwoo/estep/utils/AntDeviceIdUtils$AntIdException;
    const-string v0, "SN length must be 6"
    invoke-direct { p1, v0 }, Lcom/ltwoo/estep/utils/AntDeviceIdUtils$AntIdException;-><init>(Ljava/lang/String;)V
    throw p1
.end method

.method public final antDeviceNumberForDisplay(Ljava/lang/String;)I
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 3
    const-string v0, "sn"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  :L0
  .line 42
    invoke-virtual { p0, p1 }, Lcom/ltwoo/estep/utils/AntDeviceIdUtils;->antDeviceNumber(Ljava/lang/String;)I
    move-result p1
  :L1
    return p1
  :L2
    const/4 p1, 1
    return p1
.end method
