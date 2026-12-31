package com.gamebot.sdk.core;

/* JADX INFO: loaded from: classes.dex */
@android.annotation.SuppressLint({"UnsafeDynamicallyLoadedCode"})
public class CoreService {
    public static final java.lang.String CLASS_NAME = "com.gamebot.sdk.core.CoreService";
    private static java.lang.String _key;
    private static int _pid;
    private static int _port;
    private static java.lang.String _secret;
    private static java.lang.String _token;
    private static java.net.ServerSocket mServer;

    private void createSocket(final int i) {
        android.os.Looper.prepare();
        new android.os.Handler(android.os.Looper.myLooper()).post(new java.lang.Runnable() { // from class: 㵑.Ⲩ
            @Override // java.lang.Runnable
            public final void run() {
                this.f11069.lambda$createSocket$0(i);
            }
        });
        android.os.Looper.loop();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public /* synthetic */ void lambda$createSocket$0(int i) {
        try {
            mServer = new java.net.ServerSocket(i);
            while (true) {
                java.net.Socket socketAccept = mServer.accept();
                java.io.BufferedReader bufferedReader = new java.io.BufferedReader(new java.io.InputStreamReader(socketAccept.getInputStream()));
                java.io.BufferedWriter bufferedWriter = new java.io.BufferedWriter(new java.io.OutputStreamWriter(socketAccept.getOutputStream()));
                java.lang.StringBuilder sb = new java.lang.StringBuilder();
                char[] cArr = new char[1024];
                while (true) {
                    int i2 = bufferedReader.read(cArr);
                    if (i2 >= 0) {
                        sb.append(cArr, 0, i2);
                        if (sb.indexOf("--end--") >= 0) {
                            java.lang.String string = sb.toString();
                            bufferedWriter.write(processRequest(string.substring(0, string.indexOf("--end--"))) + "--end--");
                            bufferedWriter.flush();
                            sb.setLength(0);
                        }
                    }
                }
                bufferedWriter.close();
                bufferedReader.close();
                socketAccept.close();
            }
        } catch (java.io.IOException e) {
            e.printStackTrace();
        }
    }

    public static void main(java.lang.String[] strArr) {
        java.lang.String str = strArr[0];
        _key = strArr[1];
        _secret = strArr[2];
        _token = strArr[3];
        _pid = java.lang.Integer.parseInt(strArr[4]);
        _port = java.lang.Integer.parseInt(strArr[5]);
        try {
            java.lang.System.load(str);
            new com.gamebot.sdk.core.CoreService().createSocket(_port);
        } catch (java.lang.Throwable th) {
            th.printStackTrace();
            java.lang.System.exit(0);
        }
    }

    private java.lang.String processRequest(java.lang.String str) {
        java.lang.Object c2762;
        java.lang.Object c2761;
        p061.C1426 c1426 = (p061.C1426) p086.C1742.m7105(str, p061.C1426.class);
        if (c1426 != null) {
            try {
                int iM6321 = c1426.m6321();
                if (iM6321 != 18) {
                    if (iM6321 == 202) {
                        p061.C1425 c1425 = (p061.C1425) p086.C1742.m7105(str, p061.C1425.class);
                        c2762 = new p144.C2759("success", p080.C1714.m6998(c1425.m6320(), c1425.m6319()));
                    } else if (iM6321 == 301) {
                        c2762 = new p144.C2761("success", p080.C1720.m7022());
                    } else if (iM6321 == 110) {
                        p061.C1419 c1419 = (p061.C1419) p086.C1742.m7105(str, p061.C1419.class);
                        p080.C1715.m7018(c1419.m6294(), c1419.m6297(), c1419.m6296(), c1419.m6295());
                        c2761 = new p144.C2762("success");
                    } else if (iM6321 != 111) {
                        switch (iM6321) {
                            case 1:
                                com.gamebot.sdk.core.ScreenService.m2571();
                                c2761 = new p144.C2762("success");
                                break;
                            case 2:
                                com.gamebot.sdk.core.ScreenService.m2566();
                                c2761 = new p144.C2762("success");
                                break;
                            case 3:
                                p061.C1424 c1424 = (p061.C1424) p086.C1742.m7105(str, p061.C1424.class);
                                c2762 = new p144.C2759("success", com.gamebot.sdk.core.ScreenService.m2561(c1424.m6317(), c1424.m6318(), c1424.m6315(), c1424.m6316()));
                                break;
                            case 4:
                                p061.C1423 c1423 = (p061.C1423) p086.C1742.m7105(str, p061.C1423.class);
                                c2762 = new p144.C2759("success", com.gamebot.sdk.core.ScreenService.m2559(c1423.m6313(), c1423.m6314()));
                                break;
                            case 5:
                                p061.C1429 c1429 = (p061.C1429) p086.C1742.m7105(str, p061.C1429.class);
                                c2762 = new p144.C2760("success", com.gamebot.sdk.core.ScreenService.m2557(c1429.m6338(), c1429.m6336(), c1429.m6339(), c1429.m6337(), c1429.m6334(), c1429.m6335()));
                                break;
                            case 6:
                                p061.C1428 c1428 = (p061.C1428) p086.C1742.m7105(str, p061.C1428.class);
                                c2762 = new p144.C2764("success", com.gamebot.sdk.core.ScreenService.m2564(c1428.m6330(), c1428.m6326(), c1428.m6331(), c1428.m6327(), c1428.m6328(), c1428.m6332(), c1428.m6329(), c1428.m6333()));
                                break;
                            case 7:
                                p061.C1420 c1420 = (p061.C1420) p086.C1742.m7105(str, p061.C1420.class);
                                c2762 = new p144.C2761("success", com.gamebot.sdk.core.ScreenService.m2560(c1420.m6304(), c1420.m6302(), c1420.m6301(), c1420.m6298(), c1420.m6299(), c1420.m6303(), c1420.m6300()));
                                break;
                            case 8:
                                p061.C1433 c1433 = (p061.C1433) p086.C1742.m7105(str, p061.C1433.class);
                                c2762 = new p144.C2759("success", com.gamebot.sdk.core.ScreenService.m2570(c1433.m6349(), c1433.m6345(), c1433.m6350(), c1433.m6346(), c1433.m6352(), c1433.m6347(), c1433.m6351(), c1433.m6348()));
                                break;
                            case 9:
                                p061.C1428 c14210 = (p061.C1428) p086.C1742.m7105(str, p061.C1428.class);
                                c2762 = new p144.C2763("success", com.gamebot.sdk.core.ScreenService.m2558(c14210.m6330(), c14210.m6326(), c14210.m6331(), c14210.m6327(), c14210.m6328(), c14210.m6332(), c14210.m6329(), c14210.m6333()));
                                break;
                            case 10:
                                p061.C1432 c1432 = (p061.C1432) p086.C1742.m7105(str, p061.C1432.class);
                                com.gamebot.sdk.core.ScreenService.m2572(c1432.m6343(), c1432.m6344());
                                c2761 = new p144.C2762("success");
                                break;
                            case 11:
                                p061.C1417 c1417 = (p061.C1417) p086.C1742.m7105(str, p061.C1417.class);
                                byte[] bArrDecode = android.util.Base64.decode(c1417.m6286(), 0);
                                android.graphics.Bitmap bitmapDecodeByteArray = android.graphics.BitmapFactory.decodeByteArray(bArrDecode, 0, bArrDecode.length);
                                android.graphics.Point pointM2569 = com.gamebot.sdk.core.ScreenService.m2569(c1417.m6291(), c1417.m6289(), c1417.m6288(), c1417.m6285(), bitmapDecodeByteArray, c1417.m6287(), c1417.m6290());
                                bitmapDecodeByteArray.recycle();
                                c2762 = new p144.C2764("success", pointM2569);
                                break;
                            case 12:
                                p102.C2099.m7573(((p061.C1430) p086.C1742.m7105(str, p061.C1430.class)).m6340());
                                c2761 = new p144.C2762("success");
                                break;
                            case 13:
                                p102.C2099.m7576(((p061.C1418) p086.C1742.m7105(str, p061.C1418.class)).m6292());
                                c2761 = new p144.C2762("success");
                                break;
                            case 14:
                                p061.C1421 c1421 = (p061.C1421) p086.C1742.m7105(str, p061.C1421.class);
                                int length = c1421.m6306().length;
                                android.graphics.Bitmap[] bitmapArr = new android.graphics.Bitmap[length];
                                for (int i = 0; i < c1421.m6306().length; i++) {
                                    byte[] bArrDecode2 = android.util.Base64.decode(c1421.m6306()[i], 0);
                                    bitmapArr[i] = android.graphics.BitmapFactory.decodeByteArray(bArrDecode2, 0, bArrDecode2.length);
                                }
                                android.graphics.Point pointM2567 = com.gamebot.sdk.core.ScreenService.m2567(c1421.m6311(), c1421.m6309(), c1421.m6308(), c1421.m6305(), bitmapArr, c1421.m6307(), c1421.m6310());
                                for (int i2 = 0; i2 < length; i2++) {
                                    bitmapArr[i2].recycle();
                                }
                                c2762 = new p144.C2764("success", pointM2567);
                                break;
                            case 15:
                                p061.C1431 c1431 = (p061.C1431) p086.C1742.m7105(str, p061.C1431.class);
                                c2762 = new p144.C2761("success", com.gamebot.sdk.core.ScreenService.m2556(c1431.m6341(), c1431.m6342()));
                                break;
                            case 16:
                                p061.C1435 c1435 = (p061.C1435) p086.C1742.m7105(str, p061.C1435.class);
                                c2762 = new p144.C2764("success", com.gamebot.sdk.core.ScreenService.m2574(c1435.m6361(), c1435.m6359(), c1435.m6362(), c1435.m6360(), c1435.m6357(), c1435.m6358()));
                                break;
                            default:
                                switch (iM6321) {
                                    case 101:
                                        p061.C1427 c1427 = (p061.C1427) p086.C1742.m7105(str, p061.C1427.class);
                                        p080.C1715.m7003(c1427.m6324(), c1427.m6325(), c1427.m6323());
                                        c2761 = new p144.C2762("success");
                                        break;
                                    case 102:
                                        p061.C1419 c14110 = (p061.C1419) p086.C1742.m7105(str, p061.C1419.class);
                                        p080.C1715.m7007(c14110.m6294(), c14110.m6297(), c14110.m6296(), c14110.m6295(), c14110.m6293());
                                        c2761 = new p144.C2762("success");
                                        break;
                                    case 103:
                                        p061.C1427 c14211 = (p061.C1427) p086.C1742.m7105(str, p061.C1427.class);
                                        p080.C1715.m7017(c14211.m6324(), c14211.m6325(), c14211.m6322());
                                        c2761 = new p144.C2762("success");
                                        break;
                                    case 104:
                                        p080.C1715.m7011(((p061.C1427) p086.C1742.m7105(str, p061.C1427.class)).m6322());
                                        c2761 = new p144.C2762("success");
                                        break;
                                    case 105:
                                        p061.C1427 c14212 = (p061.C1427) p086.C1742.m7105(str, p061.C1427.class);
                                        p080.C1715.m7016(c14212.m6324(), c14212.m6325(), c14212.m6322(), c14212.m6323());
                                        c2761 = new p144.C2762("success");
                                        break;
                                    case 106:
                                        p080.C1715.m7001(((p061.C1422) p086.C1742.m7105(str, p061.C1422.class)).m6312());
                                        c2761 = new p144.C2762("success");
                                        break;
                                    case 107:
                                        p080.C1715.m7015(((p061.C1422) p086.C1742.m7105(str, p061.C1422.class)).m6312());
                                        c2761 = new p144.C2762("success");
                                        break;
                                    case 108:
                                        p080.C1715.m7008(((p061.C1422) p086.C1742.m7105(str, p061.C1422.class)).m6312());
                                        c2761 = new p144.C2762("success");
                                        break;
                                    default:
                                        c2761 = new p144.C2762("failed");
                                        break;
                                }
                                break;
                        }
                    } else {
                        p061.C1427 c14213 = (p061.C1427) p086.C1742.m7105(str, p061.C1427.class);
                        p080.C1715.m7000(c14213.m6324(), c14213.m6325(), c14213.m6322());
                        c2761 = new p144.C2762("success");
                    }
                    c2761 = c2762;
                } else {
                    p061.C1434 c1434 = (p061.C1434) p086.C1742.m7105(str, p061.C1434.class);
                    android.graphics.Bitmap bitmapM2562 = (c1434.m6354() <= 0 || c1434.m6356() <= 0) ? com.gamebot.sdk.core.ScreenService.m2562() : com.gamebot.sdk.core.ScreenService.m2563(c1434.m6353(), c1434.m6355(), c1434.m6354(), c1434.m6356());
                    if (bitmapM2562 != null) {
                        java.io.ByteArrayOutputStream byteArrayOutputStream = new java.io.ByteArrayOutputStream();
                        bitmapM2562.compress(android.graphics.Bitmap.CompressFormat.PNG, 100, byteArrayOutputStream);
                        bitmapM2562.recycle();
                        c2762 = new p144.C2761("success", android.util.Base64.encodeToString(byteArrayOutputStream.toByteArray(), 2));
                        c2761 = c2762;
                    } else {
                        c2761 = new p144.C2761("failed", null);
                    }
                }
            } catch (java.lang.Exception e) {
                c2762 = new p144.C2762("failed");
                e.printStackTrace();
            }
        } else {
            c2761 = new p144.C2762("failed");
        }
        return p086.C1742.m7106(c2761);
    }

    private static void setArgV0(java.lang.String str) {
        try {
            android.os.Process.class.getMethod("setArgV0", java.lang.String.class).invoke(android.os.Process.class, str);
        } catch (java.lang.IllegalAccessException | java.lang.NoSuchMethodException | java.lang.reflect.InvocationTargetException e) {
            e.printStackTrace();
        }
    }
}
