package com.bumptech.glide.load;

import com.bumptech.glide.load.engine.bitmap_recycle.ArrayPool;
import java.io.IOException;
import java.io.InputStream;
import java.nio.ByteBuffer;

public interface ImageHeaderParser {
  public static final int UNKNOWN_ORIENTATION = -1;
  
  int getOrientation(InputStream paramInputStream, ArrayPool paramArrayPool) throws IOException;
  
  int getOrientation(ByteBuffer paramByteBuffer, ArrayPool paramArrayPool) throws IOException;
  
  ImageType getType(InputStream paramInputStream) throws IOException;
  
  ImageType getType(ByteBuffer paramByteBuffer) throws IOException;
  
  public enum ImageType {
    GIF, JPEG, PNG, PNG_A, RAW, UNKNOWN, WEBP, WEBP_A;
    
    private static final ImageType[] $VALUES;
    
    private final boolean hasAlpha;
    
    static {
      ImageType imageType3 = new ImageType("GIF", 0, true);
      GIF = imageType3;
      ImageType imageType7 = new ImageType("JPEG", 1, false);
      JPEG = imageType7;
      ImageType imageType2 = new ImageType("RAW", 2, false);
      RAW = imageType2;
      ImageType imageType6 = new ImageType("PNG_A", 3, true);
      PNG_A = imageType6;
      ImageType imageType8 = new ImageType("PNG", 4, false);
      PNG = imageType8;
      ImageType imageType1 = new ImageType("WEBP_A", 5, true);
      WEBP_A = imageType1;
      ImageType imageType4 = new ImageType("WEBP", 6, false);
      WEBP = imageType4;
      ImageType imageType5 = new ImageType("UNKNOWN", 7, false);
      UNKNOWN = imageType5;
      $VALUES = new ImageType[] { imageType3, imageType7, imageType2, imageType6, imageType8, imageType1, imageType4, imageType5 };
    }
    
    ImageType(boolean param1Boolean) {
      this.hasAlpha = param1Boolean;
    }
    
    public boolean hasAlpha() {
      return this.hasAlpha;
    }
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bumptech\glide\load\ImageHeaderParser.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */