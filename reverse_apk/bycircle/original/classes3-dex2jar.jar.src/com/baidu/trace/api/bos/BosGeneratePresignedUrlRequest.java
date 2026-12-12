package com.baidu.trace.api.bos;

public final class BosGeneratePresignedUrlRequest extends BosObjectRequest {
  private ImageProcessCommand a = null;
  
  private ImageWatermarkCommand b = null;
  
  private TextWatermarkCommand c = null;
  
  public BosGeneratePresignedUrlRequest() {}
  
  public BosGeneratePresignedUrlRequest(int paramInt, long paramLong) {
    super(paramInt, paramLong);
  }
  
  public BosGeneratePresignedUrlRequest(int paramInt, long paramLong, String paramString, BosObjectType paramBosObjectType) {
    super(paramInt, paramLong, paramString, paramBosObjectType);
  }
  
  public BosGeneratePresignedUrlRequest(int paramInt, long paramLong, String paramString, BosObjectType paramBosObjectType, ImageProcessCommand paramImageProcessCommand, ImageWatermarkCommand paramImageWatermarkCommand, TextWatermarkCommand paramTextWatermarkCommand) {
    this(paramInt, paramLong, paramString, paramBosObjectType);
    this.a = paramImageProcessCommand;
    this.b = paramImageWatermarkCommand;
    this.c = paramTextWatermarkCommand;
  }
  
  public final ImageProcessCommand getImageProcessCommand() {
    return this.a;
  }
  
  public final ImageWatermarkCommand getImageWatermarkCommand() {
    return this.b;
  }
  
  public final TextWatermarkCommand getTextWatermarkCommand() {
    return this.c;
  }
  
  public final void setImageProcessCommand(ImageProcessCommand paramImageProcessCommand) {
    this.a = paramImageProcessCommand;
  }
  
  public final void setImageWatermarkCommand(ImageWatermarkCommand paramImageWatermarkCommand) {
    this.b = paramImageWatermarkCommand;
  }
  
  public final void setTextWatermarkCommand(TextWatermarkCommand paramTextWatermarkCommand) {
    this.c = paramTextWatermarkCommand;
  }
  
  public final String toString() {
    StringBuffer stringBuffer = new StringBuffer("BosGeneratePresignedUrlRequest{imageProcessCommand=");
    stringBuffer.append(this.a);
    stringBuffer.append(", imageWatermarkCommand=").append(this.b);
    stringBuffer.append(", textWatermarkCommand=").append(this.c);
    stringBuffer.append('}');
    return stringBuffer.toString();
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\BosGeneratePresignedUrlRequest.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */