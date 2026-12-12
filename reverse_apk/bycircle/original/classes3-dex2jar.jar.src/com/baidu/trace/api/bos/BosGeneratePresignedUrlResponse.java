package com.baidu.trace.api.bos;

public final class BosGeneratePresignedUrlResponse extends BosObjectResponse {
  private String c;
  
  public BosGeneratePresignedUrlResponse() {}
  
  public BosGeneratePresignedUrlResponse(int paramInt1, int paramInt2, String paramString) {
    super(paramInt1, paramInt2, paramString);
  }
  
  public final String getUrl() {
    return this.c;
  }
  
  public final void setUrl(String paramString) {
    this.c = paramString;
  }
  
  public final String toString() {
    int i = this.tag;
    int j = this.status;
    String str2 = this.message;
    BosObjectType bosObjectType = this.a;
    String str1 = this.b;
    String str3 = this.c;
    return "BosGeneratePresignedUrlResponse [tag=" + i + ", status=" + j + ", message=" + str2 + ", objectType=" + bosObjectType + ", objectKey=" + str1 + ", url=" + str3 + "]";
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\BosGeneratePresignedUrlResponse.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */