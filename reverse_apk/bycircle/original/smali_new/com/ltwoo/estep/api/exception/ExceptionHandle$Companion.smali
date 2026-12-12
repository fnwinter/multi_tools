.class public final Lcom/ltwoo/estep/api/exception/ExceptionHandle$Companion;
.super Ljava/lang/Object;
.source "ExceptionHandle.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/api/exception/ExceptionHandle;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 25
  name = "Companion"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u001e\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\u0008\u0003\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u0003\n\u0000\u0008\u0086\u0003\u0018\u00002\u00020\u0001B\t\u0008\u0002\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0016\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010\u0008\u001a\u00020\t\u00a8\u0006\n"
  }
  d2 = {
    "Lcom/ltwoo/estep/api/exception/ExceptionHandle$Companion;",
    "",
    "<init>",
    "()V",
    "handleException",
    "",
    "context",
    "Landroid/content/Context;",
    "e",
    "",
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

.method private constructor <init>()V
  .registers 1
  .line 23
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/DefaultConstructorMarker;)V
  .registers 2
    invoke-direct { p0 }, Lcom/ltwoo/estep/api/exception/ExceptionHandle$Companion;-><init>()V
    return-void
.end method

.method public final handleException(Landroid/content/Context;Ljava/lang/Throwable;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L5 .. :L6 } :L7
  .registers 8
    const-string/jumbo v0, "\u9519\u8bef: "
    const-string v1, "context"
    invoke-static { p1, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
    const-string v1, "e"
    invoke-static { p2, v1 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 26
    sget v1, Lcom/ltwoo/estep/api/exception/ErrorStatus;->UNKNOWN_ERROR:I
  .line 28
    invoke-virtual { p2 }, Ljava/lang/Throwable;->printStackTrace()V
  .line 29
    instance-of v1, p2, Ljava/net/SocketTimeoutException;
    const-string/jumbo v2, "\u7f51\u7edc\u8fde\u63a5\u5f02\u5e38: "
    const-string v3, "getString(...)"
    const-string v4, "TAG"
    if-eqz v1, :L0
  .line 30
    invoke-virtual { p2 }, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object p2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-static { v4, p2 }, Lcom/orhanobut/logger/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 31
    sget p2, Lcom/ltwoo/estep/R$string;->net_error_text1:I
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 32
    sget p2, Lcom/ltwoo/estep/api/exception/ErrorStatus;->NETWORK_ERROR:I
    return-object p1
  :L0
  .line 33
    instance-of v1, p2, Ljava/net/ConnectException;
    if-eqz v1, :L1
  .line 34
    invoke-virtual { p2 }, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object p2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-static { v4, p2 }, Lcom/orhanobut/logger/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 35
    sget p2, Lcom/ltwoo/estep/R$string;->net_error_text2:I
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 36
    sget p2, Lcom/ltwoo/estep/api/exception/ErrorStatus;->NETWORK_ERROR:I
    return-object p1
  :L1
  .line 37
    instance-of v1, p2, Lcom/google/gson/JsonParseException;
    if-nez v1, :L9
  .line 38
    instance-of v1, p2, Lorg/json/JSONException;
    if-nez v1, :L9
  .line 39
    instance-of v1, p2, Ljava/text/ParseException;
    if-eqz v1, :L2
    goto :L9
  :L2
  .line 44
    instance-of v1, p2, Lcom/ltwoo/estep/api/exception/ApiException;
    if-eqz v1, :L3
  .line 45
    invoke-virtual { p2 }, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object p1
    invoke-static { p1 }, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;
    move-result-object p1
  .line 46
    sget p2, Lcom/ltwoo/estep/api/exception/ErrorStatus;->SERVER_ERROR:I
    return-object p1
  :L3
  .line 47
    instance-of v1, p2, Ljava/net/UnknownHostException;
    if-eqz v1, :L4
  .line 48
    invoke-virtual { p2 }, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object p2
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0, v2 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-static { v4, p2 }, Lcom/orhanobut/logger/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 49
    sget p2, Lcom/ltwoo/estep/R$string;->net_error_text1:I
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 50
    sget p2, Lcom/ltwoo/estep/api/exception/ErrorStatus;->NETWORK_ERROR:I
    return-object p1
  :L4
  .line 51
    instance-of v1, p2, Ljava/lang/IllegalArgumentException;
    if-eqz v1, :L5
  .line 52
    sget p2, Lcom/ltwoo/estep/R$string;->net_error_text4:I
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 53
    sget p2, Lcom/ltwoo/estep/api/exception/ErrorStatus;->SERVER_ERROR:I
    return-object p1
  :L5
  .line 56
    invoke-virtual { p2 }, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object p2
    new-instance v1, Ljava/lang/StringBuilder;
    invoke-direct { v1, v0 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v1, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-static { v4, p2 }, Lcom/orhanobut/logger/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)V
  :L6
    goto :L8
  :L7
  .line 58
    const-string/jumbo p2, "\u672a\u77e5\u9519\u8befDebug\u8c03\u8bd5 "
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-static { v4, p2 }, Lcom/orhanobut/logger/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)V
  :L8
  .line 61
    sget p2, Lcom/ltwoo/estep/R$string;->net_error_text:I
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 62
    sget p2, Lcom/ltwoo/estep/api/exception/ErrorStatus;->UNKNOWN_ERROR:I
    return-object p1
  :L9
  .line 41
    invoke-virtual { p2 }, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;
    move-result-object p2
    new-instance v0, Ljava/lang/StringBuilder;
    const-string/jumbo v1, "\u6570\u636e\u89e3\u6790\u5f02\u5e38: "
    invoke-direct { v0, v1 }, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V
    invoke-virtual { v0, p2 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object p2
    invoke-virtual { p2 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object p2
    filled-new-array { p2 }, [Ljava/lang/Object;
    move-result-object p2
    invoke-static { v4, p2 }, Lcom/orhanobut/logger/Logger;->e(Ljava/lang/String;[Ljava/lang/Object;)V
  .line 42
    sget p2, Lcom/ltwoo/estep/R$string;->net_error_text3:I
    invoke-virtual { p1, p2 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p1
    invoke-static { p1, v3 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullExpressionValue(Ljava/lang/Object;Ljava/lang/String;)V
  .line 43
    sget p2, Lcom/ltwoo/estep/api/exception/ErrorStatus;->SERVER_ERROR:I
    return-object p1
.end method
