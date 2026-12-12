.class public abstract Lcom/kongzue/dialogx/interfaces/DialogXStyle;
.super Ljava/lang/Object;
.source "DialogXStyle.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;,
    Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;,
    Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;,
    Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;,
    Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;,
    Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;,
    Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;,
    Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
  }
.end annotation

.field public final static BUTTON_CANCEL:I = 2

.field public final static BUTTON_OK:I = 1

.field public final static BUTTON_OTHER:I = 3

.field public final static SPACE:I = 4

.field public final static SPLIT:I = 5

.field public final static styleVer:I = 5

.method public constructor <init>()V
  .registers 1
  .line 5
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public enterAnimResId()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public exitAnimResId()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public horizontalButtonOrder()[I
  .registers 4
    const/4 v0, 2
    const/4 v1, 1
    const/4 v2, 3
  .line 83
    filled-new-array { v2, v0, v1 }, [I
    move-result-object v0
    return-object v0
.end method

.method public layout(Z)I
  .registers 2
    const/4 p1, 0
    return p1
.end method

.method public messageDialogBlurSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BlurBackgroundSetting;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public overrideBottomDialogRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$BottomDialogRes;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public overrideHorizontalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$HorizontalButtonRes;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public overrideVerticalButtonRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$VerticalButtonRes;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public overrideWaitTipRes()Lcom/kongzue/dialogx/interfaces/DialogXStyle$WaitTipRes;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public popMenuSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopMenuSettings;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public popNotificationSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopNotificationSettings;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public popTipSettings()Lcom/kongzue/dialogx/interfaces/DialogXStyle$PopTipSettings;
  .registers 2
    const/4 v0, 0
    return-object v0
.end method

.method public splitColorRes(Z)I
  .registers 2
    const/high16 p1, 6656
    return p1
.end method

.method public splitWidthPx()I
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public verticalButtonOrder()[I
  .registers 5
    const/4 v0, 2
    const/4 v1, 1
    const/4 v2, 3
    const/4 v3, 5
  .line 70
    filled-new-array { v2, v3, v0, v1 }, [I
    move-result-object v0
    return-object v0
.end method
