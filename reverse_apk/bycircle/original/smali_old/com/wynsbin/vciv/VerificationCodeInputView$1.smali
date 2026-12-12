.class Lcom/wynsbin/vciv/VerificationCodeInputView$1;
.super Ljava/lang/Object;
.implements Landroid/text/TextWatcher;
.source "VerificationCodeInputView.java"

.annotation system Ldalvik/annotation/EnclosingMethod;
  value = Lcom/wynsbin/vciv/VerificationCodeInputView;->initEdittext(Landroid/widget/EditText;)V
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field final synthetic this$0:Lcom/wynsbin/vciv/VerificationCodeInputView;

.method constructor <init>(Lcom/wynsbin/vciv/VerificationCodeInputView;)V
  .registers 2
  .line 271
    iput-object p1, p0, Lcom/wynsbin/vciv/VerificationCodeInputView$1;->this$0:Lcom/wynsbin/vciv/VerificationCodeInputView;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public afterTextChanged(Landroid/text/Editable;)V
  .registers 4
    if-eqz p1, :L0
  .line 284
    invoke-interface { p1 }, Landroid/text/Editable;->length()I
    move-result v0
    if-lez v0, :L0
  .line 285
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView$1;->this$0:Lcom/wynsbin/vciv/VerificationCodeInputView;
    invoke-static { v0 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->access$000(Lcom/wynsbin/vciv/VerificationCodeInputView;)Landroid/widget/EditText;
    move-result-object v0
    const-string v1, ""
    invoke-virtual { v0, v1 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 286
    iget-object v0, p0, Lcom/wynsbin/vciv/VerificationCodeInputView$1;->this$0:Lcom/wynsbin/vciv/VerificationCodeInputView;
    invoke-virtual { p1 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object p1
    invoke-static { v0, p1 }, Lcom/wynsbin/vciv/VerificationCodeInputView;->access$100(Lcom/wynsbin/vciv/VerificationCodeInputView;Ljava/lang/String;)V
  :L0
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
  .registers 5
    return-void
.end method
