package com.clj.fastble.scan;

import java.util.UUID;

public class BleScanRuleConfig {
  private boolean mAutoConnect = false;
  
  private String mDeviceMac = null;
  
  private String[] mDeviceNames = null;
  
  private boolean mFuzzy = false;
  
  private long mScanTimeOut = 10000L;
  
  private UUID[] mServiceUuids = null;
  
  public String getDeviceMac() {
    return this.mDeviceMac;
  }
  
  public String[] getDeviceNames() {
    return this.mDeviceNames;
  }
  
  public long getScanTimeOut() {
    return this.mScanTimeOut;
  }
  
  public UUID[] getServiceUuids() {
    return this.mServiceUuids;
  }
  
  public boolean isAutoConnect() {
    return this.mAutoConnect;
  }
  
  public boolean isFuzzy() {
    return this.mFuzzy;
  }
  
  public static class Builder {
    private boolean mAutoConnect = false;
    
    private String mDeviceMac = null;
    
    private String[] mDeviceNames = null;
    
    private boolean mFuzzy = false;
    
    private UUID[] mServiceUuids = null;
    
    private long mTimeOut = 10000L;
    
    void applyConfig(BleScanRuleConfig param1BleScanRuleConfig) {
      BleScanRuleConfig.access$002(param1BleScanRuleConfig, this.mServiceUuids);
      BleScanRuleConfig.access$102(param1BleScanRuleConfig, this.mDeviceNames);
      BleScanRuleConfig.access$202(param1BleScanRuleConfig, this.mDeviceMac);
      BleScanRuleConfig.access$302(param1BleScanRuleConfig, this.mAutoConnect);
      BleScanRuleConfig.access$402(param1BleScanRuleConfig, this.mFuzzy);
      BleScanRuleConfig.access$502(param1BleScanRuleConfig, this.mTimeOut);
    }
    
    public BleScanRuleConfig build() {
      BleScanRuleConfig bleScanRuleConfig = new BleScanRuleConfig();
      applyConfig(bleScanRuleConfig);
      return bleScanRuleConfig;
    }
    
    public Builder setAutoConnect(boolean param1Boolean) {
      this.mAutoConnect = param1Boolean;
      return this;
    }
    
    public Builder setDeviceMac(String param1String) {
      this.mDeviceMac = param1String;
      return this;
    }
    
    public Builder setDeviceName(boolean param1Boolean, String... param1VarArgs) {
      this.mFuzzy = param1Boolean;
      this.mDeviceNames = param1VarArgs;
      return this;
    }
    
    public Builder setScanTimeOut(long param1Long) {
      this.mTimeOut = param1Long;
      return this;
    }
    
    public Builder setServiceUuids(UUID[] param1ArrayOfUUID) {
      this.mServiceUuids = param1ArrayOfUUID;
      return this;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\clj\fastble\scan\BleScanRuleConfig.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */