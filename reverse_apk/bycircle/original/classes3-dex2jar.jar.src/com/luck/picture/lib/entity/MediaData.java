package com.luck.picture.lib.entity;

import java.util.ArrayList;

public class MediaData {
  public ArrayList<LocalMedia> data;
  
  public boolean isHasNextMore;
  
  public MediaData() {}
  
  public MediaData(boolean paramBoolean, ArrayList<LocalMedia> paramArrayList) {
    this.isHasNextMore = paramBoolean;
    this.data = paramArrayList;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\entity\MediaData.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */