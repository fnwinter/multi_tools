package com.luck.picture.lib.utils;

import com.luck.picture.lib.entity.LocalMedia;
import com.luck.picture.lib.entity.LocalMediaFolder;
import java.util.Collections;
import java.util.List;

public class SortUtils {
  public static void sortFolder(List<LocalMediaFolder> paramList) {
    Collections.sort(paramList, new SortUtils$$ExternalSyntheticLambda1());
  }
  
  public static void sortLocalMediaAddedTime(List<LocalMedia> paramList) {
    Collections.sort(paramList, new SortUtils$$ExternalSyntheticLambda0());
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\li\\utils\SortUtils.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */