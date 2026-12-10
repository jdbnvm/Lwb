package androidx.compose.p000ui.graphics;

import androidx.compose.p000ui.graphics.colorspace.ColorModel;
import androidx.compose.p000ui.graphics.colorspace.ColorSpace;
import androidx.compose.p000ui.graphics.colorspace.ColorSpaces;
import androidx.compose.p000ui.graphics.colorspace.DoubleFunction;
import androidx.compose.p000ui.graphics.colorspace.Rgb;
import androidx.compose.p000ui.util.MathHelpersKt;
import kotlin.Metadata;
import kotlin.ULong;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Color.kt */
@Metadata(m216d1 = {"\u0000F\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000b\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0010\u0007\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0013\n\u0002\u0010\u0014\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0002\b\u0006\u001a9\u0010\u000f\u001a\u00020\u00072\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u00112\b\b\u0002\u0010\u0014\u001a\u00020\u00112\b\b\u0002\u0010\u0015\u001a\u00020\u0016H\u0007¢\u0006\u0002\u0010\u0017\u001a\u0017\u0010\u000f\u001a\u00020\u00072\b\b\u0001\u0010\u0018\u001a\u00020\u0019H\u0007¢\u0006\u0002\u0010\u001a\u001a5\u0010\u000f\u001a\u00020\u00072\b\b\u0001\u0010\u0010\u001a\u00020\u00192\b\b\u0001\u0010\u0012\u001a\u00020\u00192\b\b\u0001\u0010\u0013\u001a\u00020\u00192\b\b\u0003\u0010\u0014\u001a\u00020\u0019H\u0007¢\u0006\u0002\u0010\u001b\u001a\u0015\u0010\u000f\u001a\u00020\u00072\u0006\u0010\u0018\u001a\u00020\u001cH\u0007¢\u0006\u0002\u0010\u001d\u001a9\u0010\u001e\u001a\u00020\u00072\u0006\u0010\u0010\u001a\u00020\u00112\u0006\u0010\u0012\u001a\u00020\u00112\u0006\u0010\u0013\u001a\u00020\u00112\b\b\u0002\u0010\u0014\u001a\u00020\u00112\b\b\u0002\u0010\u0015\u001a\u00020\u0016H\u0001¢\u0006\u0002\u0010\u0017\u001a1\u0010\u001f\u001a\u00020\u00112\u0006\u0010 \u001a\u00020\u00112\u0006\u0010!\u001a\u00020\u00112\u0006\u0010\"\u001a\u00020\u00112\u0006\u0010#\u001a\u00020\u00112\u0006\u0010$\u001a\u00020\u0011H\u0082\b\u001a,\u0010%\u001a\u00020\u00072\u0006\u0010&\u001a\u00020\u00072\u0006\u0010'\u001a\u00020\u00072\b\b\u0001\u0010(\u001a\u00020\u0011H\u0007ø\u0001\u0000¢\u0006\u0004\b)\u0010*\u001a\u001e\u0010+\u001a\u00020\u0007*\u00020\u00072\u0006\u0010,\u001a\u00020\u0007H\u0007ø\u0001\u0000¢\u0006\u0004\b-\u0010.\u001a\u0016\u0010/\u001a\u000200*\u00020\u0007H\u0003ø\u0001\u0000¢\u0006\u0004\b1\u00102\u001a\u0016\u00103\u001a\u00020\u0011*\u00020\u0007H\u0007ø\u0001\u0000¢\u0006\u0004\b4\u00105\u001a%\u00106\u001a\u00020\u0007*\u00020\u00072\f\u00107\u001a\b\u0012\u0004\u0012\u00020\u000708H\u0086\bø\u0001\u0000¢\u0006\u0004\b9\u0010:\u001a\u0016\u0010;\u001a\u00020\u0019*\u00020\u0007H\u0007ø\u0001\u0000¢\u0006\u0004\b<\u0010=\"\u0018\u0010\u0000\u001a\u00020\u00018\u0000X\u0081T¢\u0006\n\n\u0002\u0010\u0004\u0012\u0004\b\u0002\u0010\u0003\"\u001f\u0010\u0005\u001a\u00020\u0006*\u00020\u00078Æ\u0002X\u0087\u0004¢\u0006\f\u0012\u0004\b\b\u0010\t\u001a\u0004\b\n\u0010\u000b\"\u001f\u0010\f\u001a\u00020\u0006*\u00020\u00078Æ\u0002X\u0087\u0004¢\u0006\f\u0012\u0004\b\r\u0010\t\u001a\u0004\b\u000e\u0010\u000b\u0082\u0002\u0007\n\u0005\b¡\u001e0\u0001¨\u0006>"}, m217d2 = {"UnspecifiedColor", "Lkotlin/ULong;", "getUnspecifiedColor$annotations", "()V", "J", "isSpecified", "", "Landroidx/compose/ui/graphics/Color;", "isSpecified-8_81llA$annotations", "(J)V", "isSpecified-8_81llA", "(J)Z", "isUnspecified", "isUnspecified-8_81llA$annotations", "isUnspecified-8_81llA", "Color", "red", "", "green", "blue", "alpha", "colorSpace", "Landroidx/compose/ui/graphics/colorspace/ColorSpace;", "(FFFFLandroidx/compose/ui/graphics/colorspace/ColorSpace;)J", "color", "", "(I)J", "(IIII)J", "", "(J)J", "UncheckedColor", "compositeComponent", "fgC", "bgC", "fgA", "bgA", "a", "lerp", "start", "stop", "fraction", "lerp-jxsXWHM", "(JJF)J", "compositeOver", "background", "compositeOver--OWjLjI", "(JJ)J", "getComponents", "", "getComponents-8_81llA", "(J)[F", "luminance", "luminance-8_81llA", "(J)F", "takeOrElse", "block", "Lkotlin/Function0;", "takeOrElse-DxMtmZc", "(JLkotlin/jvm/functions/Function0;)J", "toArgb", "toArgb-8_81llA", "(J)I", "ui-graphics_release"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class ColorKt {
    public static final long UnspecifiedColor = 16;

    private static final float compositeComponent(float f, float f2, float f3, float f4, float f5) {
        if (f5 == 0.0f) {
            return 0.0f;
        }
        return ((f * f3) + ((f2 * f4) * (1.0f - f3))) / f5;
    }

    public static /* synthetic */ void getUnspecifiedColor$annotations() {
    }

    /* renamed from: isSpecified-8_81llA, reason: not valid java name */
    public static final boolean m4839isSpecified8_81llA(long j) {
        return j != 16;
    }

    /* renamed from: isSpecified-8_81llA$annotations, reason: not valid java name */
    public static /* synthetic */ void m4840isSpecified8_81llA$annotations(long j) {
    }

    /* renamed from: isUnspecified-8_81llA, reason: not valid java name */
    public static final boolean m4841isUnspecified8_81llA(long j) {
        return j == 16;
    }

    /* renamed from: isUnspecified-8_81llA$annotations, reason: not valid java name */
    public static /* synthetic */ void m4842isUnspecified8_81llA$annotations(long j) {
    }

    public static /* synthetic */ long Color$default(float f, float f2, float f3, float f4, ColorSpace colorSpace, int i, Object obj) {
        if ((i & 8) != 0) {
            f4 = 1.0f;
        }
        if ((i & 16) != 0) {
            colorSpace = ColorSpaces.INSTANCE.getSrgb();
        }
        return Color(f, f2, f3, f4, colorSpace);
    }

    /* JADX WARN: Removed duplicated region for block: B:102:0x0121  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x0105  */
    /* JADX WARN: Removed duplicated region for block: B:60:0x010b  */
    /* JADX WARN: Removed duplicated region for block: B:63:0x0119  */
    /* JADX WARN: Removed duplicated region for block: B:69:0x0167  */
    /* JADX WARN: Removed duplicated region for block: B:72:0x016d  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x017a  */
    /* JADX WARN: Removed duplicated region for block: B:81:0x01b8  */
    /* JADX WARN: Removed duplicated region for block: B:84:0x01be  */
    /* JADX WARN: Removed duplicated region for block: B:87:0x0181  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final long Color(float f, float f2, float f3, float f4, ColorSpace colorSpace) {
        int i;
        int i2;
        short s;
        float minValue;
        float maxValue;
        int i3;
        int i4;
        int i5;
        short s2;
        float minValue2;
        float maxValue2;
        int i6;
        int i7;
        short s3;
        if (colorSpace.getIsSrgb()) {
            float f5 = f4 < 0.0f ? 0.0f : f4;
            if (f5 > 1.0f) {
                f5 = 1.0f;
            }
            int i8 = ((int) ((f5 * 255.0f) + 0.5f)) << 24;
            float f6 = f < 0.0f ? 0.0f : f;
            if (f6 > 1.0f) {
                f6 = 1.0f;
            }
            int i9 = i8 | (((int) ((f6 * 255.0f) + 0.5f)) << 16);
            float f7 = f2 < 0.0f ? 0.0f : f2;
            if (f7 > 1.0f) {
                f7 = 1.0f;
            }
            int i10 = i9 | (((int) ((f7 * 255.0f) + 0.5f)) << 8);
            return Color.m4788constructorimpl(ULong.m8003constructorimpl(ULong.m8003constructorimpl(i10 | ((int) ((((f3 >= 0.0f ? f3 : 0.0f) <= 1.0f ? r5 : 1.0f) * 255.0f) + 0.5f))) << 32));
        }
        if (!(colorSpace.getComponentCount() == 3)) {
            InlineClassHelperKt.throwIllegalArgumentException("Color only works with ColorSpaces with 3 components");
        }
        int id = colorSpace.getId();
        if (!(id != -1)) {
            InlineClassHelperKt.throwIllegalArgumentException("Unknown color space, please use a color space in ColorSpaces");
        }
        float minValue3 = colorSpace.getMinValue(0);
        float maxValue3 = colorSpace.getMaxValue(0);
        if (f >= minValue3) {
            minValue3 = f;
        }
        if (minValue3 <= maxValue3) {
            maxValue3 = minValue3;
        }
        int floatToRawIntBits = Float.floatToRawIntBits(maxValue3);
        int i11 = floatToRawIntBits >>> 31;
        int i12 = (floatToRawIntBits >>> 23) & 255;
        int i13 = floatToRawIntBits & 8388607;
        if (i12 == 255) {
            i2 = i13 != 0 ? 512 : 0;
            i = 31;
        } else {
            i = i12 - 112;
            if (i >= 31) {
                i2 = 0;
                i = 49;
            } else if (i > 0) {
                int i14 = i13 >> 13;
                if ((floatToRawIntBits & 4096) != 0) {
                    s = (short) ((((i << 10) | i14) + 1) | (i11 << 15));
                    minValue = colorSpace.getMinValue(1);
                    maxValue = colorSpace.getMaxValue(1);
                    if (f2 >= minValue) {
                        minValue = f2;
                    }
                    if (minValue <= maxValue) {
                        maxValue = minValue;
                    }
                    int floatToRawIntBits2 = Float.floatToRawIntBits(maxValue);
                    int i15 = floatToRawIntBits2 >>> 31;
                    i3 = (floatToRawIntBits2 >>> 23) & 255;
                    int i16 = floatToRawIntBits2 & 8388607;
                    if (i3 != 255) {
                        i5 = i16 != 0 ? 512 : 0;
                        i4 = 31;
                    } else {
                        i4 = i3 - 112;
                        if (i4 >= 31) {
                            i5 = 0;
                            i4 = 49;
                        } else if (i4 > 0) {
                            int i17 = i16 >> 13;
                            if ((floatToRawIntBits2 & 4096) != 0) {
                                s2 = (short) ((((i4 << 10) | i17) + 1) | (i15 << 15));
                                minValue2 = colorSpace.getMinValue(2);
                                maxValue2 = colorSpace.getMaxValue(2);
                                if (f3 >= minValue2) {
                                    minValue2 = f3;
                                }
                                if (minValue2 <= maxValue2) {
                                    maxValue2 = minValue2;
                                }
                                int floatToRawIntBits3 = Float.floatToRawIntBits(maxValue2);
                                int i18 = floatToRawIntBits3 >>> 31;
                                i6 = (floatToRawIntBits3 >>> 23) & 255;
                                int i19 = 8388607 & floatToRawIntBits3;
                                if (i6 == 255) {
                                    i7 = i19 != 0 ? 512 : 0;
                                    r8 = 31;
                                } else {
                                    int i20 = i6 - 112;
                                    if (i20 >= 31) {
                                        i7 = 0;
                                        r8 = 49;
                                    } else if (i20 > 0) {
                                        int i21 = i19 >> 13;
                                        if ((floatToRawIntBits3 & 4096) != 0) {
                                            s3 = (short) ((((i20 << 10) | i21) + 1) | (i18 << 15));
                                            return Color.m4788constructorimpl(ULong.m8003constructorimpl(((s & 65535) << 48) | ((s2 & 65535) << 32) | ((s3 & 65535) << 16) | ((((int) ((((f4 >= 0.0f ? f4 : 0.0f) <= 1.0f ? r5 : 1.0f) * 1023.0f) + 0.5f)) & 1023) << 6) | (id & 63)));
                                        }
                                        i7 = i21;
                                        r8 = i20;
                                    } else if (i20 >= -10) {
                                        int i22 = (i19 | 8388608) >> (1 - i20);
                                        if ((i22 & 4096) != 0) {
                                            i22 += 8192;
                                        }
                                        i7 = i22 >> 13;
                                    } else {
                                        i7 = 0;
                                    }
                                }
                                s3 = (short) ((i18 << 15) | (r8 << 10) | i7);
                                if (f4 >= 0.0f) {
                                }
                                return Color.m4788constructorimpl(ULong.m8003constructorimpl(((s & 65535) << 48) | ((s2 & 65535) << 32) | ((s3 & 65535) << 16) | ((((int) ((((f4 >= 0.0f ? f4 : 0.0f) <= 1.0f ? r5 : 1.0f) * 1023.0f) + 0.5f)) & 1023) << 6) | (id & 63)));
                            }
                            i5 = i17;
                        } else if (i4 >= -10) {
                            int i23 = (i16 | 8388608) >> (1 - i4);
                            if ((i23 & 4096) != 0) {
                                i23 += 8192;
                            }
                            i5 = i23 >> 13;
                            i4 = 0;
                        } else {
                            i5 = 0;
                            i4 = 0;
                        }
                    }
                    s2 = (short) ((i15 << 15) | (i4 << 10) | i5);
                    minValue2 = colorSpace.getMinValue(2);
                    maxValue2 = colorSpace.getMaxValue(2);
                    if (f3 >= minValue2) {
                    }
                    if (minValue2 <= maxValue2) {
                    }
                    int floatToRawIntBits32 = Float.floatToRawIntBits(maxValue2);
                    int i182 = floatToRawIntBits32 >>> 31;
                    i6 = (floatToRawIntBits32 >>> 23) & 255;
                    int i192 = 8388607 & floatToRawIntBits32;
                    if (i6 == 255) {
                    }
                    s3 = (short) ((i182 << 15) | (r8 << 10) | i7);
                    if (f4 >= 0.0f) {
                    }
                    return Color.m4788constructorimpl(ULong.m8003constructorimpl(((s & 65535) << 48) | ((s2 & 65535) << 32) | ((s3 & 65535) << 16) | ((((int) ((((f4 >= 0.0f ? f4 : 0.0f) <= 1.0f ? r5 : 1.0f) * 1023.0f) + 0.5f)) & 1023) << 6) | (id & 63)));
                }
                i2 = i14;
            } else if (i >= -10) {
                int i24 = (i13 | 8388608) >> (1 - i);
                if ((i24 & 4096) != 0) {
                    i24 += 8192;
                }
                i2 = i24 >> 13;
                i = 0;
            } else {
                i2 = 0;
                i = 0;
            }
        }
        s = (short) ((i11 << 15) | (i << 10) | i2);
        minValue = colorSpace.getMinValue(1);
        maxValue = colorSpace.getMaxValue(1);
        if (f2 >= minValue) {
        }
        if (minValue <= maxValue) {
        }
        int floatToRawIntBits22 = Float.floatToRawIntBits(maxValue);
        int i152 = floatToRawIntBits22 >>> 31;
        i3 = (floatToRawIntBits22 >>> 23) & 255;
        int i162 = floatToRawIntBits22 & 8388607;
        if (i3 != 255) {
        }
        s2 = (short) ((i152 << 15) | (i4 << 10) | i5);
        minValue2 = colorSpace.getMinValue(2);
        maxValue2 = colorSpace.getMaxValue(2);
        if (f3 >= minValue2) {
        }
        if (minValue2 <= maxValue2) {
        }
        int floatToRawIntBits322 = Float.floatToRawIntBits(maxValue2);
        int i1822 = floatToRawIntBits322 >>> 31;
        i6 = (floatToRawIntBits322 >>> 23) & 255;
        int i1922 = 8388607 & floatToRawIntBits322;
        if (i6 == 255) {
        }
        s3 = (short) ((i1822 << 15) | (r8 << 10) | i7);
        if (f4 >= 0.0f) {
        }
        return Color.m4788constructorimpl(ULong.m8003constructorimpl(((s & 65535) << 48) | ((s2 & 65535) << 32) | ((s3 & 65535) << 16) | ((((int) ((((f4 >= 0.0f ? f4 : 0.0f) <= 1.0f ? r5 : 1.0f) * 1023.0f) + 0.5f)) & 1023) << 6) | (id & 63)));
    }

    public static /* synthetic */ long UncheckedColor$default(float f, float f2, float f3, float f4, ColorSpace colorSpace, int i, Object obj) {
        if ((i & 8) != 0) {
            f4 = 1.0f;
        }
        if ((i & 16) != 0) {
            colorSpace = ColorSpaces.INSTANCE.getSrgb();
        }
        return UncheckedColor(f, f2, f3, f4, colorSpace);
    }

    /* JADX WARN: Removed duplicated region for block: B:14:0x009b  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00e8  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00ee  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x00a2  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final long UncheckedColor(float f, float f2, float f3, float f4, ColorSpace colorSpace) {
        int i;
        int i2;
        short s;
        int i3;
        int i4;
        int i5;
        short s2;
        int i6;
        short s3;
        if (colorSpace.getIsSrgb()) {
            return Color.m4788constructorimpl(ULong.m8003constructorimpl(ULong.m8003constructorimpl((((((int) ((f4 * 255.0f) + 0.5f)) << 24) | (((int) ((f * 255.0f) + 0.5f)) << 16)) | (((int) ((f2 * 255.0f) + 0.5f)) << 8)) | ((int) ((255.0f * f3) + 0.5f))) << 32));
        }
        int floatToRawIntBits = Float.floatToRawIntBits(f);
        int i7 = floatToRawIntBits >>> 31;
        int i8 = (floatToRawIntBits >>> 23) & 255;
        int i9 = floatToRawIntBits & 8388607;
        int i10 = 49;
        int i11 = 0;
        if (i8 == 255) {
            i2 = i9 != 0 ? 512 : 0;
            i = 31;
        } else {
            i = i8 - 112;
            if (i >= 31) {
                i = 49;
                i2 = 0;
            } else if (i > 0) {
                int i12 = i9 >> 13;
                if ((floatToRawIntBits & 4096) != 0) {
                    s = (short) ((((i << 10) | i12) + 1) | (i7 << 15));
                    int floatToRawIntBits2 = Float.floatToRawIntBits(f2);
                    int i13 = floatToRawIntBits2 >>> 31;
                    i3 = (floatToRawIntBits2 >>> 23) & 255;
                    int i14 = floatToRawIntBits2 & 8388607;
                    if (i3 != 255) {
                        i5 = i14 != 0 ? 512 : 0;
                        i4 = 31;
                    } else {
                        i4 = i3 - 112;
                        if (i4 >= 31) {
                            i4 = 49;
                            i5 = 0;
                        } else if (i4 > 0) {
                            int i15 = i14 >> 13;
                            if ((floatToRawIntBits2 & 4096) != 0) {
                                s2 = (short) ((((i4 << 10) | i15) + 1) | (i13 << 15));
                                int floatToRawIntBits3 = Float.floatToRawIntBits(f3);
                                int i16 = floatToRawIntBits3 >>> 31;
                                i6 = (floatToRawIntBits3 >>> 23) & 255;
                                int i17 = 8388607 & floatToRawIntBits3;
                                if (i6 == 255) {
                                    i11 = i17 == 0 ? 0 : 512;
                                    i10 = 31;
                                } else {
                                    int i18 = i6 - 112;
                                    if (i18 < 31) {
                                        if (i18 > 0) {
                                            i11 = i17 >> 13;
                                            if ((floatToRawIntBits3 & 4096) != 0) {
                                                s3 = (short) ((((i18 << 10) | i11) + 1) | (i16 << 15));
                                                return Color.m4788constructorimpl(ULong.m8003constructorimpl(((s & 65535) << 48) | ((s2 & 65535) << 32) | ((s3 & 65535) << 16) | ((((int) ((Math.max(0.0f, Math.min(f4, 1.0f)) * 1023.0f) + 0.5f)) & 1023) << 6) | (colorSpace.getId() & 63)));
                                            }
                                            i10 = i18;
                                        } else if (i18 >= -10) {
                                            int i19 = (i17 | 8388608) >> (1 - i18);
                                            if ((i19 & 4096) != 0) {
                                                i19 += 8192;
                                            }
                                            i10 = 0;
                                            i11 = i19 >> 13;
                                        } else {
                                            i10 = 0;
                                        }
                                    }
                                }
                                s3 = (short) ((i16 << 15) | (i10 << 10) | i11);
                                return Color.m4788constructorimpl(ULong.m8003constructorimpl(((s & 65535) << 48) | ((s2 & 65535) << 32) | ((s3 & 65535) << 16) | ((((int) ((Math.max(0.0f, Math.min(f4, 1.0f)) * 1023.0f) + 0.5f)) & 1023) << 6) | (colorSpace.getId() & 63)));
                            }
                            i5 = i15;
                        } else if (i4 >= -10) {
                            int i20 = (i14 | 8388608) >> (1 - i4);
                            if ((i20 & 4096) != 0) {
                                i20 += 8192;
                            }
                            i5 = i20 >> 13;
                            i4 = 0;
                        } else {
                            i5 = 0;
                            i4 = 0;
                        }
                    }
                    s2 = (short) ((i13 << 15) | (i4 << 10) | i5);
                    int floatToRawIntBits32 = Float.floatToRawIntBits(f3);
                    int i162 = floatToRawIntBits32 >>> 31;
                    i6 = (floatToRawIntBits32 >>> 23) & 255;
                    int i172 = 8388607 & floatToRawIntBits32;
                    if (i6 == 255) {
                    }
                    s3 = (short) ((i162 << 15) | (i10 << 10) | i11);
                    return Color.m4788constructorimpl(ULong.m8003constructorimpl(((s & 65535) << 48) | ((s2 & 65535) << 32) | ((s3 & 65535) << 16) | ((((int) ((Math.max(0.0f, Math.min(f4, 1.0f)) * 1023.0f) + 0.5f)) & 1023) << 6) | (colorSpace.getId() & 63)));
                }
                i2 = i12;
            } else if (i >= -10) {
                int i21 = (i9 | 8388608) >> (1 - i);
                if ((i21 & 4096) != 0) {
                    i21 += 8192;
                }
                i2 = i21 >> 13;
                i = 0;
            } else {
                i2 = 0;
                i = 0;
            }
        }
        s = (short) ((i7 << 15) | (i << 10) | i2);
        int floatToRawIntBits22 = Float.floatToRawIntBits(f2);
        int i132 = floatToRawIntBits22 >>> 31;
        i3 = (floatToRawIntBits22 >>> 23) & 255;
        int i142 = floatToRawIntBits22 & 8388607;
        if (i3 != 255) {
        }
        s2 = (short) ((i132 << 15) | (i4 << 10) | i5);
        int floatToRawIntBits322 = Float.floatToRawIntBits(f3);
        int i1622 = floatToRawIntBits322 >>> 31;
        i6 = (floatToRawIntBits322 >>> 23) & 255;
        int i1722 = 8388607 & floatToRawIntBits322;
        if (i6 == 255) {
        }
        s3 = (short) ((i1622 << 15) | (i10 << 10) | i11);
        return Color.m4788constructorimpl(ULong.m8003constructorimpl(((s & 65535) << 48) | ((s2 & 65535) << 32) | ((s3 & 65535) << 16) | ((((int) ((Math.max(0.0f, Math.min(f4, 1.0f)) * 1023.0f) + 0.5f)) & 1023) << 6) | (colorSpace.getId() & 63)));
    }

    public static final long Color(int i) {
        return Color.m4788constructorimpl(ULong.m8003constructorimpl(ULong.m8003constructorimpl(i) << 32));
    }

    public static final long Color(long j) {
        return Color.m4788constructorimpl(ULong.m8003constructorimpl(j << 32));
    }

    public static /* synthetic */ long Color$default(int i, int i2, int i3, int i4, int i5, Object obj) {
        if ((i5 & 8) != 0) {
            i4 = 255;
        }
        return Color(i, i2, i3, i4);
    }

    public static final long Color(int i, int i2, int i3, int i4) {
        return Color(((i4 & 255) << 24) | ((i & 255) << 16) | ((i2 & 255) << 8) | (i3 & 255));
    }

    /* renamed from: lerp-jxsXWHM, reason: not valid java name */
    public static final long m4843lerpjxsXWHM(long j, long j2, float f) {
        ColorSpace oklab = ColorSpaces.INSTANCE.getOklab();
        long m4789convertvNxB06k = Color.m4789convertvNxB06k(j, oklab);
        long m4789convertvNxB06k2 = Color.m4789convertvNxB06k(j2, oklab);
        float m4794getAlphaimpl = Color.m4794getAlphaimpl(m4789convertvNxB06k);
        float m4798getRedimpl = Color.m4798getRedimpl(m4789convertvNxB06k);
        float m4797getGreenimpl = Color.m4797getGreenimpl(m4789convertvNxB06k);
        float m4795getBlueimpl = Color.m4795getBlueimpl(m4789convertvNxB06k);
        float m4794getAlphaimpl2 = Color.m4794getAlphaimpl(m4789convertvNxB06k2);
        float m4798getRedimpl2 = Color.m4798getRedimpl(m4789convertvNxB06k2);
        float m4797getGreenimpl2 = Color.m4797getGreenimpl(m4789convertvNxB06k2);
        float m4795getBlueimpl2 = Color.m4795getBlueimpl(m4789convertvNxB06k2);
        if (f < 0.0f) {
            f = 0.0f;
        }
        if (f > 1.0f) {
            f = 1.0f;
        }
        return Color.m4789convertvNxB06k(UncheckedColor(MathHelpersKt.lerp(m4798getRedimpl, m4798getRedimpl2, f), MathHelpersKt.lerp(m4797getGreenimpl, m4797getGreenimpl2, f), MathHelpersKt.lerp(m4795getBlueimpl, m4795getBlueimpl2, f), MathHelpersKt.lerp(m4794getAlphaimpl, m4794getAlphaimpl2, f), oklab), Color.m4796getColorSpaceimpl(j2));
    }

    /* renamed from: compositeOver--OWjLjI, reason: not valid java name */
    public static final long m4837compositeOverOWjLjI(long j, long j2) {
        long m4789convertvNxB06k = Color.m4789convertvNxB06k(j, Color.m4796getColorSpaceimpl(j2));
        float m4794getAlphaimpl = Color.m4794getAlphaimpl(j2);
        float m4794getAlphaimpl2 = Color.m4794getAlphaimpl(m4789convertvNxB06k);
        float f = 1.0f - m4794getAlphaimpl2;
        float f2 = (m4794getAlphaimpl * f) + m4794getAlphaimpl2;
        return UncheckedColor(f2 == 0.0f ? 0.0f : ((Color.m4798getRedimpl(m4789convertvNxB06k) * m4794getAlphaimpl2) + ((Color.m4798getRedimpl(j2) * m4794getAlphaimpl) * f)) / f2, f2 == 0.0f ? 0.0f : ((Color.m4797getGreenimpl(m4789convertvNxB06k) * m4794getAlphaimpl2) + ((Color.m4797getGreenimpl(j2) * m4794getAlphaimpl) * f)) / f2, f2 != 0.0f ? ((Color.m4795getBlueimpl(m4789convertvNxB06k) * m4794getAlphaimpl2) + ((Color.m4795getBlueimpl(j2) * m4794getAlphaimpl) * f)) / f2 : 0.0f, f2, Color.m4796getColorSpaceimpl(j2));
    }

    /* renamed from: getComponents-8_81llA, reason: not valid java name */
    private static final float[] m4838getComponents8_81llA(long j) {
        return new float[]{Color.m4798getRedimpl(j), Color.m4797getGreenimpl(j), Color.m4795getBlueimpl(j), Color.m4794getAlphaimpl(j)};
    }

    /* renamed from: luminance-8_81llA, reason: not valid java name */
    public static final float m4844luminance8_81llA(long j) {
        ColorSpace m4796getColorSpaceimpl = Color.m4796getColorSpaceimpl(j);
        if (!ColorModel.m5199equalsimpl0(m4796getColorSpaceimpl.getModel(), ColorModel.INSTANCE.m5206getRgbxdoWZVw())) {
            InlineClassHelperKt.throwIllegalArgumentException("The specified color must be encoded in an RGB color space. The supplied color space is " + ((Object) ColorModel.m5202toStringimpl(m4796getColorSpaceimpl.getModel())));
        }
        Intrinsics.checkNotNull(m4796getColorSpaceimpl, "null cannot be cast to non-null type androidx.compose.ui.graphics.colorspace.Rgb");
        DoubleFunction eotfFunc = ((Rgb) m4796getColorSpaceimpl).getEotfFunc();
        float invoke = (float) ((eotfFunc.invoke(Color.m4798getRedimpl(j)) * 0.2126d) + (eotfFunc.invoke(Color.m4797getGreenimpl(j)) * 0.7152d) + (eotfFunc.invoke(Color.m4795getBlueimpl(j)) * 0.0722d));
        if (invoke < 0.0f) {
            invoke = 0.0f;
        }
        if (invoke > 1.0f) {
            return 1.0f;
        }
        return invoke;
    }

    /* renamed from: toArgb-8_81llA, reason: not valid java name */
    public static final int m4846toArgb8_81llA(long j) {
        return (int) ULong.m8003constructorimpl(Color.m4789convertvNxB06k(j, ColorSpaces.INSTANCE.getSrgb()) >>> 32);
    }

    /* renamed from: takeOrElse-DxMtmZc, reason: not valid java name */
    public static final long m4845takeOrElseDxMtmZc(long j, Function0<Color> function0) {
        return j != 16 ? j : function0.invoke().m4802unboximpl();
    }
}
