.class public final Lcom/tencent/mmkv/ParcelableMMKV;
.super Ljava/lang/Object;
.implements Landroid/os/Parcelable;
.source "ParcelableMMKV.java"

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/tencent/mmkv/ParcelableMMKV;",
      ">;"
    }
  .end annotation
.end field

.field private ashmemFD:I

.field private ashmemMetaFD:I

.field private cryptKey:Ljava/lang/String;

.field private final mmapID:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
  .line 87
    new-instance v0, Lcom/tencent/mmkv/ParcelableMMKV$1;
    invoke-direct { v0 }, Lcom/tencent/mmkv/ParcelableMMKV$1;-><init>()V
    sput-object v0, Lcom/tencent/mmkv/ParcelableMMKV;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method public constructor <init>(Lcom/tencent/mmkv/MMKV;)V
  .registers 3
  .line 43
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, -1
  .line 39
    iput v0, p0, Lcom/tencent/mmkv/ParcelableMMKV;->ashmemFD:I
  .line 40
    iput v0, p0, Lcom/tencent/mmkv/ParcelableMMKV;->ashmemMetaFD:I
    const/4 v0, 0
  .line 41
    iput-object v0, p0, Lcom/tencent/mmkv/ParcelableMMKV;->cryptKey:Ljava/lang/String;
  .line 44
    invoke-virtual { p1 }, Lcom/tencent/mmkv/MMKV;->mmapID()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/tencent/mmkv/ParcelableMMKV;->mmapID:Ljava/lang/String;
  .line 45
    invoke-virtual { p1 }, Lcom/tencent/mmkv/MMKV;->ashmemFD()I
    move-result v0
    iput v0, p0, Lcom/tencent/mmkv/ParcelableMMKV;->ashmemFD:I
  .line 46
    invoke-virtual { p1 }, Lcom/tencent/mmkv/MMKV;->ashmemMetaFD()I
    move-result v0
    iput v0, p0, Lcom/tencent/mmkv/ParcelableMMKV;->ashmemMetaFD:I
  .line 47
    invoke-virtual { p1 }, Lcom/tencent/mmkv/MMKV;->cryptKey()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/tencent/mmkv/ParcelableMMKV;->cryptKey:Ljava/lang/String;
    return-void
.end method

.method private constructor <init>(Ljava/lang/String;IILjava/lang/String;)V
  .registers 5
  .line 50
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
  .line 51
    iput-object p1, p0, Lcom/tencent/mmkv/ParcelableMMKV;->mmapID:Ljava/lang/String;
  .line 52
    iput p2, p0, Lcom/tencent/mmkv/ParcelableMMKV;->ashmemFD:I
  .line 53
    iput p3, p0, Lcom/tencent/mmkv/ParcelableMMKV;->ashmemMetaFD:I
  .line 54
    iput-object p4, p0, Lcom/tencent/mmkv/ParcelableMMKV;->cryptKey:Ljava/lang/String;
    return-void
.end method

.method synthetic constructor <init>(Ljava/lang/String;IILjava/lang/String;Lcom/tencent/mmkv/ParcelableMMKV$1;)V
  .registers 6
  .line 37
    invoke-direct { p0, p1, p2, p3, p4 }, Lcom/tencent/mmkv/ParcelableMMKV;-><init>(Ljava/lang/String;IILjava/lang/String;)V
    return-void
.end method

.method public describeContents()I
  .registers 2
    const/4 v0, 1
    return v0
.end method

.method public toMMKV()Lcom/tencent/mmkv/MMKV;
  .registers 5
  .line 59
    iget v0, p0, Lcom/tencent/mmkv/ParcelableMMKV;->ashmemFD:I
    if-ltz v0, :L0
    iget v1, p0, Lcom/tencent/mmkv/ParcelableMMKV;->ashmemMetaFD:I
    if-ltz v1, :L0
  .line 60
    iget-object v2, p0, Lcom/tencent/mmkv/ParcelableMMKV;->mmapID:Ljava/lang/String;
    iget-object v3, p0, Lcom/tencent/mmkv/ParcelableMMKV;->cryptKey:Ljava/lang/String;
    invoke-static { v2, v0, v1, v3 }, Lcom/tencent/mmkv/MMKV;->mmkvWithAshmemFD(Ljava/lang/String;IILjava/lang/String;)Lcom/tencent/mmkv/MMKV;
    move-result-object v0
    return-object v0
  :L0
    const/4 v0, 0
    return-object v0
.end method

.method public writeToParcel(Landroid/os/Parcel;I)V
  .catch Ljava/io/IOException; { :L0 .. :L1 } :L2
  .registers 5
  :L0
  .line 73
    iget-object v0, p0, Lcom/tencent/mmkv/ParcelableMMKV;->mmapID:Ljava/lang/String;
    invoke-virtual { p1, v0 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
  .line 74
    iget v0, p0, Lcom/tencent/mmkv/ParcelableMMKV;->ashmemFD:I
    invoke-static { v0 }, Landroid/os/ParcelFileDescriptor;->fromFd(I)Landroid/os/ParcelFileDescriptor;
    move-result-object v0
  .line 75
    iget v1, p0, Lcom/tencent/mmkv/ParcelableMMKV;->ashmemMetaFD:I
    invoke-static { v1 }, Landroid/os/ParcelFileDescriptor;->fromFd(I)Landroid/os/ParcelFileDescriptor;
    move-result-object v1
    or-int/lit8 p2, p2, 1
  .line 77
    invoke-virtual { v0, p1, p2 }, Landroid/os/ParcelFileDescriptor;->writeToParcel(Landroid/os/Parcel;I)V
  .line 78
    invoke-virtual { v1, p1, p2 }, Landroid/os/ParcelFileDescriptor;->writeToParcel(Landroid/os/Parcel;I)V
  .line 79
    iget-object p2, p0, Lcom/tencent/mmkv/ParcelableMMKV;->cryptKey:Ljava/lang/String;
    if-eqz p2, :L3
  .line 80
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
  :L1
    goto :L3
  :L2
    move-exception p1
  .line 83
    invoke-virtual { p1 }, Ljava/io/IOException;->printStackTrace()V
  :L3
    return-void
.end method
