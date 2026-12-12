.class public Lcom/google/android/material/internal/ManufacturerUtils;
.super Ljava/lang/Object;
.source "ManufacturerUtils.java"

.field private final static LGE:Ljava/lang/String; = "lge"

.field private final static MEIZU:Ljava/lang/String; = "meizu"

.field private final static SAMSUNG:Ljava/lang/String; = "samsung"

.method private constructor <init>()V
  .registers 1
  .line 31
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method private static getManufacturer()Ljava/lang/String;
  .registers 2
  .line 57
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;
    if-eqz v0, :L0
  .line 59
    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;
    move-result-object v0
    return-object v0
  :L0
  .line 61
    const-string v0, ""
    return-object v0
.end method

.method public static isDateInputKeyboardMissingSeparatorCharacters()Z
  .registers 1
  .line 52
    invoke-static { }, Lcom/google/android/material/internal/ManufacturerUtils;->isLGEDevice()Z
    move-result v0
    if-nez v0, :L1
    invoke-static { }, Lcom/google/android/material/internal/ManufacturerUtils;->isSamsungDevice()Z
    move-result v0
    if-eqz v0, :L0
    goto :L1
  :L0
    const/4 v0, 0
    goto :L2
  :L1
    const/4 v0, 1
  :L2
    return v0
.end method

.method public static isLGEDevice()Z
  .registers 2
  .line 40
    invoke-static { }, Lcom/google/android/material/internal/ManufacturerUtils;->getManufacturer()Ljava/lang/String;
    move-result-object v0
    const-string v1, "lge"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isMeizuDevice()Z
  .registers 2
  .line 35
    invoke-static { }, Lcom/google/android/material/internal/ManufacturerUtils;->getManufacturer()Ljava/lang/String;
    move-result-object v0
    const-string v1, "meizu"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method

.method public static isSamsungDevice()Z
  .registers 2
  .line 45
    invoke-static { }, Lcom/google/android/material/internal/ManufacturerUtils;->getManufacturer()Ljava/lang/String;
    move-result-object v0
    const-string v1, "samsung"
    invoke-virtual { v0, v1 }, Ljava/lang/String;->equals(Ljava/lang/Object;)Z
    move-result v0
    return v0
.end method
