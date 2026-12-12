.class public abstract Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
.super Ljava/lang/Object;
.source "DialogXStyle.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/interfaces/DialogXStyle;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 1033
  name = "PopNotificationSettings"
.end annotation
.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 548
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public align()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
  .registers 2
  .line 559
    sget-object v0, Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;->CENTER:Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings$ALIGN;
    return-object v0
.end method

.method public blurBackgroundSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public defaultIconError()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public defaultIconSuccess()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public defaultIconWarning()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public enterAnimResId(Z)I
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public exitAnimResId(Z)I
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public layout(Z)I
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public tintIcon()Z
  .registers 2
    const/4 v0, 1
    return v0
.end method
