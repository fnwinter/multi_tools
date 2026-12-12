/*    */ package com.bigkoo.pickerview.utils;
/*    */ import java.nio.ByteBuffer;
/*    */ import java.nio.ByteOrder;
/*    */ import java.util.ArrayList;
/*    */ import java.util.Calendar;
/*    */ public class ChinaDate { private static final String[] Animals; private static final String[] Gan; private static final String[] Zhi; private static final long[] lunarInfo = $d2j$hex$417fea07$decode_J("d84b000000000000e04a00000000000070a5000000000000d55400000000000060d200000000000050d90000000000005465010000000000a056000000000000d09a000000000000d255000000000000e04a000000000000b6a5000000000000d0a400000000000050d200000000000055d201000000000040b5000000000000a0d6000000000000a2ad000000000000b09500000000000077490100000000007049000000000000b0a4000000000000b5b4000000000000506a000000000000406d00000000000054ab010000000000602b0000000000007095000000000000f25200000000000070490000000000006665000000000000a0d400000000000050ea000000000000956e000000000000d05a000000000000602b000000000000e386010000000000e092000000000000d7c801000000000050c9000000000000a0d4000000000000a6d801000000000050b5000000000000a056000000000000b4a5010000000000d025000000000000d092000000000000b2d200000000000050a900000000000057b5000000000000a06c00000000000050b50000000000005553010000000000a04d000000000000b0a50000000000007345010000000000b052000000000000a8a900000000000050e9000000000000a06a000000000000a6ae00000000000050ab000000000000604b000000000000e4aa00000000000070a5000000000000605200000000000063f200000000000050d9000000000000575b000000000000a056000000000000d096000000000000d54d000000000000d04a000000000000d0a4000000000000d4d400000000000050d200000000000058d500000000000040b5000000000000a0b6000000000000a695010000000000b095000000000000b04900000000000074a9000000000000b0a40000000000007ab2000000000000506a000000000000406d00000000000046af00000000000060ab0000000000007095000000000000f54a0000000000007049000000000000b064000000000000a37400000000000050ea000000000000586b000000000000c05500000000000060ab000000000000d596000000000000e09200000000000060c900000000000054d9000000000000a0d400000000000050da0000000000005275000000000000a056000000000000b7ab000000000000d025000000000000d092000000000000b5ca00000000000050a9000000000000a0b4000000000000a4ba00000000000050ad000000000000d955000000000000a04b000000000000b0a50000000000007651010000000000b05200000000000030a90000000000005479000000000000a06a00000000000050ad000000000000525b000000000000604b000000000000e6a6000000000000e0a400000000000060d200000000000065ea00000000000030d5000000000000a05a000000000000a376000000000000d096000000000000fb4a000000000000d04a000000000000d0a4000000000000b6d001000000000050d200000000000020d500000000000045dd000000000000a0b5000000000000d056000000000000b255000000000000b04900000000000077a5000000000000b0a400000000000050aa00000000000055b2010000000000206d000000000000a0ad000000000000634b0100000000007093000000000000f8490000000000007049000000000000b064000000000000a66801000000000050ea000000000000206b000000000000c4a6010000000000e0aa000000000000e0a2000000000000e3d200000000000060c900000000000057d5000000000000a0d400000000000050da000000000000555d000000000000a056000000000000d0a6000000000000d455000000000000d052000000000000b8a900000000000050a9000000000000a0b4000000000000a6b600000000000050ad000000000000a055000000000000a4ab000000000000b0a5000000000000b05200000000000073b200000000000030690000000000003773000000000000a06a00000000000050ad000000000000554b010000000000604b00000000000070a5000000000000e45400000000000060d100000000000068e900000000000020d5000000000000a0da000000000000a66a010000000000d056000000000000e04a000000000000d4a9000000000000d0a200000000000050d100000000000052f200000000000020d5000000000000"); private static final String[] nStr1 = new String[] { 
/*    */       "", "正", "二", "三", "四", "五", "六", "七", "八", "九", 
/*    */       "十", "冬", "腊" }; private static SimpleDateFormat sdf; static { Gan = new String[] { "甲", "乙", "丙", "丁", "戊", "己", "庚", "辛", "壬", "癸" }; Zhi = new String[] { 
/*    */         "子", "丑", "寅", "卯", "辰", "巳", "午", "未", "申", "酉", 
/*    */         "戌", "亥" }; Animals = new String[] { 
/*    */         "鼠", "牛", "虎", "兔", "龙", "蛇", "马", "羊", "猴", "鸡", 
/* 12 */         "狗", "猪" }; sdf = new SimpleDateFormat("yyyy年M月d日 EEEEE"); } public static final String AnimalsYear(int paramInt) { return Animals[(paramInt - 4) % 12]; } public static final long[] calElement(int paramInt1, int paramInt2, int paramInt3) { long[] arrayOfLong = new long[7]; int i = 1900; Date date = (new GregorianCalendar(1900, 0, 31)).getTime(); long l2 = ((new GregorianCalendar(paramInt1, paramInt2 - 1, paramInt3)).getTime().getTime() - date.getTime()) / 86400000L; arrayOfLong[5] = 40L + l2; arrayOfLong[4] = 14L; paramInt2 = 0; for (paramInt1 = i; paramInt1 < 2100 && l2 > 0L; paramInt1++) { paramInt2 = lYearDays(paramInt1); l2 -= paramInt2; arrayOfLong[4] = arrayOfLong[4] + 12L; }  paramInt3 = paramInt1; long l1 = l2; if (l2 < 0L) { l1 = l2 + paramInt2; paramInt3 = paramInt1 - 1; arrayOfLong[4] = arrayOfLong[4] - 12L; }  arrayOfLong[0] = paramInt3; arrayOfLong[3] = (paramInt3 - 1864); i = leapMonth(paramInt3); arrayOfLong[6] = 0L; for (paramInt1 = 1; paramInt1 < 13 && l1 > 0L; paramInt1 = paramInt3) { if (i > 0 && paramInt1 == i + 1 && arrayOfLong[6] == 0L) { arrayOfLong[6] = 1L; paramInt3 = leapDays((int)arrayOfLong[0]); paramInt2 = paramInt1 - 1; paramInt1 = paramInt3; } else { paramInt3 = monthDays((int)arrayOfLong[0], paramInt1); paramInt2 = paramInt1; paramInt1 = paramInt3; }  if (arrayOfLong[6] == 1L && paramInt2 == i + 1) arrayOfLong[6] = 0L;  l1 -= paramInt1; if (arrayOfLong[6] == 0L) arrayOfLong[4] = arrayOfLong[4] + 1L;  paramInt3 = paramInt2 + 1; paramInt2 = paramInt1; }  paramInt3 = l1 cmp 0L; if (paramInt3 == 0 && i > 0 && paramInt1 == i + 1) if (arrayOfLong[6] == 1L) { arrayOfLong[6] = 0L; } else { arrayOfLong[6] = 1L; paramInt1--; arrayOfLong[4] = arrayOfLong[4] - 1L; }   if (paramInt3 < 0) { l1 += paramInt2; paramInt1--; arrayOfLong[4] = arrayOfLong[4] - 1L; }  arrayOfLong[1] = paramInt1; arrayOfLong[2] = l1 + 1L; return arrayOfLong; } public static final String cyclical(int paramInt) { return cyclicalm(paramInt - 1864); } private static final String cyclicalm(int paramInt) { return Gan[paramInt % 10] + Zhi[paramInt % 12]; } private static long[] $d2j$hex$417fea07$decode_J(String src) { byte[] d = $d2j$hex$417fea07$decode_B(src);
/* 13 */     ByteBuffer b = ByteBuffer.wrap(d);
/* 14 */     b.order(ByteOrder.LITTLE_ENDIAN);
/* 15 */     LongBuffer s = b.asLongBuffer();
/* 16 */     long[] data = new long[d.length / 8];
/* 17 */     s.get(data);
/* 18 */     return data; }
/*    */   public static final String getChinaDate(int paramInt) { if (paramInt == 10) return "初十";  if (paramInt == 20) return "二十";  if (paramInt == 30) return "三十";  int i = paramInt / 10; if (i == 0) { str = "初"; } else { str = ""; }  if (i == 1) str = "十";  if (i == 2) str = "廿";  if (i == 3) str = "三";  switch (paramInt % 10) { default: return str;case 9: str = str.concat("九");case 8: str = str.concat("八");case 7: str = str.concat("七");case 6: str = str.concat("六");case 5: str = str.concat("五");case 4: str = str.concat("四");case 3: str = str.concat("三");case 2: str = str.concat("二");case 1: break; }  String str = str.concat("一"); }
/*    */   public static String getCurrentLunarDate() { Calendar calendar = Calendar.getInstance(Locale.SIMPLIFIED_CHINESE); int i = calendar.get(1); long[] arrayOfLong = calElement(i, calendar.get(2) + 1, calendar.get(5)); StringBuffer stringBuffer = new StringBuffer(); stringBuffer.append(sdf.format(calendar.getTime())); stringBuffer.append(" 农历"); stringBuffer.append(cyclical(i)); stringBuffer.append('('); stringBuffer.append(AnimalsYear(i)); stringBuffer.append(")年"); stringBuffer.append(nStr1[(int)arrayOfLong[1]]); stringBuffer.append("月"); stringBuffer.append(getChinaDate((int)arrayOfLong[2])); return stringBuffer.toString(); }
/*    */   public static ArrayList<String> getLunarDays(int paramInt) { ArrayList<String> arrayList = new ArrayList(); for (byte b = 1; b <= paramInt; b++) arrayList.add(getChinaDate(b));  return arrayList; }
/* 22 */   public static String getLunarYearText(int paramInt) { StringBuilder stringBuilder = new StringBuilder(); String[] arrayOfString = Gan; paramInt -= 4; return stringBuilder.append(arrayOfString[paramInt % 10]).append(Zhi[paramInt % 12]).append("年").toString(); } public static ArrayList<String> getMonths(int paramInt) { ArrayList<String> arrayList = new ArrayList(); byte b = 1; while (true) { String[] arrayOfString = nStr1; if (b < arrayOfString.length) { arrayList.add(arrayOfString[b] + "月"); b++; continue; }  if (leapMonth(paramInt) != 0) arrayList.add(leapMonth(paramInt), "闰" + arrayOfString[leapMonth(paramInt)] + "月");  return arrayList; }  } public static ArrayList<String> getYears(int paramInt1, int paramInt2) { ArrayList<String> arrayList = new ArrayList(); while (paramInt1 < paramInt2) { arrayList.add(String.format("%s(%d)", new Object[] { getLunarYearText(paramInt1), Integer.valueOf(paramInt1) })); paramInt1++; }  return arrayList; } private static final int lYearDays(int paramInt) { int j = 348; int i = 32768; while (i > 8) { int k = j; if ((lunarInfo[paramInt - 1900] & i) != 0L) k = j + 1;  i >>= 1; j = k; }  return j + leapDays(paramInt); } public static final int leapDays(int paramInt) { return (leapMonth(paramInt) != 0) ? (((lunarInfo[paramInt - 1900] & 0x10000L) != 0L) ? 30 : 29) : 0; } public static final int leapMonth(int paramInt) { return (int)(lunarInfo[paramInt - 1900] & 0xFL); } public static final int monthDays(int paramInt1, int paramInt2) { long l = lunarInfo[paramInt1 - 1900]; return (((65536 >> paramInt2) & l) == 0L) ? 29 : 30; } public static String oneDay(int paramInt1, int paramInt2, int paramInt3) { long[] arrayOfLong = calElement(paramInt1, paramInt2, paramInt3); StringBuffer stringBuffer = new StringBuffer(" 农历"); stringBuffer.append(cyclical(paramInt1)); stringBuffer.append('('); stringBuffer.append(AnimalsYear(paramInt1)); stringBuffer.append(")年"); stringBuffer.append(nStr1[(int)arrayOfLong[1]]); stringBuffer.append("月"); stringBuffer.append(getChinaDate((int)arrayOfLong[2])); return stringBuffer.toString(); } private static int[] $d2j$hex$417fea07$decode_I(String src) { byte[] d = $d2j$hex$417fea07$decode_B(src);
/* 23 */     ByteBuffer b = ByteBuffer.wrap(d);
/* 24 */     b.order(ByteOrder.LITTLE_ENDIAN);
/* 25 */     IntBuffer s = b.asIntBuffer();
/* 26 */     int[] data = new int[d.length / 4];
/* 27 */     s.get(data);
/* 28 */     return data; }
/*    */ 
/*    */   
/*    */   private static short[] $d2j$hex$417fea07$decode_S(String src) {
/* 32 */     byte[] d = $d2j$hex$417fea07$decode_B(src);
/* 33 */     ByteBuffer b = ByteBuffer.wrap(d);
/* 34 */     b.order(ByteOrder.LITTLE_ENDIAN);
/* 35 */     ShortBuffer s = b.asShortBuffer();
/* 36 */     short[] data = new short[d.length / 2];
/* 37 */     s.get(data);
/* 38 */     return data;
/*    */   }
/*    */   
/*    */   private static byte[] $d2j$hex$417fea07$decode_B(String src) {
/* 42 */     char[] d = src.toCharArray();
/* 43 */     byte[] ret = new byte[src.length() / 2];
/* 44 */     for (int i = 0; i < ret.length; i++) {
/* 45 */       int hh, ll; char h = d[2 * i];
/* 46 */       char l = d[2 * i + 1];
/*    */       
/* 48 */       if (h >= '0' && h <= '9') {
/* 49 */         hh = h - 48;
/* 50 */       } else if (h >= 'a' && h <= 'f') {
/* 51 */         hh = h - 97 + 10;
/* 52 */       } else if (h >= 'A' && h <= 'F') {
/* 53 */         hh = h - 65 + 10;
/*    */       } else {
/* 55 */         throw new RuntimeException();
/*    */       } 
/*    */       
/* 58 */       if (l >= '0' && l <= '9') {
/* 59 */         ll = l - 48;
/* 60 */       } else if (l >= 'a' && l <= 'f') {
/* 61 */         ll = l - 97 + 10;
/* 62 */       } else if (l >= 'A' && l <= 'F') {
/* 63 */         ll = l - 65 + 10;
/*    */       } else {
/* 65 */         throw new RuntimeException();
/*    */       } 
/* 67 */       ret[i] = (byte)(hh << 4 | ll);
/*    */     } 
/* 69 */     return ret;
/*    */   } }


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bigkoo\pickervie\\utils\ChinaDate.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */