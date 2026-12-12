.class public Lcom/kongzue/dialogx/dialogs/TipDialog;
.super Lcom/kongzue/dialogx/dialogs/WaitDialog;
.source "TipDialog.java"

.field public final static NO_AUTO_DISMISS:I = -1

.method protected constructor <init>()V
  .registers 1
  .line 26
    invoke-direct { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;-><init>()V
    return-void
.end method

.method public static show(I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "messageResId"
    }
  .end annotation
  .registers 4
  .line 30
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->noInstance()Z
    move-result v0
    if-eqz v0, :L0
  .line 31
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 32
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->WARNING:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, p0, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 33
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->showWithInstance(Z)V
  .line 34
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "messageResId",
      "tip"
    }
  .end annotation
  .registers 4
  .line 64
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->noInstance()Z
    move-result v0
    if-eqz v0, :L0
  .line 65
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 66
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    invoke-virtual { v1, p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 67
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->showWithInstance(Z)V
  .line 68
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;J)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "messageResId",
      "tip",
      "duration"
    }
  .end annotation
  .registers 6
  .line 98
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->noInstance()Z
    move-result v0
    if-eqz v0, :L0
  .line 99
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 100
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    invoke-virtual { v1, p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 101
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-virtual { p0, p2, p3 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTipShowDuration(J)V
  .line 102
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->showWithInstance(Z)V
  .line 103
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Landroid/app/Activity;I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "activity",
      "messageResId"
    }
  .end annotation
  .registers 5
  .line 38
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->noInstance(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
  .line 39
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 40
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->getInstanceNotNull(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
  .line 41
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->WARNING:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, p1, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 42
    invoke-static { v0, p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->showWithInstance(ZLandroid/app/Activity;)V
    return-object v1
.end method

.method public static show(Landroid/app/Activity;ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "activity",
      "messageResId",
      "tip"
    }
  .end annotation
  .registers 5
  .line 72
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->noInstance(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
  .line 73
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 74
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->getInstanceNotNull(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
  .line 75
    invoke-virtual { v1, p1, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
    if-eqz v0, :L1
  .line 76
    invoke-static { v0, p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->showWithInstance(ZLandroid/app/Activity;)V
  :L1
    return-object v1
.end method

.method public static show(Landroid/app/Activity;ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;J)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "activity",
      "messageResId",
      "tip",
      "duration"
    }
  .end annotation
  .registers 7
  .line 107
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->noInstance(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
  .line 108
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 109
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->getInstanceNotNull(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
  .line 110
    invoke-virtual { v1, p1, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(ILcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 111
    invoke-virtual { v1, p3, p4 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTipShowDuration(J)V
    if-eqz v0, :L1
  .line 112
    invoke-static { v0, p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->showWithInstance(ZLandroid/app/Activity;)V
  :L1
    return-object v1
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "activity",
      "message"
    }
  .end annotation
  .registers 5
  .line 55
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->noInstance(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
  .line 56
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 57
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->getInstanceNotNull(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
  .line 58
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->WARNING:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, p1, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
    if-eqz v0, :L1
  .line 59
    invoke-static { v0, p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->showWithInstance(ZLandroid/app/Activity;)V
  :L1
    return-object v1
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "activity",
      "message",
      "tip"
    }
  .end annotation
  .registers 5
  .line 89
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->noInstance(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
  .line 90
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 91
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->getInstanceNotNull(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
  .line 92
    invoke-virtual { v1, p1, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
    if-eqz v0, :L1
  .line 93
    invoke-static { v0, p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->showWithInstance(ZLandroid/app/Activity;)V
  :L1
    return-object v1
.end method

.method public static show(Landroid/app/Activity;Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;J)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0
    }
    names = {
      "activity",
      "message",
      "tip",
      "duration"
    }
  .end annotation
  .registers 7
  .line 126
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->noInstance(Landroid/app/Activity;)Z
    move-result v0
    if-eqz v0, :L0
  .line 127
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 128
    invoke-static { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->getInstanceNotNull(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
  .line 129
    invoke-virtual { v1, p1, p2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 130
    invoke-virtual { v1, p3, p4 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTipShowDuration(J)V
    if-eqz v0, :L1
  .line 131
    invoke-static { v0, p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->showWithInstance(ZLandroid/app/Activity;)V
  :L1
    return-object v1
.end method

.method public static show(Ljava/lang/CharSequence;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "message"
    }
  .end annotation
  .registers 4
  .line 47
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->noInstance()Z
    move-result v0
    if-eqz v0, :L0
  .line 48
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 49
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    sget-object v2, Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;->WARNING:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { v1, p0, v2 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 50
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->showWithInstance(Z)V
  .line 51
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "message",
      "tip"
    }
  .end annotation
  .registers 4
  .line 81
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->noInstance()Z
    move-result v0
    if-eqz v0, :L0
  .line 82
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 83
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    invoke-virtual { v1, p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 84
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->showWithInstance(Z)V
  .line 85
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method public static show(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;J)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "message",
      "tip",
      "duration"
    }
  .end annotation
  .registers 6
  .line 117
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->noInstance()Z
    move-result v0
    if-eqz v0, :L0
  .line 118
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->instanceBuild()Lcom/kongzue/dialogx/dialogs/WaitDialog;
  :L0
  .line 119
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v1
    invoke-virtual { v1, p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTip(Ljava/lang/CharSequence;Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  .line 120
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-virtual { p0, p2, p3 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->setTipShowDuration(J)V
  .line 121
    invoke-static { v0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->showWithInstance(Z)V
  .line 122
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    return-object p0
.end method

.method protected static showWithInstance(Z)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "noInstance"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L0
  .line 142
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    goto :L1
  :L0
  .line 144
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
  .line 145
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object v0
    iget-object v0, v0, Lcom/kongzue/dialogx/dialogs/WaitDialog;->readyTipType:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { p0, v0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  :L1
    return-void
.end method

.method protected static showWithInstance(ZLandroid/app/Activity;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "noInstance",
      "activity"
    }
  .end annotation
  .registers 2
    if-eqz p0, :L0
  .line 151
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->show(Landroid/app/Activity;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
    goto :L1
  :L0
  .line 153
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->refreshUI()V
  .line 154
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p0
    invoke-static { }, Lcom/kongzue/dialogx/dialogs/TipDialog;->me()Lcom/kongzue/dialogx/dialogs/WaitDialog;
    move-result-object p1
    iget-object p1, p1, Lcom/kongzue/dialogx/dialogs/WaitDialog;->readyTipType:Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/WaitDialog;->showTip(Lcom/kongzue/dialogx/dialogs/WaitDialog$TYPE;)V
  :L1
    return-void
.end method

.method public dialogKey()Ljava/lang/String;
  .registers 3
  .line 137
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    invoke-virtual { p0 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, "("
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { p0 }, Ljava/lang/Object;->hashCode()I
    move-result v1
    invoke-static { v1 }, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    const-string v1, ")"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public getOnBackgroundMaskClickListener()Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()",
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;"
    }
  .end annotation
  .registers 2
  .line 179
    iget-object v0, p0, Lcom/kongzue/dialogx/dialogs/TipDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object v0
.end method

.method public getRadius()F
  .registers 2
  .line 194
    iget v0, p0, Lcom/kongzue/dialogx/dialogs/TipDialog;->backgroundRadius:F
    return v0
.end method

.method public isBkgInterceptTouch()Z
  .registers 2
  .line 170
    iget-boolean v0, p0, Lcom/kongzue/dialogx/dialogs/TipDialog;->bkgInterceptTouch:Z
    return v0
.end method

.method public setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/TipDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "bkgInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 174
    iput-boolean p1, p0, Lcom/kongzue/dialogx/dialogs/TipDialog;->bkgInterceptTouch:Z
    return-object p0
.end method

.method public bridge synthetic setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "bkgInterceptTouch"
    }
  .end annotation
  .registers 2
  .line 17
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->setBkgInterceptTouch(Z)Lcom/kongzue/dialogx/dialogs/TipDialog;
    move-result-object p1
    return-object p1
.end method

.method public setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/TipDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 165
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/TipDialog;->dialogImplMode:Lcom/kongzue/dialogx/DialogX$IMPL_MODE;
    return-object p0
.end method

.method public bridge synthetic setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "dialogImplMode"
    }
  .end annotation
  .registers 2
  .line 17
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->setDialogImplMode(Lcom/kongzue/dialogx/DialogX$IMPL_MODE;)Lcom/kongzue/dialogx/dialogs/TipDialog;
    move-result-object p1
    return-object p1
.end method

.method public setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/TipDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "dialogXAnimImpl"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/TipDialog;"
    }
  .end annotation
  .registers 2
  .line 198
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/TipDialog;->dialogXAnimImpl:Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;
    return-object p0
.end method

.method public bridge synthetic setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "dialogXAnimImpl"
    }
  .end annotation
  .registers 2
  .line 17
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->setDialogXAnimImpl(Lcom/kongzue/dialogx/interfaces/DialogXAnimInterface;)Lcom/kongzue/dialogx/dialogs/TipDialog;
    move-result-object p1
    return-object p1
.end method

.method public setMaxWidth(I)Lcom/kongzue/dialogx/dialogs/TipDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "maxWidth"
    }
  .end annotation
  .registers 2
  .line 159
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/TipDialog;->maxWidth:I
  .line 160
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setMaxWidth(I)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "maxWidth"
    }
  .end annotation
  .registers 2
  .line 17
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->setMaxWidth(I)Lcom/kongzue/dialogx/dialogs/TipDialog;
    move-result-object p1
    return-object p1
.end method

.method public setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/TipDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBackPressedListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBackPressedListener<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/TipDialog;"
    }
  .end annotation
  .registers 2
  .line 203
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/TipDialog;->onBackPressedListener:Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;
  .line 204
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "onBackPressedListener"
    }
  .end annotation
  .registers 2
  .line 17
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->setOnBackPressedListener(Lcom/kongzue/dialogx/interfaces/OnBackPressedListener;)Lcom/kongzue/dialogx/dialogs/TipDialog;
    move-result-object p1
    return-object p1
.end method

.method public setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/TipDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "onBackgroundMaskClickListener"
    }
  .end annotation
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener<",
      "Lcom/kongzue/dialogx/dialogs/WaitDialog;",
      ">;)",
      "Lcom/kongzue/dialogx/dialogs/TipDialog;"
    }
  .end annotation
  .registers 2
  .line 183
    iput-object p1, p0, Lcom/kongzue/dialogx/dialogs/TipDialog;->onBackgroundMaskClickListener:Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;
    return-object p0
.end method

.method public bridge synthetic setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "onBackgroundMaskClickListener"
    }
  .end annotation
  .registers 2
  .line 17
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->setOnBackgroundMaskClickListener(Lcom/kongzue/dialogx/interfaces/OnBackgroundMaskClickListener;)Lcom/kongzue/dialogx/dialogs/TipDialog;
    move-result-object p1
    return-object p1
.end method

.method public setRadius(F)Lcom/kongzue/dialogx/dialogs/TipDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "radiusPx"
    }
  .end annotation
  .registers 2
  .line 188
    iput p1, p0, Lcom/kongzue/dialogx/dialogs/TipDialog;->backgroundRadius:F
  .line 189
    invoke-virtual { p0 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->refreshUI()V
    return-object p0
.end method

.method public bridge synthetic setRadius(F)Lcom/kongzue/dialogx/dialogs/WaitDialog;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      4096
    }
    names = {
      "radiusPx"
    }
  .end annotation
  .registers 2
  .line 17
    invoke-virtual { p0, p1 }, Lcom/kongzue/dialogx/dialogs/TipDialog;->setRadius(F)Lcom/kongzue/dialogx/dialogs/TipDialog;
    move-result-object p1
    return-object p1
.end method
