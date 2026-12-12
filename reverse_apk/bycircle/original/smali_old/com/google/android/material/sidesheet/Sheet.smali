.class interface abstract Lcom/google/android/material/sidesheet/Sheet;
.super Ljava/lang/Object;
.implements Lcom/google/android/material/motion/MaterialBackHandler;
.source "Sheet.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/google/android/material/sidesheet/Sheet$SheetEdge;,
    Lcom/google/android/material/sidesheet/Sheet$StableSheetState;,
    Lcom/google/android/material/sidesheet/Sheet$SheetState;
  }
.end annotation
.annotation system Ldalvik/annotation/Signature;
  value = {
    "<C::",
    "Lcom/google/android/material/sidesheet/SheetCallback;",
    ">",
    "Ljava/lang/Object;",
    "Lcom/google/android/material/motion/MaterialBackHandler;"
  }
.end annotation

.field public final static EDGE_LEFT:I = 1

.field public final static EDGE_RIGHT:I = 0

.field public final static STATE_DRAGGING:I = 1

.field public final static STATE_EXPANDED:I = 3

.field public final static STATE_HIDDEN:I = 5

.field public final static STATE_SETTLING:I = 2

.method public abstract addCallback(Lcom/google/android/material/sidesheet/SheetCallback;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TC;)V"
    }
  .end annotation
.end method

.method public abstract getState()I
.end method

.method public abstract removeCallback(Lcom/google/android/material/sidesheet/SheetCallback;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(TC;)V"
    }
  .end annotation
.end method

.method public abstract setState(I)V
.end method
