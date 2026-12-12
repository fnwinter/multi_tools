package com.luck.picture.lib.interfaces;

import androidx.fragment.app.Fragment;

public interface OnPermissionsInterceptListener {
  boolean hasPermissions(Fragment paramFragment, String[] paramArrayOfString);
  
  void requestPermission(Fragment paramFragment, String[] paramArrayOfString, OnRequestPermissionListener paramOnRequestPermissionListener);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\luck\picture\lib\interfaces\OnPermissionsInterceptListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */