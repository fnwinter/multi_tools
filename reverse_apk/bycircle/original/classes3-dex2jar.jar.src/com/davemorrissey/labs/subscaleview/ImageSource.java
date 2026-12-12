package com.davemorrissey.labs.subscaleview;

import android.graphics.Bitmap;
import android.graphics.Rect;
import android.net.Uri;
import java.io.File;
import java.io.UnsupportedEncodingException;
import java.net.URLDecoder;

public final class ImageSource {
  static final String ASSET_SCHEME = "file:///android_asset/";
  
  static final String FILE_SCHEME = "file:///";
  
  private final Bitmap bitmap;
  
  private boolean cached;
  
  private final Integer resource;
  
  private int sHeight;
  
  private Rect sRegion;
  
  private int sWidth;
  
  private boolean tile;
  
  private final Uri uri;
  
  private ImageSource(int paramInt) {
    this.bitmap = null;
    this.uri = null;
    this.resource = Integer.valueOf(paramInt);
    this.tile = true;
  }
  
  private ImageSource(Bitmap paramBitmap, boolean paramBoolean) {
    this.bitmap = paramBitmap;
    this.uri = null;
    this.resource = null;
    this.tile = false;
    this.sWidth = paramBitmap.getWidth();
    this.sHeight = paramBitmap.getHeight();
    this.cached = paramBoolean;
  }
  
  private ImageSource(Uri paramUri) {
    String str = paramUri.toString();
    Uri uri = paramUri;
    uri = paramUri;
    if (str.startsWith("file:///") && !(new File(str.substring("file:///".length() - 1))).exists())
      try {
        uri = Uri.parse(URLDecoder.decode(str, "UTF-8"));
      } catch (UnsupportedEncodingException unsupportedEncodingException) {
        uri = paramUri;
      }  
    this.bitmap = null;
    this.uri = uri;
    this.resource = null;
    this.tile = true;
  }
  
  public static ImageSource asset(String paramString) {
    if (paramString != null)
      return uri("file:///android_asset/" + paramString); 
    throw new NullPointerException("Asset name must not be null");
  }
  
  public static ImageSource bitmap(Bitmap paramBitmap) {
    if (paramBitmap != null)
      return new ImageSource(paramBitmap, false); 
    throw new NullPointerException("Bitmap must not be null");
  }
  
  public static ImageSource cachedBitmap(Bitmap paramBitmap) {
    if (paramBitmap != null)
      return new ImageSource(paramBitmap, true); 
    throw new NullPointerException("Bitmap must not be null");
  }
  
  public static ImageSource resource(int paramInt) {
    return new ImageSource(paramInt);
  }
  
  private void setInvariants() {
    Rect rect = this.sRegion;
    if (rect != null) {
      this.tile = true;
      this.sWidth = rect.width();
      this.sHeight = this.sRegion.height();
    } 
  }
  
  public static ImageSource uri(Uri paramUri) {
    if (paramUri != null)
      return new ImageSource(paramUri); 
    throw new NullPointerException("Uri must not be null");
  }
  
  public static ImageSource uri(String paramString) {
    if (paramString != null) {
      String str = paramString;
      if (!paramString.contains("://")) {
        str = paramString;
        if (paramString.startsWith("/"))
          str = paramString.substring(1); 
        str = "file:///" + str;
      } 
      return new ImageSource(Uri.parse(str));
    } 
    throw new NullPointerException("Uri must not be null");
  }
  
  public ImageSource dimensions(int paramInt1, int paramInt2) {
    if (this.bitmap == null) {
      this.sWidth = paramInt1;
      this.sHeight = paramInt2;
    } 
    setInvariants();
    return this;
  }
  
  protected final Bitmap getBitmap() {
    return this.bitmap;
  }
  
  protected final Integer getResource() {
    return this.resource;
  }
  
  protected final int getSHeight() {
    return this.sHeight;
  }
  
  protected final Rect getSRegion() {
    return this.sRegion;
  }
  
  protected final int getSWidth() {
    return this.sWidth;
  }
  
  protected final boolean getTile() {
    return this.tile;
  }
  
  protected final Uri getUri() {
    return this.uri;
  }
  
  protected final boolean isCached() {
    return this.cached;
  }
  
  public ImageSource region(Rect paramRect) {
    this.sRegion = paramRect;
    setInvariants();
    return this;
  }
  
  public ImageSource tiling(boolean paramBoolean) {
    this.tile = paramBoolean;
    return this;
  }
  
  public ImageSource tilingDisabled() {
    return tiling(false);
  }
  
  public ImageSource tilingEnabled() {
    return tiling(true);
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\davemorrissey\labs\subscaleview\ImageSource.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */