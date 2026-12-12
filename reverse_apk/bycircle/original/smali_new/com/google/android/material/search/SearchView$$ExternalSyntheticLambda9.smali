.class public final synthetic Lcom/google/android/material/search/SearchView$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.implements Landroid/view/View$OnTouchListener;
.source "D8$$SyntheticClass"

.field public final synthetic f$0:Lcom/google/android/material/search/SearchView;

.method public synthetic constructor <init>(Lcom/google/android/material/search/SearchView;)V
  .registers 2
  .line 0
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    iput-object p1, p0, Lcom/google/android/material/search/SearchView$$ExternalSyntheticLambda9;->f$0:Lcom/google/android/material/search/SearchView;
    return-void
.end method

.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
  .registers 4
  .line 0
    iget-object v0, p0, Lcom/google/android/material/search/SearchView$$ExternalSyntheticLambda9;->f$0:Lcom/google/android/material/search/SearchView;
    invoke-virtual { v0, p1, p2 }, Lcom/google/android/material/search/SearchView;->lambda$setUpContentOnTouchListener$3$com\u002dgoogle\u002dandroid\u002dmaterial\u002dsearch\u002dSearchView(Landroid/view/View;Landroid/view/MotionEvent;)Z
    move-result p1
    return p1
.end method
