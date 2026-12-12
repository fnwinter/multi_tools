package com.google.android.material.color;

import android.content.Context;
import android.content.res.loader.ResourcesLoader;
import android.system.Os;
import android.util.Log;
import java.io.FileDescriptor;
import java.util.Map;

final class ColorResourcesLoaderCreator {
  private static final String TAG = "ColorResLoaderCreator";
  
  static ResourcesLoader create(Context paramContext, Map<Integer, Integer> paramMap) {
    try {
      byte[] arrayOfByte = ColorResourcesTableCreator.create(paramContext, paramMap);
      StringBuilder stringBuilder = new StringBuilder();
      this("Table created, length: ");
      Log.i("ColorResLoaderCreator", stringBuilder.append(arrayOfByte.length).toString());
      int i = arrayOfByte.length;
      if (i == 0)
        return null; 
      try {
        FileDescriptor fileDescriptor = Os.memfd_create("temp.arsc", 0);
      } finally {
        stringBuilder = null;
      } 
      if (paramMap != null)
        Os.close((FileDescriptor)paramMap); 
      throw stringBuilder;
    } catch (Exception exception) {
      Log.e("ColorResLoaderCreator", "Failed to create the ColorResourcesTableCreator.", exception);
      return null;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\google\android\material\color\ColorResourcesLoaderCreator.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */