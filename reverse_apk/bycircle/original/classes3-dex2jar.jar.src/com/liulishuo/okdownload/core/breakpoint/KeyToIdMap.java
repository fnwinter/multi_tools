package com.liulishuo.okdownload.core.breakpoint;

import android.util.SparseArray;
import com.liulishuo.okdownload.DownloadTask;
import java.util.HashMap;

public class KeyToIdMap {
  private final SparseArray<String> idToKeyMap;
  
  private final HashMap<String, Integer> keyToIdMap;
  
  KeyToIdMap() {
    this(new HashMap<>(), new SparseArray());
  }
  
  KeyToIdMap(HashMap<String, Integer> paramHashMap, SparseArray<String> paramSparseArray) {
    this.keyToIdMap = paramHashMap;
    this.idToKeyMap = paramSparseArray;
  }
  
  public void add(DownloadTask paramDownloadTask, int paramInt) {
    String str = generateKey(paramDownloadTask);
    this.keyToIdMap.put(str, Integer.valueOf(paramInt));
    this.idToKeyMap.put(paramInt, str);
  }
  
  String generateKey(DownloadTask paramDownloadTask) {
    return paramDownloadTask.getUrl() + paramDownloadTask.getUri() + paramDownloadTask.getFilename();
  }
  
  public Integer get(DownloadTask paramDownloadTask) {
    Integer integer = this.keyToIdMap.get(generateKey(paramDownloadTask));
    return (integer != null) ? integer : null;
  }
  
  public void remove(int paramInt) {
    String str = (String)this.idToKeyMap.get(paramInt);
    if (str != null) {
      this.keyToIdMap.remove(str);
      this.idToKeyMap.remove(paramInt);
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\breakpoint\KeyToIdMap.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */