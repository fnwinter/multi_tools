.class Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;
.super Ljava/lang/Object;
.source "ColorResourcesTableCreator.java"

.annotation system Ldalvik/annotation/EnclosingClass;
  value = Lcom/google/android/material/color/ColorResourcesTableCreator;
.end annotation
.annotation system Ldalvik/annotation/InnerClass;
  accessFlags = 10
  name = "ResEntry"
.end annotation

.field private final static DATA_TYPE_AARRGGBB:B = 28t

.field private final static ENTRY_SIZE:S = 8S

.field private final static FLAG_PUBLIC:S = 2S

.field private final static SIZE:I = 16

.field private final static VALUE_SIZE:S = 8S

.field private final data:I

.field private final keyStringIndex:I

.method constructor <init>(II)V
  .registers 3
  .line 548
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 549
    iput p1, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;->keyStringIndex:I
  .line 550
    iput p2, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;->data:I
    return-void
.end method

.method writeTo(Ljava/io/ByteArrayOutputStream;)V
  .annotation system Ldalvik/annotation/Throws;
    value = {
      Ljava/io/IOException;
    }
  .end annotation
  .registers 5
    const/16 v0, 8
  .line 554
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$600(S)[B
    move-result-object v1
    invoke-virtual { p1, v1 }, Ljava/io/ByteArrayOutputStream;->write([B)V
    const/4 v1, 2
  .line 555
    invoke-static { v1 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$600(S)[B
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 556
    iget v2, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;->keyStringIndex:I
    invoke-static { v2 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v2
    invoke-virtual { p1, v2 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 557
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$600(S)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 558
    new-array v0, v1, [B
    fill-array-data v0, :L0
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
  .line 559
    iget v0, p0, Lcom/google/android/material/color/ColorResourcesTableCreator$ResEntry;->data:I
    invoke-static { v0 }, Lcom/google/android/material/color/ColorResourcesTableCreator;->access$500(I)[B
    move-result-object v0
    invoke-virtual { p1, v0 }, Ljava/io/ByteArrayOutputStream;->write([B)V
    return-void
  :L0
  .array-data 1
    0t
    28t
  .end array-data
.end method
