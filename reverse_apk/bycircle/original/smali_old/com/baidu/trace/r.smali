.class public final Lcom/baidu/trace/r;
.super Landroid/telephony/PhoneStateListener;

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/baidu/trace/r$c;,
    Lcom/baidu/trace/r$b;,
    Lcom/baidu/trace/r$a;
  }
.end annotation

.field public static a:I

.field private static h:Lcom/baidu/trace/r$c;

.field private b:Landroid/telephony/TelephonyManager;

.field private c:Landroid/content/Context;

.field private d:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private e:Ljava/util/List;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/List<",
      "Ljava/lang/Integer;",
      ">;"
    }
  .end annotation
.end field

.field private f:I

.field private g:Lcom/baidu/trace/r$a;

.field private i:Lcom/baidu/trace/r$b;

.field private j:I

.field private k:I

.field private l:Ljava/lang/String;

.field private m:I

.field private n:J

.field private o:I

.field private p:J

.field private q:I

.field private r:I

.field private s:J

.field private t:B

.field private u:Ljava/util/concurrent/CopyOnWriteArrayList;
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "Ljava/util/concurrent/CopyOnWriteArrayList<",
      "Lcom/baidu/trace/i;",
      ">;"
    }
  .end annotation
.end field

.method static bridge synthetic \u002d$$Nest$md(Lcom/baidu/trace/r;)V
  .registers 1
    invoke-direct { p0 }, Lcom/baidu/trace/r;->d()V
    return-void
.end method

.method static constructor <clinit>()V
  .registers 0
    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L2
  .registers 6
    invoke-direct { p0 }, Landroid/telephony/PhoneStateListener;-><init>()V
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/baidu/trace/r;->d:Ljava/util/List;
    new-instance v0, Ljava/util/ArrayList;
    invoke-direct { v0 }, Ljava/util/ArrayList;-><init>()V
    iput-object v0, p0, Lcom/baidu/trace/r;->e:Ljava/util/List;
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/trace/r;->f:I
    const/4 v1, 0
    iput-object v1, p0, Lcom/baidu/trace/r;->g:Lcom/baidu/trace/r$a;
    iput v0, p0, Lcom/baidu/trace/r;->j:I
    iput v0, p0, Lcom/baidu/trace/r;->k:I
    const-string v2, ""
    iput-object v2, p0, Lcom/baidu/trace/r;->l:Ljava/lang/String;
    const v2, 2147483647
    iput v2, p0, Lcom/baidu/trace/r;->o:I
    const-wide/16 v2, 0
    iput-wide v2, p0, Lcom/baidu/trace/r;->p:J
    iput v0, p0, Lcom/baidu/trace/r;->q:I
    iput v0, p0, Lcom/baidu/trace/r;->r:I
    iput-wide v2, p0, Lcom/baidu/trace/r;->s:J
    const/16 v0, 48
    iput-byte v0, p0, Lcom/baidu/trace/r;->t:B
    iput-object v1, p0, Lcom/baidu/trace/r;->u:Ljava/util/concurrent/CopyOnWriteArrayList;
    iput-object p1, p0, Lcom/baidu/trace/r;->c:Landroid/content/Context;
    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;
    invoke-direct { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V
    iput-object v0, p0, Lcom/baidu/trace/r;->u:Ljava/util/concurrent/CopyOnWriteArrayList;
    const-string v0, "phone"
    invoke-virtual { p1, v0 }, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Landroid/telephony/TelephonyManager;
    iput-object p1, p0, Lcom/baidu/trace/r;->b:Landroid/telephony/TelephonyManager;
    new-instance p1, Lcom/baidu/trace/r$a;
    invoke-direct { p1, p0 }, Lcom/baidu/trace/r$a;-><init>(Lcom/baidu/trace/r;)V
    iput-object p1, p0, Lcom/baidu/trace/r;->g:Lcom/baidu/trace/r$a;
    sget-object p1, Lcom/baidu/trace/r;->h:Lcom/baidu/trace/r$c;
    if-nez p1, :L0
    new-instance p1, Lcom/baidu/trace/r$c;
    invoke-direct { p1, p0, v1 }, Lcom/baidu/trace/r$c;-><init>(Lcom/baidu/trace/r;Lcom/baidu/trace/r$c-IA;)V
    sput-object p1, Lcom/baidu/trace/r;->h:Lcom/baidu/trace/r$c;
  :L0
    iget-object p1, p0, Lcom/baidu/trace/r;->b:Landroid/telephony/TelephonyManager;
    if-nez p1, :L1
    return-void
  :L1
    iget-object p1, p0, Lcom/baidu/trace/r;->b:Landroid/telephony/TelephonyManager;
    sget-object v0, Lcom/baidu/trace/r;->h:Lcom/baidu/trace/r$c;
    const/16 v1, 1280
    invoke-virtual { p1, v0, v1 }, Landroid/telephony/TelephonyManager;->listen(Landroid/telephony/PhoneStateListener;I)V
  :L2
    return-void
.end method

.method private static a(I)I
  .registers 2
    const v0, 2147483647
    if-ne p0, v0, :L0
    const/4 p0, 0
  :L0
    return p0
.end method

.method private a(Landroid/telephony/CellIdentityNr;)I
  .catchall { :L0 .. :L2 } :L3
  .registers 6
  :L0
    const-string v0, "getHwTac"
    invoke-virtual { p1 }, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    move-result-object v1
    const/4 v2, 0
    new-array v3, v2, [Ljava/lang/Class;
    invoke-virtual { v1, v0, v3 }, Ljava/lang/Class;->getDeclaredMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/reflect/Method;->isAccessible()Z
    move-result v1
    if-nez v1, :L1
    const/4 v1, 1
    invoke-virtual { v0, v1 }, Ljava/lang/reflect/Method;->setAccessible(Z)V
  :L1
    new-array v1, v2, [Ljava/lang/Object;
    invoke-virtual { v0, p1, v1 }, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;
    move-result-object p1
    check-cast p1, Ljava/lang/Integer;
    invoke-virtual { p1 }, Ljava/lang/Integer;->intValue()I
    move-result p1
  :L2
    goto :L4
  :L3
    const/4 p1, -1
  :L4
    return p1
.end method

.method private static a(Ljava/lang/String;)I
  .catchall { :L2 .. :L3 } :L0
  .registers 4
    const/4 v0, -1
    if-eqz p0, :L5
    const-string v1, "mNrTac"
    invoke-virtual { p0, v1 }, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z
    move-result v1
    if-eqz v1, :L5
    const-string v1, " "
    const-string v2, ""
    invoke-virtual { p0, v1, v2 }, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;
    move-result-object p0
    const-string v1, "mNrTac=(.+?)\\}"
    invoke-static { v1 }, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;
    move-result-object v1
    invoke-virtual { v1, p0 }, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;
    move-result-object p0
  :L0
    move v1, v0
  :L1
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->find()Z
    move-result v2
    if-eqz v2, :L4
    invoke-virtual { p0 }, Ljava/util/regex/Matcher;->groupCount()I
    move-result v2
    if-lez v2, :L1
    const/4 v1, 1
    invoke-virtual { p0, v1 }, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;
    move-result-object v1
  :L2
    invoke-static { v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v1
  :L3
    goto :L1
  :L4
    move v0, v1
  :L5
    return v0
.end method

.method private a(Landroid/telephony/CellInfo;)V
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L5
  .catch Ljava/lang/Exception; { :L9 .. :L12 } :L35
  .catchall { :L13 .. :L14 } :L14
  .catch Ljava/lang/Exception; { :L14 .. :L15 } :L35
  .catchall { :L16 .. :L17 } :L17
  .catch Ljava/lang/Exception; { :L17 .. :L19 } :L35
  .catchall { :L20 .. :L21 } :L22
  .catch Ljava/lang/Exception; { :L23 .. :L25 } :L35
  .catchall { :L26 .. :L27 } :L27
  .catch Ljava/lang/Exception; { :L27 .. :L28 } :L35
  .catchall { :L29 .. :L30 } :L30
  .catch Ljava/lang/Exception; { :L30 .. :L35 } :L35
  .catch Ljava/lang/Error; { :L35 .. :L36 } :L37
  .registers 10
    instance-of v0, p1, Landroid/telephony/CellInfoGsm;
    const/4 v1, 1
    const/16 v2, 28
    const/16 v3, 103
    if-eqz v0, :L1
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoGsm;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoGsm;->getCellIdentity()Landroid/telephony/CellIdentityGsm;
    move-result-object v4
    invoke-virtual { v4 }, Landroid/telephony/CellIdentityGsm;->getMcc()I
    move-result v5
    invoke-static { v5 }, Lcom/baidu/trace/r;->a(I)I
    move-result v5
    iput v5, p0, Lcom/baidu/trace/r;->j:I
    invoke-virtual { v4 }, Landroid/telephony/CellIdentityGsm;->getMnc()I
    move-result v5
    invoke-static { v5 }, Lcom/baidu/trace/r;->a(I)I
    move-result v5
    iput v5, p0, Lcom/baidu/trace/r;->k:I
    invoke-virtual { v4 }, Landroid/telephony/CellIdentityGsm;->getLac()I
    move-result v5
    invoke-static { v5 }, Lcom/baidu/trace/r;->a(I)I
    move-result v5
    iput v5, p0, Lcom/baidu/trace/r;->m:I
    invoke-virtual { v4 }, Landroid/telephony/CellIdentityGsm;->getCid()I
    move-result v4
    invoke-static { v4 }, Lcom/baidu/trace/r;->a(I)I
    move-result v4
    int-to-long v4, v4
    iput-wide v4, p0, Lcom/baidu/trace/r;->n:J
    iput-byte v3, p0, Lcom/baidu/trace/r;->t:B
    invoke-virtual { v0 }, Landroid/telephony/CellInfoGsm;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthGsm;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthGsm;->getAsuLevel()I
    move-result v0
    sput v0, Lcom/baidu/trace/r;->a:I
    const/4 v0, 2
    iput v0, p0, Lcom/baidu/trace/r;->f:I
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    if-lt v0, v2, :L8
  :L0
    invoke-virtual { p1 }, Landroid/telephony/CellInfo;->getCellConnectionStatus()I
    move-result v0
    iput v0, p0, Lcom/baidu/trace/r;->o:I
    goto/16 :L8
  :L1
    instance-of v0, p1, Landroid/telephony/CellInfoCdma;
    const/4 v4, 3
    const/4 v5, 0
    if-eqz v0, :L6
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoCdma;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoCdma;->getCellIdentity()Landroid/telephony/CellIdentityCdma;
    move-result-object v6
    invoke-virtual { v6 }, Landroid/telephony/CellIdentityCdma;->getLatitude()I
    move-result v7
    div-int/lit16 v7, v7, 10000
    iput v7, p0, Lcom/baidu/trace/r;->q:I
    invoke-virtual { v6 }, Landroid/telephony/CellIdentityCdma;->getLongitude()I
    move-result v7
    div-int/lit16 v7, v7, 10000
    iput v7, p0, Lcom/baidu/trace/r;->r:I
    invoke-virtual { v6 }, Landroid/telephony/CellIdentityCdma;->getSystemId()I
    move-result v7
    invoke-static { v7 }, Lcom/baidu/trace/r;->a(I)I
    move-result v7
    iput v7, p0, Lcom/baidu/trace/r;->k:I
    invoke-virtual { v6 }, Landroid/telephony/CellIdentityCdma;->getNetworkId()I
    move-result v7
    invoke-static { v7 }, Lcom/baidu/trace/r;->a(I)I
    move-result v7
    iput v7, p0, Lcom/baidu/trace/r;->m:I
    invoke-virtual { v6 }, Landroid/telephony/CellIdentityCdma;->getBasestationId()I
    move-result v6
    invoke-static { v6 }, Lcom/baidu/trace/r;->a(I)I
    move-result v6
    int-to-long v6, v6
    iput-wide v6, p0, Lcom/baidu/trace/r;->n:J
    const/16 v6, 99
    iput-byte v6, p0, Lcom/baidu/trace/r;->t:B
    invoke-virtual { v0 }, Landroid/telephony/CellInfoCdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthCdma;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthCdma;->getCdmaDbm()I
    move-result v0
    sput v0, Lcom/baidu/trace/r;->a:I
    iput v1, p0, Lcom/baidu/trace/r;->f:I
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    if-lt v0, v2, :L2
    invoke-virtual { p1 }, Landroid/telephony/CellInfo;->getCellConnectionStatus()I
    move-result v0
    iput v0, p0, Lcom/baidu/trace/r;->o:I
  :L2
    iget-object v0, p0, Lcom/baidu/trace/r;->b:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;
    move-result-object v0
    if-eqz v0, :L5
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v6
    if-lez v6, :L5
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v6
    if-lt v6, v4, :L5
    invoke-virtual { v0, v5, v4 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v0
    invoke-virtual { v0 }, Ljava/lang/Integer;->intValue()I
    move-result v0
  :L3
    if-gez v0, :L4
    goto :L5
  :L4
    move v5, v0
  :L5
    if-lez v5, :L8
    iput v5, p0, Lcom/baidu/trace/r;->j:I
    goto :L8
  :L6
    instance-of v0, p1, Landroid/telephony/CellInfoLte;
    if-eqz v0, :L7
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoLte;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoLte;->getCellIdentity()Landroid/telephony/CellIdentityLte;
    move-result-object v5
    invoke-virtual { v5 }, Landroid/telephony/CellIdentityLte;->getMcc()I
    move-result v6
    invoke-static { v6 }, Lcom/baidu/trace/r;->a(I)I
    move-result v6
    iput v6, p0, Lcom/baidu/trace/r;->j:I
    invoke-virtual { v5 }, Landroid/telephony/CellIdentityLte;->getMnc()I
    move-result v6
    invoke-static { v6 }, Lcom/baidu/trace/r;->a(I)I
    move-result v6
    iput v6, p0, Lcom/baidu/trace/r;->k:I
    invoke-virtual { v5 }, Landroid/telephony/CellIdentityLte;->getTac()I
    move-result v6
    invoke-static { v6 }, Lcom/baidu/trace/r;->a(I)I
    move-result v6
    iput v6, p0, Lcom/baidu/trace/r;->m:I
    invoke-virtual { v5 }, Landroid/telephony/CellIdentityLte;->getCi()I
    move-result v5
    invoke-static { v5 }, Lcom/baidu/trace/r;->a(I)I
    move-result v5
    int-to-long v5, v5
    iput-wide v5, p0, Lcom/baidu/trace/r;->n:J
    iput-byte v3, p0, Lcom/baidu/trace/r;->t:B
    invoke-virtual { v0 }, Landroid/telephony/CellInfoLte;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthLte;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthLte;->getAsuLevel()I
    move-result v0
    sput v0, Lcom/baidu/trace/r;->a:I
    iput v4, p0, Lcom/baidu/trace/r;->f:I
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    if-lt v0, v2, :L8
    goto/16 :L0
  :L7
    move v1, v5
  :L8
    if-nez v1, :L35
  :L9
    instance-of v0, p1, Landroid/telephony/CellInfoWcdma;
    if-eqz v0, :L11
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoWcdma;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoWcdma;->getCellIdentity()Landroid/telephony/CellIdentityWcdma;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityWcdma;->getMcc()I
    move-result v1
    invoke-static { v1 }, Lcom/baidu/trace/r;->a(I)I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/r;->j:I
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityWcdma;->getMnc()I
    move-result v1
    invoke-static { v1 }, Lcom/baidu/trace/r;->a(I)I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/r;->k:I
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityWcdma;->getLac()I
    move-result v1
    invoke-static { v1 }, Lcom/baidu/trace/r;->a(I)I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/r;->m:I
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityWcdma;->getCid()I
    move-result v0
    invoke-static { v0 }, Lcom/baidu/trace/r;->a(I)I
    move-result v0
    int-to-long v0, v0
    iput-wide v0, p0, Lcom/baidu/trace/r;->n:J
    iput-byte v3, p0, Lcom/baidu/trace/r;->t:B
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoWcdma;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoWcdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthWcdma;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthWcdma;->getAsuLevel()I
    move-result v0
    sput v0, Lcom/baidu/trace/r;->a:I
    const/4 v0, 4
    iput v0, p0, Lcom/baidu/trace/r;->f:I
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    if-lt v0, v2, :L35
  :L10
    invoke-virtual { p1 }, Landroid/telephony/CellInfo;->getCellConnectionStatus()I
    move-result v0
    iput v0, p0, Lcom/baidu/trace/r;->o:I
    goto/16 :L35
  :L11
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L35
    instance-of v0, p1, Landroid/telephony/CellInfoTdscdma;
    if-eqz v0, :L18
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoTdscdma;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoTdscdma;->getCellIdentity()Landroid/telephony/CellIdentityTdscdma;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityTdscdma;->getMccString()Ljava/lang/String;
    move-result-object v1
  :L12
    if-eqz v1, :L14
  :L13
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityTdscdma;->getMccString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/r;->j:I
  :L14
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityTdscdma;->getMncString()Ljava/lang/String;
    move-result-object v1
  :L15
    if-eqz v1, :L17
  :L16
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityTdscdma;->getMncString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/r;->k:I
  :L17
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityTdscdma;->getLac()I
    move-result v1
    invoke-static { v1 }, Lcom/baidu/trace/r;->a(I)I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/r;->m:I
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityTdscdma;->getCid()I
    move-result v0
    invoke-static { v0 }, Lcom/baidu/trace/r;->a(I)I
    move-result v0
    int-to-long v0, v0
    iput-wide v0, p0, Lcom/baidu/trace/r;->n:J
    iput-byte v3, p0, Lcom/baidu/trace/r;->t:B
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoTdscdma;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoTdscdma;->getCellSignalStrength()Landroid/telephony/CellSignalStrengthTdscdma;
    move-result-object v0
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthTdscdma;->getAsuLevel()I
    move-result v0
    sput v0, Lcom/baidu/trace/r;->a:I
    const/4 v0, 5
    iput v0, p0, Lcom/baidu/trace/r;->f:I
    goto :L10
  :L18
    instance-of v0, p1, Landroid/telephony/CellInfoNr;
  :L19
    if-eqz v0, :L35
  :L20
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoNr;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoNr;->getCellIdentity()Landroid/telephony/CellIdentity;
    move-result-object v0
    check-cast v0, Landroid/telephony/CellIdentityNr;
  :L21
    goto :L24
  :L22
    move-exception v0
  :L23
    invoke-virtual { v0 }, Ljava/lang/Throwable;->printStackTrace()V
    const/4 v0, 0
  :L24
    if-eqz v0, :L35
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getMccString()Ljava/lang/String;
    move-result-object v1
  :L25
    if-eqz v1, :L27
  :L26
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getMccString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/r;->j:I
  :L27
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getMncString()Ljava/lang/String;
    move-result-object v1
  :L28
    if-eqz v1, :L30
  :L29
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getMncString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->intValue()I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/r;->k:I
  :L30
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getTac()I
    move-result v1
    if-lez v1, :L31
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getTac()I
    move-result v1
    goto :L33
  :L31
    invoke-direct { p0, v0 }, Lcom/baidu/trace/r;->a(Landroid/telephony/CellIdentityNr;)I
    move-result v1
    if-lez v1, :L32
    goto :L33
  :L32
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->toString()Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Lcom/baidu/trace/r;->a(Ljava/lang/String;)I
    move-result v1
  :L33
    invoke-static { v1 }, Lcom/baidu/trace/r;->a(I)I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/r;->m:I
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getNci()J
    move-result-wide v1
    const-wide v4, 9223372036854775807L
    cmp-long v1, v1, v4
    if-eqz v1, :L34
    invoke-virtual { v0 }, Landroid/telephony/CellIdentityNr;->getNci()J
    move-result-wide v0
    long-to-int v0, v0
    int-to-long v0, v0
    iput-wide v0, p0, Lcom/baidu/trace/r;->n:J
  :L34
    iput-byte v3, p0, Lcom/baidu/trace/r;->t:B
    const/4 v0, 6
    iput v0, p0, Lcom/baidu/trace/r;->f:I
    invoke-virtual { p1 }, Landroid/telephony/CellInfo;->getCellConnectionStatus()I
    move-result v0
    iput v0, p0, Lcom/baidu/trace/r;->o:I
    move-object v0, p1
    check-cast v0, Landroid/telephony/CellInfoNr;
    invoke-virtual { v0 }, Landroid/telephony/CellInfoNr;->getCellSignalStrength()Landroid/telephony/CellSignalStrength;
    move-result-object v0
    check-cast v0, Landroid/telephony/CellSignalStrengthNr;
    invoke-virtual { v0 }, Landroid/telephony/CellSignalStrengthNr;->getAsuLevel()I
    move-result v0
    sput v0, Lcom/baidu/trace/r;->a:I
  :L35
    invoke-static { }, Landroid/os/SystemClock;->elapsedRealtimeNanos()J
    move-result-wide v0
    invoke-virtual { p1 }, Landroid/telephony/CellInfo;->getTimeStamp()J
    move-result-wide v2
    sub-long/2addr v0, v2
    const-wide/32 v2, 1000000
    div-long/2addr v0, v2
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v2
    sub-long/2addr v2, v0
    iput-wide v2, p0, Lcom/baidu/trace/r;->p:J
  :L36
    goto :L38
  :L37
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/baidu/trace/r;->p:J
  :L38
    invoke-direct { p0 }, Lcom/baidu/trace/r;->g()V
    return-void
.end method

.method private c()V
  .catch Ljava/lang/Exception; { :L0 .. :L1 } :L2
  .registers 4
    iget-object v0, p0, Lcom/baidu/trace/r;->l:Ljava/lang/String;
    const/4 v1, 0
    if-eqz v0, :L3
    invoke-virtual { v0 }, Ljava/lang/String;->length()I
    move-result v0
    const/4 v2, 3
    if-lt v0, v2, :L3
  :L0
    iget-object v0, p0, Lcom/baidu/trace/r;->l:Ljava/lang/String;
    invoke-virtual { v0, v1, v2 }, Ljava/lang/String;->substring(II)Ljava/lang/String;
    move-result-object v0
    invoke-static { v0 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v0
    iput v0, p0, Lcom/baidu/trace/r;->j:I
  :L1
    return-void
  :L2
    iput v1, p0, Lcom/baidu/trace/r;->j:I
    return-void
  :L3
    iput v1, p0, Lcom/baidu/trace/r;->j:I
    return-void
.end method

.method private declared-synchronized d()V
  .catchall { :L0 .. :L1 } :L16
  .catch Ljava/lang/Exception; { :L2 .. :L3 } :L4
  .catchall { :L2 .. :L3 } :L16
  .catchall { :L6 .. :L8 } :L16
  .catchall { :L8 .. :L12 } :L13
  .catchall { :L14 .. :L15 } :L16
  .catchall { :L17 .. :L18 } :L16
  .registers 8
    monitor-enter p0
  :L0
    iget-object v0, p0, Lcom/baidu/trace/r;->u:Ljava/util/concurrent/CopyOnWriteArrayList;
    if-eqz v0, :L1
    invoke-virtual { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V
  :L1
    const/4 v0, 0
  :L2
    iget-object v1, p0, Lcom/baidu/trace/r;->b:Landroid/telephony/TelephonyManager;
    invoke-virtual { v1 }, Landroid/telephony/TelephonyManager;->getAllCellInfo()Ljava/util/List;
    move-result-object v1
  :L3
    goto :L5
  :L4
    move-object v1, v0
  :L5
    if-eqz v1, :L14
  :L6
    invoke-interface { v1 }, Ljava/util/List;->isEmpty()Z
    move-result v2
    if-eqz v2, :L7
    goto :L14
  :L7
    invoke-interface { v1 }, Ljava/util/List;->size()I
  :L8
    invoke-interface { v1 }, Ljava/util/List;->iterator()Ljava/util/Iterator;
    move-result-object v1
  :L9
    invoke-interface { v1 }, Ljava/util/Iterator;->hasNext()Z
    move-result v2
    if-eqz v2, :L11
    invoke-interface { v1 }, Ljava/util/Iterator;->next()Ljava/lang/Object;
    move-result-object v2
    check-cast v2, Landroid/telephony/CellInfo;
    invoke-virtual { v2 }, Landroid/telephony/CellInfo;->isRegistered()Z
    move-result v3
    if-eqz v3, :L9
    if-eqz v0, :L10
    invoke-virtual { v0 }, Landroid/telephony/CellInfo;->getTimeStamp()J
    move-result-wide v3
    invoke-virtual { v2 }, Landroid/telephony/CellInfo;->getTimeStamp()J
    move-result-wide v5
    cmp-long v3, v3, v5
    if-gtz v3, :L9
  :L10
    move-object v0, v2
    goto :L9
  :L11
    invoke-direct { p0, v0 }, Lcom/baidu/trace/r;->a(Landroid/telephony/CellInfo;)V
  :L12
    monitor-exit p0
    return-void
  :L13
    monitor-exit p0
    return-void
  :L14
    invoke-direct { p0 }, Lcom/baidu/trace/r;->f()V
  :L15
    monitor-exit p0
    return-void
  :L16
    move-exception v0
  :L17
    monitor-exit p0
  :L18
    throw v0
.end method

.method private e()V
  .registers 4
    const/4 v0, 0
    iput v0, p0, Lcom/baidu/trace/r;->f:I
    const/16 v1, 48
    iput-byte v1, p0, Lcom/baidu/trace/r;->t:B
    iput v0, p0, Lcom/baidu/trace/r;->m:I
    const-wide/16 v1, 0
    iput-wide v1, p0, Lcom/baidu/trace/r;->n:J
    sput v0, Lcom/baidu/trace/r;->a:I
    iput-wide v1, p0, Lcom/baidu/trace/r;->p:J
    iput v0, p0, Lcom/baidu/trace/r;->k:I
    iput v0, p0, Lcom/baidu/trace/r;->j:I
    const v0, 2147483647
    iput v0, p0, Lcom/baidu/trace/r;->o:I
    iput v0, p0, Lcom/baidu/trace/r;->q:I
    iput v0, p0, Lcom/baidu/trace/r;->r:I
    return-void
.end method

.method private f()V
  .catch Ljava/lang/Exception; { :L1 .. :L2 } :L3
  .catch Ljava/lang/Exception; { :L6 .. :L7 } :L8
  .registers 7
    iget-object v0, p0, Lcom/baidu/trace/r;->l:Ljava/lang/String;
    invoke-static { v0 }, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z
    move-result v0
    if-eqz v0, :L0
    iget-object v0, p0, Lcom/baidu/trace/r;->b:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getNetworkOperator()Ljava/lang/String;
    move-result-object v0
    iput-object v0, p0, Lcom/baidu/trace/r;->l:Ljava/lang/String;
  :L0
    iget v0, p0, Lcom/baidu/trace/r;->j:I
    if-nez v0, :L1
    invoke-direct { p0 }, Lcom/baidu/trace/r;->c()V
  :L1
    iget-object v0, p0, Lcom/baidu/trace/r;->b:Landroid/telephony/TelephonyManager;
    invoke-virtual { v0 }, Landroid/telephony/TelephonyManager;->getCellLocation()Landroid/telephony/CellLocation;
    move-result-object v0
  :L2
    goto :L4
  :L3
    const/4 v0, 0
  :L4
    if-nez v0, :L5
    invoke-direct { p0 }, Lcom/baidu/trace/r;->e()V
    return-void
  :L5
    instance-of v1, v0, Landroid/telephony/gsm/GsmCellLocation;
    const v2, 2147483647
    const/4 v3, 0
    if-eqz v1, :L12
    check-cast v0, Landroid/telephony/gsm/GsmCellLocation;
    iget-object v1, p0, Lcom/baidu/trace/r;->l:Ljava/lang/String;
    if-eqz v1, :L8
    invoke-virtual { v1 }, Ljava/lang/String;->length()I
    move-result v1
    const/4 v4, 5
    if-lt v1, v4, :L8
  :L6
    iget-object v1, p0, Lcom/baidu/trace/r;->l:Ljava/lang/String;
    const/4 v4, 3
    invoke-virtual { v1, v4 }, Ljava/lang/String;->substring(I)Ljava/lang/String;
    move-result-object v1
    invoke-static { v1 }, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/r;->k:I
  :L7
    goto :L9
  :L8
    iput v3, p0, Lcom/baidu/trace/r;->k:I
  :L9
    invoke-virtual { v0 }, Landroid/telephony/gsm/GsmCellLocation;->getLac()I
    move-result v1
    iput v1, p0, Lcom/baidu/trace/r;->m:I
    invoke-virtual { v0 }, Landroid/telephony/gsm/GsmCellLocation;->getCid()I
    move-result v0
    int-to-long v0, v0
    iput-wide v0, p0, Lcom/baidu/trace/r;->n:J
    iget v3, p0, Lcom/baidu/trace/r;->m:I
    if-eq v2, v3, :L20
    const-wide/32 v4, 2147483647
    cmp-long v2, v4, v0
    if-eqz v2, :L20
    const/4 v2, -1
    if-eq v3, v2, :L20
    const-wide/16 v2, -1
    cmp-long v0, v0, v2
    if-nez v0, :L10
    goto :L20
  :L10
    const/4 v0, 2
    iput v0, p0, Lcom/baidu/trace/r;->f:I
    const/16 v0, 103
  :L11
    iput-byte v0, p0, Lcom/baidu/trace/r;->t:B
    goto :L21
  :L12
    instance-of v1, v0, Landroid/telephony/cdma/CdmaCellLocation;
    if-eqz v1, :L20
    check-cast v0, Landroid/telephony/cdma/CdmaCellLocation;
    const/4 v1, 1
    iput v1, p0, Lcom/baidu/trace/r;->f:I
    invoke-virtual { v0 }, Landroid/telephony/cdma/CdmaCellLocation;->getSystemId()I
    move-result v1
    if-ltz v1, :L13
    invoke-virtual { v0 }, Landroid/telephony/cdma/CdmaCellLocation;->getSystemId()I
    move-result v1
    goto :L14
  :L13
    move v1, v3
  :L14
    iput v1, p0, Lcom/baidu/trace/r;->k:I
    invoke-virtual { v0 }, Landroid/telephony/cdma/CdmaCellLocation;->getNetworkId()I
    move-result v1
    if-ltz v1, :L15
    invoke-virtual { v0 }, Landroid/telephony/cdma/CdmaCellLocation;->getNetworkId()I
    move-result v3
  :L15
    iput v3, p0, Lcom/baidu/trace/r;->m:I
    invoke-virtual { v0 }, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationId()I
    move-result v1
    if-ltz v1, :L16
    invoke-virtual { v0 }, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationId()I
    move-result v1
    int-to-long v3, v1
    goto :L17
  :L16
    const-wide/16 v3, 0
  :L17
    iput-wide v3, p0, Lcom/baidu/trace/r;->n:J
    invoke-virtual { v0 }, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationLatitude()I
    move-result v1
    if-ge v1, v2, :L18
    div-int/lit16 v1, v1, 10000
    iput v1, p0, Lcom/baidu/trace/r;->q:I
  :L18
    invoke-virtual { v0 }, Landroid/telephony/cdma/CdmaCellLocation;->getBaseStationLongitude()I
    move-result v0
    if-ge v0, v2, :L19
    div-int/lit16 v0, v0, 10000
    iput v0, p0, Lcom/baidu/trace/r;->r:I
  :L19
    const/16 v0, 99
    goto :L11
  :L20
    invoke-direct { p0 }, Lcom/baidu/trace/r;->e()V
  :L21
    invoke-direct { p0 }, Lcom/baidu/trace/r;->g()V
    return-void
.end method

.method private g()V
  .registers 4
    iget-object v0, p0, Lcom/baidu/trace/r;->u:Ljava/util/concurrent/CopyOnWriteArrayList;
    if-nez v0, :L0
    return-void
  :L0
    new-instance v0, Lcom/baidu/trace/i;
    invoke-direct { v0 }, Lcom/baidu/trace/i;-><init>()V
    iget-byte v1, p0, Lcom/baidu/trace/r;->t:B
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->byteValue()B
    move-result v1
    iput-byte v1, v0, Lcom/baidu/trace/i;->l:B
    iget v1, p0, Lcom/baidu/trace/r;->f:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->byteValue()B
    move-result v1
    iput-byte v1, v0, Lcom/baidu/trace/i;->b:B
    sget v1, Lcom/baidu/trace/r;->a:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->byteValue()B
    move-result v1
    iput-byte v1, v0, Lcom/baidu/trace/i;->c:B
    iget v1, p0, Lcom/baidu/trace/r;->j:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->shortValue()S
    move-result v1
    iput-short v1, v0, Lcom/baidu/trace/i;->d:S
    iget v1, p0, Lcom/baidu/trace/r;->k:I
    invoke-static { v1 }, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;
    move-result-object v1
    invoke-virtual { v1 }, Ljava/lang/Integer;->shortValue()S
    move-result v1
    iput-short v1, v0, Lcom/baidu/trace/i;->e:S
    iget v1, p0, Lcom/baidu/trace/r;->m:I
    iput v1, v0, Lcom/baidu/trace/i;->f:I
    iget-wide v1, p0, Lcom/baidu/trace/r;->n:J
    iput-wide v1, v0, Lcom/baidu/trace/i;->g:J
    iget-wide v1, p0, Lcom/baidu/trace/r;->p:J
    iput-wide v1, v0, Lcom/baidu/trace/i;->h:J
    iget v1, p0, Lcom/baidu/trace/r;->q:I
    iput v1, v0, Lcom/baidu/trace/i;->j:I
    iget v1, p0, Lcom/baidu/trace/r;->r:I
    iput v1, v0, Lcom/baidu/trace/i;->k:I
    iget v1, p0, Lcom/baidu/trace/r;->o:I
    iput v1, v0, Lcom/baidu/trace/i;->i:I
    iget-object v1, p0, Lcom/baidu/trace/r;->u:Ljava/util/concurrent/CopyOnWriteArrayList;
    invoke-virtual { v1, v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z
    return-void
.end method

.method protected final a(Ljava/util/ArrayList;)V
  .annotation system Ldalvik/annotation/Signature;
    value = {
      "(",
      "Ljava/util/ArrayList<",
      "Lcom/baidu/trace/i;",
      ">;)V"
    }
  .end annotation
  .catch Ljava/lang/Exception; { :L6 .. :L8 } :L8
  .catchall { :L9 .. :L16 } :L17
  .registers 11
    iget-object v0, p0, Lcom/baidu/trace/r;->b:Landroid/telephony/TelephonyManager;
    if-eqz v0, :L18
    iget-object v0, p0, Lcom/baidu/trace/r;->c:Landroid/content/Context;
    if-nez v0, :L0
    goto/16 :L18
  :L0
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/baidu/trace/r;->p:J
    sub-long v4, v0, v2
    const-wide/16 v6, 0
    cmp-long v4, v4, v6
    const/4 v5, 0
    const/4 v8, 1
    if-lez v4, :L1
    sub-long/2addr v0, v2
    const-wide/16 v2, 3000
    cmp-long v0, v0, v2
    if-gez v0, :L1
    move v0, v8
    goto :L2
  :L1
    move v0, v5
  :L2
    iget v1, p0, Lcom/baidu/trace/r;->m:I
    if-lez v1, :L3
    iget-wide v1, p0, Lcom/baidu/trace/r;->n:J
    cmp-long v1, v1, v6
    if-lez v1, :L3
    iget v1, p0, Lcom/baidu/trace/r;->k:I
    if-lez v1, :L3
    iget v1, p0, Lcom/baidu/trace/r;->j:I
    if-lez v1, :L3
    move v1, v8
    goto :L4
  :L3
    move v1, v5
  :L4
    if-eqz v0, :L5
    if-nez v1, :L8
  :L5
    invoke-direct { p0 }, Lcom/baidu/trace/r;->d()V
  :L6
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    const/16 v1, 29
    if-lt v0, v1, :L8
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iget-wide v2, p0, Lcom/baidu/trace/r;->s:J
    sub-long/2addr v0, v2
    const-wide/16 v2, 30000
    cmp-long v0, v0, v2
    if-lez v0, :L8
    invoke-static { }, Ljava/lang/System;->currentTimeMillis()J
    move-result-wide v0
    iput-wide v0, p0, Lcom/baidu/trace/r;->s:J
    iget-object v0, p0, Lcom/baidu/trace/r;->i:Lcom/baidu/trace/r$b;
    if-nez v0, :L7
    new-instance v0, Lcom/baidu/trace/r$b;
    const/4 v1, 0
    invoke-direct { v0, p0, v1 }, Lcom/baidu/trace/r$b;-><init>(Lcom/baidu/trace/r;Lcom/baidu/trace/r$b-IA;)V
    iput-object v0, p0, Lcom/baidu/trace/r;->i:Lcom/baidu/trace/r$b;
  :L7
    iget-object v0, p0, Lcom/baidu/trace/r;->b:Landroid/telephony/TelephonyManager;
    iget-object v1, p0, Lcom/baidu/trace/r;->c:Landroid/content/Context;
    invoke-virtual { v1 }, Landroid/content/Context;->getMainExecutor()Ljava/util/concurrent/Executor;
    move-result-object v1
    iget-object v2, p0, Lcom/baidu/trace/r;->i:Lcom/baidu/trace/r$b;
    invoke-virtual { v0, v1, v2 }, Landroid/telephony/TelephonyManager;->requestCellInfoUpdate(Ljava/util/concurrent/Executor;Landroid/telephony/TelephonyManager$CellInfoCallback;)V
  :L8
    monitor-enter p0
  :L9
    iget-object v0, p0, Lcom/baidu/trace/r;->u:Ljava/util/concurrent/CopyOnWriteArrayList;
    if-eqz v0, :L15
    invoke-virtual { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I
    move-result v0
    if-gtz v0, :L10
    goto :L15
  :L10
    iget-object v0, p0, Lcom/baidu/trace/r;->u:Ljava/util/concurrent/CopyOnWriteArrayList;
    invoke-virtual { v0 }, Ljava/util/concurrent/CopyOnWriteArrayList;->size()I
    move-result v0
    if-ge v5, v0, :L13
    iget-object v0, p0, Lcom/baidu/trace/r;->u:Ljava/util/concurrent/CopyOnWriteArrayList;
    invoke-virtual { v0, v5 }, Ljava/util/concurrent/CopyOnWriteArrayList;->get(I)Ljava/lang/Object;
    move-result-object v0
    check-cast v0, Lcom/baidu/trace/i;
    if-nez v0, :L11
    goto :L12
  :L11
    iput-boolean v8, v0, Lcom/baidu/trace/i;->a:Z
  :L12
    add-int/lit8 v5, v5, 1
    goto :L10
  :L13
    iget-object v0, p0, Lcom/baidu/trace/r;->u:Ljava/util/concurrent/CopyOnWriteArrayList;
    if-eqz v0, :L14
    invoke-virtual { p1, v0 }, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z
    iget-object p1, p0, Lcom/baidu/trace/r;->u:Ljava/util/concurrent/CopyOnWriteArrayList;
    invoke-virtual { p1 }, Ljava/util/concurrent/CopyOnWriteArrayList;->clear()V
  :L14
    monitor-exit p0
    return-void
  :L15
    invoke-static { }, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;
    move-result-object p1
    invoke-virtual { p1 }, Ljava/lang/Thread;->getStackTrace()[Ljava/lang/StackTraceElement;
    move-result-object p1
    array-length p1, p1
    monitor-exit p0
  :L16
    return-void
  :L17
    move-exception p1
    monitor-exit p0
    throw p1
  :L18
    return-void
.end method

.method protected final a()Z
  .registers 2
    iget-object v0, p0, Lcom/baidu/trace/r;->b:Landroid/telephony/TelephonyManager;
    if-nez v0, :L0
    const/4 v0, 0
    return v0
  :L0
    const/4 v0, 1
    return v0
.end method

.method protected final b()V
  .registers 3
    iget-object v0, p0, Lcom/baidu/trace/r;->d:Ljava/util/List;
    const/4 v1, 0
    if-eqz v0, :L0
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    iput-object v1, p0, Lcom/baidu/trace/r;->d:Ljava/util/List;
  :L0
    iget-object v0, p0, Lcom/baidu/trace/r;->e:Ljava/util/List;
    if-eqz v0, :L1
    invoke-interface { v0 }, Ljava/util/List;->clear()V
    iput-object v1, p0, Lcom/baidu/trace/r;->e:Ljava/util/List;
  :L1
    return-void
.end method
