.class public final Lcom/baidu/trace/model/TraceLocation;
.super Lcom/baidu/trace/model/BaseResponse;
.implements Landroid/os/Parcelable;

.field public final static CREATOR:Landroid/os/Parcelable$Creator;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Landroid/os/Parcelable$Creator<",
      "Lcom/baidu/trace/model/TraceLocation;",
      ">;"
    }
  .end annotation
.end field

.field private a:Lcom/baidu/trace/model/LocType;

.field private b:Ljava/lang/String;

.field private c:Ljava/lang/String;

.field private d:Ljava/lang/String;

.field private e:D

.field private f:D

.field private g:Lcom/baidu/trace/model/CoordType;

.field private h:D

.field private i:F

.field private j:F

.field private k:I

.field private l:Ljava/lang/String;

.method static constructor <clinit>()V
  .registers 1
    new-instance v0, Lcom/baidu/trace/model/a;
    invoke-direct { v0 }, Lcom/baidu/trace/model/a;-><init>()V
    sput-object v0, Lcom/baidu/trace/model/TraceLocation;->CREATOR:Landroid/os/Parcelable$Creator;
    return-void
.end method

.method public constructor <init>()V
  .registers 5
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseResponse;-><init>()V
    sget-object v0, Lcom/baidu/trace/model/LocType;->NONE:Lcom/baidu/trace/model/LocType;
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->a:Lcom/baidu/trace/model/LocType;
    const-string v0, ""
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->b:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->c:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->d:Ljava/lang/String;
    const-wide/16 v1, 0
    iput-wide v1, p0, Lcom/baidu/trace/model/TraceLocation;->e:D
    iput-wide v1, p0, Lcom/baidu/trace/model/TraceLocation;->f:D
    sget-object v3, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object v3, p0, Lcom/baidu/trace/model/TraceLocation;->g:Lcom/baidu/trace/model/CoordType;
    iput-wide v1, p0, Lcom/baidu/trace/model/TraceLocation;->h:D
    const/4 v1, 0
    iput v1, p0, Lcom/baidu/trace/model/TraceLocation;->i:F
    iput v1, p0, Lcom/baidu/trace/model/TraceLocation;->j:F
    const/4 v1, 0
    iput v1, p0, Lcom/baidu/trace/model/TraceLocation;->k:I
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->l:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;)V
  .registers 5
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    sget-object p1, Lcom/baidu/trace/model/LocType;->NONE:Lcom/baidu/trace/model/LocType;
    iput-object p1, p0, Lcom/baidu/trace/model/TraceLocation;->a:Lcom/baidu/trace/model/LocType;
    const-string p1, ""
    iput-object p1, p0, Lcom/baidu/trace/model/TraceLocation;->b:Ljava/lang/String;
    iput-object p1, p0, Lcom/baidu/trace/model/TraceLocation;->c:Ljava/lang/String;
    iput-object p1, p0, Lcom/baidu/trace/model/TraceLocation;->d:Ljava/lang/String;
    const-wide/16 p2, 0
    iput-wide p2, p0, Lcom/baidu/trace/model/TraceLocation;->e:D
    iput-wide p2, p0, Lcom/baidu/trace/model/TraceLocation;->f:D
    sget-object v0, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->g:Lcom/baidu/trace/model/CoordType;
    iput-wide p2, p0, Lcom/baidu/trace/model/TraceLocation;->h:D
    const/4 p2, 0
    iput p2, p0, Lcom/baidu/trace/model/TraceLocation;->i:F
    iput p2, p0, Lcom/baidu/trace/model/TraceLocation;->j:F
    const/4 p2, 0
    iput p2, p0, Lcom/baidu/trace/model/TraceLocation;->k:I
    iput-object p1, p0, Lcom/baidu/trace/model/TraceLocation;->l:Ljava/lang/String;
    return-void
.end method

.method public constructor <init>(IILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;DDLcom/baidu/trace/model/CoordType;DFFILjava/lang/String;)V
  .registers 21
    move-object v0, p0
    invoke-direct { p0, p1, p2, p3 }, Lcom/baidu/trace/model/BaseResponse;-><init>(IILjava/lang/String;)V
    sget-object v1, Lcom/baidu/trace/model/LocType;->NONE:Lcom/baidu/trace/model/LocType;
    iput-object v1, v0, Lcom/baidu/trace/model/TraceLocation;->a:Lcom/baidu/trace/model/LocType;
    const-string v1, ""
    iput-object v1, v0, Lcom/baidu/trace/model/TraceLocation;->b:Ljava/lang/String;
    iput-object v1, v0, Lcom/baidu/trace/model/TraceLocation;->c:Ljava/lang/String;
    iput-object v1, v0, Lcom/baidu/trace/model/TraceLocation;->d:Ljava/lang/String;
    const-wide/16 v1, 0
    iput-wide v1, v0, Lcom/baidu/trace/model/TraceLocation;->e:D
    iput-wide v1, v0, Lcom/baidu/trace/model/TraceLocation;->f:D
    sget-object v1, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    move-object v1, p4
    iput-object v1, v0, Lcom/baidu/trace/model/TraceLocation;->b:Ljava/lang/String;
    move-object v1, p5
    iput-object v1, v0, Lcom/baidu/trace/model/TraceLocation;->c:Ljava/lang/String;
    move-object v1, p6
    iput-object v1, v0, Lcom/baidu/trace/model/TraceLocation;->d:Ljava/lang/String;
    move-wide v1, p7
    iput-wide v1, v0, Lcom/baidu/trace/model/TraceLocation;->e:D
    move-wide v1, p9
    iput-wide v1, v0, Lcom/baidu/trace/model/TraceLocation;->f:D
    move-object v1, p11
    iput-object v1, v0, Lcom/baidu/trace/model/TraceLocation;->g:Lcom/baidu/trace/model/CoordType;
    move-wide v1, p12
    iput-wide v1, v0, Lcom/baidu/trace/model/TraceLocation;->h:D
    move/from16 v1, p14
    iput v1, v0, Lcom/baidu/trace/model/TraceLocation;->i:F
    move/from16 v1, p15
    iput v1, v0, Lcom/baidu/trace/model/TraceLocation;->j:F
    move/from16 v1, p16
    iput v1, v0, Lcom/baidu/trace/model/TraceLocation;->k:I
    move-object/from16 v1, p17
    iput-object v1, v0, Lcom/baidu/trace/model/TraceLocation;->l:Ljava/lang/String;
    return-void
.end method

.method private constructor <init>(Landroid/os/Parcel;)V
  .registers 6
    invoke-direct { p0 }, Lcom/baidu/trace/model/BaseResponse;-><init>()V
    sget-object v0, Lcom/baidu/trace/model/LocType;->NONE:Lcom/baidu/trace/model/LocType;
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->a:Lcom/baidu/trace/model/LocType;
    const-string v0, ""
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->b:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->c:Ljava/lang/String;
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->d:Ljava/lang/String;
    const-wide/16 v1, 0
    iput-wide v1, p0, Lcom/baidu/trace/model/TraceLocation;->e:D
    iput-wide v1, p0, Lcom/baidu/trace/model/TraceLocation;->f:D
    sget-object v3, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    iput-object v3, p0, Lcom/baidu/trace/model/TraceLocation;->g:Lcom/baidu/trace/model/CoordType;
    iput-wide v1, p0, Lcom/baidu/trace/model/TraceLocation;->h:D
    const/4 v1, 0
    iput v1, p0, Lcom/baidu/trace/model/TraceLocation;->i:F
    iput v1, p0, Lcom/baidu/trace/model/TraceLocation;->j:F
    const/4 v1, 0
    iput v1, p0, Lcom/baidu/trace/model/TraceLocation;->k:I
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->l:Ljava/lang/String;
    invoke-virtual { p0, p1 }, Lcom/baidu/trace/model/TraceLocation;->readFromParcel(Landroid/os/Parcel;)V
    return-void
.end method

.method synthetic constructor <init>(Landroid/os/Parcel;Lcom/baidu/trace/model/TraceLocation-IA;)V
  .registers 3
    invoke-direct { p0, p1 }, Lcom/baidu/trace/model/TraceLocation;-><init>(Landroid/os/Parcel;)V
    return-void
.end method

.method public final describeContents()I
  .registers 2
    const/4 v0, 0
    return v0
.end method

.method public final getAltitude()I
  .registers 2
    iget v0, p0, Lcom/baidu/trace/model/TraceLocation;->k:I
    return v0
.end method

.method public final getBuilding()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->d:Ljava/lang/String;
    return-object v0
.end method

.method public final getCoordType()Lcom/baidu/trace/model/CoordType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->g:Lcom/baidu/trace/model/CoordType;
    return-object v0
.end method

.method public final getDirection()F
  .registers 2
    iget v0, p0, Lcom/baidu/trace/model/TraceLocation;->i:F
    return v0
.end method

.method public final getFloor()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->b:Ljava/lang/String;
    return-object v0
.end method

.method public final getIndoor()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->c:Ljava/lang/String;
    return-object v0
.end method

.method public final getLatitude()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/model/TraceLocation;->e:D
    return-wide v0
.end method

.method public final getLocType()Lcom/baidu/trace/model/LocType;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->a:Lcom/baidu/trace/model/LocType;
    return-object v0
.end method

.method public final getLongitude()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/model/TraceLocation;->f:D
    return-wide v0
.end method

.method public final getRadius()D
  .registers 3
    iget-wide v0, p0, Lcom/baidu/trace/model/TraceLocation;->h:D
    return-wide v0
.end method

.method public final getSpeed()F
  .registers 2
    iget v0, p0, Lcom/baidu/trace/model/TraceLocation;->j:F
    return v0
.end method

.method public final getTime()Ljava/lang/String;
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->l:Ljava/lang/String;
    return-object v0
.end method

.method public final readFromParcel(Landroid/os/Parcel;)V
  .registers 4
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->b:Ljava/lang/String;
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->c:Ljava/lang/String;
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->d:Ljava/lang/String;
    invoke-virtual { p1 }, Landroid/os/Parcel;->readDouble()D
    move-result-wide v0
    iput-wide v0, p0, Lcom/baidu/trace/model/TraceLocation;->e:D
    invoke-virtual { p1 }, Landroid/os/Parcel;->readDouble()D
    move-result-wide v0
    iput-wide v0, p0, Lcom/baidu/trace/model/TraceLocation;->f:D
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result v0
    if-eqz v0, :L2
    const/4 v1, 1
    if-eq v0, v1, :L1
    const/4 v1, 2
    if-eq v0, v1, :L0
    goto :L4
  :L0
    sget-object v0, Lcom/baidu/trace/model/CoordType;->bd09ll:Lcom/baidu/trace/model/CoordType;
    goto :L3
  :L1
    sget-object v0, Lcom/baidu/trace/model/CoordType;->gcj02:Lcom/baidu/trace/model/CoordType;
    goto :L3
  :L2
    sget-object v0, Lcom/baidu/trace/model/CoordType;->wgs84:Lcom/baidu/trace/model/CoordType;
  :L3
    iput-object v0, p0, Lcom/baidu/trace/model/TraceLocation;->g:Lcom/baidu/trace/model/CoordType;
  :L4
    invoke-virtual { p1 }, Landroid/os/Parcel;->readDouble()D
    move-result-wide v0
    iput-wide v0, p0, Lcom/baidu/trace/model/TraceLocation;->h:D
    invoke-virtual { p1 }, Landroid/os/Parcel;->readFloat()F
    move-result v0
    iput v0, p0, Lcom/baidu/trace/model/TraceLocation;->i:F
    invoke-virtual { p1 }, Landroid/os/Parcel;->readFloat()F
    move-result v0
    iput v0, p0, Lcom/baidu/trace/model/TraceLocation;->j:F
    invoke-virtual { p1 }, Landroid/os/Parcel;->readInt()I
    move-result v0
    iput v0, p0, Lcom/baidu/trace/model/TraceLocation;->k:I
    invoke-virtual { p1 }, Landroid/os/Parcel;->readString()Ljava/lang/String;
    move-result-object p1
    iput-object p1, p0, Lcom/baidu/trace/model/TraceLocation;->l:Ljava/lang/String;
    return-void
.end method

.method public final setAltitude(I)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/model/TraceLocation;->k:I
    return-void
.end method

.method public final setBuilding(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/model/TraceLocation;->d:Ljava/lang/String;
    return-void
.end method

.method public final setCoordType(Lcom/baidu/trace/model/CoordType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/model/TraceLocation;->g:Lcom/baidu/trace/model/CoordType;
    return-void
.end method

.method public final setDirection(F)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/model/TraceLocation;->i:F
    return-void
.end method

.method public final setFloor(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/model/TraceLocation;->b:Ljava/lang/String;
    return-void
.end method

.method public final setIndoor(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/model/TraceLocation;->c:Ljava/lang/String;
    return-void
.end method

.method public final setLatitude(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/model/TraceLocation;->e:D
    return-void
.end method

.method public final setLocType(Lcom/baidu/trace/model/LocType;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/model/TraceLocation;->a:Lcom/baidu/trace/model/LocType;
    return-void
.end method

.method public final setLongitude(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/model/TraceLocation;->f:D
    return-void
.end method

.method public final setRadius(D)V
  .registers 3
    iput-wide p1, p0, Lcom/baidu/trace/model/TraceLocation;->h:D
    return-void
.end method

.method public final setSpeed(F)V
  .registers 2
    iput p1, p0, Lcom/baidu/trace/model/TraceLocation;->j:F
    return-void
.end method

.method public final setTime(Ljava/lang/String;)V
  .registers 2
    iput-object p1, p0, Lcom/baidu/trace/model/TraceLocation;->l:Ljava/lang/String;
    return-void
.end method

.method public final toString()Ljava/lang/String;
  .registers 5
    new-instance v0, Ljava/lang/StringBuffer;
    const-string v1, "TraceLocation{tag="
    invoke-direct { v0, v1 }, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V
    iget v1, p0, Lcom/baidu/trace/model/TraceLocation;->tag:I
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", status="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget v2, p0, Lcom/baidu/trace/model/TraceLocation;->status:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", message='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/model/TraceLocation;->message:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "', locType="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v1, p0, Lcom/baidu/trace/model/TraceLocation;->a:Lcom/baidu/trace/model/LocType;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const-string v1, ", floor='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/model/TraceLocation;->b:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "', indoor='"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v1, p0, Lcom/baidu/trace/model/TraceLocation;->c:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "', building='"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-object v1, p0, Lcom/baidu/trace/model/TraceLocation;->d:Ljava/lang/String;
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "', latitude="
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    iget-wide v1, p0, Lcom/baidu/trace/model/TraceLocation;->e:D
    invoke-virtual { v0, v1, v2 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    const-string v1, ", longitude="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-wide v2, p0, Lcom/baidu/trace/model/TraceLocation;->f:D
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    const-string v1, ", coordType="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/model/TraceLocation;->g:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/Object;)Ljava/lang/StringBuffer;
    const-string v1, ", radius="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-wide v2, p0, Lcom/baidu/trace/model/TraceLocation;->h:D
    invoke-virtual { v1, v2, v3 }, Ljava/lang/StringBuffer;->append(D)Ljava/lang/StringBuffer;
    const-string v1, ", direction="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget v2, p0, Lcom/baidu/trace/model/TraceLocation;->i:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;
    const-string v1, ", speed="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget v2, p0, Lcom/baidu/trace/model/TraceLocation;->j:F
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(F)Ljava/lang/StringBuffer;
    const-string v1, ", altitude="
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget v2, p0, Lcom/baidu/trace/model/TraceLocation;->k:I
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(I)Ljava/lang/StringBuffer;
    const-string v1, ", time='"
    invoke-virtual { v0, v1 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/model/TraceLocation;->l:Ljava/lang/String;
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    move-result-object v1
    const-string v2, "'}"
    invoke-virtual { v1, v2 }, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;
    invoke-virtual { v0 }, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;
    move-result-object v0
    return-object v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
  .registers 5
    iget-object p2, p0, Lcom/baidu/trace/model/TraceLocation;->b:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    iget-object p2, p0, Lcom/baidu/trace/model/TraceLocation;->c:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    iget-object p2, p0, Lcom/baidu/trace/model/TraceLocation;->d:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    iget-wide v0, p0, Lcom/baidu/trace/model/TraceLocation;->e:D
    invoke-virtual { p1, v0, v1 }, Landroid/os/Parcel;->writeDouble(D)V
    iget-wide v0, p0, Lcom/baidu/trace/model/TraceLocation;->f:D
    invoke-virtual { p1, v0, v1 }, Landroid/os/Parcel;->writeDouble(D)V
    iget-object p2, p0, Lcom/baidu/trace/model/TraceLocation;->g:Lcom/baidu/trace/model/CoordType;
    invoke-virtual { p2 }, Lcom/baidu/trace/model/CoordType;->ordinal()I
    move-result p2
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
    iget-wide v0, p0, Lcom/baidu/trace/model/TraceLocation;->h:D
    invoke-virtual { p1, v0, v1 }, Landroid/os/Parcel;->writeDouble(D)V
    iget p2, p0, Lcom/baidu/trace/model/TraceLocation;->i:F
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeFloat(F)V
    iget p2, p0, Lcom/baidu/trace/model/TraceLocation;->j:F
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeFloat(F)V
    iget p2, p0, Lcom/baidu/trace/model/TraceLocation;->k:I
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeInt(I)V
    iget-object p2, p0, Lcom/baidu/trace/model/TraceLocation;->l:Ljava/lang/String;
    invoke-virtual { p1, p2 }, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V
    return-void
.end method
