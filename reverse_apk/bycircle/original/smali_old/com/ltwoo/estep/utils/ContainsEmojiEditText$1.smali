.class Lcom/ltwoo/estep/utils/ContainsEmojiEditText$1;
.super Ljava/lang/Object;
.implements Landroid/text/InputFilter;
.source "ContainsEmojiEditText.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/ltwoo/estep/utils/ContainsEmojiEditText;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = null
.end annotation

.field pattern:Ljava/util/regex/Pattern;

.field final synthetic this$0:Lcom/ltwoo/estep/utils/ContainsEmojiEditText;

.method constructor <init>(Lcom/ltwoo/estep/utils/ContainsEmojiEditText;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 18
    iput-object p1, p0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText$1;->this$0:Lcom/ltwoo/estep/utils/ContainsEmojiEditText;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 20
    const-string p1, "[^a-zA-Z0-9\u4e00-\u9fa5_]"
    invoke-static { p1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object p1
    iput-object p1, p0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText$1;->pattern:Ljava/util/regex/Pattern;
    return-void
.end method

.method public filter(Ljava/lang/CharSequence;IILandroid/text/Spanned;II)Ljava/lang/CharSequence;
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      0,
      0,
      0,
      0,
      0,
      0
    }
    names = {
      "charSequence",
      "i",
      "i1",
      "spanned",
      "i2",
      "i3"
    }
  .end annotation
  .registers 7
  .line 23
    iget-object p2, p0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText$1;->pattern:Ljava/util/regex/Pattern;
    invoke-virtual { p2, p1 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p1
  .line 24
    invoke-virtual { p1 }, Ljava/util/regex/Matcher;->find()Z
    move-result p1
    if-nez p1, :L0
    const/4 p1, 0
    return-object p1
  :L0
  .line 27
    iget-object p1, p0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText$1;->this$0:Lcom/ltwoo/estep/utils/ContainsEmojiEditText;
    invoke-static { p1 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->\u002d$$Nest$fgetmContext(Lcom/ltwoo/estep/utils/ContainsEmojiEditText;)Landroid/content/Context;
    move-result-object p1
    iget-object p2, p0, Lcom/ltwoo/estep/utils/ContainsEmojiEditText$1;->this$0:Lcom/ltwoo/estep/utils/ContainsEmojiEditText;
    invoke-static { p2 }, Lcom/ltwoo/estep/utils/ContainsEmojiEditText;->\u002d$$Nest$fgetmContext(Lcom/ltwoo/estep/utils/ContainsEmojiEditText;)Landroid/content/Context;
    move-result-object p2
    sget p3, Lcom/ltwoo/estep/R$string;->emoji_no_support:I
    invoke-virtual { p2, p3 }, Landroid/content/Context;->getString(I)Ljava/lang/String;
    move-result-object p2
    invoke-static { p1, p2 }, Lcom/ltwoo/estep/utils/ExtensionsKt;->showToast(Landroid/content/Context;Ljava/lang/String;)V
  .line 28
    const-string p1, ""
    return-object p1
.end method
