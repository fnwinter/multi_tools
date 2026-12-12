.class public final Lcom/ltwoo/estep/ble/DeviceType$Companion;
.super Ljava/lang/Object;
.source "BleTool.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/ble/DeviceType;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation system Ldalvik/annotation/SourceDebugExtension;
  value = "SMAP\nBleTool.kt\nKotlin\n*S Kotlin\n*F\n+ 1 BleTool.kt\ncom/ltwoo/estep/ble/DeviceType$Companion\n+ 2 _Collections.kt\nkotlin/collections/CollectionsKt___CollectionsKt\n*L\n1#1,266:1\n295#2,2:267\n*S KotlinDebug\n*F\n+ 1 BleTool.kt\ncom/ltwoo/estep/ble/DeviceType$Companion\n*L\n257#1:267,2\n*E\n"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001a\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0002\u0008\u0002\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0018\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0008\u0008\u0002\u0010\u0008\u001a\u00020\u0005\u00a8\u0006\t"
  }
  d2 = {
    "Lcom/ltwoo/estep/ble/DeviceType$Companion;",
    "",
    "<init>",
    "()V",
    "getType",
    "Lcom/ltwoo/estep/ble/DeviceType;",
    "numberStr",
    "",
    "default",
    "app_ltwooGoogleRelease"
  }
  k = 1
  mv = {
    2,
    1,
    0
  }
  xi = 48
.end annotation

.method private constructor <init>()V
  .registers 1
  .line 236
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Lcom/ltwoo/estep/ble/DeviceType$Companion;-><init>()V
    return-void
.end method

.method public static synthetic getType$default(Lcom/ltwoo/estep/ble/DeviceType$Companion;Ljava/lang/String;Lcom/ltwoo/estep/ble/DeviceType;ILjava/lang/Object;)Lcom/ltwoo/estep/ble/DeviceType;
  .registers 5
    and-int/lit8 p3, p3, 2
    if-eqz p3, :L0
  .line 237
    sget-object p2, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2501:Lcom/ltwoo/estep/ble/DeviceType;
  :L0
    invoke-virtual { p0, p1, p2 }, Lcom/ltwoo/estep/ble/DeviceType$Companion;->getType(Ljava/lang/String;Lcom/ltwoo/estep/ble/DeviceType;)Lcom/ltwoo/estep/ble/DeviceType;
    move-result-object p0
    return-object p0
.end method

.method public final getType(Ljava/lang/String;Lcom/ltwoo/estep/ble/DeviceType;)Lcom/ltwoo/estep/ble/DeviceType;
  .registers 11
    const-string v0, "numberStr"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v0, "default"
    invoke-static { p2, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 238
    move-object v0, p1
    check-cast v0, Ljava/lang/CharSequence;
    const-string v1, "LTOED00"
    check-cast v1, Ljava/lang/CharSequence;
    const/4 v2, 0
    const/4 v3, 2
    const/4 v4, 0
    invoke-static { v0, v1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v1
    if-eqz v1, :L0
  .line 239
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2601:Lcom/ltwoo/estep/ble/DeviceType;
    return-object p1
  :L0
  .line 241
    const-string v1, "LT-PWR"
    check-cast v1, Ljava/lang/CharSequence;
    invoke-static { v0, v1, v2, v3, v4 }, Lkotlin/text/StringsKt;->contains$default(Ljava/lang/CharSequence;Ljava/lang/CharSequence;ZILjava/lang/Object;)Z
    move-result v0
    if-eqz v0, :L1
  .line 242
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_6300:Lcom/ltwoo/estep/ble/DeviceType;
    return-object p1
  :L1
    const/4 v0, 5
    const/16 v1, 9
  .line 245
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    const-string v3, "substring(...)"
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v5, "2505"
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L2
  .line 246
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2503_B:Lcom/ltwoo/estep/ble/DeviceType;
    return-object p1
  :L2
  .line 248
    invoke-virtual { p1 }, Ljava/lang/String;->length()I
    move-result v2
    const/16 v5, 10
    if-lt v2, v5, :L4
  .line 249
    invoke-virtual { p1, v0, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v6, "25033"
    invoke-static { v2, v6 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L3
  .line 250
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2503_B:Lcom/ltwoo/estep/ble/DeviceType;
    return-object p1
  :L3
  .line 252
    invoke-virtual { p1, v0, v5 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v2
    invoke-static { v2, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v5, "25042"
    invoke-static { v2, v5 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v2
    if-eqz v2, :L4
  .line 253
    sget-object p1, Lcom/ltwoo/estep/ble/DeviceType;->TYPE_2504_B:Lcom/ltwoo/estep/ble/DeviceType;
    return-object p1
  :L4
  .line 257
    invoke-static { }, Lcom/ltwoo/estep/ble/DeviceType;->getEntries()Lkotlin/enums/EnumEntries;
    move-result-object v2
    check-cast v2, Ljava/lang/Iterable;
  .line 267
    invoke-interface { v2 }, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;
    move-result-object v2
  :L5
    invoke-interface { v2 }, Ljava/util/Iterator;->hasNext()Z
    move-result v5
    if-eqz v5, :L6
    invoke-interface { v2 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v5
    move-object v6, v5
    check-cast v6, Lcom/ltwoo/estep/ble/DeviceType;
  .line 258
    invoke-virtual { p1, v0, v1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v7
    invoke-static { v7, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
    invoke-virtual { v6 }, Lcom/ltwoo/estep/ble/DeviceType;->getTypeName()Ljava/lang/String;
    move-result-object v6
    invoke-static { v7, v6 }, Lkotlin/jvm/internal/Intrinsics;->areEqual(Ljava/lang/Object;Ljava/lang/Object;)Z
    move-result v6
    if-eqz v6, :L5
    move-object v4, v5
  :L6
  .line 257
    check-cast v4, Lcom/ltwoo/estep/ble/DeviceType;
    if-nez v4, :L7
    goto :L8
  :L7
    move-object p2, v4
  :L8
    return-object p2
.end method
