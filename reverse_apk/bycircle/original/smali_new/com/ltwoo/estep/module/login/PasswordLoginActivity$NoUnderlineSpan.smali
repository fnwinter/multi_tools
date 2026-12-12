.class public final Lcom/ltwoo/estep/module/login/PasswordLoginActivity$NoUnderlineSpan;
.super Landroid/text/style/UnderlineSpan;
.source "PasswordLoginActivity.kt"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/module/login/PasswordLoginActivity;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 17
  name = "NoUnderlineSpan"
.end annotation
.annotation runtime Lkotlin/Metadata;
  d1 = {
    "\u0000\u0018\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0008\u0003\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\u0008\u0086\u0004\u0018\u00002\u00020\u0001B\u0007\u00a2\u0006\u0004\u0008\u0002\u0010\u0003J\u0010\u0010\u0004\u001a\u00020\u00052\u0006\u0010\u0006\u001a\u00020\u0007H\u0016\u00a8\u0006\u0008"
  }
  d2 = {
    "Lcom/ltwoo/estep/module/login/PasswordLoginActivity$NoUnderlineSpan;",
    "Landroid/text/style/UnderlineSpan;",
    "<init>",
    "(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;)V",
    "updateDrawState",
    "",
    "ds",
    "Landroid/text/TextPaint;",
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

.field final synthetic this$0:Lcom/ltwoo/estep/module/login/PasswordLoginActivity;

.method public constructor <init>(Lcom/ltwoo/estep/module/login/PasswordLoginActivity;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "()V"
    }
  .end annotation
  .registers 2
  .line 214
    iput-object p1, p0, Lcom/ltwoo/estep/module/login/PasswordLoginActivity$NoUnderlineSpan;->this$0:Lcom/ltwoo/estep/module/login/PasswordLoginActivity;
    invoke-direct { p0 }, Landroid/text/style/UnderlineSpan;-><init>()V
    return-void
.end method

.method public updateDrawState(Landroid/text/TextPaint;)V
  .registers 3
    const-string v0, "ds"
    invoke-static { p1, v0 }, Lkotlin/jvm/internal/Intrinsics;->checkNotNullParameter(Ljava/lang/Object;Ljava/lang/String;)V
  .line 216
    const-string v0, "#5FA7FA"
    invoke-static { v0 }, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I
    move-result v0
    invoke-virtual { p1, v0 }, Landroid/text/TextPaint;->setColor(I)V
    const/4 v0, 0
  .line 218
    invoke-virtual { p1, v0 }, Landroid/text/TextPaint;->setUnderlineText(Z)V
    return-void
.end method
