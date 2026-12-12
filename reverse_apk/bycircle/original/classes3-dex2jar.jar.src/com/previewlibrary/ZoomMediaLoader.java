package com.previewlibrary;

import com.previewlibrary.loader.IZoomMediaLoader;

public class ZoomMediaLoader {
  private volatile IZoomMediaLoader loader;
  
  private ZoomMediaLoader() {}
  
  public static ZoomMediaLoader getInstance() {
    return Holder.holder;
  }
  
  public IZoomMediaLoader getLoader() {
    if (this.loader != null)
      return this.loader; 
    throw new NullPointerException("ZoomMediaLoader loader  no init");
  }
  
  public void init(IZoomMediaLoader paramIZoomMediaLoader) {
    this.loader = paramIZoomMediaLoader;
  }
  
  private static class Holder {
    static ZoomMediaLoader holder = new ZoomMediaLoader();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\previewlibrary\ZoomMediaLoader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */