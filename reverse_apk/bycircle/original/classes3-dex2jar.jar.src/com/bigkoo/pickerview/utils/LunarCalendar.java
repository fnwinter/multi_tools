/*    */ package com.bigkoo.pickerview.utils;
/*    */ public class LunarCalendar { private static final int[] DAYS_BEFORE_MONTH = new int[] { 
/*    */       0, 31, 59, 90, 120, 151, 181, 212, 243, 273, 
/*    */       304, 334, 365 }; private static final int[] LUNAR_INFO = $d2j$hex$1cb3d087$decode_I("bfb6840053ae040048570a00bd26550050260d0044950d00b9aa46004d6a050042ad0900b6ae24004aae0400be4d6a00524d0a0046250d00ba525d004e540b00436a0d00376d29004b5b0900c19b740054970400484b0a00bc255b0050a5060045d40600b8da4a004db6020042570900b79724004a9704003e4b6600514a0d0046a50e00bad456004ead050044b60200383739004b2e0900bf967c0053950c00484a0d003ba56d004f550b00456a0500b9ad4a004d5d0200422d0900b6952c004a950a00bd4a7b0051ca060046550b00bb5a55004eda0400435b0a00b82b35004c2b05003f958a0052950e0048aa06003cd56a004fb50a0045b6040039574a004d570a004226050035933e0049950d00beaa7500516a0500466d0900bbae54004fad0400434d0a00b7264d004b250d00bf528d0052540b00476a0b003c6d6900505b0900459b0400b94b4a004d4b0a00c225ab0054a5060049d406003dda6a0051b60a0046570900bb9754004f970400444b060037a536004aa50e00bfb2860053ac050047b60a00bc365900502e090045960c00b84a4d004c4a0d0041a50d00b6aa2500496a0500bdad7a00525d0200472d0900ba955c004e950a00434a0b0037554b004ad50a00bf5a950053ba0400485b0a00bc2b6500502b050045930a00b94a47004caa060041d50a00b6da24004ab604003d576a00514e0a0046260d003a935e004d530d0043aa050037b536004b6d0900bfaeb40053ad0400484d0a00bc256d004f250d0044520d0038aa5d004c5a0b00416d0500b6ad24004a9b0400be4b7a00514b0a0046a50a00ba525b004ed2060042da0a00375b35004b370900c197840053970400484b06003ca566004fa50e0044aa060038b64a004cae0a00422e090035973c0049960c00bd4a7d00514a0d0045a50d00baaa55004e6a0500436d0a00b72e45004b2d0500bf958a0053950a00474a0b003b556b004fd50a00455a0500385d4a004c5b0a00422b0500b6933a0049930600bd29770051aa060046d50a00bada54004eb6040043570a00382745004a260d003e938e0052520d0047aa0d003bb566004f6d050045ae0400b94e4a004c4d0a0041150d00b5922d00"); public static final int MAX_YEAR = 2099; public static final int MIN_YEAR = 1900; private static int[] lunar_month_days; private static int[] solar_1_1 = $d2j$hex$1cb3d087$decode_I("5f0700004cc00e003fc20e0035c40e0049c60e003ec80e0051ca0e0046cc0e003ace0e004dd00e0042d20e0036d40e004ad60e003fd80e0053da0e0048dc0e003dde0e0050e00e0044e20e0039e40e004de60e0042e80e0036ea0e004aec0e003eee0e0052f00e0046f20e003af40e004ef60e0043f80e0037fa0e004bfc0e0041fe0e0054000f0048020f003c040f0050060f0045080f00380a0f004d0c0f00420e0f0037100f004a120f003e140f0051160f0046180f003a1a0f004e1c0f00441e0f0038200f004b220f003f240f0053260f0048280f003b2a0f004f2c0f00452e0f0039300f004d320f0042340f0036360f004a380f003d3a0f00513c0f00463e0f003b400f004e420f0043440f0038460f004c480f003f4a0f00524c0f00484e0f003c500f004f520f0045540f0039560f004d580f00425a0f00355c0f00495e0f003e600f0051620f0046640f003b660f004f680f00436a0f00376c0f004b6e0f003f700f0052720f0047740f003c760f0050780f00457a0f00397c0f004d7e0f0042800f0054820f0049840f003d860f0051880f00468a0f003b8c0f004f8e0f0044900f0037920f004a940f003f960f0053980f00479a0f003c9c0f00509e0f0045a00f0038a20f004ca40f0041a60f0036a80f0049aa0f003dac0f0052ae0f0047b00f003ab20f004eb40f0043b60f0037b80f004aba0f003fbc0f0053be0f0048c00f003cc20f0050c40f0045c60f0039c80f004cca0f0041cc0f0036ce0f004ad00f003dd20f0051d40f0046d60f003ad80f004dda0f0043dc0f0037de0f004be00f003fe20f0053e40f0048e60f003ce80f004fea0f0044ec0f0038ee0f004cf00f0041f20f0036f40f004af60f003ef80f0051fa0f0046fc0f003afe0f004e00100042021000370410004b06100041081000530a1000480c10003c0e10004f10100044121000381410004c16100042181000351a1000491c10003d1e100051201000452210003a2410004e26100043281000372a10004b2c10003f2e100053301000473210003b3410004f36100045381000383a10004c3c1000423e100036401000494210003d44100051461000464810003a4a10004e4c1000434e1000385010004a5210003e54100052561000475810003b5a10004f5c1000455e1000396010004c6210004164100035661000496810003d6a1000516c1000476e10003c7010004f72100044741000387610004c7810003f7a1000537c1000487e1000");
/*    */   static {
/*    */     lunar_month_days = $d2j$hex$1cb3d087$decode_I("5f07000094160000aa160000d54a0000b60a0000b7c40000ae040000560a00002ab500002a1d0000540d0000aa7500006a1500006d0901005c090000ae1400004daa00004c1a00002a1b0000558d0000d40a00005a1300005d4900005c0900009bd400009a1400004a1a0000a5ba0000a8160000d41a0000da520000b612000037e900002e090000961400004bb600004a0d0000a80d0000b59500006c050000ae1200002f4900002e09000096cc0000941a00004a1d0000a9ad00005a0b00006c0500006e7200005c1200002df900002a190000941a00004adb0000aa160000d40a00005b950000ba0400005a1200002b5900002a15000095f60000940d0000aa160000b5aa0000b4090000b6140000576a0000560a00002a1501002a1d0000540d0000aad500006a1500006c090000ae940000ae1400004c0a0000267d00002a1b000055eb0000d40a0000da1200005da900005a0900009a1400004d9a00004a1a0000a51a0100a8160000d4160000dad20000b61200003609000097940000961400004b5601004a0d0000a80d0000b4d500006c150000ae1200002fa900002e090000960c00004a6d00004a1d0000650d0100580b00006c1500006db200005c1200002c190000959a0000941a00004a1b0000554b0000d40a00005bf50000ba0400005a1200002bb900002a15000094160000aa960000aa150000b52a010074090000b614000057ca0000560a000026150000958e0000540d0000aa150000b54900006c090000aed400009c1400004c1a000026bd0000a61a0000540b00006a6d0000da1200005d6901005a0900009a1400004bda00004a1a0000a41a000054bb0000b4160000da0a00005b4900003609000097f40000961400004a150000a5b60000a40d0000b4150000b66a00006e1200002f0901002e090000960c00004acd00004a1d0000640d00006c9500005c1500005c1200002e7900002c19000095fa0000941a00004a1b000055ab0000d40a0000da1400005d8a00005a0a00002b1501002a15000094160000aad60000aa150000b40a0000ba940000b6140000560a000027750000260d000053ee0000540d0000aa150000b5a900006c090000ae1400004e8a00004c1a0000261d0100a41a0000541b00006acd0000da0a00005c0900009d9400009a1400002a1a0000255b0000a41a000052fb0000b4160000ba0a00005ba9000036090000961400004b9a00004a150000a5360100a40d0000ac150000");
/*    */   }
/*    */   private static int daysInLunarMonth(int paramInt1, int paramInt2) {
/*    */     return ((LUNAR_INFO[paramInt1 - 1900] & 1048576 >> paramInt2) == 0) ? 29 : 30;
/*    */   }
/*    */   
/* 12 */   private static long[] $d2j$hex$1cb3d087$decode_J(String src) { byte[] d = $d2j$hex$1cb3d087$decode_B(src);
/* 13 */     ByteBuffer b = ByteBuffer.wrap(d);
/* 14 */     b.order(ByteOrder.LITTLE_ENDIAN);
/* 15 */     LongBuffer s = b.asLongBuffer();
/* 16 */     long[] data = new long[d.length / 8];
/* 17 */     s.get(data);
/* 18 */     return data; }
/*    */   private static int daysInLunarYear(int paramInt) { int i; if (leapMonth(paramInt) != 0) { i = 377; } else { i = 348; }  int j = LUNAR_INFO[paramInt - 1900]; paramInt = 524288; while (paramInt > 7) { int k = i; if ((j & 0xFFF80 & paramInt) != 0) k = i + 1;  paramInt >>= 1; i = k; }  return i; }
/*    */   public static final int daysInMonth(int paramInt1, int paramInt2) { return daysInMonth(paramInt1, paramInt2, false); }
/*    */   public static final int daysInMonth(int paramInt1, int paramInt2, boolean paramBoolean) { byte b; int i = leapMonth(paramInt1); if (i != 0 && paramInt2 > i) { b = 1; } else { b = 0; }  return !paramBoolean ? daysInLunarMonth(paramInt1, paramInt2 + b) : ((i != 0 && i == paramInt2) ? daysInLunarMonth(paramInt1, paramInt2 + 1) : 0); }
/*    */   private static int getBitInt(int paramInt1, int paramInt2, int paramInt3) { return (paramInt1 & (1 << paramInt2) - 1 << paramInt3) >> paramInt3; } public static int leapMonth(int paramInt) { return (LUNAR_INFO[paramInt - 1900] & 0xF00000) >> 20; } public static final int[] lunarToSolar(int paramInt1, int paramInt2, int paramInt3, boolean paramBoolean) { // Byte code:
/*    */     //   0: iload_0
/*    */     //   1: sipush #1900
/*    */     //   4: if_icmplt -> 472
/*    */     //   7: iload_0
/*    */     //   8: sipush #2099
/*    */     //   11: if_icmpgt -> 472
/*    */     //   14: iload_1
/*    */     //   15: iconst_1
/*    */     //   16: if_icmplt -> 472
/*    */     //   19: iload_1
/*    */     //   20: bipush #12
/*    */     //   22: if_icmpgt -> 472
/*    */     //   25: iload_2
/*    */     //   26: iconst_1
/*    */     //   27: if_icmplt -> 472
/*    */     //   30: iload_2
/*    */     //   31: bipush #30
/*    */     //   33: if_icmpgt -> 472
/*    */     //   36: getstatic com/bigkoo/pickerview/utils/LunarCalendar.LUNAR_INFO : [I
/*    */     //   39: astore #8
/*    */     //   41: iload_0
/*    */     //   42: sipush #1900
/*    */     //   45: isub
/*    */     //   46: istore #6
/*    */     //   48: aload #8
/*    */     //   50: iload #6
/*    */     //   52: iaload
/*    */     //   53: istore #7
/*    */     //   55: iload #7
/*    */     //   57: bipush #31
/*    */     //   59: iand
/*    */     //   60: istore #5
/*    */     //   62: iload #5
/*    */     //   64: iconst_1
/*    */     //   65: isub
/*    */     //   66: istore #4
/*    */     //   68: iload #7
/*    */     //   70: bipush #96
/*    */     //   72: iand
/*    */     //   73: iconst_5
/*    */     //   74: ishr
/*    */     //   75: iconst_2
/*    */     //   76: if_icmpne -> 86
/*    */     //   79: iload #5
/*    */     //   81: bipush #30
/*    */     //   83: iadd
/*    */     //   84: istore #4
/*    */     //   86: iconst_1
/*    */     //   87: istore #5
/*    */     //   89: iload #5
/*    */     //   91: iload_1
/*    */     //   92: if_icmpge -> 127
/*    */     //   95: ldc 524288
/*    */     //   97: iload #5
/*    */     //   99: iconst_1
/*    */     //   100: isub
/*    */     //   101: ishr
/*    */     //   102: getstatic com/bigkoo/pickerview/utils/LunarCalendar.LUNAR_INFO : [I
/*    */     //   105: iload #6
/*    */     //   107: iaload
/*    */     //   108: iand
/*    */     //   109: ifne -> 118
/*    */     //   112: iinc #4, 29
/*    */     //   115: goto -> 121
/*    */     //   118: iinc #4, 30
/*    */     //   121: iinc #5, 1
/*    */     //   124: goto -> 89
/*    */     //   127: iload #4
/*    */     //   129: iload_2
/*    */     //   130: iadd
/*    */     //   131: istore #4
/*    */     //   133: getstatic com/bigkoo/pickerview/utils/LunarCalendar.LUNAR_INFO : [I
/*    */     //   136: iload #6
/*    */     //   138: iaload
/*    */     //   139: istore #5
/*    */     //   141: ldc 15728640
/*    */     //   143: iload #5
/*    */     //   145: iand
/*    */     //   146: bipush #20
/*    */     //   148: ishr
/*    */     //   149: istore #6
/*    */     //   151: iload #4
/*    */     //   153: istore_2
/*    */     //   154: iload #6
/*    */     //   156: ifeq -> 208
/*    */     //   159: iload_1
/*    */     //   160: iload #6
/*    */     //   162: if_icmpgt -> 181
/*    */     //   165: iload #4
/*    */     //   167: istore_2
/*    */     //   168: iload_1
/*    */     //   169: iload #6
/*    */     //   171: if_icmpne -> 208
/*    */     //   174: iload #4
/*    */     //   176: istore_2
/*    */     //   177: iload_3
/*    */     //   178: ifeq -> 208
/*    */     //   181: ldc 524288
/*    */     //   183: iload_1
/*    */     //   184: iconst_1
/*    */     //   185: isub
/*    */     //   186: ishr
/*    */     //   187: iload #5
/*    */     //   189: iand
/*    */     //   190: ifne -> 202
/*    */     //   193: iload #4
/*    */     //   195: bipush #29
/*    */     //   197: iadd
/*    */     //   198: istore_2
/*    */     //   199: goto -> 208
/*    */     //   202: iload #4
/*    */     //   204: bipush #30
/*    */     //   206: iadd
/*    */     //   207: istore_2
/*    */     //   208: iload_2
/*    */     //   209: sipush #366
/*    */     //   212: if_icmpgt -> 238
/*    */     //   215: iload_2
/*    */     //   216: istore_1
/*    */     //   217: iload_0
/*    */     //   218: istore #4
/*    */     //   220: iload_0
/*    */     //   221: iconst_4
/*    */     //   222: irem
/*    */     //   223: ifeq -> 266
/*    */     //   226: iload_2
/*    */     //   227: istore_1
/*    */     //   228: iload_0
/*    */     //   229: istore #4
/*    */     //   231: iload_2
/*    */     //   232: sipush #365
/*    */     //   235: if_icmple -> 266
/*    */     //   238: iload_0
/*    */     //   239: iconst_1
/*    */     //   240: iadd
/*    */     //   241: istore #4
/*    */     //   243: iload #4
/*    */     //   245: iconst_4
/*    */     //   246: irem
/*    */     //   247: iconst_1
/*    */     //   248: if_icmpne -> 260
/*    */     //   251: iload_2
/*    */     //   252: sipush #366
/*    */     //   255: isub
/*    */     //   256: istore_1
/*    */     //   257: goto -> 266
/*    */     //   260: iload_2
/*    */     //   261: sipush #365
/*    */     //   264: isub
/*    */     //   265: istore_1
/*    */     //   266: iconst_3
/*    */     //   267: newarray int
/*    */     //   269: astore #9
/*    */     //   271: iconst_1
/*    */     //   272: istore_0
/*    */     //   273: iload_0
/*    */     //   274: bipush #13
/*    */     //   276: if_icmpge -> 463
/*    */     //   279: getstatic com/bigkoo/pickerview/utils/LunarCalendar.DAYS_BEFORE_MONTH : [I
/*    */     //   282: astore #8
/*    */     //   284: aload #8
/*    */     //   286: iload_0
/*    */     //   287: iaload
/*    */     //   288: istore #5
/*    */     //   290: iload #4
/*    */     //   292: iconst_4
/*    */     //   293: irem
/*    */     //   294: istore #6
/*    */     //   296: iload #5
/*    */     //   298: istore_2
/*    */     //   299: iload #6
/*    */     //   301: ifne -> 317
/*    */     //   304: iload #5
/*    */     //   306: istore_2
/*    */     //   307: iload_0
/*    */     //   308: iconst_2
/*    */     //   309: if_icmple -> 317
/*    */     //   312: iload #5
/*    */     //   314: iconst_1
/*    */     //   315: iadd
/*    */     //   316: istore_2
/*    */     //   317: iload #6
/*    */     //   319: ifne -> 350
/*    */     //   322: iload_0
/*    */     //   323: iconst_2
/*    */     //   324: if_icmpne -> 350
/*    */     //   327: iload_2
/*    */     //   328: iconst_1
/*    */     //   329: iadd
/*    */     //   330: iload_1
/*    */     //   331: if_icmpne -> 350
/*    */     //   334: aload #9
/*    */     //   336: iconst_1
/*    */     //   337: iload_0
/*    */     //   338: iastore
/*    */     //   339: aload #9
/*    */     //   341: iconst_2
/*    */     //   342: iload_1
/*    */     //   343: bipush #31
/*    */     //   345: isub
/*    */     //   346: iastore
/*    */     //   347: goto -> 463
/*    */     //   350: iload_2
/*    */     //   351: iload_1
/*    */     //   352: if_icmplt -> 457
/*    */     //   355: aload #9
/*    */     //   357: iconst_1
/*    */     //   358: iload_0
/*    */     //   359: iastore
/*    */     //   360: aload #8
/*    */     //   362: iload_0
/*    */     //   363: iconst_1
/*    */     //   364: isub
/*    */     //   365: iaload
/*    */     //   366: istore #5
/*    */     //   368: iload #6
/*    */     //   370: ifne -> 386
/*    */     //   373: iload_0
/*    */     //   374: iconst_2
/*    */     //   375: if_icmple -> 386
/*    */     //   378: iload #5
/*    */     //   380: iconst_1
/*    */     //   381: iadd
/*    */     //   382: istore_2
/*    */     //   383: goto -> 389
/*    */     //   386: iload #5
/*    */     //   388: istore_2
/*    */     //   389: iload_1
/*    */     //   390: iload_2
/*    */     //   391: if_icmple -> 404
/*    */     //   394: aload #9
/*    */     //   396: iconst_2
/*    */     //   397: iload_1
/*    */     //   398: iload_2
/*    */     //   399: isub
/*    */     //   400: iastore
/*    */     //   401: goto -> 463
/*    */     //   404: iload_1
/*    */     //   405: iload_2
/*    */     //   406: if_icmpne -> 449
/*    */     //   409: iload #6
/*    */     //   411: ifne -> 435
/*    */     //   414: iload_0
/*    */     //   415: iconst_2
/*    */     //   416: if_icmpne -> 435
/*    */     //   419: aload #9
/*    */     //   421: iconst_2
/*    */     //   422: aload #8
/*    */     //   424: iload_0
/*    */     //   425: iaload
/*    */     //   426: iload #5
/*    */     //   428: isub
/*    */     //   429: iconst_1
/*    */     //   430: iadd
/*    */     //   431: iastore
/*    */     //   432: goto -> 463
/*    */     //   435: aload #9
/*    */     //   437: iconst_2
/*    */     //   438: aload #8
/*    */     //   440: iload_0
/*    */     //   441: iaload
/*    */     //   442: iload #5
/*    */     //   444: isub
/*    */     //   445: iastore
/*    */     //   446: goto -> 463
/*    */     //   449: aload #9
/*    */     //   451: iconst_2
/*    */     //   452: iload_1
/*    */     //   453: iastore
/*    */     //   454: goto -> 463
/*    */     //   457: iinc #0, 1
/*    */     //   460: goto -> 273
/*    */     //   463: aload #9
/*    */     //   465: iconst_0
/*    */     //   466: iload #4
/*    */     //   468: iastore
/*    */     //   469: aload #9
/*    */     //   471: areturn
/*    */     //   472: new java/lang/IllegalArgumentException
/*    */     //   475: dup
/*    */     //   476: ldc 'Illegal lunar date, must be like that:\\n\\tyear : 1900~2099\\n\\tmonth : 1~12\\n\\tday : 1~30'
/*    */     //   478: invokespecial <init> : (Ljava/lang/String;)V
/* 22 */     //   481: athrow } private static long solarToInt(int paramInt1, int paramInt2, int paramInt3) { paramInt2 = (paramInt2 + 9) % 12; paramInt1 -= paramInt2 / 10; return (paramInt1 * 365 + paramInt1 / 4 - paramInt1 / 100 + paramInt1 / 400 + (paramInt2 * 306 + 5) / 10 + paramInt3 - 1); } public static final int[] solarToLunar(int paramInt1, int paramInt2, int paramInt3) { int[] arrayOfInt2 = new int[4]; int[] arrayOfInt1 = solar_1_1; boolean bool = false; int j = paramInt1 - arrayOfInt1[0]; int i = j; if (arrayOfInt1[j] > (paramInt1 << 9 | paramInt2 << 5 | paramInt3)) i = j - 1;  int m = arrayOfInt1[i]; int k = getBitInt(m, 12, 9); j = getBitInt(m, 4, 5); m = getBitInt(m, 5, 0); long l2 = solarToInt(paramInt1, paramInt2, paramInt3); long l1 = solarToInt(k, j, m); m = lunar_month_days[i]; j = getBitInt(m, 4, 13); k = solar_1_1[0]; l1 = l2 - l1 + 1L; paramInt2 = 0; paramInt1 = 1; while (paramInt2 < 13) { if (getBitInt(m, 1, 12 - paramInt2) == 1) { paramInt3 = 30; } else { paramInt3 = 29; }  l2 = paramInt3; if (l1 > l2) { paramInt1++; l1 -= l2; paramInt2++; }  }  paramInt3 = (int)l1; arrayOfInt2[0] = i + k; arrayOfInt2[1] = paramInt1; paramInt2 = bool; if (j != 0) { paramInt2 = bool; if (paramInt1 > j) { arrayOfInt2[1] = paramInt1 - 1; paramInt2 = bool; if (paramInt1 == j + 1) paramInt2 = 1;  }  }  arrayOfInt2[2] = paramInt3; arrayOfInt2[3] = paramInt2; return arrayOfInt2; } @Deprecated public static final int[] solarToLunarDeprecated(int paramInt1, int paramInt2, int paramInt3) { int i = 1900; boolean bool2 = false; Date date = (new GregorianCalendar(1900, 0, 31)).getTime(); int k = (int)(((new GregorianCalendar(paramInt1, paramInt2 - 1, paramInt3)).getTime().getTime() - date.getTime()) / 86400000L); int n = 0; while (i <= 2099 && k > 0) { n = daysInLunarYear(i); k -= n; i++; }  int j = k; int m = i; if (k < 0) { j = k + n; m = i - 1; }  int i1 = leapMonth(m); n = 0; k = 1; i = j; while (k <= 13 && i > 0) { n = daysInLunarMonth(m, k); i -= n; k++; }  boolean bool1 = bool2; j = k; if (i1 != 0) { bool1 = bool2; j = k; if (k > i1) { Log.i("----------->", paramInt1 + "-" + paramInt2 + "-" + paramInt3 + "====>" + --k + "-" + i1); bool1 = bool2; j = k; if (k == i1) { bool1 = true; j = k; }  }  }  paramInt2 = i; paramInt1 = j; if (i < 0) { paramInt2 = i + n; paramInt1 = j - 1; }  return new int[] { m, paramInt1, paramInt2 + 1, bool1 }; } private static int[] $d2j$hex$1cb3d087$decode_I(String src) { byte[] d = $d2j$hex$1cb3d087$decode_B(src);
/* 23 */     ByteBuffer b = ByteBuffer.wrap(d);
/* 24 */     b.order(ByteOrder.LITTLE_ENDIAN);
/* 25 */     IntBuffer s = b.asIntBuffer();
/* 26 */     int[] data = new int[d.length / 4];
/* 27 */     s.get(data);
/* 28 */     return data; }
/*    */ 
/*    */   
/*    */   private static short[] $d2j$hex$1cb3d087$decode_S(String src) {
/* 32 */     byte[] d = $d2j$hex$1cb3d087$decode_B(src);
/* 33 */     ByteBuffer b = ByteBuffer.wrap(d);
/* 34 */     b.order(ByteOrder.LITTLE_ENDIAN);
/* 35 */     ShortBuffer s = b.asShortBuffer();
/* 36 */     short[] data = new short[d.length / 2];
/* 37 */     s.get(data);
/* 38 */     return data;
/*    */   }
/*    */   
/*    */   private static byte[] $d2j$hex$1cb3d087$decode_B(String src) {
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


/* Location:              C:\Users\fnwin\Desktop\dev\bycircle\original\classes3-dex2jar.jar!\com\bigkoo\pickervie\\utils\LunarCalendar.class
 * Java compiler version: 8 (52.0)
 * JD-Core Version:       1.1.3
 */