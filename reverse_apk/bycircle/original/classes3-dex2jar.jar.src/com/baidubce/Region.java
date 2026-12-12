package com.baidubce;

import com.baidubce.util.CheckUtils;
import java.util.Arrays;
import java.util.List;

public enum Region {
  CN_N1;
  
  private static final Region[] $VALUES;
  
  private List<String> regionIds;
  
  static {
    Region region = new Region("CN_N1", 0, new String[] { "bj" });
    CN_N1 = region;
    $VALUES = new Region[] { region };
  }
  
  Region(String... paramVarArgs) {
    boolean bool;
    CheckUtils.isNotNull(paramVarArgs, "regionIds should not be null.");
    if (paramVarArgs.length > 0) {
      bool = true;
    } else {
      bool = false;
    } 
    CheckUtils.checkArgument(bool, "regionIds should not be empty");
    this.regionIds = Arrays.asList(paramVarArgs);
  }
  
  public static Region fromValue(String paramString) {
    CheckUtils.isNotNull(paramString, "regionId should not be null.");
    for (Region region : values()) {
      List<String> list = region.regionIds;
      if (list != null && list.contains(paramString))
        return region; 
    } 
    throw new IllegalArgumentException("Cannot create region from " + paramString);
  }
  
  public String toString() {
    return this.regionIds.get(0);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\Region.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */