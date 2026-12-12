package io.michaelrocks.libphonenumber.android;

import android.content.res.AssetManager;
import java.io.IOException;
import java.io.InputStream;

public class AssetsMetadataLoader implements MetadataLoader {
  private final AssetManager assetManager;
  
  public AssetsMetadataLoader(AssetManager paramAssetManager) {
    this.assetManager = paramAssetManager;
  }
  
  public InputStream loadMetadata(String paramString) {
    paramString = paramString.substring(1);
    try {
      return this.assetManager.open(paramString);
    } catch (IOException iOException) {
      return null;
    } 
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\io\michaelrocks\libphonenumber\android\AssetsMetadataLoader.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */