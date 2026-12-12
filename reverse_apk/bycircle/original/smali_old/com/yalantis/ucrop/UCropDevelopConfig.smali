.class public final Lcom/yalantis/ucrop/UCropDevelopConfig;
.super Ljava/lang/Object;
.source "UCropDevelopConfig.java"

.field public static imageEngine:Lcom/yalantis/ucrop/UCropImageEngine;

.method public constructor <init>()V
  .registers 1
  .line 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static destroy()V
  .registers 1
    const/4 v0, 0
  .line 18
    sput-object v0, Lcom/yalantis/ucrop/UCropDevelopConfig;->imageEngine:Lcom/yalantis/ucrop/UCropImageEngine;
    return-void
.end method
