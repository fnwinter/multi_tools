.class public Lcom/clj/fastble/scan/BleScanRuleConfig;
.super Ljava/lang/Object;
.source "BleScanRuleConfig.java"

.annotation system Ldalvik/annotation/MemberClasses;
  value = {
    Lcom/clj/fastble/scan/BleScanRuleConfig$Builder;
  }
.end annotation

.field private mAutoConnect:Z

.field private mDeviceMac:Ljava/lang/String;

.field private mDeviceNames:[Ljava/lang/String;

.field private mFuzzy:Z

.field private mScanTimeOut:J

.field private mServiceUuids:[Ljava/util/UUID;

.method public constructor <init>()V
  .registers 3
  .line 8
    invoke-direct { p0 }, Ljava/lang/Object;-><init>()V
    const/4 v0, 0
  .line 10
    iput-object v0, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mServiceUuids:[Ljava/util/UUID;
  .line 11
    iput-object v0, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mDeviceNames:[Ljava/lang/String;
  .line 12
    iput-object v0, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mDeviceMac:Ljava/lang/String;
    const/4 v0, 0
  .line 13
    iput-boolean v0, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mAutoConnect:Z
  .line 14
    iput-boolean v0, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mFuzzy:Z
    const-wide/16 v0, 10000
  .line 15
    iput-wide v0, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mScanTimeOut:J
    return-void
.end method

.method static synthetic access$002(Lcom/clj/fastble/scan/BleScanRuleConfig;[Ljava/util/UUID;)[Ljava/util/UUID;
  .registers 2
  .line 8
    iput-object p1, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mServiceUuids:[Ljava/util/UUID;
    return-object p1
.end method

.method static synthetic access$102(Lcom/clj/fastble/scan/BleScanRuleConfig;[Ljava/lang/String;)[Ljava/lang/String;
  .registers 2
  .line 8
    iput-object p1, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mDeviceNames:[Ljava/lang/String;
    return-object p1
.end method

.method static synthetic access$202(Lcom/clj/fastble/scan/BleScanRuleConfig;Ljava/lang/String;)Ljava/lang/String;
  .registers 2
  .line 8
    iput-object p1, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mDeviceMac:Ljava/lang/String;
    return-object p1
.end method

.method static synthetic access$302(Lcom/clj/fastble/scan/BleScanRuleConfig;Z)Z
  .registers 2
  .line 8
    iput-boolean p1, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mAutoConnect:Z
    return p1
.end method

.method static synthetic access$402(Lcom/clj/fastble/scan/BleScanRuleConfig;Z)Z
  .registers 2
  .line 8
    iput-boolean p1, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mFuzzy:Z
    return p1
.end method

.method static synthetic access$502(Lcom/clj/fastble/scan/BleScanRuleConfig;J)J
  .registers 3
  .line 8
    iput-wide p1, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mScanTimeOut:J
    return-wide p1
.end method

.method public getDeviceMac()Ljava/lang/String;
  .registers 2
  .line 26
    iget-object v0, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mDeviceMac:Ljava/lang/String;
    return-object v0
.end method

.method public getDeviceNames()[Ljava/lang/String;
  .registers 2
  .line 22
    iget-object v0, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mDeviceNames:[Ljava/lang/String;
    return-object v0
.end method

.method public getScanTimeOut()J
  .registers 3
  .line 38
    iget-wide v0, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mScanTimeOut:J
    return-wide v0
.end method

.method public getServiceUuids()[Ljava/util/UUID;
  .registers 2
  .line 18
    iget-object v0, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mServiceUuids:[Ljava/util/UUID;
    return-object v0
.end method

.method public isAutoConnect()Z
  .registers 2
  .line 30
    iget-boolean v0, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mAutoConnect:Z
    return v0
.end method

.method public isFuzzy()Z
  .registers 2
  .line 34
    iget-boolean v0, p0, Lcom/clj/fastble/scan/BleScanRuleConfig;->mFuzzy:Z
    return v0
.end method
