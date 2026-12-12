.class Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod$PasswordCharSequence;
.super Ljava/lang/Object;
.implements Ljava/lang/CharSequence;
.source "AsteriskPasswordTransformationMethod.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 2
  name = "PasswordCharSequence"
.end annotation

.field private mSource:Ljava/lang/CharSequence;

.field final synthetic this$0:Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod;

.method public constructor <init>(Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod;Ljava/lang/CharSequence;)V
  .registers 3
  .line 21
    iput-object p1, p0, Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod$PasswordCharSequence;->this$0:Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 22
    iput-object p2, p0, Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod$PasswordCharSequence;->mSource:Ljava/lang/CharSequence;
    return-void
.end method

.method public charAt(I)C
  .registers 2
    const/16 p1, 8226
    return p1
.end method

.method public length()I
  .registers 2
  .line 32
    iget-object v0, p0, Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod$PasswordCharSequence;->mSource:Ljava/lang/CharSequence;
    invoke-interface { v0 }, Ljava/lang/CharSequence;->length()I
    move-result v0
    return v0
.end method

.method public subSequence(II)Ljava/lang/CharSequence;
  .registers 4
  .line 37
    iget-object v0, p0, Lcom/wynsbin/vciv/AsteriskPasswordTransformationMethod$PasswordCharSequence;->mSource:Ljava/lang/CharSequence;
    invoke-interface { v0, p1, p2 }, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;
    move-result-object p1
    return-object p1
.end method
