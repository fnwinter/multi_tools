package com.liulishuo.okdownload.core;

import java.io.File;

public abstract class IdentifiedTask {
  public static final File EMPTY_FILE = new File("");
  
  public static final String EMPTY_URL = "";
  
  public boolean compareIgnoreId(IdentifiedTask paramIdentifiedTask) {
    boolean bool = getUrl().equals(paramIdentifiedTask.getUrl());
    boolean bool1 = false;
    if (!bool)
      return false; 
    bool = bool1;
    if (!getUrl().equals(""))
      if (getParentFile().equals(EMPTY_FILE)) {
        bool = bool1;
      } else {
        if (getProvidedPathFile().equals(paramIdentifiedTask.getProvidedPathFile()))
          return true; 
        if (!getParentFile().equals(paramIdentifiedTask.getParentFile()))
          return false; 
        String str2 = getFilename();
        String str1 = paramIdentifiedTask.getFilename();
        bool = bool1;
        if (str1 != null) {
          bool = bool1;
          if (str2 != null) {
            bool = bool1;
            if (str1.equals(str2))
              bool = true; 
          } 
        } 
      }  
    return bool;
  }
  
  public abstract String getFilename();
  
  public abstract int getId();
  
  public abstract File getParentFile();
  
  protected abstract File getProvidedPathFile();
  
  public abstract String getUrl();
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\liulishuo\okdownload\core\IdentifiedTask.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */