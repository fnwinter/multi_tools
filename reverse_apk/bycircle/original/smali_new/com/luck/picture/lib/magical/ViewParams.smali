.class public Lcom/luck/picture/lib/magical/ViewParams;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable;
.source "ViewParams.java"

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/luck/picture/lib/magical/ViewParams;",
      ">;"
    }
  .end annotation
.end field

.field public height:I

.field public left:I

.field public top:I

.field public width:I

.method static constructor <clinit>()V
  .registers 1
  .line 67
    new-instance v0, Lcom/luck/picture/lib/magical/ViewParams$1;
    invoke-direct { v0 }, Lcom/luck/picture/lib/magical/ViewParams$1;-><init>()V
    sput-object v0, Lcom/luck/picture/lib/magical/ViewParams;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method public constructor <init>()V
  .registers 1
  .line 57
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    return-void
.end method

.method protected constructor <init>(Landroid/os/Parcel;)V
  .registers 3
  .line 60
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 61
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result v0
    iput v0, p0, Lcom/luck/picture/lib/magical/ViewParams;->left:I
  .line 62
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result v0
    iput v0, p0, Lcom/luck/picture/lib/magical/ViewParams;->top:I
  .line 63
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result v0
    iput v0, p0, Lcom/luck/picture/lib/magical/ViewParams;->width:I
  .line 64
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result p1
    iput p1, p0, Lcom/luck/picture/lib/magical/ViewParams;->height:I
    return-void
.end method

.method public describeContents()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public getHeight()I
  .registers 2
  .line 37
    iget v0, p0, Lcom/luck/picture/lib/magical/ViewParams;->height:I
    return v0
.end method

.method public getLeft()I
  .registers 2
  .line 13
    iget v0, p0, Lcom/luck/picture/lib/magical/ViewParams;->left:I
    return v0
.end method

.method public getTop()I
  .registers 2
  .line 21
    iget v0, p0, Lcom/luck/picture/lib/magical/ViewParams;->top:I
    return v0
.end method

.method public getWidth()I
  .registers 2
  .line 29
    iget v0, p0, Lcom/luck/picture/lib/magical/ViewParams;->width:I
    return v0
.end method

.method public setHeight(I)V
  .registers 2
  .line 41
    iput p1, p0, Lcom/luck/picture/lib/magical/ViewParams;->height:I
    return-void
.end method

.method public setLeft(I)V
  .registers 2
  .line 17
    iput p1, p0, Lcom/luck/picture/lib/magical/ViewParams;->left:I
    return-void
.end method

.method public setTop(I)V
  .registers 2
  .line 25
    iput p1, p0, Lcom/luck/picture/lib/magical/ViewParams;->top:I
    return-void
.end method

.method public setWidth(I)V
  .registers 2
  .line 33
    iput p1, p0, Lcom/luck/picture/lib/magical/ViewParams;->width:I
    return-void
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .registers 3
  .line 51
    iget p2, p0, Lcom/luck/picture/lib/magical/ViewParams;->left:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 52
    iget p2, p0, Lcom/luck/picture/lib/magical/ViewParams;->top:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 53
    iget p2, p0, Lcom/luck/picture/lib/magical/ViewParams;->width:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
  .line 54
    iget p2, p0, Lcom/luck/picture/lib/magical/ViewParams;->height:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
    return-void
.end method
