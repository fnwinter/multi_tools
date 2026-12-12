.class public Lcom/ltwoo/estep/utils/ContainsEmojiEditText;
.super Landroidx/appcompat/widget/AppCompatEditText;
.source "ContainsEmojiEditText.java"

.field inputFilter:Landroid/text/InputFilter;

.field private mContext:Landroid/content/Context;

.method static bridge synthetic \u002d$$Nest$fgetmContext(Lcom/ltwoo/estep/utils/ContainsEmojiEditText;)Landroid/content/Context;
  .registers 1
    iget-object p0, p0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->mContext:Landroid/content/Context;
    return-object p0
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0
    }
    names = {
      "context"
    }
  .end annotation
  .registers 3
  .line 34
    invoke-direct { p0, p1 }, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;)V
  .line 18
    new-instance v0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText$1;
    invoke-direct { v0, p0 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText$1;-><init>(Lcom/ltwoo/estep/utils/ContainsEmojiEditText;)V
    iput-object v0, p0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->inputFilter:Landroid/text/InputFilter;
  .line 35
    iput-object p1, p0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->mContext:Landroid/content/Context;
  .line 36
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->initEditText()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0
    }
    names = {
      "context",
      "attrs"
    }
  .end annotation
  .registers 3
  .line 40
    invoke-direct { p0, p1, p2 }, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
  .line 18
    new-instance p2, Lcom/ltwoo/estep/utils/ContainsEmojiEditText$1;
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText$1;-><init>(Lcom/ltwoo/estep/utils/ContainsEmojiEditText;)V
    iput-object p2, p0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->inputFilter:Landroid/text/InputFilter;
  .line 41
    iput-object p1, p0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->mContext:Landroid/content/Context;
  .line 42
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->initEditText()V
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0
    }
    names = {
      "context",
      "attrs",
      "defStyleAttr"
    }
  .end annotation
  .registers 4
  .line 46
    invoke-direct { p0, p1, p2, p3 }, Landroidx/appcompat/widget/AppCompatEditText;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
  .line 18
    new-instance p2, Lcom/ltwoo/estep/utils/ContainsEmojiEditText$1;
    invoke-direct { p2, p0 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText$1;-><init>(Lcom/ltwoo/estep/utils/ContainsEmojiEditText;)V
    iput-object p2, p0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->inputFilter:Landroid/text/InputFilter;
  .line 47
    iput-object p1, p0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->mContext:Landroid/content/Context;
  .line 48
    invoke-direct { p0 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->initEditText()V
    return-void
.end method

.method private initEditText()V
  .registers 5
  .line 57
    invoke-virtual { p0 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->getFilters()[Landroid/text/InputFilter;
    move-result-object v0
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-virtual { p0 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->getFilters()[Landroid/text/InputFilter;
    move-result-object v0
    aget-object v0, v0, v1
    instance-of v0, v0, Landroid/text/InputFilter$LengthFilter;
    if-eqz v0, :L0
  .line 58
    invoke-virtual { p0 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->getFilters()[Landroid/text/InputFilter;
    move-result-object v0
    aget-object v0, v0, v1
    check-cast v0, Landroid/text/InputFilter$LengthFilter;
    invoke-virtual { v0 }, Landroid/text/InputFilter$LengthFilter;->getMax()I
    move-result v0
    goto :L1
  :L0
    const/16 v0, 15
  :L1
    const/4 v2, 2
  .line 60
    new-array v2, v2, [Landroid/text/InputFilter;
    iget-object v3, p0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->inputFilter:Landroid/text/InputFilter;
    aput-object v3, v2, v1
    new-instance v1, Landroid/text/InputFilter$LengthFilter;
    invoke-direct { v1, v0 }, Landroid/text/InputFilter$LengthFilter;-><init>(I)V
    const/4 v0, 1
    aput-object v1, v2, v0
    invoke-virtual { p0, v2 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->setFilters([Landroid/text/InputFilter;)V
    return-void
.end method
