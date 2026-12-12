package com.baidu.trace.api.bos;

public interface OnBosListener {
  void onGeneratePresignedUrlCallback(BosGeneratePresignedUrlResponse paramBosGeneratePresignedUrlResponse);
  
  void onGetObjectCallback(BosGetObjectResponse paramBosGetObjectResponse);
  
  void onPutObjectCallback(BosPutObjectResponse paramBosPutObjectResponse);
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\OnBosListener.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */