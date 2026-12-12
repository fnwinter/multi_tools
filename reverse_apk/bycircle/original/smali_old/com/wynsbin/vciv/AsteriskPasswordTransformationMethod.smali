.class public Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod;
.super Landroid/text/method/PasswordTransformationMethod;
.source "AsteriskPasswordTransformationMethod.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod$PasswordCharSequence;
  }
.end annotation

.method public constructor <init>()V
  .registers 1
  .line 12
    invoke-direct { p0 }, Landroid/text/method/PasswordTransformationMethod;-><init>()V
    return-void
.end method

.method public getTransformation(Ljava/lang/CharSequence;Landroid/view/View;)Ljava/lang/CharSequence;
  .registers 3
  .line 15
    new-instance p2, Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod$PasswordCharSequence;
    invoke-direct { p2, p0, p1 }, Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod$PasswordCharSequence;-><init>(Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod;Ljava/lang/CharSequence;)V
    return-object p2
.end method
