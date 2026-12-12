.class public Lcom/ltwoo/estep/utils/EditTextUtil;
.super Ljava/lang/Object;
.source "EditTextUtil.java"

.field private final static POINTER:Ljava/lang/String; = "."

.field private final static POINTER_LENGTH:I = 2

.field private final static ZERO:Ljava/lang/String; = "0"

.field private static curSelection:I

.field private static number:Ljava/lang/String;

.method public constructor <init>()V
  .registers 1
  .line 7
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method public static keepTwoDecimals(Landroid/widget/EditText;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "editText",
      "length"
    }
  .end annotation
  .registers 8
  .line 25
    invoke-virtual { p0 }, Landroid/widget/EditText;->getText()Landroid/text/Editable;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Object;->toString()Ljava/lang/String;
    move-result-object v0
    sput-object v0, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
  .line 27
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    const-string v1, "."
    const/4 v2, 0
    const/4 v3, 1
    if-ne v0, v3, :L0
    sget-object v0, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
    invoke-virtual { v0, v2, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v1 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
  .line 28
    const-string p1, ""
    invoke-virtual { p0, p1 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
    return-void
  :L0
  .line 33
    sget-object v0, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v4, 2
    if-le v0, v3, :L1
    sget-object v0, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
    invoke-virtual { v0, v2, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    const-string v5, "0"
    invoke-static { v0, v5 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L1
    sget-object v0, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
  .line 34
    invoke-virtual { v0, v3, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0, v1 }, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z
    move-result v0
    if-nez v0, :L1
  .line 35
    sget-object p1, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
    invoke-virtual { p1, v2, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object p1
    invoke-virtual { p0, p1 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 36
    invoke-virtual { p0 }, Landroid/widget/EditText;->length()I
    move-result p1
    invoke-virtual { p0, p1 }, Landroid/widget/EditText;->setSelection(I)V
    return-void
  :L1
  .line 40
    sget-object v0, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
    const-string v5, "\\."
    invoke-virtual { v0, v5 }, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;
    move-result-object v0
  .line 42
    array-length v5, v0
    if-ne v5, v4, :L7
  .line 44
    aget-object v1, v0, v3
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    if-le v1, v4, :L4
  .line 46
    invoke-virtual { p0 }, Landroid/widget/EditText;->getSelectionEnd()I
    move-result v1
    sput v1, Lcom/ltwoo/estep/utils/EditTextUtil;->curSelection:I
  .line 47
    sget-object v1, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
    aget-object v3, v0, v2
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v3
    add-int/lit8 v3, v3, 3
    invoke-virtual { v1, v2, v3 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { p0, v1 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 48
    sget v1, Lcom/ltwoo/estep/utils/EditTextUtil;->curSelection:I
    sget-object v3, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
    invoke-virtual { v3 }, Ljava/lang/String;->length()I
    move-result v3
    if-le v1, v3, :L2
  .line 49
    sget-object v1, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    goto :L3
  :L2
  .line 50
    sget v1, Lcom/ltwoo/estep/utils/EditTextUtil;->curSelection:I
  :L3
  .line 48
    invoke-virtual { p0, v1 }, Landroid/widget/EditText;->setSelection(I)V
  :L4
  .line 53
    aget-object v0, v0, v2
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    if-le v0, p1, :L11
  .line 54
    invoke-virtual { p0 }, Landroid/widget/EditText;->getSelectionEnd()I
    move-result v0
    sput v0, Lcom/ltwoo/estep/utils/EditTextUtil;->curSelection:I
  .line 55
    new-instance v0, Ljava/lang/StringBuilder;
    invoke-direct { v0 }, Ljava/lang/StringBuilder;-><init>()V
    sget-object v1, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
    invoke-virtual { v1, v2, p1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    sget-object v1, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
    add-int/lit8 v2, p1, 1
    invoke-virtual { v1, v2 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 56
    sget v0, Lcom/ltwoo/estep/utils/EditTextUtil;->curSelection:I
    if-le v0, p1, :L5
    goto :L6
  :L5
    move p1, v0
  :L6
    invoke-virtual { p0, p1 }, Landroid/widget/EditText;->setSelection(I)V
    return-void
  :L7
  .line 62
    invoke-virtual { p0 }, Landroid/widget/EditText;->length()I
    move-result v0
    if-le v0, p1, :L11
  .line 63
    sget-object v0, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L8
    goto :L11
  :L8
  .line 64
    invoke-virtual { p0 }, Landroid/widget/EditText;->getSelectionEnd()I
    move-result v0
    sput v0, Lcom/ltwoo/estep/utils/EditTextUtil;->curSelection:I
  .line 65
    sget-object v0, Lcom/ltwoo/estep/utils/EditTextUtil;->number:Ljava/lang/String;
    invoke-virtual { v0, v2, p1 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-virtual { p0, v0 }, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V
  .line 66
    sget v0, Lcom/ltwoo/estep/utils/EditTextUtil;->curSelection:I
    if-le v0, p1, :L9
    goto :L10
  :L9
    move p1, v0
  :L10
    invoke-virtual { p0, p1 }, Landroid/widget/EditText;->setSelection(I)V
  :L11
    return-void
.end method
