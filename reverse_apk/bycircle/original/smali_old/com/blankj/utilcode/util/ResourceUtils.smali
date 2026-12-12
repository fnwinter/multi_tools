.class public final Lcom/blankj/utilcode/util/ResourceUtils;
.super Ljava/lang/Object;
.source "ResourceUtils.java"

.field private final static BUFFER_SIZE:I = 8192

.method private constructor <init>()V
  .registers 3
  .line 27
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 28
    new-instance v0, Ljava/lang/UnsupportedOperationException;
    const-string v1, "u can't instantiate me..."
    invoke-direct { v0, v1 }, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V
    throw v0
.end method

.method public static copyFileFromAssets(Ljava/lang/String;Ljava/lang/String;)Z
  .catch Ljava/io/IOException; { :L0 .. :L4 } :L5
  .registers 11
  .line 149
    const-string v0, "/"
    const/4 v1, 0
  :L0
  .line 151
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v2
    invoke-virtual { v2 }, Landroid/app/Application;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v2
    invoke-virtual { v2, p0 }, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v2
    if-eqz v2, :L3
  .line 152
    array-length v3, v2
    if-lez v3, :L3
  .line 153
    array-length v3, v2
    const/4 v4, 1
    move v5, v1
  :L1
    if-ge v5, v3, :L2
    aget-object v6, v2, v5
  .line 154
    new-instance v7, Ljava/lang/StringBuilder;
    invoke-direct { v7 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v7, p0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v7
    invoke-virtual { v7 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v7
    new-instance v8, Ljava/lang/StringBuilder;
    invoke-direct { v8 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { v8, p1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v0 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v8
    invoke-virtual { v8, v6 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v6
    invoke-virtual { v6 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v6
    invoke-static { v7, v6 }, Lcom/blankj/utilcode/util/ResourceUtils;->copyFileFromAssets(Ljava/lang/String;Ljava/lang/String;)Z
    move-result v6
    and-int/2addr v4, v6
    add-int/lit8 v5, v5, 1
    goto :L1
  :L2
    move v1, v4
    goto :L6
  :L3
  .line 159
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object p0
  .line 157
    invoke-static { p1, p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->writeFileFromIS(Ljava/lang/String;Ljava/io/InputStream;)Z
    move-result p0
  :L4
    move v1, p0
    goto :L6
  :L5
    move-exception p0
  .line 163
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  :L6
    return v1
.end method

.method public static copyFileFromRaw(ILjava/lang/String;)Z
  .registers 3
  .line 245
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;
    move-result-object p0
  .line 243
    invoke-static { p1, p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->writeFileFromIS(Ljava/lang/String;Ljava/io/InputStream;)Z
    move-result p0
    return p0
.end method

.method public static getAnimIdByName(Ljava/lang/String;)I
  .registers 4
  .line 128
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "anim"
    invoke-virtual { v0, p0, v2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p0
    return p0
.end method

.method public static getColorIdByName(Ljava/lang/String;)I
  .registers 4
  .line 68
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "color"
    invoke-virtual { v0, p0, v2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p0
    return p0
.end method

.method public static getDimenIdByName(Ljava/lang/String;)I
  .registers 4
  .line 78
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "dimen"
    invoke-virtual { v0, p0, v2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p0
    return p0
.end method

.method public static getDrawable(I)Landroid/graphics/drawable/Drawable;
  .registers 2
  .line 38
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-static { v0, p0 }, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;
    move-result-object p0
    return-object p0
.end method

.method public static getDrawableIdByName(Ljava/lang/String;)I
  .registers 4
  .line 88
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "drawable"
    invoke-virtual { v0, p0, v2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p0
    return p0
.end method

.method public static getIdByName(Ljava/lang/String;)I
  .registers 4
  .line 48
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "id"
    invoke-virtual { v0, p0, v2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p0
    return p0
.end method

.method public static getLayoutIdByName(Ljava/lang/String;)I
  .registers 4
  .line 108
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "layout"
    invoke-virtual { v0, p0, v2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p0
    return p0
.end method

.method public static getMenuIdByName(Ljava/lang/String;)I
  .registers 4
  .line 138
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "menu"
    invoke-virtual { v0, p0, v2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p0
    return p0
.end method

.method public static getMipmapIdByName(Ljava/lang/String;)I
  .registers 4
  .line 98
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "mipmap"
    invoke-virtual { v0, p0, v2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p0
    return p0
.end method

.method public static getStringIdByName(Ljava/lang/String;)I
  .registers 4
  .line 58
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "string"
    invoke-virtual { v0, p0, v2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p0
    return p0
.end method

.method public static getStyleIdByName(Ljava/lang/String;)I
  .registers 4
  .line 118
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getPackageName()Ljava/lang/String;
    move-result-object v1
    const-string v2, "style"
    invoke-virtual { v0, p0, v2, v1 }, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I
    move-result p0
    return p0
.end method

.method public static readAssets2List(Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 214
    const-string v0, ""
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ResourceUtils;->readAssets2List(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static readAssets2List(Ljava/lang/String;Ljava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/lang/String;",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 3
  :L0
  .line 227
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/content/res/Resources;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/UtilsBridge;->inputStream2Lines(Ljava/io/InputStream;Ljava/lang/String;)Ljava/util/List;
    move-result-object p0
  :L1
    return-object p0
  :L2
    move-exception p0
  .line 229
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
  .line 230
    invoke-static { }, Ljava/util/Collections;->emptyList()Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static readAssets2String(Ljava/lang/String;)Ljava/lang/String;
  .registers 2
    const/4 v0, 0
  .line 176
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ResourceUtils;->readAssets2String(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static readAssets2String(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
  .catch Ljava/io/IOException; { :L0 .. :L2 } :L8
  .catch Ljava/io/UnsupportedEncodingException; { :L3 .. :L4 } :L5
  .catch Ljava/io/IOException; { :L3 .. :L4 } :L8
  .catch Ljava/io/IOException; { :L6 .. :L7 } :L8
  .registers 4
  .line 188
    const-string v0, ""
  :L0
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v1
    invoke-virtual { v1 }, Landroid/app/Application;->getAssets()Landroid/content/res/AssetManager;
    move-result-object v1
    invoke-virtual { v1, p0 }, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;
    move-result-object p0
  .line 189
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->inputStream2Bytes(Ljava/io/InputStream;)[B
    move-result-object p0
    if-nez p0, :L1
    return-object v0
  :L1
  .line 191
    invoke-static { p1 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v1
    if-eqz v1, :L3
  .line 192
    new-instance p1, Ljava/lang/String;
    invoke-direct { p1, p0 }, Ljava/lang/String;-><init>([B)V
  :L2
    return-object p1
  :L3
  .line 195
    new-instance v1, Ljava/lang/String;
    invoke-direct { v1, p0, p1 }, Ljava/lang/String;-><init>([BLjava/lang/String;)V
  :L4
    return-object v1
  :L5
    move-exception p0
  :L6
  .line 197
    invoke-virtual { p0 }, Ljava/io/UnsupportedEncodingException;->printStackTrace()V
  :L7
    return-object v0
  :L8
    move-exception p0
  .line 202
    invoke-virtual { p0 }, Ljava/io/IOException;->printStackTrace()V
    return-object v0
.end method

.method public static readRaw2List(I)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I)",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 289
    const-string v0, ""
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ResourceUtils;->readRaw2List(ILjava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static readRaw2List(ILjava/lang/String;)Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(I",
      "Ljava/lang/String;",
      ")",
      "Ljava/util/List<",
      "Ljava/lang/String;",
      ">;"
    }
  .end annotation
  .registers 3
  .line 301
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;
    move-result-object p0
    invoke-static { p0, p1 }, Lcom/blankj/utilcode/util/UtilsBridge;->inputStream2Lines(Ljava/io/InputStream;Ljava/lang/String;)Ljava/util/List;
    move-result-object p0
    return-object p0
.end method

.method public static readRaw2String(I)Ljava/lang/String;
  .registers 2
    const/4 v0, 0
  .line 256
    invoke-static { p0, v0 }, Lcom/blankj/utilcode/util/ResourceUtils;->readRaw2String(ILjava/lang/String;)Ljava/lang/String;
    move-result-object p0
    return-object p0
.end method

.method public static readRaw2String(ILjava/lang/String;)Ljava/lang/String;
  .catch Ljava/io/UnsupportedEncodingException; { :L1 .. :L2 } :L3
  .registers 3
  .line 267
    invoke-static { }, Lcom/blankj/utilcode/util/Utils;->getApp()Landroid/app/Application;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/app/Application;->getResources()Landroid/content/res/Resources;
    move-result-object v0
    invoke-virtual { v0, p0 }, Landroid/content/res/Resources;->openRawResource(I)Ljava/io/InputStream;
    move-result-object p0
  .line 268
    invoke-static { p0 }, Lcom/blankj/utilcode/util/UtilsBridge;->inputStream2Bytes(Ljava/io/InputStream;)[B
    move-result-object p0
    if-nez p0, :L0
    const/4 p0, 0
    return-object p0
  :L0
  .line 270
    invoke-static { p1 }, Lcom/blankj/utilcode/util/UtilsBridge;->isSpace(Ljava/lang/String;)Z
    move-result v0
    if-eqz v0, :L1
  .line 271
    new-instance p1, Ljava/lang/String;
    invoke-direct { p1, p0 }, Ljava/lang/String;-><init>([B)V
    return-object p1
  :L1
  .line 274
    new-instance v0, Ljava/lang/String;
    invoke-direct { v0, p0, p1 }, Ljava/lang/String;-><init>([BLjava/lang/String;)V
  :L2
    return-object v0
  :L3
    move-exception p0
  .line 276
    invoke-virtual { p0 }, Ljava/io/UnsupportedEncodingException;->printStackTrace()V
  .line 277
    const-string p0, ""
    return-object p0
.end method
