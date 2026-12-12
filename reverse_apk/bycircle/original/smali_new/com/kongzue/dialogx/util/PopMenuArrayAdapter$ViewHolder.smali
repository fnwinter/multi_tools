.class Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;
.super Ljava/lang/Object;
.source "PopMenuArrayAdapter.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 0
  name = "ViewHolder"
.end annotation

.field imgDialogxMenuIcon:Landroid/widget/ImageView;

.field spaceRightPadding:Landroid/widget/Space;

.field final synthetic this$0:Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;

.field txtDialogxMenuText:Landroid/widget/TextView;

.method constructor <init>(Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;)V
  .annotation system Ldalvik/annotation/MethodParameters;
    accessFlags = {
      32784
    }
    names = {
      "this$0"
    }
  .end annotation
  .registers 2
  .line 148
    iput-object p1, p0, Lcom/kongzue/dialogx/util/PopMenuArrayAdapter$ViewHolder;->this$0:Lcom/kongzue/dialogx/util/PopMenuArrayAdapter;
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method
