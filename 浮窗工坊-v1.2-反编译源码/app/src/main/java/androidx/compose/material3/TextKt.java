package androidx.compose.material3;

import androidx.compose.foundation.text.BasicTextKt;
import androidx.compose.foundation.text.InlineTextContent;
import androidx.compose.foundation.text.TextAutoSize;
import androidx.compose.material3.tokens.TypographyTokensKt;
import androidx.compose.p000ui.Modifier;
import androidx.compose.p000ui.graphics.Color;
import androidx.compose.p000ui.graphics.ColorProducer;
import androidx.compose.p000ui.graphics.Shadow;
import androidx.compose.p000ui.graphics.drawscope.DrawStyle;
import androidx.compose.p000ui.text.AnnotatedString;
import androidx.compose.p000ui.text.LinkAnnotation;
import androidx.compose.p000ui.text.PlatformSpanStyle;
import androidx.compose.p000ui.text.SpanStyle;
import androidx.compose.p000ui.text.TextLayoutResult;
import androidx.compose.p000ui.text.TextLinkStyles;
import androidx.compose.p000ui.text.TextStyle;
import androidx.compose.p000ui.text.font.FontFamily;
import androidx.compose.p000ui.text.font.FontStyle;
import androidx.compose.p000ui.text.font.FontSynthesis;
import androidx.compose.p000ui.text.font.FontWeight;
import androidx.compose.p000ui.text.intl.LocaleList;
import androidx.compose.p000ui.text.style.BaselineShift;
import androidx.compose.p000ui.text.style.TextAlign;
import androidx.compose.p000ui.text.style.TextDecoration;
import androidx.compose.p000ui.text.style.TextGeometricTransform;
import androidx.compose.p000ui.text.style.TextOverflow;
import androidx.compose.p000ui.unit.TextUnit;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocalKt;
import androidx.compose.runtime.ProvidableCompositionLocal;
import androidx.compose.runtime.ProvidedValue;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.core.view.accessibility.AccessibilityEventCompat;
import androidx.profileinstaller.ProfileVerifier;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import com.android.apksig.internal.apk.p006v4.V4Signature;
import com.reandroid.apkeditor.Options;
import com.reandroid.arsc.value.ResTableEntry;
import java.util.Map;
import kotlin.Deprecated;
import kotlin.DeprecationLevel;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;

/* compiled from: Text.kt */
@Metadata(m216d1 = {"\u0000\u009c\u0001\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010$\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0002\b\u0005\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\u001aÛ\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u000b2\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u00142\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00162\b\b\u0002\u0010\u0017\u001a\u00020\u000b2\b\b\u0002\u0010\u0018\u001a\u00020\u00192\b\b\u0002\u0010\u001a\u001a\u00020\u001b2\b\b\u0002\u0010\u001c\u001a\u00020\u001d2\b\b\u0002\u0010\u001e\u001a\u00020\u001d2\u0016\b\u0002\u0010\u001f\u001a\u0010\u0012\u0004\u0012\u00020!\u0012\u0004\u0012\u00020\u0001\u0018\u00010 2\b\b\u0002\u0010\"\u001a\u00020#H\u0007¢\u0006\u0004\b$\u0010%\u001aï\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020&2\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\n\b\u0002\u0010\b\u001a\u0004\u0018\u00010\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u000b2\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u00142\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00162\b\b\u0002\u0010\u0017\u001a\u00020\u000b2\b\b\u0002\u0010\u0018\u001a\u00020\u00192\b\b\u0002\u0010\u001a\u001a\u00020\u001b2\b\b\u0002\u0010\u001c\u001a\u00020\u001d2\b\b\u0002\u0010\u001e\u001a\u00020\u001d2\u0014\b\u0002\u0010'\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020)0(2\u0014\b\u0002\u0010\u001f\u001a\u000e\u0012\u0004\u0012\u00020!\u0012\u0004\u0012\u00020\u00010 2\b\b\u0002\u0010\"\u001a\u00020#H\u0007¢\u0006\u0004\b*\u0010+\u001aÏ\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\n\u001a\u00020\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u000b2\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u00142\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00162\b\b\u0002\u0010\u0017\u001a\u00020\u000b2\b\b\u0002\u0010\u0018\u001a\u00020\u00192\b\b\u0002\u0010\u001a\u001a\u00020\u001b2\b\b\u0002\u0010\u001c\u001a\u00020\u001d2\b\b\u0002\u0010\u001e\u001a\u00020\u001d2\u0016\b\u0002\u0010\u001f\u001a\u0010\u0012\u0004\u0012\u00020!\u0012\u0004\u0012\u00020\u0001\u0018\u00010 2\b\b\u0002\u0010\"\u001a\u00020#H\u0007¢\u0006\u0004\b,\u0010-\u001aã\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020&2\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\n\u001a\u00020\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u000b2\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u00142\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00162\b\b\u0002\u0010\u0017\u001a\u00020\u000b2\b\b\u0002\u0010\u0018\u001a\u00020\u00192\b\b\u0002\u0010\u001a\u001a\u00020\u001b2\b\b\u0002\u0010\u001c\u001a\u00020\u001d2\b\b\u0002\u0010\u001e\u001a\u00020\u001d2\u0014\b\u0002\u0010'\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020)0(2\u0014\b\u0002\u0010\u001f\u001a\u000e\u0012\u0004\u0012\u00020!\u0012\u0004\u0012\u00020\u00010 2\b\b\u0002\u0010\"\u001a\u00020#H\u0007¢\u0006\u0004\b.\u0010/\u001aÃ\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\n\u001a\u00020\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u000b2\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u00142\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00162\b\b\u0002\u0010\u0017\u001a\u00020\u000b2\b\b\u0002\u0010\u0018\u001a\u00020\u00192\b\b\u0002\u0010\u001a\u001a\u00020\u001b2\b\b\u0002\u0010\u001c\u001a\u00020\u001d2\u0014\b\u0002\u0010\u001f\u001a\u000e\u0012\u0004\u0012\u00020!\u0012\u0004\u0012\u00020\u00010 2\b\b\u0002\u0010\"\u001a\u00020#H\u0007¢\u0006\u0004\b0\u00101\u001aÙ\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020&2\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\n\u001a\u00020\u000b2\n\b\u0002\u0010\f\u001a\u0004\u0018\u00010\r2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\n\b\u0002\u0010\u0010\u001a\u0004\u0018\u00010\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u000b2\n\b\u0002\u0010\u0013\u001a\u0004\u0018\u00010\u00142\n\b\u0002\u0010\u0015\u001a\u0004\u0018\u00010\u00162\b\b\u0002\u0010\u0017\u001a\u00020\u000b2\b\b\u0002\u0010\u0018\u001a\u00020\u00192\b\b\u0002\u0010\u001a\u001a\u00020\u001b2\b\b\u0002\u0010\u001c\u001a\u00020\u001d2\u0014\b\u0002\u0010'\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020)0(2\u0014\b\u0002\u0010\u001f\u001a\u000e\u0012\u0004\u0012\u00020!\u0012\u0004\u0012\u00020\u00010 2\b\b\u0002\u0010\"\u001a\u00020#H\u0007¢\u0006\u0004\b,\u00102\u001a(\u00107\u001a\u00020\u00012\u0006\u00108\u001a\u00020#2\u0011\u00109\u001a\r\u0012\u0004\u0012\u00020\u00010:¢\u0006\u0002\b;H\u0007¢\u0006\u0002\u0010<\u001a\u0018\u0010=\u001a\u00020&2\u0006\u0010\u0002\u001a\u00020&2\u0006\u0010>\u001a\u00020?H\u0002\u001a\r\u0010@\u001a\u00020?H\u0003¢\u0006\u0002\u0010A\"\u0017\u00103\u001a\b\u0012\u0004\u0012\u00020#04¢\u0006\b\n\u0000\u001a\u0004\b5\u00106¨\u0006B"}, m217d2 = {"Text", "", Options.TYPE_TEXT, "", "modifier", "Landroidx/compose/ui/Modifier;", "color", "Landroidx/compose/ui/graphics/Color;", "autoSize", "Landroidx/compose/foundation/text/TextAutoSize;", "fontSize", "Landroidx/compose/ui/unit/TextUnit;", "fontStyle", "Landroidx/compose/ui/text/font/FontStyle;", "fontWeight", "Landroidx/compose/ui/text/font/FontWeight;", "fontFamily", "Landroidx/compose/ui/text/font/FontFamily;", "letterSpacing", "textDecoration", "Landroidx/compose/ui/text/style/TextDecoration;", "textAlign", "Landroidx/compose/ui/text/style/TextAlign;", "lineHeight", "overflow", "Landroidx/compose/ui/text/style/TextOverflow;", "softWrap", "", "maxLines", "", "minLines", "onTextLayout", "Lkotlin/Function1;", "Landroidx/compose/ui/text/TextLayoutResult;", "style", "Landroidx/compose/ui/text/TextStyle;", "Text-Nvy7gAk", "(Ljava/lang/String;Landroidx/compose/ui/Modifier;JLandroidx/compose/foundation/text/TextAutoSize;JLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V", "Landroidx/compose/ui/text/AnnotatedString;", "inlineContent", "", "Landroidx/compose/foundation/text/InlineTextContent;", "Text-Z58ophY", "(Landroidx/compose/ui/text/AnnotatedString;Landroidx/compose/ui/Modifier;JLandroidx/compose/foundation/text/TextAutoSize;JLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILjava/util/Map;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V", "Text--4IGK_g", "(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V", "Text-IbK3jfQ", "(Landroidx/compose/ui/text/AnnotatedString;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZIILjava/util/Map;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V", "Text-fLXpl1I", "(Ljava/lang/String;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZILkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V", "(Landroidx/compose/ui/text/AnnotatedString;Landroidx/compose/ui/Modifier;JJLandroidx/compose/ui/text/font/FontStyle;Landroidx/compose/ui/text/font/FontWeight;Landroidx/compose/ui/text/font/FontFamily;JLandroidx/compose/ui/text/style/TextDecoration;Landroidx/compose/ui/text/style/TextAlign;JIZILjava/util/Map;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/runtime/Composer;III)V", "LocalTextStyle", "Landroidx/compose/runtime/ProvidableCompositionLocal;", "getLocalTextStyle", "()Landroidx/compose/runtime/ProvidableCompositionLocal;", "ProvideTextStyle", ResTableEntry.NAME_value, "content", "Lkotlin/Function0;", "Landroidx/compose/runtime/Composable;", "(Landroidx/compose/ui/text/TextStyle;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V", "createTextWithLinkStyles", "linkStyles", "Landroidx/compose/ui/text/TextLinkStyles;", "rememberTextLinkStyles", "(Landroidx/compose/runtime/Composer;I)Landroidx/compose/ui/text/TextLinkStyles;", "material3"}, m218k = 2, m219mv = {2, 0, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class TextKt {
    private static final ProvidableCompositionLocal<TextStyle> LocalTextStyle = CompositionLocalKt.compositionLocalOf(SnapshotStateKt.structuralEqualityPolicy(), new Function0() { // from class: androidx.compose.material3.TextKt$$ExternalSyntheticLambda0
        @Override // kotlin.jvm.functions.Function0
        public final Object invoke() {
            TextStyle defaultTextStyle;
            defaultTextStyle = TypographyTokensKt.getDefaultTextStyle();
            return defaultTextStyle;
        }
    });

    static final Unit ProvideTextStyle$lambda$20(TextStyle textStyle, Function2 function2, int i, Composer composer, int i2) {
        ProvideTextStyle(textStyle, function2, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    static final Unit Text_IbK3jfQ$lambda$12(AnnotatedString annotatedString, Modifier modifier, long j, long j2, FontStyle fontStyle, FontWeight fontWeight, FontFamily fontFamily, long j3, TextDecoration textDecoration, TextAlign textAlign, long j4, int i, boolean z, int i2, int i3, Map map, Function1 function1, TextStyle textStyle, int i4, int i5, int i6, Composer composer, int i7) {
        m2921TextIbK3jfQ(annotatedString, modifier, j, j2, fontStyle, fontWeight, fontFamily, j3, textDecoration, textAlign, j4, i, z, i2, i3, map, function1, textStyle, composer, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), RecomposeScopeImplKt.updateChangedFlags(i5), i6);
        return Unit.INSTANCE;
    }

    static final Unit Text_Nvy7gAk$lambda$2(String str, Modifier modifier, long j, TextAutoSize textAutoSize, long j2, FontStyle fontStyle, FontWeight fontWeight, FontFamily fontFamily, long j3, TextDecoration textDecoration, TextAlign textAlign, long j4, int i, boolean z, int i2, int i3, Function1 function1, TextStyle textStyle, int i4, int i5, int i6, Composer composer, int i7) {
        m2922TextNvy7gAk(str, modifier, j, textAutoSize, j2, fontStyle, fontWeight, fontFamily, j3, textDecoration, textAlign, j4, i, z, i2, i3, function1, textStyle, composer, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), RecomposeScopeImplKt.updateChangedFlags(i5), i6);
        return Unit.INSTANCE;
    }

    static final Unit Text_Z58ophY$lambda$8(AnnotatedString annotatedString, Modifier modifier, long j, TextAutoSize textAutoSize, long j2, FontStyle fontStyle, FontWeight fontWeight, FontFamily fontFamily, long j3, TextDecoration textDecoration, TextAlign textAlign, long j4, int i, boolean z, int i2, int i3, Map map, Function1 function1, TextStyle textStyle, int i4, int i5, int i6, Composer composer, int i7) {
        m2923TextZ58ophY(annotatedString, modifier, j, textAutoSize, j2, fontStyle, fontWeight, fontFamily, j3, textDecoration, textAlign, j4, i, z, i2, i3, map, function1, textStyle, composer, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), RecomposeScopeImplKt.updateChangedFlags(i5), i6);
        return Unit.INSTANCE;
    }

    static final Unit Text__4IGK_g$lambda$18(AnnotatedString annotatedString, Modifier modifier, long j, long j2, FontStyle fontStyle, FontWeight fontWeight, FontFamily fontFamily, long j3, TextDecoration textDecoration, TextAlign textAlign, long j4, int i, boolean z, int i2, Map map, Function1 function1, TextStyle textStyle, int i3, int i4, int i5, Composer composer, int i6) {
        m2919Text4IGK_g(annotatedString, modifier, j, j2, fontStyle, fontWeight, fontFamily, j3, textDecoration, textAlign, j4, i, z, i2, map, function1, textStyle, composer, RecomposeScopeImplKt.updateChangedFlags(i3 | 1), RecomposeScopeImplKt.updateChangedFlags(i4), i5);
        return Unit.INSTANCE;
    }

    static final Unit Text__4IGK_g$lambda$9(String str, Modifier modifier, long j, long j2, FontStyle fontStyle, FontWeight fontWeight, FontFamily fontFamily, long j3, TextDecoration textDecoration, TextAlign textAlign, long j4, int i, boolean z, int i2, int i3, Function1 function1, TextStyle textStyle, int i4, int i5, int i6, Composer composer, int i7) {
        m2920Text4IGK_g(str, modifier, j, j2, fontStyle, fontWeight, fontFamily, j3, textDecoration, textAlign, j4, i, z, i2, i3, function1, textStyle, composer, RecomposeScopeImplKt.updateChangedFlags(i4 | 1), RecomposeScopeImplKt.updateChangedFlags(i5), i6);
        return Unit.INSTANCE;
    }

    static final Unit Text_fLXpl1I$lambda$15(String str, Modifier modifier, long j, long j2, FontStyle fontStyle, FontWeight fontWeight, FontFamily fontFamily, long j3, TextDecoration textDecoration, TextAlign textAlign, long j4, int i, boolean z, int i2, Function1 function1, TextStyle textStyle, int i3, int i4, int i5, Composer composer, int i6) {
        m2924TextfLXpl1I(str, modifier, j, j2, fontStyle, fontWeight, fontFamily, j3, textDecoration, textAlign, j4, i, z, i2, function1, textStyle, composer, RecomposeScopeImplKt.updateChangedFlags(i3 | 1), RecomposeScopeImplKt.updateChangedFlags(i4), i5);
        return Unit.INSTANCE;
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x004e  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x006c  */
    /* JADX WARN: Removed duplicated region for block: B:153:0x045b  */
    /* JADX WARN: Removed duplicated region for block: B:155:0x0201  */
    /* JADX WARN: Removed duplicated region for block: B:162:0x01e7  */
    /* JADX WARN: Removed duplicated region for block: B:169:0x01cb  */
    /* JADX WARN: Removed duplicated region for block: B:175:0x01a9  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x008d  */
    /* JADX WARN: Removed duplicated region for block: B:182:0x018a  */
    /* JADX WARN: Removed duplicated region for block: B:189:0x016c  */
    /* JADX WARN: Removed duplicated region for block: B:196:0x014b  */
    /* JADX WARN: Removed duplicated region for block: B:204:0x012a  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00af  */
    /* JADX WARN: Removed duplicated region for block: B:211:0x010f  */
    /* JADX WARN: Removed duplicated region for block: B:218:0x00ee  */
    /* JADX WARN: Removed duplicated region for block: B:225:0x00d2  */
    /* JADX WARN: Removed duplicated region for block: B:232:0x00b4  */
    /* JADX WARN: Removed duplicated region for block: B:239:0x0092  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00cd  */
    /* JADX WARN: Removed duplicated region for block: B:246:0x006f  */
    /* JADX WARN: Removed duplicated region for block: B:253:0x0051  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00eb  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x010c  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x0127  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x0146  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x0169  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0187  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x01a6  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x01c6  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x01e4  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x01fe  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x0218  */
    /* JADX WARN: Removed duplicated region for block: B:68:0x0237  */
    /* JADX WARN: Removed duplicated region for block: B:73:0x024d  */
    /* JADX WARN: Removed duplicated region for block: B:96:0x0482  */
    /* JADX WARN: Removed duplicated region for block: B:99:? A[RETURN, SYNTHETIC] */
    /* renamed from: Text-Nvy7gAk, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void m2922TextNvy7gAk(final String str, Modifier modifier, long j, TextAutoSize textAutoSize, long j2, FontStyle fontStyle, FontWeight fontWeight, FontFamily fontFamily, long j3, TextDecoration textDecoration, TextAlign textAlign, long j4, int i, boolean z, int i2, int i3, Function1<? super TextLayoutResult, Unit> function1, TextStyle textStyle, Composer composer, final int i4, final int i5, final int i6) {
        int i7;
        Modifier modifier2;
        int i8;
        int i9;
        TextAutoSize textAutoSize2;
        int i10;
        long j5;
        int i11;
        FontStyle fontStyle2;
        int i12;
        FontWeight fontWeight2;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        int i22;
        int i23;
        int i24;
        int i25;
        int i26;
        int i27;
        int i28;
        int i29;
        Composer composer2;
        final long j6;
        final boolean z2;
        final int i30;
        final int i31;
        final Function1<? super TextLayoutResult, Unit> function12;
        final TextStyle textStyle2;
        final int i32;
        final TextAutoSize textAutoSize3;
        final FontStyle fontStyle3;
        final Modifier modifier3;
        final long j7;
        final FontWeight fontWeight3;
        final FontFamily fontFamily2;
        final long j8;
        final TextDecoration textDecoration2;
        final TextAlign textAlign2;
        final long j9;
        ScopeUpdateScope endRestartGroup;
        long m4828getUnspecified0d7_KjU;
        TextDecoration textDecoration3;
        TextAlign textAlign3;
        long j10;
        long j11;
        int i33;
        FontFamily fontFamily3;
        boolean z3;
        FontWeight fontWeight4;
        long j12;
        int i34;
        TextStyle textStyle3;
        FontStyle fontStyle4;
        Function1<? super TextLayoutResult, Unit> function13;
        int i35;
        long j13;
        long m6873getColor0d7_KjU;
        Composer startRestartGroup = composer.startRestartGroup(1809465675);
        ComposerKt.sourceInformation(startRestartGroup, "C(Text)N(text,modifier,color:c#ui.graphics.Color,autoSize,fontSize:c#ui.unit.TextUnit,fontStyle:c#ui.text.font.FontStyle,fontWeight,fontFamily,letterSpacing:c#ui.unit.TextUnit,textDecoration,textAlign:c#ui.text.style.TextAlign,lineHeight:c#ui.unit.TextUnit,overflow:c#ui.text.style.TextOverflow,softWrap,maxLines,minLines,onTextLayout,style)124@6409L698:Text.kt#uh7d8r");
        if ((i6 & 1) != 0) {
            i7 = i4 | 6;
        } else if ((i4 & 6) == 0) {
            i7 = (startRestartGroup.changed(str) ? 4 : 2) | i4;
        } else {
            i7 = i4;
        }
        int i36 = i6 & 2;
        if (i36 != 0) {
            i7 |= 48;
        } else if ((i4 & 48) == 0) {
            modifier2 = modifier;
            i7 |= startRestartGroup.changed(modifier2) ? 32 : 16;
            i8 = i6 & 4;
            if (i8 == 0) {
                i7 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            } else if ((i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                i7 |= startRestartGroup.changed(j) ? 256 : 128;
            }
            i9 = i6 & 8;
            if (i9 == 0) {
                i7 |= 3072;
            } else if ((i4 & 3072) == 0) {
                textAutoSize2 = textAutoSize;
                i7 |= startRestartGroup.changedInstance(textAutoSize2) ? 2048 : 1024;
                i10 = i6 & 16;
                if (i10 != 0) {
                    i7 |= 24576;
                    j5 = j2;
                } else {
                    j5 = j2;
                    if ((i4 & 24576) == 0) {
                        i7 |= startRestartGroup.changed(j5) ? 16384 : 8192;
                    }
                }
                i11 = i6 & 32;
                if (i11 != 0) {
                    i7 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                    fontStyle2 = fontStyle;
                } else {
                    fontStyle2 = fontStyle;
                    if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                        i7 |= startRestartGroup.changed(fontStyle2) ? 131072 : 65536;
                    }
                }
                i12 = i6 & 64;
                if (i12 != 0) {
                    i7 |= 1572864;
                    fontWeight2 = fontWeight;
                } else {
                    fontWeight2 = fontWeight;
                    if ((i4 & 1572864) == 0) {
                        i7 |= startRestartGroup.changed(fontWeight2) ? 1048576 : 524288;
                    }
                }
                i13 = i6 & 128;
                if (i13 != 0) {
                    i7 |= 12582912;
                } else if ((i4 & 12582912) == 0) {
                    i14 = i13;
                    i7 |= startRestartGroup.changed(fontFamily) ? 8388608 : 4194304;
                    i15 = i6 & 256;
                    if (i15 == 0) {
                        i7 |= 100663296;
                    } else if ((i4 & 100663296) == 0) {
                        i7 |= startRestartGroup.changed(j3) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                    }
                    i16 = i6 & 512;
                    if (i16 == 0) {
                        i7 |= 805306368;
                    } else if ((i4 & 805306368) == 0) {
                        i17 = i15;
                        i7 |= startRestartGroup.changed(textDecoration) ? 536870912 : 268435456;
                        i18 = i6 & 1024;
                        if (i18 != 0) {
                            i20 = i5 | 6;
                            i19 = i18;
                        } else if ((i5 & 6) == 0) {
                            i19 = i18;
                            i20 = i5 | (startRestartGroup.changed(textAlign) ? 4 : 2);
                        } else {
                            i19 = i18;
                            i20 = i5;
                        }
                        i21 = i6 & 2048;
                        if (i21 != 0) {
                            i20 |= 48;
                        } else if ((i5 & 48) == 0) {
                            i20 |= startRestartGroup.changed(j4) ? 32 : 16;
                        }
                        int i37 = i20;
                        i22 = i6 & 4096;
                        if (i22 != 0) {
                            i37 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                        } else if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                            i23 = i;
                            i37 |= startRestartGroup.changed(i23) ? 256 : 128;
                            i24 = i6 & 8192;
                            if (i24 == 0) {
                                i25 = i37 | 3072;
                            } else {
                                int i38 = i37;
                                if ((i5 & 3072) == 0) {
                                    i25 = i38 | (startRestartGroup.changed(z) ? 2048 : 1024);
                                } else {
                                    i25 = i38;
                                }
                            }
                            i26 = i6 & 16384;
                            if (i26 == 0) {
                                i27 = i25 | 24576;
                            } else {
                                i27 = i25;
                                if ((i5 & 24576) == 0) {
                                    i27 |= startRestartGroup.changed(i2) ? 16384 : 8192;
                                }
                            }
                            i28 = i6 & 32768;
                            if (i28 == 0) {
                                i27 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                            } else if ((i5 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                i27 |= startRestartGroup.changed(i3) ? 131072 : 65536;
                            }
                            i29 = i6 & 65536;
                            if (i29 == 0) {
                                i27 |= 1572864;
                            } else if ((i5 & 1572864) == 0) {
                                i27 |= startRestartGroup.changedInstance(function1) ? 1048576 : 524288;
                            }
                            if ((i5 & 12582912) == 0) {
                                i27 |= ((i6 & 131072) == 0 && startRestartGroup.changed(textStyle)) ? 8388608 : 4194304;
                            }
                            if (!startRestartGroup.shouldExecute((i7 & 306783379) == 306783378 || (i27 & 4793491) != 4793490, i7 & 1)) {
                                startRestartGroup.startDefaults();
                                ComposerKt.sourceInformation(startRestartGroup, "119@6296L7");
                                if ((i4 & 1) != 0 && !startRestartGroup.getDefaultsInvalid()) {
                                    startRestartGroup.skipToGroupEnd();
                                    if ((i6 & 131072) != 0) {
                                        i27 &= -29360129;
                                    }
                                    m4828getUnspecified0d7_KjU = j;
                                    fontFamily3 = fontFamily;
                                    j11 = j3;
                                    textDecoration3 = textDecoration;
                                    textAlign3 = textAlign;
                                    j10 = j4;
                                    z3 = z;
                                    i33 = i2;
                                    i35 = i3;
                                    textStyle3 = textStyle;
                                    fontWeight4 = fontWeight2;
                                    j12 = j5;
                                    i34 = i27;
                                    fontStyle4 = fontStyle2;
                                    function13 = function1;
                                } else {
                                    if (i36 != 0) {
                                        modifier2 = Modifier.INSTANCE;
                                    }
                                    m4828getUnspecified0d7_KjU = i8 != 0 ? Color.INSTANCE.m4828getUnspecified0d7_KjU() : j;
                                    if (i9 != 0) {
                                        textAutoSize2 = null;
                                    }
                                    long m7582getUnspecifiedXSAIIZE = i10 != 0 ? TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE() : j5;
                                    if (i11 != 0) {
                                        fontStyle2 = null;
                                    }
                                    if (i12 != 0) {
                                        fontWeight2 = null;
                                    }
                                    FontFamily fontFamily4 = i14 != 0 ? null : fontFamily;
                                    long m7582getUnspecifiedXSAIIZE2 = i17 != 0 ? TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE() : j3;
                                    TextDecoration textDecoration4 = i16 != 0 ? null : textDecoration;
                                    TextAlign textAlign4 = i19 != 0 ? null : textAlign;
                                    long m7582getUnspecifiedXSAIIZE3 = i21 != 0 ? TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE() : j4;
                                    if (i22 != 0) {
                                        i23 = TextOverflow.INSTANCE.m7312getClipgIe3tQ8();
                                    }
                                    boolean z4 = i24 != 0 ? true : z;
                                    int i39 = i26 != 0 ? Integer.MAX_VALUE : i2;
                                    int i40 = i28 == 0 ? i3 : 1;
                                    Function1<? super TextLayoutResult, Unit> function14 = i29 == 0 ? function1 : null;
                                    if ((i6 & 131072) != 0) {
                                        long j14 = m4828getUnspecified0d7_KjU;
                                        ProvidableCompositionLocal<TextStyle> providableCompositionLocal = LocalTextStyle;
                                        ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                        Object consume = startRestartGroup.consume(providableCompositionLocal);
                                        ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                        textDecoration3 = textDecoration4;
                                        textAlign3 = textAlign4;
                                        j10 = m7582getUnspecifiedXSAIIZE3;
                                        j11 = m7582getUnspecifiedXSAIIZE2;
                                        i33 = i39;
                                        fontFamily3 = fontFamily4;
                                        z3 = z4;
                                        fontWeight4 = fontWeight2;
                                        j12 = m7582getUnspecifiedXSAIIZE;
                                        i34 = i27 & (-29360129);
                                        textStyle3 = (TextStyle) consume;
                                        fontStyle4 = fontStyle2;
                                        m4828getUnspecified0d7_KjU = j14;
                                    } else {
                                        textDecoration3 = textDecoration4;
                                        textAlign3 = textAlign4;
                                        j10 = m7582getUnspecifiedXSAIIZE3;
                                        j11 = m7582getUnspecifiedXSAIIZE2;
                                        i33 = i39;
                                        fontFamily3 = fontFamily4;
                                        z3 = z4;
                                        fontWeight4 = fontWeight2;
                                        j12 = m7582getUnspecifiedXSAIIZE;
                                        i34 = i27;
                                        textStyle3 = textStyle;
                                        fontStyle4 = fontStyle2;
                                    }
                                    function13 = function14;
                                    i35 = i40;
                                }
                                startRestartGroup.endDefaults();
                                if (ComposerKt.isTraceInProgress()) {
                                    j13 = m4828getUnspecified0d7_KjU;
                                    ComposerKt.traceEventStart(1809465675, i7, i34, "androidx.compose.material3.Text (Text.kt:120)");
                                } else {
                                    j13 = m4828getUnspecified0d7_KjU;
                                }
                                startRestartGroup.startReplaceGroup(-565217106);
                                ComposerKt.sourceInformation(startRestartGroup, "");
                                if (j13 != 16) {
                                    m6873getColor0d7_KjU = j13;
                                } else {
                                    startRestartGroup.startReplaceGroup(-565216333);
                                    ComposerKt.sourceInformation(startRestartGroup, "*122@6392L7");
                                    m6873getColor0d7_KjU = textStyle3.m6873getColor0d7_KjU();
                                    if (m6873getColor0d7_KjU == 16) {
                                        ProvidableCompositionLocal<Color> localContentColor = ContentColorKt.getLocalContentColor();
                                        ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                        Object consume2 = startRestartGroup.consume(localContentColor);
                                        ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                        m6873getColor0d7_KjU = ((Color) consume2).m4802unboximpl();
                                    }
                                    startRestartGroup.endReplaceGroup();
                                }
                                startRestartGroup.endReplaceGroup();
                                long j15 = m6873getColor0d7_KjU;
                                int i41 = i34;
                                TextStyle m6863mergedA7vx0o$default = TextStyle.m6863mergedA7vx0o$default(textStyle3, j15, j12, fontWeight4, fontStyle4, null, fontFamily3, null, j11, null, null, null, 0L, textDecoration3, null, null, textAlign3 != null ? textAlign3.getValue() : TextAlign.INSTANCE.m7267getUnspecifiede0LSkKk(), 0, j10, null, null, 0, 0, null, null, 16609104, null);
                                int i42 = (i7 & 126) | ((i41 >> 9) & V4Signature.MAX_SIGNING_INFOS_SIZE);
                                int i43 = i41 << 6;
                                boolean z5 = z3;
                                int i44 = i33;
                                int i45 = i35;
                                Function1<? super TextLayoutResult, Unit> function15 = function13;
                                BasicTextKt.m1406BasicTextRWo7tUw(str, modifier2, m6863mergedA7vx0o$default, function15, i23, z5, i44, i45, (ColorProducer) null, textAutoSize2, startRestartGroup, i42 | (57344 & i43) | (458752 & i43) | (3670016 & i43) | (i43 & 29360128) | ((i7 << 18) & 1879048192), 256);
                                composer2 = startRestartGroup;
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                                FontWeight fontWeight5 = fontWeight4;
                                i32 = i23;
                                textAutoSize3 = textAutoSize2;
                                fontWeight3 = fontWeight5;
                                textAlign2 = textAlign3;
                                i30 = i44;
                                function12 = function15;
                                modifier3 = modifier2;
                                j7 = j12;
                                fontStyle3 = fontStyle4;
                                fontFamily2 = fontFamily3;
                                i31 = i45;
                                textDecoration2 = textDecoration3;
                                j9 = j10;
                                j6 = j13;
                                z2 = z5;
                                long j16 = j11;
                                textStyle2 = textStyle3;
                                j8 = j16;
                            } else {
                                composer2 = startRestartGroup;
                                composer2.skipToGroupEnd();
                                j6 = j;
                                z2 = z;
                                i30 = i2;
                                i31 = i3;
                                function12 = function1;
                                textStyle2 = textStyle;
                                i32 = i23;
                                textAutoSize3 = textAutoSize2;
                                fontStyle3 = fontStyle2;
                                modifier3 = modifier2;
                                j7 = j5;
                                fontWeight3 = fontWeight2;
                                fontFamily2 = fontFamily;
                                j8 = j3;
                                textDecoration2 = textDecoration;
                                textAlign2 = textAlign;
                                j9 = j4;
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup == null) {
                                endRestartGroup.updateScope(new Function2() { // from class: androidx.compose.material3.TextKt$$ExternalSyntheticLambda3
                                    @Override // kotlin.jvm.functions.Function2
                                    public final Object invoke(Object obj, Object obj2) {
                                        return TextKt.Text_Nvy7gAk$lambda$2(str, modifier3, j6, textAutoSize3, j7, fontStyle3, fontWeight3, fontFamily2, j8, textDecoration2, textAlign2, j9, i32, z2, i30, i31, function12, textStyle2, i4, i5, i6, (Composer) obj, ((Integer) obj2).intValue());
                                    }
                                });
                                return;
                            }
                            return;
                        }
                        i23 = i;
                        i24 = i6 & 8192;
                        if (i24 == 0) {
                        }
                        i26 = i6 & 16384;
                        if (i26 == 0) {
                        }
                        i28 = i6 & 32768;
                        if (i28 == 0) {
                        }
                        i29 = i6 & 65536;
                        if (i29 == 0) {
                        }
                        if ((i5 & 12582912) == 0) {
                        }
                        if (!startRestartGroup.shouldExecute((i7 & 306783379) == 306783378 || (i27 & 4793491) != 4793490, i7 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup == null) {
                        }
                    }
                    i17 = i15;
                    i18 = i6 & 1024;
                    if (i18 != 0) {
                    }
                    i21 = i6 & 2048;
                    if (i21 != 0) {
                    }
                    int i372 = i20;
                    i22 = i6 & 4096;
                    if (i22 != 0) {
                    }
                    i23 = i;
                    i24 = i6 & 8192;
                    if (i24 == 0) {
                    }
                    i26 = i6 & 16384;
                    if (i26 == 0) {
                    }
                    i28 = i6 & 32768;
                    if (i28 == 0) {
                    }
                    i29 = i6 & 65536;
                    if (i29 == 0) {
                    }
                    if ((i5 & 12582912) == 0) {
                    }
                    if (!startRestartGroup.shouldExecute((i7 & 306783379) == 306783378 || (i27 & 4793491) != 4793490, i7 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup == null) {
                    }
                }
                i14 = i13;
                i15 = i6 & 256;
                if (i15 == 0) {
                }
                i16 = i6 & 512;
                if (i16 == 0) {
                }
                i17 = i15;
                i18 = i6 & 1024;
                if (i18 != 0) {
                }
                i21 = i6 & 2048;
                if (i21 != 0) {
                }
                int i3722 = i20;
                i22 = i6 & 4096;
                if (i22 != 0) {
                }
                i23 = i;
                i24 = i6 & 8192;
                if (i24 == 0) {
                }
                i26 = i6 & 16384;
                if (i26 == 0) {
                }
                i28 = i6 & 32768;
                if (i28 == 0) {
                }
                i29 = i6 & 65536;
                if (i29 == 0) {
                }
                if ((i5 & 12582912) == 0) {
                }
                if (!startRestartGroup.shouldExecute((i7 & 306783379) == 306783378 || (i27 & 4793491) != 4793490, i7 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup == null) {
                }
            }
            textAutoSize2 = textAutoSize;
            i10 = i6 & 16;
            if (i10 != 0) {
            }
            i11 = i6 & 32;
            if (i11 != 0) {
            }
            i12 = i6 & 64;
            if (i12 != 0) {
            }
            i13 = i6 & 128;
            if (i13 != 0) {
            }
            i14 = i13;
            i15 = i6 & 256;
            if (i15 == 0) {
            }
            i16 = i6 & 512;
            if (i16 == 0) {
            }
            i17 = i15;
            i18 = i6 & 1024;
            if (i18 != 0) {
            }
            i21 = i6 & 2048;
            if (i21 != 0) {
            }
            int i37222 = i20;
            i22 = i6 & 4096;
            if (i22 != 0) {
            }
            i23 = i;
            i24 = i6 & 8192;
            if (i24 == 0) {
            }
            i26 = i6 & 16384;
            if (i26 == 0) {
            }
            i28 = i6 & 32768;
            if (i28 == 0) {
            }
            i29 = i6 & 65536;
            if (i29 == 0) {
            }
            if ((i5 & 12582912) == 0) {
            }
            if (!startRestartGroup.shouldExecute((i7 & 306783379) == 306783378 || (i27 & 4793491) != 4793490, i7 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup == null) {
            }
        }
        modifier2 = modifier;
        i8 = i6 & 4;
        if (i8 == 0) {
        }
        i9 = i6 & 8;
        if (i9 == 0) {
        }
        textAutoSize2 = textAutoSize;
        i10 = i6 & 16;
        if (i10 != 0) {
        }
        i11 = i6 & 32;
        if (i11 != 0) {
        }
        i12 = i6 & 64;
        if (i12 != 0) {
        }
        i13 = i6 & 128;
        if (i13 != 0) {
        }
        i14 = i13;
        i15 = i6 & 256;
        if (i15 == 0) {
        }
        i16 = i6 & 512;
        if (i16 == 0) {
        }
        i17 = i15;
        i18 = i6 & 1024;
        if (i18 != 0) {
        }
        i21 = i6 & 2048;
        if (i21 != 0) {
        }
        int i372222 = i20;
        i22 = i6 & 4096;
        if (i22 != 0) {
        }
        i23 = i;
        i24 = i6 & 8192;
        if (i24 == 0) {
        }
        i26 = i6 & 16384;
        if (i26 == 0) {
        }
        i28 = i6 & 32768;
        if (i28 == 0) {
        }
        i29 = i6 & 65536;
        if (i29 == 0) {
        }
        if ((i5 & 12582912) == 0) {
        }
        if (!startRestartGroup.shouldExecute((i7 & 306783379) == 306783378 || (i27 & 4793491) != 4793490, i7 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup == null) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:106:0x0511  */
    /* JADX WARN: Removed duplicated region for block: B:109:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:10:0x004d  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x006d  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x008b  */
    /* JADX WARN: Removed duplicated region for block: B:170:0x04e8  */
    /* JADX WARN: Removed duplicated region for block: B:172:0x0221  */
    /* JADX WARN: Removed duplicated region for block: B:179:0x0207  */
    /* JADX WARN: Removed duplicated region for block: B:186:0x01ed  */
    /* JADX WARN: Removed duplicated region for block: B:193:0x01d3  */
    /* JADX WARN: Removed duplicated region for block: B:199:0x01b3  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x00ad  */
    /* JADX WARN: Removed duplicated region for block: B:206:0x0193  */
    /* JADX WARN: Removed duplicated region for block: B:214:0x0172  */
    /* JADX WARN: Removed duplicated region for block: B:221:0x0153  */
    /* JADX WARN: Removed duplicated region for block: B:229:0x0130  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x00cb  */
    /* JADX WARN: Removed duplicated region for block: B:236:0x010d  */
    /* JADX WARN: Removed duplicated region for block: B:243:0x00ec  */
    /* JADX WARN: Removed duplicated region for block: B:250:0x00d0  */
    /* JADX WARN: Removed duplicated region for block: B:257:0x00b2  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x00e9  */
    /* JADX WARN: Removed duplicated region for block: B:264:0x0090  */
    /* JADX WARN: Removed duplicated region for block: B:271:0x0070  */
    /* JADX WARN: Removed duplicated region for block: B:278:0x0052  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x010a  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x012d  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x014e  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x016f  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0190  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x01b0  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x01d0  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x01ea  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x0204  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x021e  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x023a  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x025b  */
    /* JADX WARN: Removed duplicated region for block: B:76:0x0270  */
    /* renamed from: Text-Z58ophY, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void m2923TextZ58ophY(final AnnotatedString annotatedString, Modifier modifier, long j, TextAutoSize textAutoSize, long j2, FontStyle fontStyle, FontWeight fontWeight, FontFamily fontFamily, long j3, TextDecoration textDecoration, TextAlign textAlign, long j4, int i, boolean z, int i2, int i3, Map<String, InlineTextContent> map, Function1<? super TextLayoutResult, Unit> function1, TextStyle textStyle, Composer composer, final int i4, final int i5, final int i6) {
        int i7;
        Modifier modifier2;
        int i8;
        long j5;
        int i9;
        int i10;
        long j6;
        int i11;
        FontStyle fontStyle2;
        int i12;
        FontWeight fontWeight2;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        int i22;
        int i23;
        int i24;
        int i25;
        int i26;
        int i27;
        int i28;
        int i29;
        int i30;
        int i31;
        Composer composer2;
        final TextAutoSize textAutoSize2;
        final int i32;
        final boolean z2;
        final int i33;
        final int i34;
        final Map<String, InlineTextContent> map2;
        final Function1<? super TextLayoutResult, Unit> function12;
        final TextStyle textStyle2;
        final long j7;
        final Modifier modifier3;
        final FontStyle fontStyle3;
        final FontFamily fontFamily2;
        final long j8;
        final TextDecoration textDecoration2;
        final FontWeight fontWeight3;
        final long j9;
        final TextAlign textAlign2;
        final long j10;
        ScopeUpdateScope endRestartGroup;
        int m7312getClipgIe3tQ8;
        boolean z3;
        int i35;
        int i36;
        Map<String, InlineTextContent> emptyMap;
        TextAutoSize textAutoSize3;
        Function1<? super TextLayoutResult, Unit> function13;
        TextAlign textAlign3;
        TextAutoSize textAutoSize4;
        Function1<? super TextLayoutResult, Unit> function14;
        TextStyle textStyle3;
        FontWeight fontWeight4;
        FontFamily fontFamily3;
        TextDecoration textDecoration3;
        FontStyle fontStyle4;
        long j11;
        long j12;
        long j13;
        int i37;
        long j14;
        Composer startRestartGroup = composer.startRestartGroup(292247417);
        ComposerKt.sourceInformation(startRestartGroup, "C(Text)N(text,modifier,color:c#ui.graphics.Color,autoSize,fontSize:c#ui.unit.TextUnit,fontStyle:c#ui.text.font.FontStyle,fontWeight,fontFamily,letterSpacing:c#ui.unit.TextUnit,textDecoration,textAlign:c#ui.text.style.TextAlign,lineHeight:c#ui.unit.TextUnit,overflow:c#ui.text.style.TextOverflow,softWrap,maxLines,minLines,inlineContent,onTextLayout,style)230@11970L24,232@12040L73,234@12119L759:Text.kt#uh7d8r");
        if ((i6 & 1) != 0) {
            i7 = i4 | 6;
        } else if ((i4 & 6) == 0) {
            i7 = (startRestartGroup.changed(annotatedString) ? 4 : 2) | i4;
        } else {
            i7 = i4;
        }
        int i38 = i6 & 2;
        if (i38 != 0) {
            i7 |= 48;
        } else if ((i4 & 48) == 0) {
            modifier2 = modifier;
            i7 |= startRestartGroup.changed(modifier2) ? 32 : 16;
            i8 = i6 & 4;
            if (i8 == 0) {
                i7 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                j5 = j;
            } else {
                j5 = j;
                if ((i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                    i7 |= startRestartGroup.changed(j5) ? 256 : 128;
                }
            }
            i9 = i6 & 8;
            if (i9 == 0) {
                i7 |= 3072;
            } else if ((i4 & 3072) == 0) {
                i7 |= startRestartGroup.changedInstance(textAutoSize) ? 2048 : 1024;
            }
            i10 = i6 & 16;
            if (i10 == 0) {
                i7 |= 24576;
                j6 = j2;
            } else {
                j6 = j2;
                if ((i4 & 24576) == 0) {
                    i7 |= startRestartGroup.changed(j6) ? 16384 : 8192;
                }
            }
            i11 = i6 & 32;
            if (i11 == 0) {
                i7 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                fontStyle2 = fontStyle;
            } else {
                fontStyle2 = fontStyle;
                if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                    i7 |= startRestartGroup.changed(fontStyle2) ? 131072 : 65536;
                }
            }
            i12 = i6 & 64;
            if (i12 == 0) {
                i7 |= 1572864;
                fontWeight2 = fontWeight;
            } else {
                fontWeight2 = fontWeight;
                if ((i4 & 1572864) == 0) {
                    i7 |= startRestartGroup.changed(fontWeight2) ? 1048576 : 524288;
                }
            }
            i13 = i6 & 128;
            if (i13 == 0) {
                i7 |= 12582912;
            } else if ((i4 & 12582912) == 0) {
                i14 = i13;
                i7 |= startRestartGroup.changed(fontFamily) ? 8388608 : 4194304;
                i15 = i6 & 256;
                if (i15 != 0) {
                    i7 |= 100663296;
                } else if ((i4 & 100663296) == 0) {
                    i16 = i7 | (startRestartGroup.changed(j3) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432);
                    i17 = i6 & 512;
                    if (i17 == 0) {
                        i16 |= 805306368;
                    } else if ((i4 & 805306368) == 0) {
                        i18 = i17;
                        i16 |= startRestartGroup.changed(textDecoration) ? 536870912 : 268435456;
                        i19 = i16;
                        i20 = i6 & 1024;
                        if (i20 != 0) {
                            i21 = i5 | 6;
                        } else if ((i5 & 6) == 0) {
                            i21 = i5 | (startRestartGroup.changed(textAlign) ? 4 : 2);
                        } else {
                            i21 = i5;
                        }
                        i22 = i6 & 2048;
                        if (i22 != 0) {
                            i21 |= 48;
                        } else if ((i5 & 48) == 0) {
                            i23 = i22;
                            i21 |= startRestartGroup.changed(j4) ? 32 : 16;
                            int i39 = i21;
                            i24 = i6 & 4096;
                            if (i24 == 0) {
                                i25 = i39 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                            } else {
                                int i40 = i39;
                                if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                    i40 |= startRestartGroup.changed(i) ? 256 : 128;
                                }
                                i25 = i40;
                            }
                            i26 = i6 & 8192;
                            if (i26 == 0) {
                                i27 = i25 | 3072;
                            } else {
                                int i41 = i25;
                                if ((i5 & 3072) == 0) {
                                    i27 = i41 | (startRestartGroup.changed(z) ? 2048 : 1024);
                                } else {
                                    i27 = i41;
                                }
                            }
                            i28 = i6 & 16384;
                            if (i28 == 0) {
                                i27 |= 24576;
                            } else if ((i5 & 24576) == 0) {
                                i27 |= startRestartGroup.changed(i2) ? 16384 : 8192;
                            }
                            i29 = i6 & 32768;
                            if (i29 == 0) {
                                i27 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                            } else if ((i5 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                i27 |= startRestartGroup.changed(i3) ? 131072 : 65536;
                            }
                            i30 = i6 & 65536;
                            if (i30 == 0) {
                                i27 |= 1572864;
                            } else if ((i5 & 1572864) == 0) {
                                i27 |= startRestartGroup.changedInstance(map) ? 1048576 : 524288;
                            }
                            i31 = i6 & 131072;
                            if (i31 == 0) {
                                i27 |= 12582912;
                            } else if ((i5 & 12582912) == 0) {
                                i27 |= startRestartGroup.changedInstance(function1) ? 8388608 : 4194304;
                            }
                            if ((i5 & 100663296) == 0) {
                                i27 |= ((i6 & 262144) == 0 && startRestartGroup.changed(textStyle)) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                            }
                            if (!startRestartGroup.shouldExecute((i19 & 306783379) == 306783378 || (38347923 & i27) != 38347922, i19 & 1)) {
                                startRestartGroup.startDefaults();
                                ComposerKt.sourceInformation(startRestartGroup, "226@11800L2,227@11842L7");
                                if ((i4 & 1) != 0 && !startRestartGroup.getDefaultsInvalid()) {
                                    startRestartGroup.skipToGroupEnd();
                                    if ((i6 & 262144) != 0) {
                                        i27 &= -234881025;
                                    }
                                    textAutoSize4 = textAutoSize;
                                    fontFamily3 = fontFamily;
                                    j12 = j3;
                                    textDecoration3 = textDecoration;
                                    textAlign3 = textAlign;
                                    j13 = j4;
                                    m7312getClipgIe3tQ8 = i;
                                    z3 = z;
                                    i35 = i2;
                                    i36 = i3;
                                    emptyMap = map;
                                    textStyle3 = textStyle;
                                    fontWeight4 = fontWeight2;
                                    fontStyle4 = fontStyle2;
                                    j11 = j6;
                                    i37 = i27;
                                    function14 = function1;
                                } else {
                                    if (i38 != 0) {
                                        modifier2 = Modifier.INSTANCE;
                                    }
                                    if (i8 != 0) {
                                        j5 = Color.INSTANCE.m4828getUnspecified0d7_KjU();
                                    }
                                    TextAutoSize textAutoSize5 = i9 != 0 ? null : textAutoSize;
                                    if (i10 != 0) {
                                        j6 = TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE();
                                    }
                                    if (i11 != 0) {
                                        fontStyle2 = null;
                                    }
                                    if (i12 != 0) {
                                        fontWeight2 = null;
                                    }
                                    FontFamily fontFamily4 = i14 != 0 ? null : fontFamily;
                                    long m7582getUnspecifiedXSAIIZE = i15 != 0 ? TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE() : j3;
                                    TextDecoration textDecoration4 = i18 != 0 ? null : textDecoration;
                                    TextAlign textAlign4 = i20 == 0 ? textAlign : null;
                                    long m7582getUnspecifiedXSAIIZE2 = i23 != 0 ? TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE() : j4;
                                    m7312getClipgIe3tQ8 = i24 != 0 ? TextOverflow.INSTANCE.m7312getClipgIe3tQ8() : i;
                                    z3 = i26 != 0 ? true : z;
                                    i35 = i28 != 0 ? Integer.MAX_VALUE : i2;
                                    i36 = i29 != 0 ? 1 : i3;
                                    emptyMap = i30 != 0 ? MapsKt.emptyMap() : map;
                                    TextAlign textAlign5 = textAlign4;
                                    if (i31 != 0) {
                                        textAutoSize3 = textAutoSize5;
                                        ComposerKt.sourceInformationMarkerStart(startRestartGroup, 1676916987, "CC(remember):Text.kt#9igjgp");
                                        Object rememberedValue = startRestartGroup.rememberedValue();
                                        if (rememberedValue == Composer.INSTANCE.getEmpty()) {
                                            rememberedValue = new Function1() { // from class: androidx.compose.material3.TextKt$$ExternalSyntheticLambda4
                                                @Override // kotlin.jvm.functions.Function1
                                                public final Object invoke(Object obj) {
                                                    Unit unit;
                                                    unit = Unit.INSTANCE;
                                                    return unit;
                                                }
                                            };
                                            startRestartGroup.updateRememberedValue(rememberedValue);
                                        }
                                        function13 = (Function1) rememberedValue;
                                        ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    } else {
                                        textAutoSize3 = textAutoSize5;
                                        function13 = function1;
                                    }
                                    if ((i6 & 262144) != 0) {
                                        ProvidableCompositionLocal<TextStyle> providableCompositionLocal = LocalTextStyle;
                                        Function1<? super TextLayoutResult, Unit> function15 = function13;
                                        ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                        Object consume = startRestartGroup.consume(providableCompositionLocal);
                                        ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                        textAlign3 = textAlign5;
                                        textStyle3 = (TextStyle) consume;
                                        fontWeight4 = fontWeight2;
                                        fontFamily3 = fontFamily4;
                                        textDecoration3 = textDecoration4;
                                        fontStyle4 = fontStyle2;
                                        j11 = j6;
                                        j12 = m7582getUnspecifiedXSAIIZE;
                                        j13 = m7582getUnspecifiedXSAIIZE2;
                                        textAutoSize4 = textAutoSize3;
                                        i37 = i27 & (-234881025);
                                        function14 = function15;
                                    } else {
                                        Function1<? super TextLayoutResult, Unit> function16 = function13;
                                        int i42 = i27;
                                        textAlign3 = textAlign5;
                                        textAutoSize4 = textAutoSize3;
                                        function14 = function16;
                                        textStyle3 = textStyle;
                                        fontWeight4 = fontWeight2;
                                        fontFamily3 = fontFamily4;
                                        textDecoration3 = textDecoration4;
                                        fontStyle4 = fontStyle2;
                                        j11 = j6;
                                        j12 = m7582getUnspecifiedXSAIIZE;
                                        j13 = m7582getUnspecifiedXSAIIZE2;
                                        i37 = i42;
                                    }
                                }
                                startRestartGroup.endDefaults();
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(292247417, i19, i37, "androidx.compose.material3.Text (Text.kt:228)");
                                }
                                startRestartGroup.startReplaceGroup(1676919644);
                                ComposerKt.sourceInformation(startRestartGroup, "");
                                if (j5 != 16) {
                                    j14 = j5;
                                } else {
                                    startRestartGroup.startReplaceGroup(1676920417);
                                    ComposerKt.sourceInformation(startRestartGroup, "*229@11937L7");
                                    long m6873getColor0d7_KjU = textStyle3.m6873getColor0d7_KjU();
                                    if (m6873getColor0d7_KjU == 16) {
                                        ProvidableCompositionLocal<Color> localContentColor = ContentColorKt.getLocalContentColor();
                                        ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                        Object consume2 = startRestartGroup.consume(localContentColor);
                                        ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                        m6873getColor0d7_KjU = ((Color) consume2).m4802unboximpl();
                                    }
                                    startRestartGroup.endReplaceGroup();
                                    j14 = m6873getColor0d7_KjU;
                                }
                                startRestartGroup.endReplaceGroup();
                                TextLinkStyles rememberTextLinkStyles = rememberTextLinkStyles(startRestartGroup, 0);
                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, 1676924738, "CC(remember):Text.kt#9igjgp");
                                boolean changed = ((i19 & 14) == 4) | startRestartGroup.changed(rememberTextLinkStyles);
                                Object rememberedValue2 = startRestartGroup.rememberedValue();
                                if (changed || rememberedValue2 == Composer.INSTANCE.getEmpty()) {
                                    rememberedValue2 = createTextWithLinkStyles(annotatedString, rememberTextLinkStyles);
                                    startRestartGroup.updateRememberedValue(rememberedValue2);
                                }
                                AnnotatedString annotatedString2 = (AnnotatedString) rememberedValue2;
                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                TextStyle m6863mergedA7vx0o$default = TextStyle.m6863mergedA7vx0o$default(textStyle3, j14, j11, fontWeight4, fontStyle4, null, fontFamily3, null, j12, null, null, null, 0L, textDecoration3, null, null, textAlign3 != null ? textAlign3.getValue() : TextAlign.INSTANCE.m7267getUnspecifiede0LSkKk(), 0, j13, null, null, 0, 0, null, null, 16609104, null);
                                int i43 = (i19 & 112) | ((i37 >> 12) & V4Signature.MAX_SIGNING_INFOS_SIZE);
                                int i44 = i37 << 6;
                                TextAutoSize textAutoSize6 = textAutoSize4;
                                Function1<? super TextLayoutResult, Unit> function17 = function14;
                                BasicTextKt.m1404BasicTextCL7eQgs(annotatedString2, modifier2, m6863mergedA7vx0o$default, function17, m7312getClipgIe3tQ8, z3, i35, i36, emptyMap, null, textAutoSize6, startRestartGroup, i43 | (57344 & i44) | (458752 & i44) | (3670016 & i44) | (29360128 & i44) | (i44 & 234881024), (i19 >> 9) & 14, 512);
                                composer2 = startRestartGroup;
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                                function12 = function17;
                                textAlign2 = textAlign3;
                                textAutoSize2 = textAutoSize6;
                                j7 = j5;
                                modifier3 = modifier2;
                                i34 = i36;
                                map2 = emptyMap;
                                textStyle2 = textStyle3;
                                fontWeight3 = fontWeight4;
                                fontStyle3 = fontStyle4;
                                fontFamily2 = fontFamily3;
                                j8 = j12;
                                textDecoration2 = textDecoration3;
                                i33 = i35;
                                z2 = z3;
                                j9 = j11;
                                i32 = m7312getClipgIe3tQ8;
                                j10 = j13;
                            } else {
                                composer2 = startRestartGroup;
                                composer2.skipToGroupEnd();
                                textAutoSize2 = textAutoSize;
                                i32 = i;
                                z2 = z;
                                i33 = i2;
                                i34 = i3;
                                map2 = map;
                                function12 = function1;
                                textStyle2 = textStyle;
                                j7 = j5;
                                modifier3 = modifier2;
                                fontStyle3 = fontStyle2;
                                fontFamily2 = fontFamily;
                                j8 = j3;
                                textDecoration2 = textDecoration;
                                fontWeight3 = fontWeight2;
                                j9 = j6;
                                textAlign2 = textAlign;
                                j10 = j4;
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup == null) {
                                endRestartGroup.updateScope(new Function2() { // from class: androidx.compose.material3.TextKt$$ExternalSyntheticLambda5
                                    @Override // kotlin.jvm.functions.Function2
                                    public final Object invoke(Object obj, Object obj2) {
                                        return TextKt.Text_Z58ophY$lambda$8(AnnotatedString.this, modifier3, j7, textAutoSize2, j9, fontStyle3, fontWeight3, fontFamily2, j8, textDecoration2, textAlign2, j10, i32, z2, i33, i34, map2, function12, textStyle2, i4, i5, i6, (Composer) obj, ((Integer) obj2).intValue());
                                    }
                                });
                                return;
                            }
                            return;
                        }
                        i23 = i22;
                        int i392 = i21;
                        i24 = i6 & 4096;
                        if (i24 == 0) {
                        }
                        i26 = i6 & 8192;
                        if (i26 == 0) {
                        }
                        i28 = i6 & 16384;
                        if (i28 == 0) {
                        }
                        i29 = i6 & 32768;
                        if (i29 == 0) {
                        }
                        i30 = i6 & 65536;
                        if (i30 == 0) {
                        }
                        i31 = i6 & 131072;
                        if (i31 == 0) {
                        }
                        if ((i5 & 100663296) == 0) {
                        }
                        if (!startRestartGroup.shouldExecute((i19 & 306783379) == 306783378 || (38347923 & i27) != 38347922, i19 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup == null) {
                        }
                    }
                    i18 = i17;
                    i19 = i16;
                    i20 = i6 & 1024;
                    if (i20 != 0) {
                    }
                    i22 = i6 & 2048;
                    if (i22 != 0) {
                    }
                    i23 = i22;
                    int i3922 = i21;
                    i24 = i6 & 4096;
                    if (i24 == 0) {
                    }
                    i26 = i6 & 8192;
                    if (i26 == 0) {
                    }
                    i28 = i6 & 16384;
                    if (i28 == 0) {
                    }
                    i29 = i6 & 32768;
                    if (i29 == 0) {
                    }
                    i30 = i6 & 65536;
                    if (i30 == 0) {
                    }
                    i31 = i6 & 131072;
                    if (i31 == 0) {
                    }
                    if ((i5 & 100663296) == 0) {
                    }
                    if (!startRestartGroup.shouldExecute((i19 & 306783379) == 306783378 || (38347923 & i27) != 38347922, i19 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup == null) {
                    }
                }
                i16 = i7;
                i17 = i6 & 512;
                if (i17 == 0) {
                }
                i18 = i17;
                i19 = i16;
                i20 = i6 & 1024;
                if (i20 != 0) {
                }
                i22 = i6 & 2048;
                if (i22 != 0) {
                }
                i23 = i22;
                int i39222 = i21;
                i24 = i6 & 4096;
                if (i24 == 0) {
                }
                i26 = i6 & 8192;
                if (i26 == 0) {
                }
                i28 = i6 & 16384;
                if (i28 == 0) {
                }
                i29 = i6 & 32768;
                if (i29 == 0) {
                }
                i30 = i6 & 65536;
                if (i30 == 0) {
                }
                i31 = i6 & 131072;
                if (i31 == 0) {
                }
                if ((i5 & 100663296) == 0) {
                }
                if (!startRestartGroup.shouldExecute((i19 & 306783379) == 306783378 || (38347923 & i27) != 38347922, i19 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup == null) {
                }
            }
            i14 = i13;
            i15 = i6 & 256;
            if (i15 != 0) {
            }
            i16 = i7;
            i17 = i6 & 512;
            if (i17 == 0) {
            }
            i18 = i17;
            i19 = i16;
            i20 = i6 & 1024;
            if (i20 != 0) {
            }
            i22 = i6 & 2048;
            if (i22 != 0) {
            }
            i23 = i22;
            int i392222 = i21;
            i24 = i6 & 4096;
            if (i24 == 0) {
            }
            i26 = i6 & 8192;
            if (i26 == 0) {
            }
            i28 = i6 & 16384;
            if (i28 == 0) {
            }
            i29 = i6 & 32768;
            if (i29 == 0) {
            }
            i30 = i6 & 65536;
            if (i30 == 0) {
            }
            i31 = i6 & 131072;
            if (i31 == 0) {
            }
            if ((i5 & 100663296) == 0) {
            }
            if (!startRestartGroup.shouldExecute((i19 & 306783379) == 306783378 || (38347923 & i27) != 38347922, i19 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup == null) {
            }
        }
        modifier2 = modifier;
        i8 = i6 & 4;
        if (i8 == 0) {
        }
        i9 = i6 & 8;
        if (i9 == 0) {
        }
        i10 = i6 & 16;
        if (i10 == 0) {
        }
        i11 = i6 & 32;
        if (i11 == 0) {
        }
        i12 = i6 & 64;
        if (i12 == 0) {
        }
        i13 = i6 & 128;
        if (i13 == 0) {
        }
        i14 = i13;
        i15 = i6 & 256;
        if (i15 != 0) {
        }
        i16 = i7;
        i17 = i6 & 512;
        if (i17 == 0) {
        }
        i18 = i17;
        i19 = i16;
        i20 = i6 & 1024;
        if (i20 != 0) {
        }
        i22 = i6 & 2048;
        if (i22 != 0) {
        }
        i23 = i22;
        int i3922222 = i21;
        i24 = i6 & 4096;
        if (i24 == 0) {
        }
        i26 = i6 & 8192;
        if (i26 == 0) {
        }
        i28 = i6 & 16384;
        if (i28 == 0) {
        }
        i29 = i6 & 32768;
        if (i29 == 0) {
        }
        i30 = i6 & 65536;
        if (i30 == 0) {
        }
        i31 = i6 & 131072;
        if (i31 == 0) {
        }
        if ((i5 & 100663296) == 0) {
        }
        if (!startRestartGroup.shouldExecute((i19 & 306783379) == 306783378 || (38347923 & i27) != 38347922, i19 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup == null) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:135:0x03a8  */
    /* JADX WARN: Removed duplicated region for block: B:137:0x01f0  */
    /* JADX WARN: Removed duplicated region for block: B:143:0x01d6  */
    /* JADX WARN: Removed duplicated region for block: B:149:0x01b6  */
    /* JADX WARN: Removed duplicated region for block: B:156:0x0197  */
    /* JADX WARN: Removed duplicated region for block: B:163:0x0176  */
    /* JADX WARN: Removed duplicated region for block: B:170:0x0157  */
    /* JADX WARN: Removed duplicated region for block: B:178:0x0134  */
    /* JADX WARN: Removed duplicated region for block: B:185:0x0113  */
    /* JADX WARN: Removed duplicated region for block: B:192:0x00f2  */
    /* JADX WARN: Removed duplicated region for block: B:199:0x00d6  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x00b3  */
    /* JADX WARN: Removed duplicated region for block: B:206:0x00b8  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x00d1  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x00ef  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0110  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x0131  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x0154  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x0173  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0194  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x01b3  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x01d3  */
    /* JADX WARN: Removed duplicated region for block: B:54:0x01ed  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x0204  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x0223  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0238  */
    /* JADX WARN: Removed duplicated region for block: B:88:0x03ce  */
    /* JADX WARN: Removed duplicated region for block: B:91:? A[RETURN, SYNTHETIC] */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Maintained for binary compatibility. Use version with autoSize instead")
    /* renamed from: Text--4IGK_g, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ void m2920Text4IGK_g(final String str, Modifier modifier, long j, long j2, FontStyle fontStyle, FontWeight fontWeight, FontFamily fontFamily, long j3, TextDecoration textDecoration, TextAlign textAlign, long j4, int i, boolean z, int i2, int i3, Function1 function1, TextStyle textStyle, Composer composer, final int i4, final int i5, final int i6) {
        int i7;
        long j5;
        int i8;
        long j6;
        FontStyle fontStyle2;
        int i9;
        FontWeight fontWeight2;
        int i10;
        FontFamily fontFamily2;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        int i22;
        boolean z2;
        int i23;
        int i24;
        int i25;
        int i26;
        Composer composer2;
        final Modifier modifier2;
        final TextAlign textAlign2;
        final int i27;
        final int i28;
        final int i29;
        final Function1 function12;
        final TextStyle textStyle2;
        final boolean z3;
        final long j7;
        final FontStyle fontStyle3;
        final long j8;
        final FontWeight fontWeight3;
        final FontFamily fontFamily3;
        final long j9;
        final TextDecoration textDecoration2;
        final long j10;
        ScopeUpdateScope endRestartGroup;
        Function1 function13;
        Modifier modifier3;
        TextStyle textStyle3;
        long j11;
        Function1 function14;
        int i30;
        int i31;
        TextDecoration textDecoration3;
        boolean z4;
        long j12;
        int i32;
        TextAlign textAlign3;
        FontFamily fontFamily4;
        FontStyle fontStyle4;
        long j13;
        FontWeight fontWeight4;
        long j14;
        Composer startRestartGroup = composer.startRestartGroup(-2055108902);
        ComposerKt.sourceInformation(startRestartGroup, "C(Text)N(text,modifier,color:c#ui.graphics.Color,fontSize:c#ui.unit.TextUnit,fontStyle:c#ui.text.font.FontStyle,fontWeight,fontFamily,letterSpacing:c#ui.unit.TextUnit,textDecoration,textAlign:c#ui.text.style.TextAlign,lineHeight:c#ui.unit.TextUnit,overflow:c#ui.text.style.TextOverflow,softWrap,maxLines,minLines,onTextLayout,style)283@13704L555:Text.kt#uh7d8r");
        if ((i6 & 1) != 0) {
            i7 = i4 | 6;
        } else if ((i4 & 6) == 0) {
            i7 = (startRestartGroup.changed(str) ? 4 : 2) | i4;
        } else {
            i7 = i4;
        }
        int i33 = i6 & 2;
        if (i33 != 0) {
            i7 |= 48;
        } else if ((i4 & 48) == 0) {
            i7 |= startRestartGroup.changed(modifier) ? 32 : 16;
        }
        int i34 = i6 & 4;
        if (i34 != 0) {
            i8 = i7 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            j5 = j;
        } else {
            int i35 = i7;
            j5 = j;
            if ((i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                i35 |= startRestartGroup.changed(j5) ? 256 : 128;
            }
            i8 = i35;
        }
        int i36 = i6 & 8;
        if (i36 != 0) {
            i8 |= 3072;
            j6 = j2;
        } else {
            j6 = j2;
            if ((i4 & 3072) == 0) {
                i8 |= startRestartGroup.changed(j6) ? 2048 : 1024;
            }
        }
        int i37 = i6 & 16;
        if (i37 != 0) {
            i8 |= 24576;
        } else if ((i4 & 24576) == 0) {
            fontStyle2 = fontStyle;
            i8 |= startRestartGroup.changed(fontStyle2) ? 16384 : 8192;
            i9 = i6 & 32;
            if (i9 == 0) {
                i8 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                fontWeight2 = fontWeight;
            } else {
                fontWeight2 = fontWeight;
                if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                    i8 |= startRestartGroup.changed(fontWeight2) ? 131072 : 65536;
                }
            }
            i10 = i6 & 64;
            if (i10 == 0) {
                i8 |= 1572864;
                fontFamily2 = fontFamily;
            } else {
                fontFamily2 = fontFamily;
                if ((i4 & 1572864) == 0) {
                    i8 |= startRestartGroup.changed(fontFamily2) ? 1048576 : 524288;
                }
            }
            i11 = i6 & 128;
            if (i11 == 0) {
                i8 |= 12582912;
            } else if ((i4 & 12582912) == 0) {
                i12 = i8 | (startRestartGroup.changed(j3) ? 8388608 : 4194304);
                i13 = i6 & 256;
                if (i13 != 0) {
                    i12 |= 100663296;
                } else if ((i4 & 100663296) == 0) {
                    i14 = i13;
                    i12 |= startRestartGroup.changed(textDecoration) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                    i15 = i6 & 512;
                    if (i15 == 0) {
                        i12 |= 805306368;
                    } else if ((i4 & 805306368) == 0) {
                        i16 = i15;
                        i12 |= startRestartGroup.changed(textAlign) ? 536870912 : 268435456;
                        i17 = i12;
                        i18 = i6 & 1024;
                        if (i18 != 0) {
                            i19 = i5 | 6;
                        } else if ((i5 & 6) == 0) {
                            i19 = i5 | (startRestartGroup.changed(j4) ? 4 : 2);
                        } else {
                            i19 = i5;
                        }
                        i20 = i6 & 2048;
                        if (i20 != 0) {
                            i19 |= 48;
                        } else if ((i5 & 48) == 0) {
                            i21 = i20;
                            i19 |= startRestartGroup.changed(i) ? 32 : 16;
                            int i38 = i19;
                            i22 = i6 & 4096;
                            if (i22 == 0) {
                                i38 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                            } else if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                z2 = z;
                                i38 |= startRestartGroup.changed(z2) ? 256 : 128;
                                i23 = i6 & 8192;
                                if (i23 != 0) {
                                    i24 = i38 | 3072;
                                } else {
                                    int i39 = i38;
                                    if ((i5 & 3072) == 0) {
                                        i24 = i39 | (startRestartGroup.changed(i2) ? 2048 : 1024);
                                    } else {
                                        i24 = i39;
                                    }
                                }
                                i25 = i6 & 16384;
                                if (i25 != 0) {
                                    i24 |= 24576;
                                } else if ((i5 & 24576) == 0) {
                                    i24 |= startRestartGroup.changed(i3) ? 16384 : 8192;
                                }
                                i26 = i6 & 32768;
                                if (i26 != 0) {
                                    i24 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                                } else if ((i5 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                    i24 |= startRestartGroup.changedInstance(function1) ? 131072 : 65536;
                                }
                                if ((i5 & 1572864) == 0) {
                                    i24 |= ((i6 & 65536) == 0 && startRestartGroup.changed(textStyle)) ? 1048576 : 524288;
                                }
                                if (startRestartGroup.shouldExecute((i17 & 306783379) == 306783378 || (599187 & i24) != 599186, i17 & 1)) {
                                    startRestartGroup.startDefaults();
                                    ComposerKt.sourceInformation(startRestartGroup, "281@13687L7");
                                    if ((i4 & 1) != 0 && !startRestartGroup.getDefaultsInvalid()) {
                                        startRestartGroup.skipToGroupEnd();
                                        if ((i6 & 65536) != 0) {
                                            i24 &= -3670017;
                                        }
                                        long j15 = j6;
                                        fontStyle4 = fontStyle2;
                                        j13 = j15;
                                        modifier3 = modifier;
                                        textDecoration3 = textDecoration;
                                        textAlign3 = textAlign;
                                        j11 = j4;
                                        i31 = i;
                                        i32 = i2;
                                        i30 = i3;
                                        function14 = function1;
                                        textStyle3 = textStyle;
                                        z4 = z2;
                                        j12 = j5;
                                        fontWeight4 = fontWeight2;
                                        fontFamily4 = fontFamily2;
                                        j14 = j3;
                                    } else {
                                        Modifier.Companion companion = i33 != 0 ? Modifier.INSTANCE : modifier;
                                        if (i34 != 0) {
                                            j5 = Color.INSTANCE.m4828getUnspecified0d7_KjU();
                                        }
                                        if (i36 != 0) {
                                            j6 = TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE();
                                        }
                                        if (i37 != 0) {
                                            fontStyle2 = null;
                                        }
                                        if (i9 != 0) {
                                            fontWeight2 = null;
                                        }
                                        if (i10 != 0) {
                                            fontFamily2 = null;
                                        }
                                        long m7582getUnspecifiedXSAIIZE = i11 != 0 ? TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE() : j3;
                                        TextDecoration textDecoration4 = i14 != 0 ? null : textDecoration;
                                        TextAlign textAlign4 = i16 != 0 ? null : textAlign;
                                        long m7582getUnspecifiedXSAIIZE2 = i18 != 0 ? TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE() : j4;
                                        int m7312getClipgIe3tQ8 = i21 != 0 ? TextOverflow.INSTANCE.m7312getClipgIe3tQ8() : i;
                                        if (i22 != 0) {
                                            z2 = true;
                                        }
                                        int i40 = i23 != 0 ? Integer.MAX_VALUE : i2;
                                        int i41 = i25 == 0 ? i3 : 1;
                                        Function1 function15 = i26 == 0 ? function1 : null;
                                        if ((i6 & 65536) != 0) {
                                            ProvidableCompositionLocal<TextStyle> providableCompositionLocal = LocalTextStyle;
                                            Modifier modifier4 = companion;
                                            function13 = function15;
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                            Object consume = startRestartGroup.consume(providableCompositionLocal);
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            i24 &= -3670017;
                                            modifier3 = modifier4;
                                            textStyle3 = (TextStyle) consume;
                                        } else {
                                            function13 = function15;
                                            modifier3 = companion;
                                            textStyle3 = textStyle;
                                        }
                                        j11 = m7582getUnspecifiedXSAIIZE2;
                                        function14 = function13;
                                        i30 = i41;
                                        i31 = m7312getClipgIe3tQ8;
                                        textDecoration3 = textDecoration4;
                                        long j16 = m7582getUnspecifiedXSAIIZE;
                                        z4 = z2;
                                        j12 = j5;
                                        i32 = i40;
                                        textAlign3 = textAlign4;
                                        fontFamily4 = fontFamily2;
                                        long j17 = j6;
                                        fontStyle4 = fontStyle2;
                                        j13 = j17;
                                        fontWeight4 = fontWeight2;
                                        j14 = j16;
                                    }
                                    startRestartGroup.endDefaults();
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-2055108902, i17, i24, "androidx.compose.material3.Text (Text.kt:283)");
                                    }
                                    int i42 = i17 << 3;
                                    int i43 = i24 << 3;
                                    composer2 = startRestartGroup;
                                    m2922TextNvy7gAk(str, modifier3, j12, null, j13, fontStyle4, fontWeight4, fontFamily4, j14, textDecoration3, textAlign3, j11, i31, z4, i32, i30, function14, textStyle3, composer2, (i17 & 14) | 3072 | (i17 & 112) | (i17 & 896) | (57344 & i42) | (458752 & i42) | (3670016 & i42) | (29360128 & i42) | (234881024 & i42) | (i42 & 1879048192), ((i17 >> 27) & 14) | (i43 & 112) | (i43 & 896) | (i43 & V4Signature.MAX_SIGNING_INFOS_SIZE) | (57344 & i43) | (458752 & i43) | (3670016 & i43) | (i43 & 29360128), 0);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                    modifier2 = modifier3;
                                    j7 = j12;
                                    j8 = j13;
                                    fontStyle3 = fontStyle4;
                                    fontWeight3 = fontWeight4;
                                    fontFamily3 = fontFamily4;
                                    j9 = j14;
                                    textDecoration2 = textDecoration3;
                                    textAlign2 = textAlign3;
                                    j10 = j11;
                                    i27 = i31;
                                    z3 = z4;
                                    i28 = i32;
                                    i29 = i30;
                                    function12 = function14;
                                    textStyle2 = textStyle3;
                                } else {
                                    composer2 = startRestartGroup;
                                    composer2.skipToGroupEnd();
                                    modifier2 = modifier;
                                    textAlign2 = textAlign;
                                    i27 = i;
                                    i28 = i2;
                                    i29 = i3;
                                    function12 = function1;
                                    textStyle2 = textStyle;
                                    z3 = z2;
                                    j7 = j5;
                                    fontStyle3 = fontStyle2;
                                    j8 = j6;
                                    fontWeight3 = fontWeight2;
                                    fontFamily3 = fontFamily2;
                                    j9 = j3;
                                    textDecoration2 = textDecoration;
                                    j10 = j4;
                                }
                                endRestartGroup = composer2.endRestartGroup();
                                if (endRestartGroup != null) {
                                    endRestartGroup.updateScope(new Function2() { // from class: androidx.compose.material3.TextKt$$ExternalSyntheticLambda2
                                        @Override // kotlin.jvm.functions.Function2
                                        public final Object invoke(Object obj, Object obj2) {
                                            return TextKt.Text__4IGK_g$lambda$9(str, modifier2, j7, j8, fontStyle3, fontWeight3, fontFamily3, j9, textDecoration2, textAlign2, j10, i27, z3, i28, i29, function12, textStyle2, i4, i5, i6, (Composer) obj, ((Integer) obj2).intValue());
                                        }
                                    });
                                    return;
                                }
                                return;
                            }
                            z2 = z;
                            i23 = i6 & 8192;
                            if (i23 != 0) {
                            }
                            i25 = i6 & 16384;
                            if (i25 != 0) {
                            }
                            i26 = i6 & 32768;
                            if (i26 != 0) {
                            }
                            if ((i5 & 1572864) == 0) {
                            }
                            if (startRestartGroup.shouldExecute((i17 & 306783379) == 306783378 || (599187 & i24) != 599186, i17 & 1)) {
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup != null) {
                            }
                        }
                        i21 = i20;
                        int i382 = i19;
                        i22 = i6 & 4096;
                        if (i22 == 0) {
                        }
                        z2 = z;
                        i23 = i6 & 8192;
                        if (i23 != 0) {
                        }
                        i25 = i6 & 16384;
                        if (i25 != 0) {
                        }
                        i26 = i6 & 32768;
                        if (i26 != 0) {
                        }
                        if ((i5 & 1572864) == 0) {
                        }
                        if (startRestartGroup.shouldExecute((i17 & 306783379) == 306783378 || (599187 & i24) != 599186, i17 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup != null) {
                        }
                    }
                    i16 = i15;
                    i17 = i12;
                    i18 = i6 & 1024;
                    if (i18 != 0) {
                    }
                    i20 = i6 & 2048;
                    if (i20 != 0) {
                    }
                    i21 = i20;
                    int i3822 = i19;
                    i22 = i6 & 4096;
                    if (i22 == 0) {
                    }
                    z2 = z;
                    i23 = i6 & 8192;
                    if (i23 != 0) {
                    }
                    i25 = i6 & 16384;
                    if (i25 != 0) {
                    }
                    i26 = i6 & 32768;
                    if (i26 != 0) {
                    }
                    if ((i5 & 1572864) == 0) {
                    }
                    if (startRestartGroup.shouldExecute((i17 & 306783379) == 306783378 || (599187 & i24) != 599186, i17 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup != null) {
                    }
                }
                i14 = i13;
                i15 = i6 & 512;
                if (i15 == 0) {
                }
                i16 = i15;
                i17 = i12;
                i18 = i6 & 1024;
                if (i18 != 0) {
                }
                i20 = i6 & 2048;
                if (i20 != 0) {
                }
                i21 = i20;
                int i38222 = i19;
                i22 = i6 & 4096;
                if (i22 == 0) {
                }
                z2 = z;
                i23 = i6 & 8192;
                if (i23 != 0) {
                }
                i25 = i6 & 16384;
                if (i25 != 0) {
                }
                i26 = i6 & 32768;
                if (i26 != 0) {
                }
                if ((i5 & 1572864) == 0) {
                }
                if (startRestartGroup.shouldExecute((i17 & 306783379) == 306783378 || (599187 & i24) != 599186, i17 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup != null) {
                }
            }
            i12 = i8;
            i13 = i6 & 256;
            if (i13 != 0) {
            }
            i14 = i13;
            i15 = i6 & 512;
            if (i15 == 0) {
            }
            i16 = i15;
            i17 = i12;
            i18 = i6 & 1024;
            if (i18 != 0) {
            }
            i20 = i6 & 2048;
            if (i20 != 0) {
            }
            i21 = i20;
            int i382222 = i19;
            i22 = i6 & 4096;
            if (i22 == 0) {
            }
            z2 = z;
            i23 = i6 & 8192;
            if (i23 != 0) {
            }
            i25 = i6 & 16384;
            if (i25 != 0) {
            }
            i26 = i6 & 32768;
            if (i26 != 0) {
            }
            if ((i5 & 1572864) == 0) {
            }
            if (startRestartGroup.shouldExecute((i17 & 306783379) == 306783378 || (599187 & i24) != 599186, i17 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup != null) {
            }
        }
        fontStyle2 = fontStyle;
        i9 = i6 & 32;
        if (i9 == 0) {
        }
        i10 = i6 & 64;
        if (i10 == 0) {
        }
        i11 = i6 & 128;
        if (i11 == 0) {
        }
        i12 = i8;
        i13 = i6 & 256;
        if (i13 != 0) {
        }
        i14 = i13;
        i15 = i6 & 512;
        if (i15 == 0) {
        }
        i16 = i15;
        i17 = i12;
        i18 = i6 & 1024;
        if (i18 != 0) {
        }
        i20 = i6 & 2048;
        if (i20 != 0) {
        }
        i21 = i20;
        int i3822222 = i19;
        i22 = i6 & 4096;
        if (i22 == 0) {
        }
        z2 = z;
        i23 = i6 & 8192;
        if (i23 != 0) {
        }
        i25 = i6 & 16384;
        if (i25 != 0) {
        }
        i26 = i6 & 32768;
        if (i26 != 0) {
        }
        if ((i5 & 1572864) == 0) {
        }
        if (startRestartGroup.shouldExecute((i17 & 306783379) == 306783378 || (599187 & i24) != 599186, i17 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup != null) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:144:0x0403  */
    /* JADX WARN: Removed duplicated region for block: B:146:0x01f7  */
    /* JADX WARN: Removed duplicated region for block: B:153:0x01dd  */
    /* JADX WARN: Removed duplicated region for block: B:160:0x01c1  */
    /* JADX WARN: Removed duplicated region for block: B:166:0x019f  */
    /* JADX WARN: Removed duplicated region for block: B:173:0x0180  */
    /* JADX WARN: Removed duplicated region for block: B:180:0x015f  */
    /* JADX WARN: Removed duplicated region for block: B:187:0x0140  */
    /* JADX WARN: Removed duplicated region for block: B:195:0x0121  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x00ac  */
    /* JADX WARN: Removed duplicated region for block: B:202:0x0106  */
    /* JADX WARN: Removed duplicated region for block: B:208:0x00eb  */
    /* JADX WARN: Removed duplicated region for block: B:215:0x00cf  */
    /* JADX WARN: Removed duplicated region for block: B:222:0x00b1  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x00ca  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x00e8  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x011e  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x013d  */
    /* JADX WARN: Removed duplicated region for block: B:38:0x015c  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x017d  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x019c  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x01bc  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x01da  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x01f4  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x020e  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x022d  */
    /* JADX WARN: Removed duplicated region for block: B:72:0x0243  */
    /* JADX WARN: Removed duplicated region for block: B:89:0x042c  */
    /* JADX WARN: Removed duplicated region for block: B:92:? A[RETURN, SYNTHETIC] */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Maintained for binary compatibility. Use version with autoSize instead")
    /* renamed from: Text-IbK3jfQ, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ void m2921TextIbK3jfQ(final AnnotatedString annotatedString, Modifier modifier, long j, long j2, FontStyle fontStyle, FontWeight fontWeight, FontFamily fontFamily, long j3, TextDecoration textDecoration, TextAlign textAlign, long j4, int i, boolean z, int i2, int i3, Map map, Function1 function1, TextStyle textStyle, Composer composer, final int i4, final int i5, final int i6) {
        int i7;
        long j5;
        FontStyle fontStyle2;
        int i8;
        FontWeight fontWeight2;
        int i9;
        FontFamily fontFamily2;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        boolean z2;
        int i19;
        int i20;
        int i21;
        int i22;
        int i23;
        int i24;
        Composer composer2;
        final Modifier modifier2;
        final long j6;
        final TextDecoration textDecoration2;
        final int i25;
        final int i26;
        final int i27;
        final Map map2;
        final Function1 function12;
        final TextStyle textStyle2;
        final boolean z3;
        final FontStyle fontStyle3;
        final long j7;
        final FontWeight fontWeight3;
        final FontFamily fontFamily3;
        final long j8;
        final TextAlign textAlign2;
        final long j9;
        ScopeUpdateScope endRestartGroup;
        long m4828getUnspecified0d7_KjU;
        int i28;
        TextAlign textAlign3;
        Function1 function13;
        FontStyle fontStyle4;
        long j10;
        TextAlign textAlign4;
        Function1 function14;
        TextStyle textStyle3;
        Map map3;
        boolean z4;
        int i29;
        int i30;
        FontWeight fontWeight4;
        FontFamily fontFamily4;
        long j11;
        int i31;
        long j12;
        Modifier modifier3;
        TextDecoration textDecoration3;
        int i32;
        Composer startRestartGroup = composer.startRestartGroup(2027001676);
        ComposerKt.sourceInformation(startRestartGroup, "C(Text)N(text,modifier,color:c#ui.graphics.Color,fontSize:c#ui.unit.TextUnit,fontStyle:c#ui.text.font.FontStyle,fontWeight,fontFamily,letterSpacing:c#ui.unit.TextUnit,textDecoration,textAlign:c#ui.text.style.TextAlign,lineHeight:c#ui.unit.TextUnit,overflow:c#ui.text.style.TextOverflow,softWrap,maxLines,minLines,inlineContent,onTextLayout,style)329@15148L594:Text.kt#uh7d8r");
        if ((i6 & 1) != 0) {
            i7 = i4 | 6;
        } else if ((i4 & 6) == 0) {
            i7 = (startRestartGroup.changed(annotatedString) ? 4 : 2) | i4;
        } else {
            i7 = i4;
        }
        int i33 = i6 & 2;
        if (i33 != 0) {
            i7 |= 48;
        } else if ((i4 & 48) == 0) {
            i7 |= startRestartGroup.changed(modifier) ? 32 : 16;
        }
        int i34 = i6 & 4;
        if (i34 != 0) {
            i7 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        } else if ((i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            i7 |= startRestartGroup.changed(j) ? 256 : 128;
        }
        int i35 = i6 & 8;
        if (i35 != 0) {
            i7 |= 3072;
            j5 = j2;
        } else {
            j5 = j2;
            if ((i4 & 3072) == 0) {
                i7 |= startRestartGroup.changed(j5) ? 2048 : 1024;
            }
        }
        int i36 = i6 & 16;
        if (i36 != 0) {
            i7 |= 24576;
        } else if ((i4 & 24576) == 0) {
            fontStyle2 = fontStyle;
            i7 |= startRestartGroup.changed(fontStyle2) ? 16384 : 8192;
            i8 = i6 & 32;
            if (i8 == 0) {
                i7 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                fontWeight2 = fontWeight;
            } else {
                fontWeight2 = fontWeight;
                if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                    i7 |= startRestartGroup.changed(fontWeight2) ? 131072 : 65536;
                }
            }
            i9 = i6 & 64;
            if (i9 == 0) {
                i7 |= 1572864;
                fontFamily2 = fontFamily;
            } else {
                fontFamily2 = fontFamily;
                if ((i4 & 1572864) == 0) {
                    i7 |= startRestartGroup.changed(fontFamily2) ? 1048576 : 524288;
                }
            }
            i10 = i6 & 128;
            if (i10 == 0) {
                i7 |= 12582912;
            } else if ((i4 & 12582912) == 0) {
                i7 |= startRestartGroup.changed(j3) ? 8388608 : 4194304;
            }
            i11 = i6 & 256;
            if (i11 == 0) {
                i32 = (i4 & 100663296) == 0 ? startRestartGroup.changed(textDecoration) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432 : 100663296;
                i12 = i6 & 512;
                if (i12 != 0) {
                    i7 |= 805306368;
                } else if ((i4 & 805306368) == 0) {
                    i13 = i12;
                    i7 |= startRestartGroup.changed(textAlign) ? 536870912 : 268435456;
                    i14 = i6 & 1024;
                    if (i14 == 0) {
                        i15 = i5 | 6;
                    } else if ((i5 & 6) == 0) {
                        i15 = i5 | (startRestartGroup.changed(j4) ? 4 : 2);
                    } else {
                        i15 = i5;
                    }
                    i16 = i6 & 2048;
                    if (i16 == 0) {
                        i15 |= 48;
                    } else if ((i5 & 48) == 0) {
                        i17 = i16;
                        i15 |= startRestartGroup.changed(i) ? 32 : 16;
                        int i37 = i15;
                        i18 = i6 & 4096;
                        if (i18 != 0) {
                            i37 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                        } else if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                            z2 = z;
                            i37 |= startRestartGroup.changed(z2) ? 256 : 128;
                            i19 = i6 & 8192;
                            if (i19 == 0) {
                                i20 = i37 | 3072;
                            } else {
                                int i38 = i37;
                                if ((i5 & 3072) == 0) {
                                    i20 = i38 | (startRestartGroup.changed(i2) ? 2048 : 1024);
                                } else {
                                    i20 = i38;
                                }
                            }
                            i21 = i6 & 16384;
                            if (i21 == 0) {
                                i22 = i20 | 24576;
                            } else {
                                i22 = i20;
                                if ((i5 & 24576) == 0) {
                                    i22 |= startRestartGroup.changed(i3) ? 16384 : 8192;
                                }
                            }
                            i23 = i6 & 32768;
                            if (i23 == 0) {
                                i22 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                            } else if ((i5 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                i22 |= startRestartGroup.changedInstance(map) ? 131072 : 65536;
                            }
                            i24 = i6 & 65536;
                            if (i24 == 0) {
                                i22 |= 1572864;
                            } else if ((i5 & 1572864) == 0) {
                                i22 |= startRestartGroup.changedInstance(function1) ? 1048576 : 524288;
                            }
                            if ((i5 & 12582912) == 0) {
                                i22 |= ((i6 & 131072) == 0 && startRestartGroup.changed(textStyle)) ? 8388608 : 4194304;
                            }
                            if (!startRestartGroup.shouldExecute((i7 & 306783379) == 306783378 || (i22 & 4793491) != 4793490, i7 & 1)) {
                                startRestartGroup.startDefaults();
                                ComposerKt.sourceInformation(startRestartGroup, "326@15089L2,327@15131L7");
                                if ((i4 & 1) != 0 && !startRestartGroup.getDefaultsInvalid()) {
                                    startRestartGroup.skipToGroupEnd();
                                    if ((i6 & 131072) != 0) {
                                        i22 &= -29360129;
                                    }
                                    fontStyle4 = fontStyle2;
                                    j10 = j5;
                                    m4828getUnspecified0d7_KjU = j;
                                    textDecoration3 = textDecoration;
                                    textAlign4 = textAlign;
                                    i29 = i;
                                    i30 = i2;
                                    i28 = i3;
                                    map3 = map;
                                    function14 = function1;
                                    textStyle3 = textStyle;
                                    z4 = z2;
                                    fontWeight4 = fontWeight2;
                                    fontFamily4 = fontFamily2;
                                    i31 = i22;
                                    modifier3 = modifier;
                                    j11 = j3;
                                    j12 = j4;
                                } else {
                                    Modifier.Companion companion = i33 != 0 ? Modifier.INSTANCE : modifier;
                                    m4828getUnspecified0d7_KjU = i34 != 0 ? Color.INSTANCE.m4828getUnspecified0d7_KjU() : j;
                                    if (i35 != 0) {
                                        j5 = TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE();
                                    }
                                    if (i36 != 0) {
                                        fontStyle2 = null;
                                    }
                                    if (i8 != 0) {
                                        fontWeight2 = null;
                                    }
                                    if (i9 != 0) {
                                        fontFamily2 = null;
                                    }
                                    long m7582getUnspecifiedXSAIIZE = i10 != 0 ? TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE() : j3;
                                    TextDecoration textDecoration4 = i11 != 0 ? null : textDecoration;
                                    TextAlign textAlign5 = i13 == 0 ? textAlign : null;
                                    long m7582getUnspecifiedXSAIIZE2 = i14 != 0 ? TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE() : j4;
                                    int m7312getClipgIe3tQ8 = i17 != 0 ? TextOverflow.INSTANCE.m7312getClipgIe3tQ8() : i;
                                    if (i18 != 0) {
                                        z2 = true;
                                    }
                                    int i39 = i19 != 0 ? Integer.MAX_VALUE : i2;
                                    i28 = i21 == 0 ? i3 : 1;
                                    Map emptyMap = i23 != 0 ? MapsKt.emptyMap() : map;
                                    Modifier modifier4 = companion;
                                    if (i24 != 0) {
                                        textAlign3 = textAlign5;
                                        ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1966515250, "CC(remember):Text.kt#9igjgp");
                                        Object rememberedValue = startRestartGroup.rememberedValue();
                                        if (rememberedValue == Composer.INSTANCE.getEmpty()) {
                                            rememberedValue = new Function1() { // from class: androidx.compose.material3.TextKt$$ExternalSyntheticLambda8
                                                @Override // kotlin.jvm.functions.Function1
                                                public final Object invoke(Object obj) {
                                                    Unit unit;
                                                    unit = Unit.INSTANCE;
                                                    return unit;
                                                }
                                            };
                                            startRestartGroup.updateRememberedValue(rememberedValue);
                                        }
                                        function13 = (Function1) rememberedValue;
                                        ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    } else {
                                        textAlign3 = textAlign5;
                                        function13 = function1;
                                    }
                                    if ((i6 & 131072) != 0) {
                                        ProvidableCompositionLocal<TextStyle> providableCompositionLocal = LocalTextStyle;
                                        Function1 function15 = function13;
                                        ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                        Object consume = startRestartGroup.consume(providableCompositionLocal);
                                        ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                        fontStyle4 = fontStyle2;
                                        j10 = j5;
                                        textAlign4 = textAlign3;
                                        textStyle3 = (TextStyle) consume;
                                        map3 = emptyMap;
                                        z4 = z2;
                                        i29 = m7312getClipgIe3tQ8;
                                        i30 = i39;
                                        fontWeight4 = fontWeight2;
                                        fontFamily4 = fontFamily2;
                                        j11 = m7582getUnspecifiedXSAIIZE;
                                        i31 = i22 & (-29360129);
                                        j12 = m7582getUnspecifiedXSAIIZE2;
                                        modifier3 = modifier4;
                                        function14 = function15;
                                    } else {
                                        fontStyle4 = fontStyle2;
                                        j10 = j5;
                                        textAlign4 = textAlign3;
                                        function14 = function13;
                                        textStyle3 = textStyle;
                                        map3 = emptyMap;
                                        z4 = z2;
                                        i29 = m7312getClipgIe3tQ8;
                                        i30 = i39;
                                        fontWeight4 = fontWeight2;
                                        fontFamily4 = fontFamily2;
                                        j11 = m7582getUnspecifiedXSAIIZE;
                                        i31 = i22;
                                        j12 = m7582getUnspecifiedXSAIIZE2;
                                        modifier3 = modifier4;
                                    }
                                    textDecoration3 = textDecoration4;
                                }
                                startRestartGroup.endDefaults();
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(2027001676, i7, i31, "androidx.compose.material3.Text (Text.kt:329)");
                                }
                                int i40 = i7 << 3;
                                int i41 = i31 << 3;
                                composer2 = startRestartGroup;
                                long j13 = m4828getUnspecified0d7_KjU;
                                Function1 function16 = function14;
                                TextStyle textStyle4 = textStyle3;
                                m2923TextZ58ophY(annotatedString, modifier3, j13, null, j10, fontStyle4, fontWeight4, fontFamily4, j11, textDecoration3, textAlign4, j12, i29, z4, i30, i28, map3, function16, textStyle4, composer2, (i7 & 14) | 3072 | (i7 & 112) | (i7 & 896) | (57344 & i40) | (458752 & i40) | (3670016 & i40) | (29360128 & i40) | (234881024 & i40) | (i40 & 1879048192), ((i7 >> 27) & 14) | (i41 & 112) | (i41 & 896) | (i41 & V4Signature.MAX_SIGNING_INFOS_SIZE) | (57344 & i41) | (458752 & i41) | (3670016 & i41) | (29360128 & i41) | (i41 & 234881024), 0);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                                modifier2 = modifier3;
                                j6 = j13;
                                j7 = j10;
                                fontStyle3 = fontStyle4;
                                fontWeight3 = fontWeight4;
                                fontFamily3 = fontFamily4;
                                j8 = j11;
                                textDecoration2 = textDecoration3;
                                textAlign2 = textAlign4;
                                j9 = j12;
                                i25 = i29;
                                z3 = z4;
                                i26 = i30;
                                i27 = i28;
                                map2 = map3;
                                function12 = function16;
                                textStyle2 = textStyle4;
                            } else {
                                composer2 = startRestartGroup;
                                composer2.skipToGroupEnd();
                                modifier2 = modifier;
                                j6 = j;
                                textDecoration2 = textDecoration;
                                i25 = i;
                                i26 = i2;
                                i27 = i3;
                                map2 = map;
                                function12 = function1;
                                textStyle2 = textStyle;
                                z3 = z2;
                                fontStyle3 = fontStyle2;
                                j7 = j5;
                                fontWeight3 = fontWeight2;
                                fontFamily3 = fontFamily2;
                                j8 = j3;
                                textAlign2 = textAlign;
                                j9 = j4;
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup == null) {
                                endRestartGroup.updateScope(new Function2() { // from class: androidx.compose.material3.TextKt$$ExternalSyntheticLambda9
                                    @Override // kotlin.jvm.functions.Function2
                                    public final Object invoke(Object obj, Object obj2) {
                                        return TextKt.Text_IbK3jfQ$lambda$12(AnnotatedString.this, modifier2, j6, j7, fontStyle3, fontWeight3, fontFamily3, j8, textDecoration2, textAlign2, j9, i25, z3, i26, i27, map2, function12, textStyle2, i4, i5, i6, (Composer) obj, ((Integer) obj2).intValue());
                                    }
                                });
                                return;
                            }
                            return;
                        }
                        z2 = z;
                        i19 = i6 & 8192;
                        if (i19 == 0) {
                        }
                        i21 = i6 & 16384;
                        if (i21 == 0) {
                        }
                        i23 = i6 & 32768;
                        if (i23 == 0) {
                        }
                        i24 = i6 & 65536;
                        if (i24 == 0) {
                        }
                        if ((i5 & 12582912) == 0) {
                        }
                        if (!startRestartGroup.shouldExecute((i7 & 306783379) == 306783378 || (i22 & 4793491) != 4793490, i7 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup == null) {
                        }
                    }
                    i17 = i16;
                    int i372 = i15;
                    i18 = i6 & 4096;
                    if (i18 != 0) {
                    }
                    z2 = z;
                    i19 = i6 & 8192;
                    if (i19 == 0) {
                    }
                    i21 = i6 & 16384;
                    if (i21 == 0) {
                    }
                    i23 = i6 & 32768;
                    if (i23 == 0) {
                    }
                    i24 = i6 & 65536;
                    if (i24 == 0) {
                    }
                    if ((i5 & 12582912) == 0) {
                    }
                    if (!startRestartGroup.shouldExecute((i7 & 306783379) == 306783378 || (i22 & 4793491) != 4793490, i7 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup == null) {
                    }
                }
                i13 = i12;
                i14 = i6 & 1024;
                if (i14 == 0) {
                }
                i16 = i6 & 2048;
                if (i16 == 0) {
                }
                i17 = i16;
                int i3722 = i15;
                i18 = i6 & 4096;
                if (i18 != 0) {
                }
                z2 = z;
                i19 = i6 & 8192;
                if (i19 == 0) {
                }
                i21 = i6 & 16384;
                if (i21 == 0) {
                }
                i23 = i6 & 32768;
                if (i23 == 0) {
                }
                i24 = i6 & 65536;
                if (i24 == 0) {
                }
                if ((i5 & 12582912) == 0) {
                }
                if (!startRestartGroup.shouldExecute((i7 & 306783379) == 306783378 || (i22 & 4793491) != 4793490, i7 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup == null) {
                }
            }
            i7 |= i32;
            i12 = i6 & 512;
            if (i12 != 0) {
            }
            i13 = i12;
            i14 = i6 & 1024;
            if (i14 == 0) {
            }
            i16 = i6 & 2048;
            if (i16 == 0) {
            }
            i17 = i16;
            int i37222 = i15;
            i18 = i6 & 4096;
            if (i18 != 0) {
            }
            z2 = z;
            i19 = i6 & 8192;
            if (i19 == 0) {
            }
            i21 = i6 & 16384;
            if (i21 == 0) {
            }
            i23 = i6 & 32768;
            if (i23 == 0) {
            }
            i24 = i6 & 65536;
            if (i24 == 0) {
            }
            if ((i5 & 12582912) == 0) {
            }
            if (!startRestartGroup.shouldExecute((i7 & 306783379) == 306783378 || (i22 & 4793491) != 4793490, i7 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup == null) {
            }
        }
        fontStyle2 = fontStyle;
        i8 = i6 & 32;
        if (i8 == 0) {
        }
        i9 = i6 & 64;
        if (i9 == 0) {
        }
        i10 = i6 & 128;
        if (i10 == 0) {
        }
        i11 = i6 & 256;
        if (i11 == 0) {
        }
        i7 |= i32;
        i12 = i6 & 512;
        if (i12 != 0) {
        }
        i13 = i12;
        i14 = i6 & 1024;
        if (i14 == 0) {
        }
        i16 = i6 & 2048;
        if (i16 == 0) {
        }
        i17 = i16;
        int i372222 = i15;
        i18 = i6 & 4096;
        if (i18 != 0) {
        }
        z2 = z;
        i19 = i6 & 8192;
        if (i19 == 0) {
        }
        i21 = i6 & 16384;
        if (i21 == 0) {
        }
        i23 = i6 & 32768;
        if (i23 == 0) {
        }
        i24 = i6 & 65536;
        if (i24 == 0) {
        }
        if ((i5 & 12582912) == 0) {
        }
        if (!startRestartGroup.shouldExecute((i7 & 306783379) == 306783378 || (i22 & 4793491) != 4793490, i7 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup == null) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:132:0x03a5  */
    /* JADX WARN: Removed duplicated region for block: B:134:0x01d4  */
    /* JADX WARN: Removed duplicated region for block: B:140:0x01b4  */
    /* JADX WARN: Removed duplicated region for block: B:147:0x0195  */
    /* JADX WARN: Removed duplicated region for block: B:154:0x0174  */
    /* JADX WARN: Removed duplicated region for block: B:161:0x0155  */
    /* JADX WARN: Removed duplicated region for block: B:169:0x0132  */
    /* JADX WARN: Removed duplicated region for block: B:176:0x0111  */
    /* JADX WARN: Removed duplicated region for block: B:183:0x00f0  */
    /* JADX WARN: Removed duplicated region for block: B:190:0x00d4  */
    /* JADX WARN: Removed duplicated region for block: B:197:0x00b6  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x00b1  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x00cf  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x00ed  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x010e  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x012f  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x0152  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x0171  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0192  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x01b1  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x01d1  */
    /* JADX WARN: Removed duplicated region for block: B:54:0x01eb  */
    /* JADX WARN: Removed duplicated region for block: B:62:0x0207  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x021c  */
    /* JADX WARN: Removed duplicated region for block: B:84:0x03c9  */
    /* JADX WARN: Removed duplicated region for block: B:87:? A[RETURN, SYNTHETIC] */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Maintained for binary compatibility. Use version with minLines instead")
    /* renamed from: Text-fLXpl1I, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ void m2924TextfLXpl1I(final String str, Modifier modifier, long j, long j2, FontStyle fontStyle, FontWeight fontWeight, FontFamily fontFamily, long j3, TextDecoration textDecoration, TextAlign textAlign, long j4, int i, boolean z, int i2, Function1 function1, TextStyle textStyle, Composer composer, final int i3, final int i4, final int i5) {
        int i6;
        long j5;
        int i7;
        long j6;
        FontStyle fontStyle2;
        int i8;
        FontWeight fontWeight2;
        int i9;
        FontFamily fontFamily2;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        boolean z2;
        int i22;
        int i23;
        int i24;
        Composer composer2;
        final Modifier modifier2;
        final TextAlign textAlign2;
        final int i25;
        final int i26;
        final Function1 function12;
        final TextStyle textStyle2;
        final boolean z3;
        final long j7;
        final FontStyle fontStyle3;
        final long j8;
        final FontWeight fontWeight3;
        final FontFamily fontFamily3;
        final long j9;
        final TextDecoration textDecoration2;
        final long j10;
        ScopeUpdateScope endRestartGroup;
        Modifier modifier3;
        Function1 function13;
        Function1 function14;
        Modifier modifier4;
        TextAlign textAlign3;
        TextStyle textStyle3;
        TextDecoration textDecoration3;
        int i27;
        FontFamily fontFamily4;
        Function1 function15;
        int i28;
        long j11;
        boolean z4;
        long j12;
        FontStyle fontStyle4;
        long j13;
        FontWeight fontWeight4;
        long j14;
        Composer startRestartGroup = composer.startRestartGroup(1968784669);
        ComposerKt.sourceInformation(startRestartGroup, "C(Text)N(text,modifier,color:c#ui.graphics.Color,fontSize:c#ui.unit.TextUnit,fontStyle:c#ui.text.font.FontStyle,fontWeight,fontFamily,letterSpacing:c#ui.unit.TextUnit,textDecoration,textAlign:c#ui.text.style.TextAlign,lineHeight:c#ui.unit.TextUnit,overflow:c#ui.text.style.TextOverflow,softWrap,maxLines,onTextLayout,style)374@16538L523:Text.kt#uh7d8r");
        if ((i5 & 1) != 0) {
            i6 = i3 | 6;
        } else if ((i3 & 6) == 0) {
            i6 = (startRestartGroup.changed(str) ? 4 : 2) | i3;
        } else {
            i6 = i3;
        }
        int i29 = i5 & 2;
        if (i29 != 0) {
            i6 |= 48;
        } else if ((i3 & 48) == 0) {
            i6 |= startRestartGroup.changed(modifier) ? 32 : 16;
        }
        int i30 = i5 & 4;
        if (i30 != 0) {
            i7 = i6 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            j5 = j;
        } else {
            int i31 = i6;
            j5 = j;
            if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                i31 |= startRestartGroup.changed(j5) ? 256 : 128;
            }
            i7 = i31;
        }
        int i32 = i5 & 8;
        if (i32 != 0) {
            i7 |= 3072;
            j6 = j2;
        } else {
            j6 = j2;
            if ((i3 & 3072) == 0) {
                i7 |= startRestartGroup.changed(j6) ? 2048 : 1024;
            }
        }
        int i33 = i5 & 16;
        if (i33 != 0) {
            i7 |= 24576;
        } else if ((i3 & 24576) == 0) {
            fontStyle2 = fontStyle;
            i7 |= startRestartGroup.changed(fontStyle2) ? 16384 : 8192;
            i8 = i5 & 32;
            int i34 = 65536;
            if (i8 == 0) {
                i7 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                fontWeight2 = fontWeight;
            } else {
                fontWeight2 = fontWeight;
                if ((i3 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                    i7 |= startRestartGroup.changed(fontWeight2) ? 131072 : 65536;
                }
            }
            i9 = i5 & 64;
            if (i9 == 0) {
                i7 |= 1572864;
                fontFamily2 = fontFamily;
            } else {
                fontFamily2 = fontFamily;
                if ((i3 & 1572864) == 0) {
                    i7 |= startRestartGroup.changed(fontFamily2) ? 1048576 : 524288;
                }
            }
            i10 = i5 & 128;
            if (i10 == 0) {
                i7 |= 12582912;
            } else if ((i3 & 12582912) == 0) {
                i11 = i7 | (startRestartGroup.changed(j3) ? 8388608 : 4194304);
                i12 = i5 & 256;
                if (i12 != 0) {
                    i11 |= 100663296;
                } else if ((i3 & 100663296) == 0) {
                    i13 = i12;
                    i11 |= startRestartGroup.changed(textDecoration) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                    i14 = i5 & 512;
                    if (i14 == 0) {
                        i11 |= 805306368;
                    } else if ((i3 & 805306368) == 0) {
                        i15 = i14;
                        i11 |= startRestartGroup.changed(textAlign) ? 536870912 : 268435456;
                        i16 = i11;
                        i17 = i5 & 1024;
                        if (i17 != 0) {
                            i18 = i4 | 6;
                        } else if ((i4 & 6) == 0) {
                            i18 = i4 | (startRestartGroup.changed(j4) ? 4 : 2);
                        } else {
                            i18 = i4;
                        }
                        i19 = i5 & 2048;
                        if (i19 != 0) {
                            i18 |= 48;
                        } else if ((i4 & 48) == 0) {
                            i20 = i19;
                            i18 |= startRestartGroup.changed(i) ? 32 : 16;
                            int i35 = i18;
                            i21 = i5 & 4096;
                            if (i21 == 0) {
                                i35 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                            } else if ((i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                z2 = z;
                                i35 |= startRestartGroup.changed(z2) ? 256 : 128;
                                i22 = i5 & 8192;
                                if (i22 != 0) {
                                    i23 = i35 | 3072;
                                } else {
                                    int i36 = i35;
                                    if ((i4 & 3072) == 0) {
                                        i23 = i36 | (startRestartGroup.changed(i2) ? 2048 : 1024);
                                    } else {
                                        i23 = i36;
                                    }
                                }
                                i24 = i5 & 16384;
                                if (i24 != 0) {
                                    i23 |= 24576;
                                } else if ((i4 & 24576) == 0) {
                                    i23 |= startRestartGroup.changedInstance(function1) ? 16384 : 8192;
                                }
                                if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                    if ((i5 & 32768) == 0 && startRestartGroup.changed(textStyle)) {
                                        i34 = 131072;
                                    }
                                    i23 |= i34;
                                }
                                if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (74899 & i23) != 74898, i16 & 1)) {
                                    startRestartGroup.startDefaults();
                                    ComposerKt.sourceInformation(startRestartGroup, "371@16479L2,372@16521L7");
                                    if ((i3 & 1) != 0 && !startRestartGroup.getDefaultsInvalid()) {
                                        startRestartGroup.skipToGroupEnd();
                                        if ((i5 & 32768) != 0) {
                                            i23 &= -458753;
                                        }
                                        long j15 = j6;
                                        fontStyle4 = fontStyle2;
                                        j13 = j15;
                                        modifier4 = modifier;
                                        textDecoration3 = textDecoration;
                                        textAlign3 = textAlign;
                                        j12 = j4;
                                        i27 = i;
                                        i28 = i2;
                                        function15 = function1;
                                        textStyle3 = textStyle;
                                        z4 = z2;
                                        j11 = j5;
                                        fontWeight4 = fontWeight2;
                                        fontFamily4 = fontFamily2;
                                        j14 = j3;
                                    } else {
                                        Modifier.Companion companion = i29 != 0 ? Modifier.INSTANCE : modifier;
                                        if (i30 != 0) {
                                            j5 = Color.INSTANCE.m4828getUnspecified0d7_KjU();
                                        }
                                        if (i32 != 0) {
                                            j6 = TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE();
                                        }
                                        if (i33 != 0) {
                                            fontStyle2 = null;
                                        }
                                        if (i8 != 0) {
                                            fontWeight2 = null;
                                        }
                                        if (i9 != 0) {
                                            fontFamily2 = null;
                                        }
                                        long m7582getUnspecifiedXSAIIZE = i10 != 0 ? TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE() : j3;
                                        TextDecoration textDecoration4 = i13 != 0 ? null : textDecoration;
                                        TextAlign textAlign4 = i15 == 0 ? textAlign : null;
                                        long m7582getUnspecifiedXSAIIZE2 = i17 != 0 ? TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE() : j4;
                                        int m7312getClipgIe3tQ8 = i20 != 0 ? TextOverflow.INSTANCE.m7312getClipgIe3tQ8() : i;
                                        boolean z5 = i21 == 0 ? z2 : true;
                                        int i37 = i22 != 0 ? Integer.MAX_VALUE : i2;
                                        if (i24 != 0) {
                                            modifier3 = companion;
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -2078487105, "CC(remember):Text.kt#9igjgp");
                                            Object rememberedValue = startRestartGroup.rememberedValue();
                                            if (rememberedValue == Composer.INSTANCE.getEmpty()) {
                                                rememberedValue = new Function1() { // from class: androidx.compose.material3.TextKt$$ExternalSyntheticLambda6
                                                    @Override // kotlin.jvm.functions.Function1
                                                    public final Object invoke(Object obj) {
                                                        Unit unit;
                                                        unit = Unit.INSTANCE;
                                                        return unit;
                                                    }
                                                };
                                                startRestartGroup.updateRememberedValue(rememberedValue);
                                            }
                                            function13 = (Function1) rememberedValue;
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                        } else {
                                            modifier3 = companion;
                                            function13 = function1;
                                        }
                                        if ((i5 & 32768) != 0) {
                                            ProvidableCompositionLocal<TextStyle> providableCompositionLocal = LocalTextStyle;
                                            function14 = function13;
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                            Object consume = startRestartGroup.consume(providableCompositionLocal);
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            i23 &= -458753;
                                            modifier4 = modifier3;
                                            textAlign3 = textAlign4;
                                            textStyle3 = (TextStyle) consume;
                                        } else {
                                            function14 = function13;
                                            modifier4 = modifier3;
                                            textAlign3 = textAlign4;
                                            textStyle3 = textStyle;
                                        }
                                        textDecoration3 = textDecoration4;
                                        i27 = m7312getClipgIe3tQ8;
                                        fontFamily4 = fontFamily2;
                                        function15 = function14;
                                        long j16 = m7582getUnspecifiedXSAIIZE;
                                        i28 = i37;
                                        j11 = j5;
                                        z4 = z5;
                                        j12 = m7582getUnspecifiedXSAIIZE2;
                                        long j17 = j6;
                                        fontStyle4 = fontStyle2;
                                        j13 = j17;
                                        fontWeight4 = fontWeight2;
                                        j14 = j16;
                                    }
                                    startRestartGroup.endDefaults();
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(1968784669, i16, i23, "androidx.compose.material3.Text (Text.kt:373)");
                                    }
                                    int i38 = i16 << 3;
                                    int i39 = (i16 & 1022) | (57344 & i38) | (458752 & i38) | (3670016 & i38) | (29360128 & i38) | (234881024 & i38) | (i38 & 1879048192);
                                    int i40 = i23 << 3;
                                    int i41 = i23 << 6;
                                    composer2 = startRestartGroup;
                                    m2922TextNvy7gAk(str, modifier4, j11, null, j13, fontStyle4, fontWeight4, fontFamily4, j14, textDecoration3, textAlign3, j12, i27, z4, i28, 1, function15, textStyle3, composer2, i39, ((i16 >> 27) & 14) | ProfileVerifier.CompilationStatus.f197xf2722a21 | (i40 & 112) | (i40 & 896) | (i40 & V4Signature.MAX_SIGNING_INFOS_SIZE) | (i40 & 57344) | (3670016 & i41) | (i41 & 29360128), 8);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                    modifier2 = modifier4;
                                    j7 = j11;
                                    j8 = j13;
                                    fontStyle3 = fontStyle4;
                                    fontWeight3 = fontWeight4;
                                    fontFamily3 = fontFamily4;
                                    j9 = j14;
                                    textDecoration2 = textDecoration3;
                                    textAlign2 = textAlign3;
                                    j10 = j12;
                                    i25 = i27;
                                    z3 = z4;
                                    i26 = i28;
                                    function12 = function15;
                                    textStyle2 = textStyle3;
                                } else {
                                    composer2 = startRestartGroup;
                                    composer2.skipToGroupEnd();
                                    modifier2 = modifier;
                                    textAlign2 = textAlign;
                                    i25 = i;
                                    i26 = i2;
                                    function12 = function1;
                                    textStyle2 = textStyle;
                                    z3 = z2;
                                    j7 = j5;
                                    fontStyle3 = fontStyle2;
                                    j8 = j6;
                                    fontWeight3 = fontWeight2;
                                    fontFamily3 = fontFamily2;
                                    j9 = j3;
                                    textDecoration2 = textDecoration;
                                    j10 = j4;
                                }
                                endRestartGroup = composer2.endRestartGroup();
                                if (endRestartGroup != null) {
                                    endRestartGroup.updateScope(new Function2() { // from class: androidx.compose.material3.TextKt$$ExternalSyntheticLambda7
                                        @Override // kotlin.jvm.functions.Function2
                                        public final Object invoke(Object obj, Object obj2) {
                                            return TextKt.Text_fLXpl1I$lambda$15(str, modifier2, j7, j8, fontStyle3, fontWeight3, fontFamily3, j9, textDecoration2, textAlign2, j10, i25, z3, i26, function12, textStyle2, i3, i4, i5, (Composer) obj, ((Integer) obj2).intValue());
                                        }
                                    });
                                    return;
                                }
                                return;
                            }
                            z2 = z;
                            i22 = i5 & 8192;
                            if (i22 != 0) {
                            }
                            i24 = i5 & 16384;
                            if (i24 != 0) {
                            }
                            if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                            }
                            if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (74899 & i23) != 74898, i16 & 1)) {
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup != null) {
                            }
                        }
                        i20 = i19;
                        int i352 = i18;
                        i21 = i5 & 4096;
                        if (i21 == 0) {
                        }
                        z2 = z;
                        i22 = i5 & 8192;
                        if (i22 != 0) {
                        }
                        i24 = i5 & 16384;
                        if (i24 != 0) {
                        }
                        if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                        }
                        if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (74899 & i23) != 74898, i16 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup != null) {
                        }
                    }
                    i15 = i14;
                    i16 = i11;
                    i17 = i5 & 1024;
                    if (i17 != 0) {
                    }
                    i19 = i5 & 2048;
                    if (i19 != 0) {
                    }
                    i20 = i19;
                    int i3522 = i18;
                    i21 = i5 & 4096;
                    if (i21 == 0) {
                    }
                    z2 = z;
                    i22 = i5 & 8192;
                    if (i22 != 0) {
                    }
                    i24 = i5 & 16384;
                    if (i24 != 0) {
                    }
                    if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                    }
                    if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (74899 & i23) != 74898, i16 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup != null) {
                    }
                }
                i13 = i12;
                i14 = i5 & 512;
                if (i14 == 0) {
                }
                i15 = i14;
                i16 = i11;
                i17 = i5 & 1024;
                if (i17 != 0) {
                }
                i19 = i5 & 2048;
                if (i19 != 0) {
                }
                i20 = i19;
                int i35222 = i18;
                i21 = i5 & 4096;
                if (i21 == 0) {
                }
                z2 = z;
                i22 = i5 & 8192;
                if (i22 != 0) {
                }
                i24 = i5 & 16384;
                if (i24 != 0) {
                }
                if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                }
                if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (74899 & i23) != 74898, i16 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup != null) {
                }
            }
            i11 = i7;
            i12 = i5 & 256;
            if (i12 != 0) {
            }
            i13 = i12;
            i14 = i5 & 512;
            if (i14 == 0) {
            }
            i15 = i14;
            i16 = i11;
            i17 = i5 & 1024;
            if (i17 != 0) {
            }
            i19 = i5 & 2048;
            if (i19 != 0) {
            }
            i20 = i19;
            int i352222 = i18;
            i21 = i5 & 4096;
            if (i21 == 0) {
            }
            z2 = z;
            i22 = i5 & 8192;
            if (i22 != 0) {
            }
            i24 = i5 & 16384;
            if (i24 != 0) {
            }
            if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
            }
            if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (74899 & i23) != 74898, i16 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup != null) {
            }
        }
        fontStyle2 = fontStyle;
        i8 = i5 & 32;
        int i342 = 65536;
        if (i8 == 0) {
        }
        i9 = i5 & 64;
        if (i9 == 0) {
        }
        i10 = i5 & 128;
        if (i10 == 0) {
        }
        i11 = i7;
        i12 = i5 & 256;
        if (i12 != 0) {
        }
        i13 = i12;
        i14 = i5 & 512;
        if (i14 == 0) {
        }
        i15 = i14;
        i16 = i11;
        i17 = i5 & 1024;
        if (i17 != 0) {
        }
        i19 = i5 & 2048;
        if (i19 != 0) {
        }
        i20 = i19;
        int i3522222 = i18;
        i21 = i5 & 4096;
        if (i21 == 0) {
        }
        z2 = z;
        i22 = i5 & 8192;
        if (i22 != 0) {
        }
        i24 = i5 & 16384;
        if (i24 != 0) {
        }
        if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
        }
        if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (74899 & i23) != 74898, i16 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup != null) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:140:0x03d5  */
    /* JADX WARN: Removed duplicated region for block: B:142:0x01f0  */
    /* JADX WARN: Removed duplicated region for block: B:148:0x01d6  */
    /* JADX WARN: Removed duplicated region for block: B:154:0x01b6  */
    /* JADX WARN: Removed duplicated region for block: B:161:0x0197  */
    /* JADX WARN: Removed duplicated region for block: B:168:0x0176  */
    /* JADX WARN: Removed duplicated region for block: B:175:0x0157  */
    /* JADX WARN: Removed duplicated region for block: B:183:0x0134  */
    /* JADX WARN: Removed duplicated region for block: B:190:0x0113  */
    /* JADX WARN: Removed duplicated region for block: B:197:0x00f2  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x00b3  */
    /* JADX WARN: Removed duplicated region for block: B:204:0x00d6  */
    /* JADX WARN: Removed duplicated region for block: B:211:0x00b8  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x00d1  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x00ef  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x0110  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x0131  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x0154  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x0173  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x0194  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x01b3  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x01d3  */
    /* JADX WARN: Removed duplicated region for block: B:54:0x01ed  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x0204  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x0223  */
    /* JADX WARN: Removed duplicated region for block: B:71:0x0238  */
    /* JADX WARN: Removed duplicated region for block: B:88:0x03fb  */
    /* JADX WARN: Removed duplicated region for block: B:91:? A[RETURN, SYNTHETIC] */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Maintained for binary compatibility. Use version with minLines instead")
    /* renamed from: Text--4IGK_g, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ void m2919Text4IGK_g(final AnnotatedString annotatedString, Modifier modifier, long j, long j2, FontStyle fontStyle, FontWeight fontWeight, FontFamily fontFamily, long j3, TextDecoration textDecoration, TextAlign textAlign, long j4, int i, boolean z, int i2, Map map, Function1 function1, TextStyle textStyle, Composer composer, final int i3, final int i4, final int i5) {
        int i6;
        long j5;
        int i7;
        long j6;
        FontStyle fontStyle2;
        int i8;
        FontWeight fontWeight2;
        int i9;
        FontFamily fontFamily2;
        int i10;
        int i11;
        int i12;
        int i13;
        int i14;
        int i15;
        int i16;
        int i17;
        int i18;
        int i19;
        int i20;
        int i21;
        boolean z2;
        int i22;
        int i23;
        int i24;
        int i25;
        Composer composer2;
        final Modifier modifier2;
        final TextAlign textAlign2;
        final int i26;
        final int i27;
        final Map map2;
        final Function1 function12;
        final TextStyle textStyle2;
        final boolean z3;
        final long j7;
        final FontStyle fontStyle3;
        final long j8;
        final FontWeight fontWeight3;
        final FontFamily fontFamily3;
        final long j9;
        final TextDecoration textDecoration2;
        final long j10;
        ScopeUpdateScope endRestartGroup;
        TextAlign textAlign3;
        Function1 function13;
        TextAlign textAlign4;
        Function1 function14;
        TextStyle textStyle3;
        TextDecoration textDecoration3;
        long j11;
        Map map3;
        Modifier modifier3;
        int i28;
        long j12;
        boolean z4;
        int i29;
        FontFamily fontFamily4;
        FontStyle fontStyle4;
        long j13;
        FontWeight fontWeight4;
        long j14;
        Composer startRestartGroup = composer.startRestartGroup(224529679);
        ComposerKt.sourceInformation(startRestartGroup, "C(Text)N(text,modifier,color:c#ui.graphics.Color,fontSize:c#ui.unit.TextUnit,fontStyle:c#ui.text.font.FontStyle,fontWeight,fontFamily,letterSpacing:c#ui.unit.TextUnit,textDecoration,textAlign:c#ui.text.style.TextAlign,lineHeight:c#ui.unit.TextUnit,overflow:c#ui.text.style.TextOverflow,softWrap,maxLines,inlineContent,onTextLayout,style)419@17929L562:Text.kt#uh7d8r");
        if ((i5 & 1) != 0) {
            i6 = i3 | 6;
        } else if ((i3 & 6) == 0) {
            i6 = (startRestartGroup.changed(annotatedString) ? 4 : 2) | i3;
        } else {
            i6 = i3;
        }
        int i30 = i5 & 2;
        if (i30 != 0) {
            i6 |= 48;
        } else if ((i3 & 48) == 0) {
            i6 |= startRestartGroup.changed(modifier) ? 32 : 16;
        }
        int i31 = i5 & 4;
        if (i31 != 0) {
            i7 = i6 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            j5 = j;
        } else {
            int i32 = i6;
            j5 = j;
            if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                i32 |= startRestartGroup.changed(j5) ? 256 : 128;
            }
            i7 = i32;
        }
        int i33 = i5 & 8;
        if (i33 != 0) {
            i7 |= 3072;
            j6 = j2;
        } else {
            j6 = j2;
            if ((i3 & 3072) == 0) {
                i7 |= startRestartGroup.changed(j6) ? 2048 : 1024;
            }
        }
        int i34 = i5 & 16;
        if (i34 != 0) {
            i7 |= 24576;
        } else if ((i3 & 24576) == 0) {
            fontStyle2 = fontStyle;
            i7 |= startRestartGroup.changed(fontStyle2) ? 16384 : 8192;
            i8 = i5 & 32;
            if (i8 == 0) {
                i7 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                fontWeight2 = fontWeight;
            } else {
                fontWeight2 = fontWeight;
                if ((i3 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                    i7 |= startRestartGroup.changed(fontWeight2) ? 131072 : 65536;
                }
            }
            i9 = i5 & 64;
            if (i9 == 0) {
                i7 |= 1572864;
                fontFamily2 = fontFamily;
            } else {
                fontFamily2 = fontFamily;
                if ((i3 & 1572864) == 0) {
                    i7 |= startRestartGroup.changed(fontFamily2) ? 1048576 : 524288;
                }
            }
            i10 = i5 & 128;
            if (i10 == 0) {
                i7 |= 12582912;
            } else if ((i3 & 12582912) == 0) {
                i11 = i7 | (startRestartGroup.changed(j3) ? 8388608 : 4194304);
                i12 = i5 & 256;
                if (i12 != 0) {
                    i11 |= 100663296;
                } else if ((i3 & 100663296) == 0) {
                    i13 = i12;
                    i11 |= startRestartGroup.changed(textDecoration) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                    i14 = i5 & 512;
                    if (i14 == 0) {
                        i11 |= 805306368;
                    } else if ((i3 & 805306368) == 0) {
                        i15 = i14;
                        i11 |= startRestartGroup.changed(textAlign) ? 536870912 : 268435456;
                        i16 = i11;
                        i17 = i5 & 1024;
                        if (i17 != 0) {
                            i18 = i4 | 6;
                        } else if ((i4 & 6) == 0) {
                            i18 = i4 | (startRestartGroup.changed(j4) ? 4 : 2);
                        } else {
                            i18 = i4;
                        }
                        i19 = i5 & 2048;
                        if (i19 != 0) {
                            i18 |= 48;
                        } else if ((i4 & 48) == 0) {
                            i20 = i19;
                            i18 |= startRestartGroup.changed(i) ? 32 : 16;
                            int i35 = i18;
                            i21 = i5 & 4096;
                            if (i21 == 0) {
                                i35 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                            } else if ((i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                z2 = z;
                                i35 |= startRestartGroup.changed(z2) ? 256 : 128;
                                i22 = i5 & 8192;
                                if (i22 != 0) {
                                    i23 = i35 | 3072;
                                } else {
                                    int i36 = i35;
                                    if ((i4 & 3072) == 0) {
                                        i23 = i36 | (startRestartGroup.changed(i2) ? 2048 : 1024);
                                    } else {
                                        i23 = i36;
                                    }
                                }
                                i24 = i5 & 16384;
                                if (i24 != 0) {
                                    i23 |= 24576;
                                } else if ((i4 & 24576) == 0) {
                                    i23 |= startRestartGroup.changedInstance(map) ? 16384 : 8192;
                                }
                                i25 = i5 & 32768;
                                if (i25 != 0) {
                                    i23 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                                } else if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                    i23 |= startRestartGroup.changedInstance(function1) ? 131072 : 65536;
                                }
                                if ((i4 & 1572864) == 0) {
                                    i23 |= ((i5 & 65536) == 0 && startRestartGroup.changed(textStyle)) ? 1048576 : 524288;
                                }
                                if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (599187 & i23) != 599186, i16 & 1)) {
                                    startRestartGroup.startDefaults();
                                    ComposerKt.sourceInformation(startRestartGroup, "416@17870L2,417@17912L7");
                                    if ((i3 & 1) != 0 && !startRestartGroup.getDefaultsInvalid()) {
                                        startRestartGroup.skipToGroupEnd();
                                        if ((i5 & 65536) != 0) {
                                            i23 &= -3670017;
                                        }
                                        long j15 = j6;
                                        fontStyle4 = fontStyle2;
                                        j13 = j15;
                                        modifier3 = modifier;
                                        textDecoration3 = textDecoration;
                                        textAlign4 = textAlign;
                                        j11 = j4;
                                        i29 = i;
                                        i28 = i2;
                                        map3 = map;
                                        function14 = function1;
                                        textStyle3 = textStyle;
                                        z4 = z2;
                                        j12 = j5;
                                        fontWeight4 = fontWeight2;
                                        fontFamily4 = fontFamily2;
                                        j14 = j3;
                                    } else {
                                        Modifier.Companion companion = i30 != 0 ? Modifier.INSTANCE : modifier;
                                        if (i31 != 0) {
                                            j5 = Color.INSTANCE.m4828getUnspecified0d7_KjU();
                                        }
                                        if (i33 != 0) {
                                            j6 = TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE();
                                        }
                                        if (i34 != 0) {
                                            fontStyle2 = null;
                                        }
                                        if (i8 != 0) {
                                            fontWeight2 = null;
                                        }
                                        if (i9 != 0) {
                                            fontFamily2 = null;
                                        }
                                        long m7582getUnspecifiedXSAIIZE = i10 != 0 ? TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE() : j3;
                                        TextDecoration textDecoration4 = i13 != 0 ? null : textDecoration;
                                        TextAlign textAlign5 = i15 == 0 ? textAlign : null;
                                        long m7582getUnspecifiedXSAIIZE2 = i17 != 0 ? TextUnit.INSTANCE.m7582getUnspecifiedXSAIIZE() : j4;
                                        int m7312getClipgIe3tQ8 = i20 != 0 ? TextOverflow.INSTANCE.m7312getClipgIe3tQ8() : i;
                                        boolean z5 = i21 == 0 ? z2 : true;
                                        int i37 = i22 != 0 ? Integer.MAX_VALUE : i2;
                                        Map emptyMap = i24 != 0 ? MapsKt.emptyMap() : map;
                                        Modifier modifier4 = companion;
                                        if (i25 != 0) {
                                            textAlign3 = textAlign5;
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, 1024682481, "CC(remember):Text.kt#9igjgp");
                                            Object rememberedValue = startRestartGroup.rememberedValue();
                                            if (rememberedValue == Composer.INSTANCE.getEmpty()) {
                                                rememberedValue = new Function1() { // from class: androidx.compose.material3.TextKt$$ExternalSyntheticLambda12
                                                    @Override // kotlin.jvm.functions.Function1
                                                    public final Object invoke(Object obj) {
                                                        Unit unit;
                                                        unit = Unit.INSTANCE;
                                                        return unit;
                                                    }
                                                };
                                                startRestartGroup.updateRememberedValue(rememberedValue);
                                            }
                                            function13 = (Function1) rememberedValue;
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                        } else {
                                            textAlign3 = textAlign5;
                                            function13 = function1;
                                        }
                                        if ((i5 & 65536) != 0) {
                                            ProvidableCompositionLocal<TextStyle> providableCompositionLocal = LocalTextStyle;
                                            Function1 function15 = function13;
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                            Object consume = startRestartGroup.consume(providableCompositionLocal);
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            i23 &= -3670017;
                                            textAlign4 = textAlign3;
                                            function14 = function15;
                                            textStyle3 = (TextStyle) consume;
                                        } else {
                                            textAlign4 = textAlign3;
                                            function14 = function13;
                                            textStyle3 = textStyle;
                                        }
                                        textDecoration3 = textDecoration4;
                                        j11 = m7582getUnspecifiedXSAIIZE2;
                                        map3 = emptyMap;
                                        modifier3 = modifier4;
                                        long j16 = m7582getUnspecifiedXSAIIZE;
                                        i28 = i37;
                                        j12 = j5;
                                        z4 = z5;
                                        i29 = m7312getClipgIe3tQ8;
                                        fontFamily4 = fontFamily2;
                                        long j17 = j6;
                                        fontStyle4 = fontStyle2;
                                        j13 = j17;
                                        fontWeight4 = fontWeight2;
                                        j14 = j16;
                                    }
                                    startRestartGroup.endDefaults();
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(224529679, i16, i23, "androidx.compose.material3.Text (Text.kt:418)");
                                    }
                                    int i38 = i16 << 3;
                                    int i39 = (i16 & 1022) | (57344 & i38) | (458752 & i38) | (3670016 & i38) | (29360128 & i38) | (234881024 & i38) | (i38 & 1879048192);
                                    int i40 = i23 << 3;
                                    int i41 = i23 << 6;
                                    composer2 = startRestartGroup;
                                    m2923TextZ58ophY(annotatedString, modifier3, j12, null, j13, fontStyle4, fontWeight4, fontFamily4, j14, textDecoration3, textAlign4, j11, i29, z4, i28, 1, map3, function14, textStyle3, composer2, i39, ((i16 >> 27) & 14) | ProfileVerifier.CompilationStatus.f197xf2722a21 | (i40 & 112) | (i40 & 896) | (i40 & V4Signature.MAX_SIGNING_INFOS_SIZE) | (i40 & 57344) | (3670016 & i41) | (29360128 & i41) | (i41 & 234881024), 8);
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventEnd();
                                    }
                                    modifier2 = modifier3;
                                    j7 = j12;
                                    j8 = j13;
                                    fontStyle3 = fontStyle4;
                                    fontWeight3 = fontWeight4;
                                    fontFamily3 = fontFamily4;
                                    j9 = j14;
                                    textDecoration2 = textDecoration3;
                                    textAlign2 = textAlign4;
                                    j10 = j11;
                                    i26 = i29;
                                    z3 = z4;
                                    i27 = i28;
                                    map2 = map3;
                                    function12 = function14;
                                    textStyle2 = textStyle3;
                                } else {
                                    composer2 = startRestartGroup;
                                    composer2.skipToGroupEnd();
                                    modifier2 = modifier;
                                    textAlign2 = textAlign;
                                    i26 = i;
                                    i27 = i2;
                                    map2 = map;
                                    function12 = function1;
                                    textStyle2 = textStyle;
                                    z3 = z2;
                                    j7 = j5;
                                    fontStyle3 = fontStyle2;
                                    j8 = j6;
                                    fontWeight3 = fontWeight2;
                                    fontFamily3 = fontFamily2;
                                    j9 = j3;
                                    textDecoration2 = textDecoration;
                                    j10 = j4;
                                }
                                endRestartGroup = composer2.endRestartGroup();
                                if (endRestartGroup != null) {
                                    endRestartGroup.updateScope(new Function2() { // from class: androidx.compose.material3.TextKt$$ExternalSyntheticLambda1
                                        @Override // kotlin.jvm.functions.Function2
                                        public final Object invoke(Object obj, Object obj2) {
                                            return TextKt.Text__4IGK_g$lambda$18(AnnotatedString.this, modifier2, j7, j8, fontStyle3, fontWeight3, fontFamily3, j9, textDecoration2, textAlign2, j10, i26, z3, i27, map2, function12, textStyle2, i3, i4, i5, (Composer) obj, ((Integer) obj2).intValue());
                                        }
                                    });
                                    return;
                                }
                                return;
                            }
                            z2 = z;
                            i22 = i5 & 8192;
                            if (i22 != 0) {
                            }
                            i24 = i5 & 16384;
                            if (i24 != 0) {
                            }
                            i25 = i5 & 32768;
                            if (i25 != 0) {
                            }
                            if ((i4 & 1572864) == 0) {
                            }
                            if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (599187 & i23) != 599186, i16 & 1)) {
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup != null) {
                            }
                        }
                        i20 = i19;
                        int i352 = i18;
                        i21 = i5 & 4096;
                        if (i21 == 0) {
                        }
                        z2 = z;
                        i22 = i5 & 8192;
                        if (i22 != 0) {
                        }
                        i24 = i5 & 16384;
                        if (i24 != 0) {
                        }
                        i25 = i5 & 32768;
                        if (i25 != 0) {
                        }
                        if ((i4 & 1572864) == 0) {
                        }
                        if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (599187 & i23) != 599186, i16 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup != null) {
                        }
                    }
                    i15 = i14;
                    i16 = i11;
                    i17 = i5 & 1024;
                    if (i17 != 0) {
                    }
                    i19 = i5 & 2048;
                    if (i19 != 0) {
                    }
                    i20 = i19;
                    int i3522 = i18;
                    i21 = i5 & 4096;
                    if (i21 == 0) {
                    }
                    z2 = z;
                    i22 = i5 & 8192;
                    if (i22 != 0) {
                    }
                    i24 = i5 & 16384;
                    if (i24 != 0) {
                    }
                    i25 = i5 & 32768;
                    if (i25 != 0) {
                    }
                    if ((i4 & 1572864) == 0) {
                    }
                    if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (599187 & i23) != 599186, i16 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup != null) {
                    }
                }
                i13 = i12;
                i14 = i5 & 512;
                if (i14 == 0) {
                }
                i15 = i14;
                i16 = i11;
                i17 = i5 & 1024;
                if (i17 != 0) {
                }
                i19 = i5 & 2048;
                if (i19 != 0) {
                }
                i20 = i19;
                int i35222 = i18;
                i21 = i5 & 4096;
                if (i21 == 0) {
                }
                z2 = z;
                i22 = i5 & 8192;
                if (i22 != 0) {
                }
                i24 = i5 & 16384;
                if (i24 != 0) {
                }
                i25 = i5 & 32768;
                if (i25 != 0) {
                }
                if ((i4 & 1572864) == 0) {
                }
                if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (599187 & i23) != 599186, i16 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup != null) {
                }
            }
            i11 = i7;
            i12 = i5 & 256;
            if (i12 != 0) {
            }
            i13 = i12;
            i14 = i5 & 512;
            if (i14 == 0) {
            }
            i15 = i14;
            i16 = i11;
            i17 = i5 & 1024;
            if (i17 != 0) {
            }
            i19 = i5 & 2048;
            if (i19 != 0) {
            }
            i20 = i19;
            int i352222 = i18;
            i21 = i5 & 4096;
            if (i21 == 0) {
            }
            z2 = z;
            i22 = i5 & 8192;
            if (i22 != 0) {
            }
            i24 = i5 & 16384;
            if (i24 != 0) {
            }
            i25 = i5 & 32768;
            if (i25 != 0) {
            }
            if ((i4 & 1572864) == 0) {
            }
            if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (599187 & i23) != 599186, i16 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup != null) {
            }
        }
        fontStyle2 = fontStyle;
        i8 = i5 & 32;
        if (i8 == 0) {
        }
        i9 = i5 & 64;
        if (i9 == 0) {
        }
        i10 = i5 & 128;
        if (i10 == 0) {
        }
        i11 = i7;
        i12 = i5 & 256;
        if (i12 != 0) {
        }
        i13 = i12;
        i14 = i5 & 512;
        if (i14 == 0) {
        }
        i15 = i14;
        i16 = i11;
        i17 = i5 & 1024;
        if (i17 != 0) {
        }
        i19 = i5 & 2048;
        if (i19 != 0) {
        }
        i20 = i19;
        int i3522222 = i18;
        i21 = i5 & 4096;
        if (i21 == 0) {
        }
        z2 = z;
        i22 = i5 & 8192;
        if (i22 != 0) {
        }
        i24 = i5 & 16384;
        if (i24 != 0) {
        }
        i25 = i5 & 32768;
        if (i25 != 0) {
        }
        if ((i4 & 1572864) == 0) {
        }
        if (startRestartGroup.shouldExecute((i16 & 306783379) == 306783378 || (599187 & i23) != 599186, i16 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup != null) {
        }
    }

    public static final ProvidableCompositionLocal<TextStyle> getLocalTextStyle() {
        return LocalTextStyle;
    }

    public static final void ProvideTextStyle(final TextStyle textStyle, final Function2<? super Composer, ? super Integer, Unit> function2, Composer composer, final int i) {
        int i2;
        Composer startRestartGroup = composer.startRestartGroup(15327438);
        ComposerKt.sourceInformation(startRestartGroup, "C(ProvideTextStyle)N(value,content)460@19447L7,461@19472L80:Text.kt#uh7d8r");
        if ((i & 6) == 0) {
            i2 = (startRestartGroup.changed(textStyle) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= startRestartGroup.changedInstance(function2) ? 32 : 16;
        }
        if (!startRestartGroup.shouldExecute((i2 & 19) != 18, i2 & 1)) {
            startRestartGroup.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(15327438, i2, -1, "androidx.compose.material3.ProvideTextStyle (Text.kt:459)");
            }
            ProvidableCompositionLocal<TextStyle> providableCompositionLocal = LocalTextStyle;
            ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object consume = startRestartGroup.consume(providableCompositionLocal);
            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
            CompositionLocalKt.CompositionLocalProvider(providableCompositionLocal.provides(((TextStyle) consume).merge(textStyle)), function2, startRestartGroup, ProvidedValue.$stable | (i2 & 112));
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope endRestartGroup = startRestartGroup.endRestartGroup();
        if (endRestartGroup != null) {
            endRestartGroup.updateScope(new Function2() { // from class: androidx.compose.material3.TextKt$$ExternalSyntheticLambda10
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return TextKt.ProvideTextStyle$lambda$20(TextStyle.this, function2, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    private static final AnnotatedString createTextWithLinkStyles(AnnotatedString annotatedString, final TextLinkStyles textLinkStyles) {
        return annotatedString.mapAnnotations(new Function1() { // from class: androidx.compose.material3.TextKt$$ExternalSyntheticLambda11
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return TextKt.createTextWithLinkStyles$lambda$21(TextLinkStyles.this, (AnnotatedString.Range) obj);
            }
        });
    }

    static final AnnotatedString.Range createTextWithLinkStyles$lambda$21(TextLinkStyles textLinkStyles, AnnotatedString.Range range) {
        AnnotatedString.Annotation annotation = (AnnotatedString.Annotation) range.getItem();
        if (annotation instanceof LinkAnnotation.Url) {
            LinkAnnotation.Url url = (LinkAnnotation.Url) annotation;
            if (url.getStyles() == null) {
                Intrinsics.checkNotNull(range, "null cannot be cast to non-null type androidx.compose.ui.text.AnnotatedString.Range<androidx.compose.ui.text.LinkAnnotation.Url>");
                return AnnotatedString.Range.copy$default(range, LinkAnnotation.Url.copy$default(url, null, textLinkStyles, null, 5, null), 0, 0, null, 14, null);
            }
        }
        if (annotation instanceof LinkAnnotation.Clickable) {
            LinkAnnotation.Clickable clickable = (LinkAnnotation.Clickable) annotation;
            if (clickable.getStyles() == null) {
                Intrinsics.checkNotNull(range, "null cannot be cast to non-null type androidx.compose.ui.text.AnnotatedString.Range<androidx.compose.ui.text.LinkAnnotation.Clickable>");
                return AnnotatedString.Range.copy$default(range, LinkAnnotation.Clickable.copy$default(clickable, null, textLinkStyles, null, 5, null), 0, 0, null, 14, null);
            }
        }
        return range;
    }

    private static final TextLinkStyles rememberTextLinkStyles(Composer composer, int i) {
        ComposerKt.sourceInformationMarkerStart(composer, 1113329403, "C(rememberTextLinkStyles)482@20251L11,483@20282L159:Text.kt#uh7d8r");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(1113329403, i, -1, "androidx.compose.material3.rememberTextLinkStyles (Text.kt:481)");
        }
        long primary = MaterialTheme.INSTANCE.getColorScheme(composer, 6).getPrimary();
        ComposerKt.sourceInformationMarkerStart(composer, 462704058, "CC(remember):Text.kt#9igjgp");
        boolean changed = composer.changed(primary);
        Object rememberedValue = composer.rememberedValue();
        if (changed || rememberedValue == Composer.INSTANCE.getEmpty()) {
            TextLinkStyles textLinkStyles = new TextLinkStyles(new SpanStyle(primary, 0L, (FontWeight) null, (FontStyle) null, (FontSynthesis) null, (FontFamily) null, (String) null, 0L, (BaselineShift) null, (TextGeometricTransform) null, (LocaleList) null, 0L, TextDecoration.INSTANCE.getUnderline(), (Shadow) null, (PlatformSpanStyle) null, (DrawStyle) null, 61438, (DefaultConstructorMarker) null), null, null, null, 14, null);
            composer.updateRememberedValue(textLinkStyles);
            rememberedValue = textLinkStyles;
        }
        TextLinkStyles textLinkStyles2 = (TextLinkStyles) rememberedValue;
        ComposerKt.sourceInformationMarkerEnd(composer);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
        ComposerKt.sourceInformationMarkerEnd(composer);
        return textLinkStyles2;
    }
}
