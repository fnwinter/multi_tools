package com.baidu.trace.api.bos;

public enum FontFamily {
  AvantGarde, Bookman, Courier, FZBeiWeiKaiShuJianTi, FZBoYaSongJianTi, FZCuHeiSongJianTi, FZLanTingZhongHeiJianTi, FZZhengHei, FangSong, Helvetica, HelveticaNarrow, KaiTi, MicrosoftYaHei, NewCenturySchlbk, Palatino, SimHei, SimSun, Symbol, Times;
  
  private static final FontFamily[] a;
  
  static {
    FontFamily fontFamily16 = new FontFamily("MicrosoftYaHei", 0);
    MicrosoftYaHei = fontFamily16;
    FontFamily fontFamily4 = new FontFamily("FangSong", 1);
    FangSong = fontFamily4;
    FontFamily fontFamily9 = new FontFamily("SimHei", 2);
    SimHei = fontFamily9;
    FontFamily fontFamily17 = new FontFamily("KaiTi", 3);
    KaiTi = fontFamily17;
    FontFamily fontFamily13 = new FontFamily("SimSun", 4);
    SimSun = fontFamily13;
    FontFamily fontFamily18 = new FontFamily("FZBeiWeiKaiShuJianTi", 5);
    FZBeiWeiKaiShuJianTi = fontFamily18;
    FontFamily fontFamily10 = new FontFamily("FZBoYaSongJianTi", 6);
    FZBoYaSongJianTi = fontFamily10;
    FontFamily fontFamily19 = new FontFamily("FZCuHeiSongJianTi", 7);
    FZCuHeiSongJianTi = fontFamily19;
    FontFamily fontFamily2 = new FontFamily("FZLanTingZhongHeiJianTi", 8);
    FZLanTingZhongHeiJianTi = fontFamily2;
    FontFamily fontFamily15 = new FontFamily("FZZhengHei", 9);
    FZZhengHei = fontFamily15;
    FontFamily fontFamily11 = new FontFamily("AvantGarde", 10);
    AvantGarde = fontFamily11;
    FontFamily fontFamily5 = new FontFamily("Bookman", 11);
    Bookman = fontFamily5;
    FontFamily fontFamily6 = new FontFamily("Courier", 12);
    Courier = fontFamily6;
    FontFamily fontFamily8 = new FontFamily("Helvetica", 13);
    Helvetica = fontFamily8;
    FontFamily fontFamily14 = new FontFamily("HelveticaNarrow", 14);
    HelveticaNarrow = fontFamily14;
    FontFamily fontFamily12 = new FontFamily("NewCenturySchlbk", 15);
    NewCenturySchlbk = fontFamily12;
    FontFamily fontFamily1 = new FontFamily("Palatino", 16);
    Palatino = fontFamily1;
    FontFamily fontFamily7 = new FontFamily("Times", 17);
    Times = fontFamily7;
    FontFamily fontFamily3 = new FontFamily("Symbol", 18);
    Symbol = fontFamily3;
    a = new FontFamily[] { 
        fontFamily16, fontFamily4, fontFamily9, fontFamily17, fontFamily13, fontFamily18, fontFamily10, fontFamily19, fontFamily2, fontFamily15, 
        fontFamily11, fontFamily5, fontFamily6, fontFamily8, fontFamily14, fontFamily12, fontFamily1, fontFamily7, fontFamily3 };
  }
}


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\baidu\trace\api\bos\FontFamily.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */