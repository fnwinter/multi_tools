package com.baidubce.services.bos.model;

public enum CannedAccessControlList {
  Private, PublicRead, PublicReadWrite;
  
  private static final CannedAccessControlList[] $VALUES;
  
  private final String cannedAclHeader;
  
  static {
    CannedAccessControlList cannedAccessControlList2 = new CannedAccessControlList("Private", 0, "private");
    Private = cannedAccessControlList2;
    CannedAccessControlList cannedAccessControlList3 = new CannedAccessControlList("PublicRead", 1, "public-read");
    PublicRead = cannedAccessControlList3;
    CannedAccessControlList cannedAccessControlList1 = new CannedAccessControlList("PublicReadWrite", 2, "public-read-write");
    PublicReadWrite = cannedAccessControlList1;
    $VALUES = new CannedAccessControlList[] { cannedAccessControlList2, cannedAccessControlList3, cannedAccessControlList1 };
  }
  
  CannedAccessControlList(String paramString1) {
    this.cannedAclHeader = paramString1;
  }
  
  public String toString() {
    return this.cannedAclHeader;
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\CannedAccessControlList.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */