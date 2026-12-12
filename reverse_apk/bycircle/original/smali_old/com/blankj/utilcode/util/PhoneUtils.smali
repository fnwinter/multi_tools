.class public final Lcom/blankj/utilcode/util/PhoneUtils;
.super Ljava/lang/Object;
.source "PhoneUtils.java"

.method private constructor <init>()V
  .registers 3
  .line 28
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 29
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static call(Ljava/lang/String;)V
  .registers 2
  .line 305
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getCallIntent(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p0
    invoke-virtual { v0, p0 }, Landroid/app/Application;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public static dial(Ljava/lang/String;)V
  .registers 2
  .line 294
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->getDialIntent(Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p0
    invoke-virtual { v0, p0 }, Landroid/app/Application;->startActivity(Landroid/content/Intent;)V
    return-void
.end method

.method public static getDeviceId()Ljava/lang/String;
  .registers 4
  .line 52
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    const-string v2, ""
    if-lt v0, v1, :L0
    return-object v2
  :L0
  .line 55
    invoke-static { }, Lcom/blankj/utilcode/util/PhoneUtils;->getTelephonyManager()Landroid/telephony/TelephonyManager;
    move-result-object v0
  .line 56
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getDeviceId()Ljava/lang/String;
    move-result-object v1
  .line 57
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :L1
    return-object v1
  :L1
  .line 59
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getImei()Ljava/lang/String;
    move-result-object v1
  .line 60
    invoke-static { v1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v3
    if-nez v3, :L2
    return-object v1
  :L2
  .line 61
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getMeid()Ljava/lang/String;
    move-result-object v0
  .line 62
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L3
    goto :L4
  :L3
    move-object v2, v0
  :L4
    return-object v2
.end method

.method public static getIMEI()Ljava/lang/String;
  .registers 1
    const/4 v0, 1
  .line 95
    invoke-static { v0 }, Lcom/blankj/utilcode/util/PhoneUtils;->getImeiOrMeid(Z)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getIMSI()Ljava/lang/String;
  .catch Ljava/lang/SecurityException; { :L0 .. :L1 } :L2
  .registers 2
  .line 213
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L3
  :L0
  .line 215
    invoke-static { }, Lcom/blankj/utilcode/util/PhoneUtils;->getTelephonyManager()Landroid/telephony/TelephonyManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;
  :L1
    goto :L3
  :L2
    move-exception v0
  .line 217
    invoke-virtual { v0 }, Ljava/lang/SecurityException;->printStackTrace()V
  .line 218
    const-string v0, ""
    return-object v0
  :L3
  .line 221
    invoke-static { }, Lcom/blankj/utilcode/util/PhoneUtils;->getTelephonyManager()Landroid/telephony/TelephonyManager;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSubscriberId()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getImeiOrMeid(Z)Ljava/lang/String;
  .registers 4
  .line 113
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L0
  .line 114
    const-string p0, ""
    return-object p0
  :L0
  .line 116
    invoke-static { }, Lcom/blankj/utilcode/util/PhoneUtils;->getTelephonyManager()Landroid/telephony/TelephonyManager;
    move-result-object v0
    const/4 v1, 1
    const/4 v2, 0
    if-eqz p0, :L1
  .line 119
    invoke-virtual { v0, v2 }, Landroid/telephony/TelephonyManager;->getImei(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, v1 }, Landroid/telephony/TelephonyManager;->getImei(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/PhoneUtils;->getMinOne(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
  :L1
  .line 121
    invoke-virtual { v0, v2 }, Landroid/telephony/TelephonyManager;->getMeid(I)Ljava/lang/String;
    move-result-object p0
    invoke-virtual { v0, v1 }, Landroid/telephony/TelephonyManager;->getMeid(I)Ljava/lang/String;
    move-result-object v0
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/PhoneUtils;->getMinOne(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static getMEID()Ljava/lang/String;
  .registers 1
    const/4 v0, 0
  .line 107
    invoke-static { v0 }, Lcom/blankj/utilcode/util/PhoneUtils;->getImeiOrMeid(Z)Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static getMinOne(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .registers 4
  .line 180
    invoke-static { p0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
  .line 181
    invoke-static { p1 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v0, :L0
    if-eqz v1, :L0
  .line 182
    const-string p0, ""
    return-object p0
  :L0
    if-nez v0, :L2
    if-nez v1, :L2
  .line 184
    invoke-virtual { p0, p1 }, Ljava/lang/String;->compareTo(Ljava/lang/String;)I
    move-result v0
    if-gtz v0, :L1
    return-object p0
  :L1
    return-object p1
  :L2
    if-nez v0, :L3
    return-object p0
  :L3
    return-object p1
.end method

.method public static getPhoneType()I
  .registers 1
  .line 236
    invoke-static { }, Lcom/blankj/utilcode/util/PhoneUtils;->getTelephonyManager()Landroid/telephony/TelephonyManager;
    move-result-object v0
  .line 237
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getPhoneType()I
    move-result v0
    return v0
.end method

.method public static getSerial()Ljava/lang/String;
  .catch Ljava/lang/SecurityException; { :L0 .. :L1 } :L2
  .registers 2
  .line 75
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L3
  :L0
  .line 77
    invoke-static { }, Landroid/os/Build;->getSerial()Ljava/lang/String;
    move-result-object v0
  :L1
    return-object v0
  :L2
    move-exception v0
  .line 79
    invoke-virtual { v0 }, Ljava/lang/SecurityException;->printStackTrace()V
  .line 80
    const-string v0, ""
    return-object v0
  :L3
  .line 83
    invoke-static { }, Landroid/os/Build;->getSerial()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public static getSimOperatorByMnc()Ljava/lang/String;
  .registers 3
  .line 266
    invoke-static { }, Lcom/blankj/utilcode/util/PhoneUtils;->getTelephonyManager()Landroid/telephony/TelephonyManager;
    move-result-object v0
  .line 267
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimOperator()Ljava/lang/String;
    move-result-object v0
    if-nez v0, :L0
  .line 268
    const-string v0, ""
    return-object v0
  :L0
  .line 269
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    invoke-virtual { v0 }, Ljava/lang/String;->hashCode()I
    move-result v1
    const/4 v2, -1
    sparse-switch v1, :L25
    goto/16 :L21
  :L1
    const-string v1, "46020"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L2
    goto/16 :L21
  :L2
    const/16 v2, 9
    goto/16 :L21
  :L3
    const-string v1, "46011"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L4
    goto/16 :L21
  :L4
    const/16 v2, 8
    goto/16 :L21
  :L5
    const-string v1, "46009"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L6
    goto :L21
  :L6
    const/4 v2, 7
    goto :L21
  :L7
    const-string v1, "46007"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L8
    goto :L21
  :L8
    const/4 v2, 6
    goto :L21
  :L9
    const-string v1, "46006"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L10
    goto :L21
  :L10
    const/4 v2, 5
    goto :L21
  :L11
    const-string v1, "46005"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L12
    goto :L21
  :L12
    const/4 v2, 4
    goto :L21
  :L13
    const-string v1, "46003"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L14
    goto :L21
  :L14
    const/4 v2, 3
    goto :L21
  :L15
    const-string v1, "46002"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L16
    goto :L21
  :L16
    const/4 v2, 2
    goto :L21
  :L17
    const-string v1, "46001"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L18
    goto :L21
  :L18
    const/4 v2, 1
    goto :L21
  :L19
    const-string v1, "46000"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v1
    if-nez v1, :L20
    goto :L21
  :L20
    const/4 v2, 0
  :L21
    packed-switch v2, :L26
    return-object v0
  :L22
  .line 282
    const-string/jumbo v0, "\u4e2d\u56fd\u7535\u4fe1"
    return-object v0
  :L23
  .line 278
    const-string/jumbo v0, "\u4e2d\u56fd\u8054\u901a"
    return-object v0
  :L24
  .line 274
    const-string/jumbo v0, "\u4e2d\u56fd\u79fb\u52a8"
    return-object v0
  :L25
  .sparse-switch
    49679470 -> :L19
    49679471 -> :L17
    49679472 -> :L15
    49679473 -> :L13
    49679475 -> :L11
    49679476 -> :L9
    49679477 -> :L7
    49679479 -> :L5
    49679502 -> :L3
    49679532 -> :L1
  .end sparse-switch
  :L26
  .packed-switch 0
    :L24
    :L23
    :L24
    :L22
    :L22
    :L23
    :L24
    :L23
    :L22
    :L24
  .end packed-switch
.end method

.method public static getSimOperatorName()Ljava/lang/String;
  .registers 1
  .line 256
    invoke-static { }, Lcom/blankj/utilcode/util/PhoneUtils;->getTelephonyManager()Landroid/telephony/TelephonyManager;
    move-result-object v0
  .line 257
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimOperatorName()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method private static getSystemPropertyByReflect(Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 7
  .line 197
    const-string v0, ""
  :L0
    const-string v1, "android.os.SystemProperties"
    invoke-static { v1 }, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;
    move-result-object v1
  .line 198
    const-string v2, "get"
    const/4 v3, 2
    new-array v3, v3, [Ljava/lang/Class;
    const-class v4, Ljava/lang/String;
    const/4 v5, 0
    aput-object v4, v3, v5
    const-class v4, Ljava/lang/String;
    const/4 v5, 1
    aput-object v4, v3, v5
    invoke-virtual { v1, v2, v3 }, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v2
  .line 199
    filled-new-array { p0, v0 }, [Ljava/lang/Object;
    move-result-object p0
    invoke-virtual { v2, v1, p0 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p0
    check-cast p0, Ljava/lang/String;
  :L1
    return-object p0
  :L2
    return-object v0
.end method

.method private static getTelephonyManager()Landroid/telephony/TelephonyManager;
  .registers 2
  .line 319
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    const-string v1, "phone"
    invoke-virtual { v0, v1 }, Landroid/app/Application;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Landroid/telephony/TelephonyManager;
    return-object v0
.end method

.method public static isPhone()Z
  .registers 1
  .line 38
    invoke-static { }, Lcom/blankj/utilcode/util/PhoneUtils;->getTelephonyManager()Landroid/telephony/TelephonyManager;
    move-result-object v0
  .line 39
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getPhoneType()I
    move-result v0
    if-eqz v0, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public static isSimCardReady()Z
  .registers 2
  .line 246
    invoke-static { }, Lcom/blankj/utilcode/util/PhoneUtils;->getTelephonyManager()Landroid/telephony/TelephonyManager;
    move-result-object v0
  .line 247
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getSimState()I
    move-result v0
    const/4 v1, 5
    if-ne v0, v1, :L0
    const/4 v0, 1
    goto :L1
  :L0
    const/4 v0, 0
  :L1
    return v0
.end method

.method public static sendSms(Ljava/lang/String;Ljava/lang/String;)V
  .registers 3
  .line 315
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/UtilsBridge;->getSendSmsIntent(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;
    move-result-object p0
    invoke-virtual { v0, p0 }, Landroid/app/Application;->startActivity(Landroid/content/Intent;)V
    return-void
.end method
