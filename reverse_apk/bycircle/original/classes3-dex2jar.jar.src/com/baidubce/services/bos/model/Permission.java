package com.baidubce.services.bos.model;

public enum Permission {
  FULL_CONTROL, READ, WRITE;
  
  private static final Permission[] $VALUES;
  
  static {
    Permission permission1 = new Permission("FULL_CONTROL", 0);
    FULL_CONTROL = permission1;
    Permission permission2 = new Permission("READ", 1);
    READ = permission2;
    Permission permission3 = new Permission("WRITE", 2);
    WRITE = permission3;
    $VALUES = new Permission[] { permission1, permission2, permission3 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidubce\services\bos\model\Permission.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */