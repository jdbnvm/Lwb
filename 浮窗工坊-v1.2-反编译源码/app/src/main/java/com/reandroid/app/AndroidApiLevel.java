package com.reandroid.app;

import com.beust.jcommander.Parameters;

/* loaded from: classes2.dex */
public class AndroidApiLevel implements Comparable<AndroidApiLevel> {
    public static final AndroidApiLevel ANDROID_PLATFORM;

    /* renamed from: B */
    public static final AndroidApiLevel f291B;
    public static final AndroidApiLevel BAKLAVA;
    public static final AndroidApiLevel B_1_1;

    /* renamed from: C */
    public static final AndroidApiLevel f292C;

    /* renamed from: D */
    public static final AndroidApiLevel f293D;

    /* renamed from: E */
    public static final AndroidApiLevel f294E;
    public static final AndroidApiLevel E_0_1;
    public static final AndroidApiLevel E_MR1;

    /* renamed from: F */
    public static final AndroidApiLevel f295F;

    /* renamed from: G */
    public static final AndroidApiLevel f296G;
    public static final AndroidApiLevel G_MR1;

    /* renamed from: H */
    public static final AndroidApiLevel f297H;
    public static final AndroidApiLevel H_MR1;
    public static final AndroidApiLevel H_MR2;

    /* renamed from: I */
    public static final AndroidApiLevel f298I;
    public static final AndroidApiLevel I_MR1;

    /* renamed from: J */
    public static final AndroidApiLevel f299J;
    public static final AndroidApiLevel J_MR1;
    public static final AndroidApiLevel J_MR2;

    /* renamed from: K */
    public static final AndroidApiLevel f300K;
    public static final AndroidApiLevel K_WATCH;

    /* renamed from: L */
    public static final AndroidApiLevel f301L;
    public static final AndroidApiLevel LATEST;
    public static final AndroidApiLevel L_MR1;

    /* renamed from: M */
    public static final AndroidApiLevel f302M;

    /* renamed from: N */
    public static final AndroidApiLevel f303N;
    public static final AndroidApiLevel N_MR1;

    /* renamed from: O */
    public static final AndroidApiLevel f304O;
    public static final AndroidApiLevel O_MR1;

    /* renamed from: P */
    public static final AndroidApiLevel f305P;

    /* renamed from: Q */
    public static final AndroidApiLevel f306Q;

    /* renamed from: R */
    public static final AndroidApiLevel f307R;

    /* renamed from: S */
    public static final AndroidApiLevel f308S;
    public static final AndroidApiLevel S_V2;
    public static final AndroidApiLevel TIRAMISU;
    public static final AndroidApiLevel UPSIDE_DOWN_CAKE;
    private static final AndroidApiLevel[] VALUES;
    public static final AndroidApiLevel VANILLA_ICE_CREAM;
    private final int api;
    private final String description;
    private final String name;
    private final String version;
    private final String versionMax;

    public boolean equals(Object obj) {
        return obj == this;
    }

    static {
        AndroidApiLevel androidApiLevel = new AndroidApiLevel("B", 1, "1.0", "Android 1.0");
        f291B = androidApiLevel;
        AndroidApiLevel androidApiLevel2 = new AndroidApiLevel("B_1_1", 2, "1.1", "Petit Four");
        B_1_1 = androidApiLevel2;
        AndroidApiLevel androidApiLevel3 = new AndroidApiLevel("C", 3, "1.5", "Cupcake");
        f292C = androidApiLevel3;
        AndroidApiLevel androidApiLevel4 = new AndroidApiLevel("D", 4, "1.6", "Donut");
        f293D = androidApiLevel4;
        AndroidApiLevel androidApiLevel5 = new AndroidApiLevel("E", 5, "2.0", "Eclair");
        f294E = androidApiLevel5;
        AndroidApiLevel androidApiLevel6 = new AndroidApiLevel("E_0_1", 6, "2.0.1", "Eclair");
        E_0_1 = androidApiLevel6;
        AndroidApiLevel androidApiLevel7 = new AndroidApiLevel("E_MR1", 7, "2.1", "Eclair");
        E_MR1 = androidApiLevel7;
        AndroidApiLevel androidApiLevel8 = new AndroidApiLevel("F", 8, "2.2", "2.2.3", "Froyo");
        f295F = androidApiLevel8;
        AndroidApiLevel androidApiLevel9 = new AndroidApiLevel("G", 9, "2.3", "2.3.2", "Gingerbread");
        f296G = androidApiLevel9;
        AndroidApiLevel androidApiLevel10 = new AndroidApiLevel("G_MR1", 10, "2.3.3", "2.3.7", "Gingerbread");
        G_MR1 = androidApiLevel10;
        AndroidApiLevel androidApiLevel11 = new AndroidApiLevel("H", 11, "3.0", "Honeycomb");
        f297H = androidApiLevel11;
        AndroidApiLevel androidApiLevel12 = new AndroidApiLevel("H_MR1", 12, "3.1", "Honeycomb");
        H_MR1 = androidApiLevel12;
        AndroidApiLevel androidApiLevel13 = new AndroidApiLevel("H_MR2", 13, "3.2", "3.2.6", "Honeycomb");
        H_MR2 = androidApiLevel13;
        AndroidApiLevel androidApiLevel14 = new AndroidApiLevel("I", 14, "4.0", "4.0.2", "Ice Cream Sandwich");
        f298I = androidApiLevel14;
        AndroidApiLevel androidApiLevel15 = new AndroidApiLevel("I_MR1", 15, "4.0.3", "4.0.4", "Ice Cream Sandwich");
        I_MR1 = androidApiLevel15;
        AndroidApiLevel androidApiLevel16 = new AndroidApiLevel("J", 16, "4.1", "4.1.2", "Jelly Bean");
        f299J = androidApiLevel16;
        AndroidApiLevel androidApiLevel17 = new AndroidApiLevel("J_MR1", 17, "4.2", "4.2.2", "Jelly Bean");
        J_MR1 = androidApiLevel17;
        AndroidApiLevel androidApiLevel18 = new AndroidApiLevel("J_MR2", 18, "4.3", "4.3.1", "Jelly Bean");
        J_MR2 = androidApiLevel18;
        AndroidApiLevel androidApiLevel19 = new AndroidApiLevel("K", 19, "4.4", "4.4.4", "Key Lime Pie");
        f300K = androidApiLevel19;
        AndroidApiLevel androidApiLevel20 = new AndroidApiLevel("K_WATCH", 20, "4.4", "4.4.2", "Key Lime Pie");
        K_WATCH = androidApiLevel20;
        AndroidApiLevel androidApiLevel21 = new AndroidApiLevel("L", 21, "5.0", "5.0.2", "Lemon Meringue Pie");
        f301L = androidApiLevel21;
        AndroidApiLevel androidApiLevel22 = new AndroidApiLevel("L_MR1", 22, "5.1", "5.1.1", "Lemon Meringue Pie");
        L_MR1 = androidApiLevel22;
        AndroidApiLevel androidApiLevel23 = new AndroidApiLevel("M", 23, "6.0", "6.0.1", "Macadamia Nut Cookie");
        f302M = androidApiLevel23;
        AndroidApiLevel androidApiLevel24 = new AndroidApiLevel("N", 24, "7.0", "New York Cheesecake");
        f303N = androidApiLevel24;
        AndroidApiLevel androidApiLevel25 = new AndroidApiLevel("N_MR1", 25, "7.1", "7.1.2", "New York Cheesecake");
        N_MR1 = androidApiLevel25;
        AndroidApiLevel androidApiLevel26 = new AndroidApiLevel("O", 26, "8.0", "Oatmeal Cookie");
        f304O = androidApiLevel26;
        AndroidApiLevel androidApiLevel27 = new AndroidApiLevel("O_MR1", 27, "8.1", "Oatmeal Cookie");
        O_MR1 = androidApiLevel27;
        AndroidApiLevel androidApiLevel28 = new AndroidApiLevel("P", 28, "9", "Pistachio Ice Cream");
        f305P = androidApiLevel28;
        AndroidApiLevel androidApiLevel29 = new AndroidApiLevel("Q", 29, "10", "Quince Tart");
        f306Q = androidApiLevel29;
        AndroidApiLevel androidApiLevel30 = new AndroidApiLevel("R", 30, "11", "Red Velvet Cake");
        f307R = androidApiLevel30;
        AndroidApiLevel androidApiLevel31 = new AndroidApiLevel("S", 31, "12", "Snow Cone");
        f308S = androidApiLevel31;
        AndroidApiLevel androidApiLevel32 = new AndroidApiLevel("S_V2", 32, "12.1", "Snow Cone v2");
        S_V2 = androidApiLevel32;
        AndroidApiLevel androidApiLevel33 = new AndroidApiLevel("TIRAMISU", 33, "13", "Tiramisu");
        TIRAMISU = androidApiLevel33;
        AndroidApiLevel androidApiLevel34 = new AndroidApiLevel("UPSIDE_DOWN_CAKE", 34, "14", "Upside Down Cake");
        UPSIDE_DOWN_CAKE = androidApiLevel34;
        AndroidApiLevel androidApiLevel35 = new AndroidApiLevel("VANILLA_ICE_CREAM", 35, "15", "Vanilla Ice Cream");
        VANILLA_ICE_CREAM = androidApiLevel35;
        AndroidApiLevel androidApiLevel36 = new AndroidApiLevel("BAKLAVA", 36, "16", "Baklava");
        BAKLAVA = androidApiLevel36;
        AndroidApiLevel androidApiLevel37 = new AndroidApiLevel("ANDROID_PLATFORM", 10000, "10000", "ANDROID_PLATFORM");
        ANDROID_PLATFORM = androidApiLevel37;
        LATEST = androidApiLevel36;
        VALUES = new AndroidApiLevel[]{androidApiLevel, androidApiLevel2, androidApiLevel3, androidApiLevel4, androidApiLevel5, androidApiLevel6, androidApiLevel7, androidApiLevel8, androidApiLevel9, androidApiLevel10, androidApiLevel11, androidApiLevel12, androidApiLevel13, androidApiLevel14, androidApiLevel15, androidApiLevel16, androidApiLevel17, androidApiLevel18, androidApiLevel19, androidApiLevel20, androidApiLevel21, androidApiLevel22, androidApiLevel23, androidApiLevel24, androidApiLevel25, androidApiLevel26, androidApiLevel27, androidApiLevel28, androidApiLevel29, androidApiLevel30, androidApiLevel31, androidApiLevel32, androidApiLevel33, androidApiLevel34, androidApiLevel35, androidApiLevel36, androidApiLevel37};
    }

    private AndroidApiLevel(String str, int i, String str2, String str3, String str4) {
        this.name = str;
        this.api = i;
        this.version = str2;
        this.versionMax = str3;
        this.description = str4;
    }

    private AndroidApiLevel(String str, int i, String str2, String str3) {
        this(str, i, str2, null, str3);
    }

    public int getApi() {
        return this.api;
    }

    public String getName() {
        return this.name;
    }

    public String getVersion() {
        return this.version;
    }

    public String getVersionMax() {
        return this.versionMax;
    }

    public String getDescription() {
        return this.description;
    }

    @Override // java.lang.Comparable
    public int compareTo(AndroidApiLevel androidApiLevel) {
        return Integer.compare(this.api, androidApiLevel.api);
    }

    public int hashCode() {
        return this.api;
    }

    public String toString() {
        return this.name + Parameters.DEFAULT_OPTION_PREFIXES + this.api + " (" + this.description + " - " + this.version + ")";
    }

    public static AndroidApiLevel forApi(int i) {
        for (AndroidApiLevel androidApiLevel : VALUES) {
            if (i == androidApiLevel.getApi()) {
                return androidApiLevel;
            }
        }
        return null;
    }

    public static AndroidApiLevel getMinAndroidApiLevelForDex(int i) {
        switch (i) {
            case 35:
                return f291B;
            case 36:
            default:
                return null;
            case 37:
                return f303N;
            case 38:
                return f304O;
            case 39:
                return f305P;
            case 40:
                return f307R;
            case 41:
                return ANDROID_PLATFORM;
        }
    }

    public static AndroidApiLevel[] values() {
        return (AndroidApiLevel[]) VALUES.clone();
    }
}
