package com.tencent.mmkv;

public final class NameSpace {
  private final String rootDir;
  
  NameSpace(String paramString) {
    this.rootDir = paramString;
  }
  
  public boolean backupOneToDirectory(String paramString1, String paramString2) {
    return MMKV.backupOneToDirectory(paramString1, paramString2, this.rootDir);
  }
  
  public boolean checkExist(String paramString) {
    return MMKV.checkExist(paramString, this.rootDir);
  }
  
  public String getRootDir() {
    return this.rootDir;
  }
  
  public boolean isFileValid(String paramString) {
    return MMKV.isFileValid(paramString, this.rootDir);
  }
  
  public MMKV mmkvWithID(String paramString) throws RuntimeException {
    return MMKV.checkProcessMode(MMKV.getMMKVWithID(paramString, 1, null, this.rootDir, 0L), paramString, 1);
  }
  
  public MMKV mmkvWithID(String paramString, int paramInt) throws RuntimeException {
    return MMKV.checkProcessMode(MMKV.getMMKVWithID(paramString, paramInt, null, this.rootDir, 0L), paramString, paramInt);
  }
  
  public MMKV mmkvWithID(String paramString, int paramInt, long paramLong) throws RuntimeException {
    return MMKV.checkProcessMode(MMKV.getMMKVWithID(paramString, paramInt, null, this.rootDir, paramLong), paramString, paramInt);
  }
  
  public MMKV mmkvWithID(String paramString1, int paramInt, String paramString2) throws RuntimeException {
    return MMKV.checkProcessMode(MMKV.getMMKVWithID(paramString1, paramInt, paramString2, this.rootDir, 0L), paramString1, paramInt);
  }
  
  public MMKV mmkvWithID(String paramString1, int paramInt, String paramString2, long paramLong) throws RuntimeException {
    return MMKV.checkProcessMode(MMKV.getMMKVWithID(paramString1, paramInt, paramString2, this.rootDir, paramLong), paramString1, paramInt);
  }
  
  public boolean removeStorage(String paramString) {
    return MMKV.removeStorage(paramString, this.rootDir);
  }
  
  public boolean restoreOneMMKVFromDirectory(String paramString1, String paramString2) {
    return MMKV.restoreOneMMKVFromDirectory(paramString1, paramString2, this.rootDir);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\tencent\mmkv\NameSpace.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */