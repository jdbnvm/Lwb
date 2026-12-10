package androidx.compose.material3;

import androidx.compose.foundation.ScrollKt;
import androidx.compose.foundation.ScrollState;
import androidx.compose.foundation.interaction.FocusInteractionKt;
import androidx.compose.foundation.interaction.InteractionSourceKt;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.PaddingValues;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.text.KeyboardActions;
import androidx.compose.foundation.text.KeyboardOptions;
import androidx.compose.foundation.text.input.InputTransformation;
import androidx.compose.foundation.text.input.KeyboardActionHandler;
import androidx.compose.foundation.text.input.OutputTransformation;
import androidx.compose.foundation.text.input.TextFieldLineLimits;
import androidx.compose.foundation.text.input.TextFieldState;
import androidx.compose.foundation.text.selection.TextSelectionColorsKt;
import androidx.compose.material3.TextFieldLabelPosition;
import androidx.compose.material3.internal.FloatProducer;
import androidx.compose.material3.internal.TextFieldImplKt;
import androidx.compose.p000ui.Alignment;
import androidx.compose.p000ui.ComposedModifierKt;
import androidx.compose.p000ui.Modifier;
import androidx.compose.p000ui.draw.DrawModifierKt;
import androidx.compose.p000ui.geometry.Size;
import androidx.compose.p000ui.graphics.ClipOp;
import androidx.compose.p000ui.graphics.Shadow;
import androidx.compose.p000ui.graphics.Shape;
import androidx.compose.p000ui.graphics.drawscope.ContentDrawScope;
import androidx.compose.p000ui.graphics.drawscope.DrawContext;
import androidx.compose.p000ui.graphics.drawscope.DrawStyle;
import androidx.compose.p000ui.layout.LayoutIdKt;
import androidx.compose.p000ui.layout.MeasurePolicy;
import androidx.compose.p000ui.node.ComposeUiNode;
import androidx.compose.p000ui.platform.CompositionLocalsKt;
import androidx.compose.p000ui.text.PlatformTextStyle;
import androidx.compose.p000ui.text.TextLayoutResult;
import androidx.compose.p000ui.text.TextStyle;
import androidx.compose.p000ui.text.font.FontFamily;
import androidx.compose.p000ui.text.font.FontStyle;
import androidx.compose.p000ui.text.font.FontSynthesis;
import androidx.compose.p000ui.text.font.FontWeight;
import androidx.compose.p000ui.text.input.TextFieldValue;
import androidx.compose.p000ui.text.input.VisualTransformation;
import androidx.compose.p000ui.text.intl.LocaleList;
import androidx.compose.p000ui.text.style.BaselineShift;
import androidx.compose.p000ui.text.style.LineHeightStyle;
import androidx.compose.p000ui.text.style.TextDecoration;
import androidx.compose.p000ui.text.style.TextGeometricTransform;
import androidx.compose.p000ui.text.style.TextIndent;
import androidx.compose.p000ui.text.style.TextMotion;
import androidx.compose.p000ui.unit.C0723Dp;
import androidx.compose.p000ui.unit.Density;
import androidx.compose.p000ui.unit.DpKt;
import androidx.compose.p000ui.unit.LayoutDirection;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocalKt;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.ProvidableCompositionLocal;
import androidx.compose.runtime.ProvidedValue;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.core.view.accessibility.AccessibilityEventCompat;
import androidx.profileinstaller.ProfileVerifier;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import com.reandroid.arsc.value.ResTableEntry;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.math.MathKt;
import kotlin.ranges.RangesKt;

/* compiled from: OutlinedTextField.kt */
@Metadata(m216d1 = {"\u0000Ö\u0001\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0007\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\u001a£\u0003\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00072\b\b\u0002\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\f2 \b\u0002\u0010\r\u001a\u001a\u0012\u0004\u0012\u00020\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u000e¢\u0006\u0002\b\u0010¢\u0006\u0002\b\u00112\u0015\b\u0002\u0010\u0012\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0014\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0015\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0016\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0017\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0018\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\b\b\u0002\u0010\u0019\u001a\u00020\u00072\n\b\u0002\u0010\u001a\u001a\u0004\u0018\u00010\u001b2\n\b\u0002\u0010\u001c\u001a\u0004\u0018\u00010\u001d2\b\b\u0002\u0010\u001e\u001a\u00020\u001f2\n\b\u0002\u0010 \u001a\u0004\u0018\u00010!2\b\b\u0002\u0010\"\u001a\u00020#28\b\u0002\u0010$\u001a2\u0012\u0004\u0012\u00020&\u0012\u001b\u0012\u0019\u0012\u0006\u0012\u0004\u0018\u00010'0\u0013¢\u0006\f\b(\u0012\b\b)\u0012\u0004\b\b(*\u0012\u0004\u0012\u00020\u0001\u0018\u00010%¢\u0006\u0002\b\u00112\b\b\u0002\u0010+\u001a\u00020,2\b\b\u0002\u0010-\u001a\u00020.2\b\b\u0002\u0010/\u001a\u0002002\b\b\u0002\u00101\u001a\u0002022\n\b\u0002\u00103\u001a\u0004\u0018\u000104H\u0007¢\u0006\u0002\u00105\u001aØ\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u00106\u001a\u0002072\u0012\u00108\u001a\u000e\u0012\u0004\u0012\u000207\u0012\u0004\u0012\u00020\u00010\u000e2\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00072\b\b\u0002\u0010\t\u001a\u00020\n2\u0015\b\u0002\u0010\r\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0012\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0014\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0015\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0016\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0017\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0018\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\b\b\u0002\u0010\u0019\u001a\u00020\u00072\b\b\u0002\u00109\u001a\u00020:2\b\b\u0002\u0010\u001e\u001a\u00020\u001f2\b\b\u0002\u0010;\u001a\u00020<2\b\b\u0002\u0010=\u001a\u00020\u00072\b\b\u0002\u0010>\u001a\u00020?2\b\b\u0002\u0010@\u001a\u00020?2\n\b\u0002\u00103\u001a\u0004\u0018\u0001042\b\b\u0002\u0010-\u001a\u00020.2\b\b\u0002\u0010/\u001a\u000200H\u0007¢\u0006\u0002\u0010A\u001aØ\u0002\u0010\u0000\u001a\u00020\u00012\u0006\u00106\u001a\u00020B2\u0012\u00108\u001a\u000e\u0012\u0004\u0012\u00020B\u0012\u0004\u0012\u00020\u00010\u000e2\b\b\u0002\u0010\u0004\u001a\u00020\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\u00072\b\b\u0002\u0010\t\u001a\u00020\n2\u0015\b\u0002\u0010\r\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0012\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0014\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0015\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0016\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0017\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0015\b\u0002\u0010\u0018\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\b\b\u0002\u0010\u0019\u001a\u00020\u00072\b\b\u0002\u00109\u001a\u00020:2\b\b\u0002\u0010\u001e\u001a\u00020\u001f2\b\b\u0002\u0010;\u001a\u00020<2\b\b\u0002\u0010=\u001a\u00020\u00072\b\b\u0002\u0010>\u001a\u00020?2\b\b\u0002\u0010@\u001a\u00020?2\n\b\u0002\u00103\u001a\u0004\u0018\u0001042\b\b\u0002\u0010-\u001a\u00020.2\b\b\u0002\u0010/\u001a\u000200H\u0007¢\u0006\u0002\u0010C\u001a\u0088\u0002\u0010D\u001a\u00020\u00012\u0006\u0010\u0004\u001a\u00020\u00052\u0011\u0010E\u001a\r\u0012\u0004\u0012\u00020\u00010\u0013¢\u0006\u0002\b\u00102\u0019\u0010\u0012\u001a\u0015\u0012\u0004\u0012\u00020\u0005\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u000e¢\u0006\u0002\b\u00102\u0013\u0010\r\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0013\u0010F\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0013\u0010G\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0013\u0010\u0016\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0013\u0010\u0017\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0006\u0010=\u001a\u00020\u00072\u0006\u0010\u000b\u001a\u00020\f2\u0006\u0010H\u001a\u00020I2\u0012\u0010J\u001a\u000e\u0012\u0004\u0012\u00020K\u0012\u0004\u0012\u00020\u00010\u000e2\u0011\u0010L\u001a\r\u0012\u0004\u0012\u00020\u00010\u0013¢\u0006\u0002\b\u00102\u0013\u0010M\u001a\u000f\u0012\u0004\u0012\u00020\u0001\u0018\u00010\u0013¢\u0006\u0002\b\u00102\u0006\u0010N\u001a\u000202H\u0001¢\u0006\u0002\u0010O\u001a*\u0010P\u001a\u00020\u0005*\u00020\u00052\f\u0010Q\u001a\b\u0012\u0004\u0012\u00020K0\u00132\u0006\u0010R\u001a\u00020S2\u0006\u0010N\u001a\u000202H\u0000\"\u0010\u0010T\u001a\u00020UX\u0082\u0004¢\u0006\u0004\n\u0002\u0010V¨\u0006W"}, m217d2 = {"OutlinedTextField", "", "state", "Landroidx/compose/foundation/text/input/TextFieldState;", "modifier", "Landroidx/compose/ui/Modifier;", "enabled", "", "readOnly", "textStyle", "Landroidx/compose/ui/text/TextStyle;", "labelPosition", "Landroidx/compose/material3/TextFieldLabelPosition;", "label", "Lkotlin/Function1;", "Landroidx/compose/material3/TextFieldLabelScope;", "Landroidx/compose/runtime/Composable;", "Lkotlin/ExtensionFunctionType;", "placeholder", "Lkotlin/Function0;", "leadingIcon", "trailingIcon", "prefix", "suffix", "supportingText", "isError", "inputTransformation", "Landroidx/compose/foundation/text/input/InputTransformation;", "outputTransformation", "Landroidx/compose/foundation/text/input/OutputTransformation;", "keyboardOptions", "Landroidx/compose/foundation/text/KeyboardOptions;", "onKeyboardAction", "Landroidx/compose/foundation/text/input/KeyboardActionHandler;", "lineLimits", "Landroidx/compose/foundation/text/input/TextFieldLineLimits;", "onTextLayout", "Lkotlin/Function2;", "Landroidx/compose/ui/unit/Density;", "Landroidx/compose/ui/text/TextLayoutResult;", "Lkotlin/ParameterName;", "name", "getResult", "scrollState", "Landroidx/compose/foundation/ScrollState;", "shape", "Landroidx/compose/ui/graphics/Shape;", "colors", "Landroidx/compose/material3/TextFieldColors;", "contentPadding", "Landroidx/compose/foundation/layout/PaddingValues;", "interactionSource", "Landroidx/compose/foundation/interaction/MutableInteractionSource;", "(Landroidx/compose/foundation/text/input/TextFieldState;Landroidx/compose/ui/Modifier;ZZLandroidx/compose/ui/text/TextStyle;Landroidx/compose/material3/TextFieldLabelPosition;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/foundation/text/input/InputTransformation;Landroidx/compose/foundation/text/input/OutputTransformation;Landroidx/compose/foundation/text/KeyboardOptions;Landroidx/compose/foundation/text/input/KeyboardActionHandler;Landroidx/compose/foundation/text/input/TextFieldLineLimits;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/ScrollState;Landroidx/compose/ui/graphics/Shape;Landroidx/compose/material3/TextFieldColors;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/runtime/Composer;IIII)V", ResTableEntry.NAME_value, "", "onValueChange", "visualTransformation", "Landroidx/compose/ui/text/input/VisualTransformation;", "keyboardActions", "Landroidx/compose/foundation/text/KeyboardActions;", "singleLine", "maxLines", "", "minLines", "(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;ZZLandroidx/compose/ui/text/TextStyle;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/ui/text/input/VisualTransformation;Landroidx/compose/foundation/text/KeyboardOptions;Landroidx/compose/foundation/text/KeyboardActions;ZIILandroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/ui/graphics/Shape;Landroidx/compose/material3/TextFieldColors;Landroidx/compose/runtime/Composer;IIII)V", "Landroidx/compose/ui/text/input/TextFieldValue;", "(Landroidx/compose/ui/text/input/TextFieldValue;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;ZZLandroidx/compose/ui/text/TextStyle;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/ui/text/input/VisualTransformation;Landroidx/compose/foundation/text/KeyboardOptions;Landroidx/compose/foundation/text/KeyboardActions;ZIILandroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/ui/graphics/Shape;Landroidx/compose/material3/TextFieldColors;Landroidx/compose/runtime/Composer;IIII)V", "OutlinedTextFieldLayout", "textField", "leading", "trailing", "labelProgress", "Landroidx/compose/material3/internal/FloatProducer;", "onLabelMeasured", "Landroidx/compose/ui/geometry/Size;", "container", "supporting", "paddingValues", "(Landroidx/compose/ui/Modifier;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function3;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;ZLandroidx/compose/material3/TextFieldLabelPosition;Landroidx/compose/material3/internal/FloatProducer;Lkotlin/jvm/functions/Function1;Lkotlin/jvm/functions/Function2;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/layout/PaddingValues;Landroidx/compose/runtime/Composer;II)V", "outlineCutout", "labelSize", "alignment", "Landroidx/compose/ui/Alignment$Horizontal;", "OutlinedTextFieldInnerPadding", "Landroidx/compose/ui/unit/Dp;", "F", "material3"}, m218k = 2, m219mv = {2, 0, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class OutlinedTextFieldKt {
    private static final float OutlinedTextFieldInnerPadding = C0723Dp.m7377constructorimpl(4.0f);

    static final Unit OutlinedTextField$lambda$2(TextFieldState textFieldState, Modifier modifier, boolean z, boolean z2, TextStyle textStyle, TextFieldLabelPosition textFieldLabelPosition, Function3 function3, Function2 function2, Function2 function22, Function2 function23, Function2 function24, Function2 function25, Function2 function26, boolean z3, InputTransformation inputTransformation, OutputTransformation outputTransformation, KeyboardOptions keyboardOptions, KeyboardActionHandler keyboardActionHandler, TextFieldLineLimits textFieldLineLimits, Function2 function27, ScrollState scrollState, Shape shape, TextFieldColors textFieldColors, PaddingValues paddingValues, MutableInteractionSource mutableInteractionSource, int i, int i2, int i3, int i4, Composer composer, int i5) {
        OutlinedTextField(textFieldState, modifier, z, z2, textStyle, textFieldLabelPosition, function3, function2, function22, function23, function24, function25, function26, z3, inputTransformation, outputTransformation, keyboardOptions, keyboardActionHandler, textFieldLineLimits, function27, scrollState, shape, textFieldColors, paddingValues, mutableInteractionSource, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), RecomposeScopeImplKt.updateChangedFlags(i3), i4);
        return Unit.INSTANCE;
    }

    static final Unit OutlinedTextField$lambda$5(String str, Function1 function1, Modifier modifier, boolean z, boolean z2, TextStyle textStyle, Function2 function2, Function2 function22, Function2 function23, Function2 function24, Function2 function25, Function2 function26, Function2 function27, boolean z3, VisualTransformation visualTransformation, KeyboardOptions keyboardOptions, KeyboardActions keyboardActions, boolean z4, int i, int i2, MutableInteractionSource mutableInteractionSource, Shape shape, TextFieldColors textFieldColors, int i3, int i4, int i5, int i6, Composer composer, int i7) {
        OutlinedTextField(str, (Function1<? super String, Unit>) function1, modifier, z, z2, textStyle, (Function2<? super Composer, ? super Integer, Unit>) function2, (Function2<? super Composer, ? super Integer, Unit>) function22, (Function2<? super Composer, ? super Integer, Unit>) function23, (Function2<? super Composer, ? super Integer, Unit>) function24, (Function2<? super Composer, ? super Integer, Unit>) function25, (Function2<? super Composer, ? super Integer, Unit>) function26, (Function2<? super Composer, ? super Integer, Unit>) function27, z3, visualTransformation, keyboardOptions, keyboardActions, z4, i, i2, mutableInteractionSource, shape, textFieldColors, composer, RecomposeScopeImplKt.updateChangedFlags(i3 | 1), RecomposeScopeImplKt.updateChangedFlags(i4), RecomposeScopeImplKt.updateChangedFlags(i5), i6);
        return Unit.INSTANCE;
    }

    static final Unit OutlinedTextField$lambda$8(TextFieldValue textFieldValue, Function1 function1, Modifier modifier, boolean z, boolean z2, TextStyle textStyle, Function2 function2, Function2 function22, Function2 function23, Function2 function24, Function2 function25, Function2 function26, Function2 function27, boolean z3, VisualTransformation visualTransformation, KeyboardOptions keyboardOptions, KeyboardActions keyboardActions, boolean z4, int i, int i2, MutableInteractionSource mutableInteractionSource, Shape shape, TextFieldColors textFieldColors, int i3, int i4, int i5, int i6, Composer composer, int i7) {
        OutlinedTextField(textFieldValue, (Function1<? super TextFieldValue, Unit>) function1, modifier, z, z2, textStyle, (Function2<? super Composer, ? super Integer, Unit>) function2, (Function2<? super Composer, ? super Integer, Unit>) function22, (Function2<? super Composer, ? super Integer, Unit>) function23, (Function2<? super Composer, ? super Integer, Unit>) function24, (Function2<? super Composer, ? super Integer, Unit>) function25, (Function2<? super Composer, ? super Integer, Unit>) function26, (Function2<? super Composer, ? super Integer, Unit>) function27, z3, visualTransformation, keyboardOptions, keyboardActions, z4, i, i2, mutableInteractionSource, shape, textFieldColors, composer, RecomposeScopeImplKt.updateChangedFlags(i3 | 1), RecomposeScopeImplKt.updateChangedFlags(i4), RecomposeScopeImplKt.updateChangedFlags(i5), i6);
        return Unit.INSTANCE;
    }

    static final Unit OutlinedTextFieldLayout$lambda$20(Modifier modifier, Function2 function2, Function3 function3, Function2 function22, Function2 function23, Function2 function24, Function2 function25, Function2 function26, boolean z, TextFieldLabelPosition textFieldLabelPosition, FloatProducer floatProducer, Function1 function1, Function2 function27, Function2 function28, PaddingValues paddingValues, int i, int i2, Composer composer, int i3) {
        OutlinedTextFieldLayout(modifier, function2, function3, function22, function23, function24, function25, function26, z, textFieldLabelPosition, floatProducer, function1, function27, function28, paddingValues, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2));
        return Unit.INSTANCE;
    }

    /* JADX WARN: Removed duplicated region for block: B:103:0x0293  */
    /* JADX WARN: Removed duplicated region for block: B:10:0x0051  */
    /* JADX WARN: Removed duplicated region for block: B:112:0x02ac  */
    /* JADX WARN: Removed duplicated region for block: B:121:0x02c3  */
    /* JADX WARN: Removed duplicated region for block: B:129:0x02dc  */
    /* JADX WARN: Removed duplicated region for block: B:132:0x02fe  */
    /* JADX WARN: Removed duplicated region for block: B:139:0x0319  */
    /* JADX WARN: Removed duplicated region for block: B:14:0x0072  */
    /* JADX WARN: Removed duplicated region for block: B:170:0x0630  */
    /* JADX WARN: Removed duplicated region for block: B:173:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0093  */
    /* JADX WARN: Removed duplicated region for block: B:250:0x05fc  */
    /* JADX WARN: Removed duplicated region for block: B:252:0x02df  */
    /* JADX WARN: Removed duplicated region for block: B:260:0x028d  */
    /* JADX WARN: Removed duplicated region for block: B:261:0x0263  */
    /* JADX WARN: Removed duplicated region for block: B:269:0x01f9  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00b1  */
    /* JADX WARN: Removed duplicated region for block: B:275:0x01d8  */
    /* JADX WARN: Removed duplicated region for block: B:282:0x01b6  */
    /* JADX WARN: Removed duplicated region for block: B:290:0x0196  */
    /* JADX WARN: Removed duplicated region for block: B:298:0x0173  */
    /* JADX WARN: Removed duplicated region for block: B:305:0x0152  */
    /* JADX WARN: Removed duplicated region for block: B:313:0x012f  */
    /* JADX WARN: Removed duplicated region for block: B:320:0x010e  */
    /* JADX WARN: Removed duplicated region for block: B:327:0x00f2  */
    /* JADX WARN: Removed duplicated region for block: B:334:0x00d4  */
    /* JADX WARN: Removed duplicated region for block: B:342:0x00c5  */
    /* JADX WARN: Removed duplicated region for block: B:345:0x00a9  */
    /* JADX WARN: Removed duplicated region for block: B:346:0x0075  */
    /* JADX WARN: Removed duplicated region for block: B:34:0x00cf  */
    /* JADX WARN: Removed duplicated region for block: B:353:0x0054  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x00ef  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x010b  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x012c  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x014b  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x0170  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x0193  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x01b3  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x01d3  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x0211  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x022a  */
    /* JADX WARN: Removed duplicated region for block: B:83:0x0243  */
    /* JADX WARN: Removed duplicated region for block: B:95:0x0279  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void OutlinedTextField(final TextFieldState textFieldState, Modifier modifier, boolean z, boolean z2, TextStyle textStyle, TextFieldLabelPosition textFieldLabelPosition, Function3<? super TextFieldLabelScope, ? super Composer, ? super Integer, Unit> function3, Function2<? super Composer, ? super Integer, Unit> function2, Function2<? super Composer, ? super Integer, Unit> function22, Function2<? super Composer, ? super Integer, Unit> function23, Function2<? super Composer, ? super Integer, Unit> function24, Function2<? super Composer, ? super Integer, Unit> function25, Function2<? super Composer, ? super Integer, Unit> function26, boolean z3, InputTransformation inputTransformation, OutputTransformation outputTransformation, KeyboardOptions keyboardOptions, KeyboardActionHandler keyboardActionHandler, TextFieldLineLimits textFieldLineLimits, Function2<? super Density, ? super Function0<TextLayoutResult>, Unit> function27, ScrollState scrollState, Shape shape, TextFieldColors textFieldColors, PaddingValues paddingValues, MutableInteractionSource mutableInteractionSource, Composer composer, final int i, final int i2, final int i3, final int i4) {
        TextFieldState textFieldState2;
        int i5;
        Modifier modifier2;
        int i6;
        boolean z4;
        int i7;
        boolean z5;
        TextStyle textStyle2;
        TextFieldLabelPosition textFieldLabelPosition2;
        int i8;
        Function3<? super TextFieldLabelScope, ? super Composer, ? super Integer, Unit> function32;
        int i9;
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
        int i32;
        int i33;
        int i34;
        final Function2<? super Composer, ? super Integer, Unit> function28;
        final Function2<? super Composer, ? super Integer, Unit> function29;
        final boolean z6;
        final InputTransformation inputTransformation2;
        final OutputTransformation outputTransformation2;
        final KeyboardOptions keyboardOptions2;
        final KeyboardActionHandler keyboardActionHandler2;
        final TextFieldLineLimits textFieldLineLimits2;
        final Function2<? super Density, ? super Function0<TextLayoutResult>, Unit> function210;
        final ScrollState scrollState2;
        final Shape shape2;
        final TextFieldColors textFieldColors2;
        final PaddingValues paddingValues2;
        final MutableInteractionSource mutableInteractionSource2;
        Composer composer2;
        final boolean z7;
        final boolean z8;
        final TextStyle textStyle3;
        final TextFieldLabelPosition textFieldLabelPosition3;
        final Modifier modifier3;
        final Function3<? super TextFieldLabelScope, ? super Composer, ? super Integer, Unit> function33;
        final Function2<? super Composer, ? super Integer, Unit> function211;
        final Function2<? super Composer, ? super Integer, Unit> function212;
        final Function2<? super Composer, ? super Integer, Unit> function213;
        final Function2<? super Composer, ? super Integer, Unit> function214;
        ScopeUpdateScope endRestartGroup;
        TextFieldLineLimits textFieldLineLimits3;
        TextFieldColors textFieldColors3;
        TextStyle textStyle4;
        Modifier modifier4;
        TextFieldLabelPosition textFieldLabelPosition4;
        Function3<? super TextFieldLabelScope, ? super Composer, ? super Integer, Unit> function34;
        Shape shape3;
        PaddingValues paddingValues3;
        InputTransformation inputTransformation3;
        boolean z9;
        OutputTransformation outputTransformation3;
        KeyboardOptions keyboardOptions3;
        KeyboardActionHandler keyboardActionHandler3;
        Function2<? super Density, ? super Function0<TextLayoutResult>, Unit> function215;
        ScrollState scrollState3;
        int i35;
        Function2<? super Composer, ? super Integer, Unit> function216;
        Function2<? super Composer, ? super Integer, Unit> function217;
        Function2<? super Composer, ? super Integer, Unit> function218;
        Function2<? super Composer, ? super Integer, Unit> function219;
        Function2<? super Composer, ? super Integer, Unit> function220;
        TextFieldLineLimits textFieldLineLimits4;
        int i36;
        MutableInteractionSource mutableInteractionSource3;
        boolean z10;
        Function2<? super Composer, ? super Integer, Unit> function221;
        boolean z11;
        MutableInteractionSource mutableInteractionSource4;
        int i37;
        int i38;
        Composer startRestartGroup = composer.startRestartGroup(-2007078942);
        ComposerKt.sourceInformation(startRestartGroup, "C(OutlinedTextField)N(state,modifier,enabled,readOnly,textStyle,labelPosition,label,placeholder,leadingIcon,trailingIcon,prefix,suffix,supportingText,isError,inputTransformation,outputTransformation,keyboardOptions,onKeyboardAction,lineLimits,onTextLayout,scrollState,shape,colors,contentPadding,interactionSource)239@14004L2781,239@13917L2868:OutlinedTextField.kt#uh7d8r");
        if ((i4 & 1) != 0) {
            i5 = i | 6;
            textFieldState2 = textFieldState;
        } else {
            textFieldState2 = textFieldState;
            if ((i & 6) == 0) {
                i5 = (startRestartGroup.changed(textFieldState2) ? 4 : 2) | i;
            } else {
                i5 = i;
            }
        }
        int i39 = i4 & 2;
        if (i39 != 0) {
            i5 |= 48;
        } else if ((i & 48) == 0) {
            modifier2 = modifier;
            i5 |= startRestartGroup.changed(modifier2) ? 32 : 16;
            i6 = i4 & 4;
            if (i6 == 0) {
                i5 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            } else if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                z4 = z;
                i5 |= startRestartGroup.changed(z4) ? 256 : 128;
                i7 = i4 & 8;
                if (i7 != 0) {
                    i5 |= 3072;
                } else if ((i & 3072) == 0) {
                    z5 = z2;
                    i5 |= startRestartGroup.changed(z5) ? 2048 : 1024;
                    if ((i & 24576) != 0) {
                        if ((i4 & 16) == 0) {
                            textStyle2 = textStyle;
                            if (startRestartGroup.changed(textStyle2)) {
                                i38 = 16384;
                                i5 |= i38;
                            }
                        } else {
                            textStyle2 = textStyle;
                        }
                        i38 = 8192;
                        i5 |= i38;
                    } else {
                        textStyle2 = textStyle;
                    }
                    if ((i & ProfileVerifier.CompilationStatus.f197xf2722a21) != 0) {
                        textFieldLabelPosition2 = textFieldLabelPosition;
                        i5 |= ((i4 & 32) == 0 && startRestartGroup.changed(textFieldLabelPosition2)) ? 131072 : 65536;
                    } else {
                        textFieldLabelPosition2 = textFieldLabelPosition;
                    }
                    i8 = i4 & 64;
                    if (i8 == 0) {
                        i5 |= 1572864;
                        function32 = function3;
                    } else {
                        function32 = function3;
                        if ((i & 1572864) == 0) {
                            i5 |= startRestartGroup.changedInstance(function32) ? 1048576 : 524288;
                        }
                    }
                    i9 = i4 & 128;
                    if (i9 == 0) {
                        i5 |= 12582912;
                    } else if ((i & 12582912) == 0) {
                        i5 |= startRestartGroup.changedInstance(function2) ? 8388608 : 4194304;
                    }
                    i10 = i4 & 256;
                    if (i10 == 0) {
                        i5 |= 100663296;
                    } else if ((i & 100663296) == 0) {
                        i11 = i10;
                        i5 |= startRestartGroup.changedInstance(function22) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                        i12 = i4 & 512;
                        if (i12 != 0) {
                            i5 |= 805306368;
                        } else if ((i & 805306368) == 0) {
                            i13 = i12;
                            i5 |= startRestartGroup.changedInstance(function23) ? 536870912 : 268435456;
                            i14 = i4 & 1024;
                            if (i14 == 0) {
                                i16 = i2 | 6;
                                i15 = i14;
                            } else if ((i2 & 6) == 0) {
                                i15 = i14;
                                i16 = i2 | (startRestartGroup.changedInstance(function24) ? 4 : 2);
                            } else {
                                i15 = i14;
                                i16 = i2;
                            }
                            i17 = i4 & 2048;
                            if (i17 == 0) {
                                i16 |= 48;
                            } else if ((i2 & 48) == 0) {
                                i18 = i17;
                                i16 |= startRestartGroup.changedInstance(function25) ? 32 : 16;
                                int i40 = i16;
                                i19 = i5;
                                i20 = i4 & 4096;
                                if (i20 != 0) {
                                    i21 = i40 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                                } else {
                                    int i41 = i40;
                                    if ((i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                        i41 |= startRestartGroup.changedInstance(function26) ? 256 : 128;
                                    }
                                    i21 = i41;
                                }
                                i22 = i4 & 8192;
                                if (i22 != 0) {
                                    i23 = i21 | 3072;
                                } else {
                                    int i42 = i21;
                                    if ((i2 & 3072) == 0) {
                                        i42 |= startRestartGroup.changed(z3) ? 2048 : 1024;
                                    }
                                    i23 = i42;
                                }
                                i24 = i4 & 16384;
                                if (i24 != 0) {
                                    i25 = i23 | 24576;
                                } else {
                                    i25 = i23;
                                    if ((i2 & 24576) == 0) {
                                        i25 |= startRestartGroup.changed(inputTransformation) ? 16384 : 8192;
                                    }
                                }
                                i26 = i4 & 32768;
                                int i43 = ProfileVerifier.CompilationStatus.f197xf2722a21;
                                if (i26 == 0) {
                                    if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                        i43 = startRestartGroup.changed(outputTransformation) ? 131072 : 65536;
                                    }
                                    i27 = i4 & 65536;
                                    if (i27 == 0) {
                                        i28 = (i2 & 1572864) == 0 ? startRestartGroup.changed(keyboardOptions) ? 1048576 : 524288 : 1572864;
                                        i29 = i4 & 131072;
                                        if (i29 == 0) {
                                            i30 = (i2 & 12582912) == 0 ? startRestartGroup.changed(keyboardActionHandler) ? 8388608 : 4194304 : 12582912;
                                            if ((i2 & 100663296) == 0) {
                                                i25 |= ((i4 & 262144) == 0 && startRestartGroup.changed(textFieldLineLimits)) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                                            }
                                            i31 = i4 & 524288;
                                            if (i31 == 0) {
                                                i37 = (i2 & 805306368) == 0 ? startRestartGroup.changedInstance(function27) ? 536870912 : 268435456 : 805306368;
                                                if ((i3 & 6) == 0) {
                                                    i32 = i3 | (((i4 & 1048576) == 0 && startRestartGroup.changed(scrollState)) ? 4 : 2);
                                                } else {
                                                    i32 = i3;
                                                }
                                                if ((i3 & 48) == 0) {
                                                    i32 |= ((i4 & 2097152) == 0 && startRestartGroup.changed(shape)) ? 32 : 16;
                                                }
                                                if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                                    i32 |= ((i4 & 4194304) == 0 && startRestartGroup.changed(textFieldColors)) ? 256 : 128;
                                                }
                                                if ((i3 & 3072) == 0) {
                                                    i32 |= ((8388608 & i4) == 0 && startRestartGroup.changed(paddingValues)) ? 2048 : 1024;
                                                }
                                                int i44 = i32;
                                                i33 = i4 & 16777216;
                                                if (i33 != 0) {
                                                    i34 = i44 | 24576;
                                                } else {
                                                    int i45 = i44;
                                                    if ((i3 & 24576) == 0) {
                                                        i45 |= startRestartGroup.changed(mutableInteractionSource) ? 16384 : 8192;
                                                    }
                                                    i34 = i45;
                                                }
                                                if (startRestartGroup.shouldExecute(((i19 & 306783379) != 306783378 && (i25 & 306783379) == 306783378 && (i34 & 9363) == 9362) ? false : true, i19 & 1)) {
                                                    startRestartGroup.startDefaults();
                                                    ComposerKt.sourceInformation(startRestartGroup, "207@12265L7,223@13155L21,224@13223L5,225@13286L8");
                                                    if ((i & 1) != 0 && !startRestartGroup.getDefaultsInvalid()) {
                                                        startRestartGroup.skipToGroupEnd();
                                                        i35 = (i4 & 16) != 0 ? i19 & (-57345) : i19;
                                                        if ((i4 & 32) != 0) {
                                                            i35 &= -458753;
                                                        }
                                                        if ((i4 & 262144) != 0) {
                                                            i25 &= -234881025;
                                                        }
                                                        function216 = function2;
                                                        function217 = function22;
                                                        function218 = function23;
                                                        function221 = function24;
                                                        function219 = function25;
                                                        function220 = function26;
                                                        z11 = z3;
                                                        inputTransformation3 = inputTransformation;
                                                        outputTransformation3 = outputTransformation;
                                                        keyboardOptions3 = keyboardOptions;
                                                        keyboardActionHandler3 = keyboardActionHandler;
                                                        textFieldLineLimits4 = textFieldLineLimits;
                                                        function215 = function27;
                                                        scrollState3 = scrollState;
                                                        shape3 = shape;
                                                        paddingValues3 = paddingValues;
                                                        mutableInteractionSource3 = mutableInteractionSource;
                                                        z10 = z4;
                                                        z9 = z5;
                                                        textStyle4 = textStyle2;
                                                        modifier4 = modifier2;
                                                        i36 = i25;
                                                        textFieldLabelPosition4 = textFieldLabelPosition2;
                                                        function34 = function32;
                                                        textFieldColors3 = textFieldColors;
                                                    } else {
                                                        if (i39 != 0) {
                                                            modifier2 = Modifier.INSTANCE;
                                                        }
                                                        if (i6 != 0) {
                                                            z4 = true;
                                                        }
                                                        if (i7 != 0) {
                                                            z5 = false;
                                                        }
                                                        if ((i4 & 16) != 0) {
                                                            ProvidableCompositionLocal<TextStyle> localTextStyle = TextKt.getLocalTextStyle();
                                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                                            Object consume = startRestartGroup.consume(localTextStyle);
                                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                            textStyle2 = (TextStyle) consume;
                                                            i19 &= -57345;
                                                        }
                                                        if ((i4 & 32) != 0) {
                                                            i19 &= -458753;
                                                            textFieldLabelPosition2 = new TextFieldLabelPosition.Attached(false, null, null, 7, null);
                                                        }
                                                        if (i8 != 0) {
                                                            function32 = null;
                                                        }
                                                        Function2<? super Composer, ? super Integer, Unit> function222 = i9 != 0 ? null : function2;
                                                        Function2<? super Composer, ? super Integer, Unit> function223 = i11 != 0 ? null : function22;
                                                        Function2<? super Composer, ? super Integer, Unit> function224 = i13 != 0 ? null : function23;
                                                        Function2<? super Composer, ? super Integer, Unit> function225 = i15 != 0 ? null : function24;
                                                        Function2<? super Composer, ? super Integer, Unit> function226 = i18 != 0 ? null : function25;
                                                        Function2<? super Composer, ? super Integer, Unit> function227 = i20 != 0 ? null : function26;
                                                        boolean z12 = i22 != 0 ? false : z3;
                                                        InputTransformation inputTransformation4 = i24 != 0 ? null : inputTransformation;
                                                        OutputTransformation outputTransformation4 = i26 != 0 ? null : outputTransformation;
                                                        KeyboardOptions keyboardOptions4 = i27 != 0 ? KeyboardOptions.INSTANCE.getDefault() : keyboardOptions;
                                                        KeyboardActionHandler keyboardActionHandler4 = i29 != 0 ? null : keyboardActionHandler;
                                                        if ((i4 & 262144) != 0) {
                                                            textFieldLineLimits3 = TextFieldLineLimits.INSTANCE.getDefault();
                                                            i25 &= -234881025;
                                                        } else {
                                                            textFieldLineLimits3 = textFieldLineLimits;
                                                        }
                                                        Function2<? super Density, ? super Function0<TextLayoutResult>, Unit> function228 = i31 != 0 ? null : function27;
                                                        ScrollState rememberScrollState = (i4 & 1048576) != 0 ? ScrollKt.rememberScrollState(0, startRestartGroup, 0, 1) : scrollState;
                                                        Shape shape4 = (i4 & 2097152) != 0 ? OutlinedTextFieldDefaults.INSTANCE.getShape(startRestartGroup, 6) : shape;
                                                        TextFieldColors colors = (i4 & 4194304) != 0 ? OutlinedTextFieldDefaults.INSTANCE.colors(startRestartGroup, 6) : textFieldColors;
                                                        PaddingValues m2555contentPaddinga9UjIt4$default = (i4 & 8388608) != 0 ? OutlinedTextFieldDefaults.m2555contentPaddinga9UjIt4$default(OutlinedTextFieldDefaults.INSTANCE, 0.0f, 0.0f, 0.0f, 0.0f, 15, null) : paddingValues;
                                                        if (i33 != 0) {
                                                            Function3<? super TextFieldLabelScope, ? super Composer, ? super Integer, Unit> function35 = function32;
                                                            textFieldColors3 = colors;
                                                            textStyle4 = textStyle2;
                                                            modifier4 = modifier2;
                                                            textFieldLabelPosition4 = textFieldLabelPosition2;
                                                            function34 = function35;
                                                            shape3 = shape4;
                                                            paddingValues3 = m2555contentPaddinga9UjIt4$default;
                                                            inputTransformation3 = inputTransformation4;
                                                            z9 = z5;
                                                            outputTransformation3 = outputTransformation4;
                                                            keyboardOptions3 = keyboardOptions4;
                                                            keyboardActionHandler3 = keyboardActionHandler4;
                                                            function215 = function228;
                                                            scrollState3 = rememberScrollState;
                                                            i35 = i19;
                                                            function216 = function222;
                                                            function217 = function223;
                                                            function218 = function224;
                                                            function219 = function226;
                                                            function220 = function227;
                                                            textFieldLineLimits4 = textFieldLineLimits3;
                                                            i36 = i25;
                                                            mutableInteractionSource3 = null;
                                                        } else {
                                                            Function3<? super TextFieldLabelScope, ? super Composer, ? super Integer, Unit> function36 = function32;
                                                            textFieldColors3 = colors;
                                                            textStyle4 = textStyle2;
                                                            modifier4 = modifier2;
                                                            textFieldLabelPosition4 = textFieldLabelPosition2;
                                                            function34 = function36;
                                                            shape3 = shape4;
                                                            paddingValues3 = m2555contentPaddinga9UjIt4$default;
                                                            inputTransformation3 = inputTransformation4;
                                                            z9 = z5;
                                                            outputTransformation3 = outputTransformation4;
                                                            keyboardOptions3 = keyboardOptions4;
                                                            keyboardActionHandler3 = keyboardActionHandler4;
                                                            function215 = function228;
                                                            scrollState3 = rememberScrollState;
                                                            i35 = i19;
                                                            function216 = function222;
                                                            function217 = function223;
                                                            function218 = function224;
                                                            function219 = function226;
                                                            function220 = function227;
                                                            textFieldLineLimits4 = textFieldLineLimits3;
                                                            i36 = i25;
                                                            mutableInteractionSource3 = mutableInteractionSource;
                                                        }
                                                        z10 = z4;
                                                        function221 = function225;
                                                        z11 = z12;
                                                    }
                                                    startRestartGroup.endDefaults();
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(-2007078942, i35, i36, "androidx.compose.material3.OutlinedTextField (OutlinedTextField.kt:228)");
                                                    }
                                                    if (mutableInteractionSource3 == null) {
                                                        startRestartGroup.startReplaceGroup(1647415065);
                                                        ComposerKt.sourceInformation(startRestartGroup, "230@13518L39");
                                                        ComposerKt.sourceInformationMarkerStart(startRestartGroup, -362499575, "CC(remember):OutlinedTextField.kt#9igjgp");
                                                        Object rememberedValue = startRestartGroup.rememberedValue();
                                                        if (rememberedValue == Composer.INSTANCE.getEmpty()) {
                                                            rememberedValue = InteractionSourceKt.MutableInteractionSource();
                                                            startRestartGroup.updateRememberedValue(rememberedValue);
                                                        }
                                                        ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                        startRestartGroup.endReplaceGroup();
                                                        mutableInteractionSource4 = (MutableInteractionSource) rememberedValue;
                                                    } else {
                                                        startRestartGroup.startReplaceGroup(-362500226);
                                                        startRestartGroup.endReplaceGroup();
                                                        mutableInteractionSource4 = mutableInteractionSource3;
                                                    }
                                                    startRestartGroup.startReplaceGroup(-362494116);
                                                    ComposerKt.sourceInformation(startRestartGroup, "*234@13742L25");
                                                    long m6873getColor0d7_KjU = textStyle4.m6873getColor0d7_KjU();
                                                    if (m6873getColor0d7_KjU == 16) {
                                                        m6873getColor0d7_KjU = textFieldColors3.m2889textColorXeAY9LY$material3(z10, z11, FocusInteractionKt.collectIsFocusedAsState(mutableInteractionSource4, startRestartGroup, 0).getValue().booleanValue());
                                                    }
                                                    startRestartGroup.endReplaceGroup();
                                                    CompositionLocalKt.CompositionLocalProvider(TextSelectionColorsKt.getLocalTextSelectionColors().provides(textFieldColors3.getTextSelectionColors()), ComposableLambdaKt.rememberComposableLambda(-416142558, true, new OutlinedTextFieldKt$OutlinedTextField$1(modifier4, function34, textFieldLabelPosition4, z11, textFieldColors3, textFieldState2, z10, textFieldLineLimits4, outputTransformation3, mutableInteractionSource4, function216, function217, function218, function221, function219, function220, paddingValues3, z9, inputTransformation3, textStyle4.merge(new TextStyle(m6873getColor0d7_KjU, 0L, (FontWeight) null, (FontStyle) null, (FontSynthesis) null, (FontFamily) null, (String) null, 0L, (BaselineShift) null, (TextGeometricTransform) null, (LocaleList) null, 0L, (TextDecoration) null, (Shadow) null, (DrawStyle) null, 0, 0, 0L, (TextIndent) null, (PlatformTextStyle) null, (LineHeightStyle) null, 0, 0, (TextMotion) null, 16777214, (DefaultConstructorMarker) null)), keyboardOptions3, keyboardActionHandler3, function215, scrollState3, shape3), startRestartGroup, 54), startRestartGroup, ProvidedValue.$stable | 48);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                    }
                                                    textStyle3 = textStyle4;
                                                    composer2 = startRestartGroup;
                                                    modifier3 = modifier4;
                                                    function33 = function34;
                                                    textFieldLabelPosition3 = textFieldLabelPosition4;
                                                    z6 = z11;
                                                    z7 = z10;
                                                    function28 = function216;
                                                    function211 = function217;
                                                    function212 = function218;
                                                    function213 = function221;
                                                    function29 = function219;
                                                    z8 = z9;
                                                    inputTransformation2 = inputTransformation3;
                                                    keyboardActionHandler2 = keyboardActionHandler3;
                                                    function210 = function215;
                                                    scrollState2 = scrollState3;
                                                    shape2 = shape3;
                                                    textFieldColors2 = textFieldColors3;
                                                    textFieldLineLimits2 = textFieldLineLimits4;
                                                    outputTransformation2 = outputTransformation3;
                                                    function214 = function220;
                                                    paddingValues2 = paddingValues3;
                                                    keyboardOptions2 = keyboardOptions3;
                                                    mutableInteractionSource2 = mutableInteractionSource3;
                                                } else {
                                                    startRestartGroup.skipToGroupEnd();
                                                    function28 = function2;
                                                    function29 = function25;
                                                    z6 = z3;
                                                    inputTransformation2 = inputTransformation;
                                                    outputTransformation2 = outputTransformation;
                                                    keyboardOptions2 = keyboardOptions;
                                                    keyboardActionHandler2 = keyboardActionHandler;
                                                    textFieldLineLimits2 = textFieldLineLimits;
                                                    function210 = function27;
                                                    scrollState2 = scrollState;
                                                    shape2 = shape;
                                                    textFieldColors2 = textFieldColors;
                                                    paddingValues2 = paddingValues;
                                                    mutableInteractionSource2 = mutableInteractionSource;
                                                    composer2 = startRestartGroup;
                                                    z7 = z4;
                                                    z8 = z5;
                                                    textStyle3 = textStyle2;
                                                    textFieldLabelPosition3 = textFieldLabelPosition2;
                                                    modifier3 = modifier2;
                                                    function33 = function32;
                                                    function211 = function22;
                                                    function212 = function23;
                                                    function213 = function24;
                                                    function214 = function26;
                                                }
                                                endRestartGroup = composer2.endRestartGroup();
                                                if (endRestartGroup != null) {
                                                    endRestartGroup.updateScope(new Function2() { // from class: androidx.compose.material3.OutlinedTextFieldKt$$ExternalSyntheticLambda3
                                                        @Override // kotlin.jvm.functions.Function2
                                                        public final Object invoke(Object obj, Object obj2) {
                                                            return OutlinedTextFieldKt.OutlinedTextField$lambda$2(TextFieldState.this, modifier3, z7, z8, textStyle3, textFieldLabelPosition3, function33, function28, function211, function212, function213, function29, function214, z6, inputTransformation2, outputTransformation2, keyboardOptions2, keyboardActionHandler2, textFieldLineLimits2, function210, scrollState2, shape2, textFieldColors2, paddingValues2, mutableInteractionSource2, i, i2, i3, i4, (Composer) obj, ((Integer) obj2).intValue());
                                                        }
                                                    });
                                                    return;
                                                }
                                                return;
                                            }
                                            i25 |= i37;
                                            if ((i3 & 6) == 0) {
                                            }
                                            if ((i3 & 48) == 0) {
                                            }
                                            if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                            }
                                            if ((i3 & 3072) == 0) {
                                            }
                                            int i442 = i32;
                                            i33 = i4 & 16777216;
                                            if (i33 != 0) {
                                            }
                                            if (startRestartGroup.shouldExecute(((i19 & 306783379) != 306783378 && (i25 & 306783379) == 306783378 && (i34 & 9363) == 9362) ? false : true, i19 & 1)) {
                                            }
                                            endRestartGroup = composer2.endRestartGroup();
                                            if (endRestartGroup != null) {
                                            }
                                        }
                                        i25 |= i30;
                                        if ((i2 & 100663296) == 0) {
                                        }
                                        i31 = i4 & 524288;
                                        if (i31 == 0) {
                                        }
                                        i25 |= i37;
                                        if ((i3 & 6) == 0) {
                                        }
                                        if ((i3 & 48) == 0) {
                                        }
                                        if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                        }
                                        if ((i3 & 3072) == 0) {
                                        }
                                        int i4422 = i32;
                                        i33 = i4 & 16777216;
                                        if (i33 != 0) {
                                        }
                                        if (startRestartGroup.shouldExecute(((i19 & 306783379) != 306783378 && (i25 & 306783379) == 306783378 && (i34 & 9363) == 9362) ? false : true, i19 & 1)) {
                                        }
                                        endRestartGroup = composer2.endRestartGroup();
                                        if (endRestartGroup != null) {
                                        }
                                    }
                                    i25 |= i28;
                                    i29 = i4 & 131072;
                                    if (i29 == 0) {
                                    }
                                    i25 |= i30;
                                    if ((i2 & 100663296) == 0) {
                                    }
                                    i31 = i4 & 524288;
                                    if (i31 == 0) {
                                    }
                                    i25 |= i37;
                                    if ((i3 & 6) == 0) {
                                    }
                                    if ((i3 & 48) == 0) {
                                    }
                                    if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                    }
                                    if ((i3 & 3072) == 0) {
                                    }
                                    int i44222 = i32;
                                    i33 = i4 & 16777216;
                                    if (i33 != 0) {
                                    }
                                    if (startRestartGroup.shouldExecute(((i19 & 306783379) != 306783378 && (i25 & 306783379) == 306783378 && (i34 & 9363) == 9362) ? false : true, i19 & 1)) {
                                    }
                                    endRestartGroup = composer2.endRestartGroup();
                                    if (endRestartGroup != null) {
                                    }
                                }
                                i25 |= i43;
                                i27 = i4 & 65536;
                                if (i27 == 0) {
                                }
                                i25 |= i28;
                                i29 = i4 & 131072;
                                if (i29 == 0) {
                                }
                                i25 |= i30;
                                if ((i2 & 100663296) == 0) {
                                }
                                i31 = i4 & 524288;
                                if (i31 == 0) {
                                }
                                i25 |= i37;
                                if ((i3 & 6) == 0) {
                                }
                                if ((i3 & 48) == 0) {
                                }
                                if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                }
                                if ((i3 & 3072) == 0) {
                                }
                                int i442222 = i32;
                                i33 = i4 & 16777216;
                                if (i33 != 0) {
                                }
                                if (startRestartGroup.shouldExecute(((i19 & 306783379) != 306783378 && (i25 & 306783379) == 306783378 && (i34 & 9363) == 9362) ? false : true, i19 & 1)) {
                                }
                                endRestartGroup = composer2.endRestartGroup();
                                if (endRestartGroup != null) {
                                }
                            }
                            i18 = i17;
                            int i402 = i16;
                            i19 = i5;
                            i20 = i4 & 4096;
                            if (i20 != 0) {
                            }
                            i22 = i4 & 8192;
                            if (i22 != 0) {
                            }
                            i24 = i4 & 16384;
                            if (i24 != 0) {
                            }
                            i26 = i4 & 32768;
                            int i432 = ProfileVerifier.CompilationStatus.f197xf2722a21;
                            if (i26 == 0) {
                            }
                            i25 |= i432;
                            i27 = i4 & 65536;
                            if (i27 == 0) {
                            }
                            i25 |= i28;
                            i29 = i4 & 131072;
                            if (i29 == 0) {
                            }
                            i25 |= i30;
                            if ((i2 & 100663296) == 0) {
                            }
                            i31 = i4 & 524288;
                            if (i31 == 0) {
                            }
                            i25 |= i37;
                            if ((i3 & 6) == 0) {
                            }
                            if ((i3 & 48) == 0) {
                            }
                            if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                            }
                            if ((i3 & 3072) == 0) {
                            }
                            int i4422222 = i32;
                            i33 = i4 & 16777216;
                            if (i33 != 0) {
                            }
                            if (startRestartGroup.shouldExecute(((i19 & 306783379) != 306783378 && (i25 & 306783379) == 306783378 && (i34 & 9363) == 9362) ? false : true, i19 & 1)) {
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup != null) {
                            }
                        }
                        i13 = i12;
                        i14 = i4 & 1024;
                        if (i14 == 0) {
                        }
                        i17 = i4 & 2048;
                        if (i17 == 0) {
                        }
                        i18 = i17;
                        int i4022 = i16;
                        i19 = i5;
                        i20 = i4 & 4096;
                        if (i20 != 0) {
                        }
                        i22 = i4 & 8192;
                        if (i22 != 0) {
                        }
                        i24 = i4 & 16384;
                        if (i24 != 0) {
                        }
                        i26 = i4 & 32768;
                        int i4322 = ProfileVerifier.CompilationStatus.f197xf2722a21;
                        if (i26 == 0) {
                        }
                        i25 |= i4322;
                        i27 = i4 & 65536;
                        if (i27 == 0) {
                        }
                        i25 |= i28;
                        i29 = i4 & 131072;
                        if (i29 == 0) {
                        }
                        i25 |= i30;
                        if ((i2 & 100663296) == 0) {
                        }
                        i31 = i4 & 524288;
                        if (i31 == 0) {
                        }
                        i25 |= i37;
                        if ((i3 & 6) == 0) {
                        }
                        if ((i3 & 48) == 0) {
                        }
                        if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                        }
                        if ((i3 & 3072) == 0) {
                        }
                        int i44222222 = i32;
                        i33 = i4 & 16777216;
                        if (i33 != 0) {
                        }
                        if (startRestartGroup.shouldExecute(((i19 & 306783379) != 306783378 && (i25 & 306783379) == 306783378 && (i34 & 9363) == 9362) ? false : true, i19 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup != null) {
                        }
                    }
                    i11 = i10;
                    i12 = i4 & 512;
                    if (i12 != 0) {
                    }
                    i13 = i12;
                    i14 = i4 & 1024;
                    if (i14 == 0) {
                    }
                    i17 = i4 & 2048;
                    if (i17 == 0) {
                    }
                    i18 = i17;
                    int i40222 = i16;
                    i19 = i5;
                    i20 = i4 & 4096;
                    if (i20 != 0) {
                    }
                    i22 = i4 & 8192;
                    if (i22 != 0) {
                    }
                    i24 = i4 & 16384;
                    if (i24 != 0) {
                    }
                    i26 = i4 & 32768;
                    int i43222 = ProfileVerifier.CompilationStatus.f197xf2722a21;
                    if (i26 == 0) {
                    }
                    i25 |= i43222;
                    i27 = i4 & 65536;
                    if (i27 == 0) {
                    }
                    i25 |= i28;
                    i29 = i4 & 131072;
                    if (i29 == 0) {
                    }
                    i25 |= i30;
                    if ((i2 & 100663296) == 0) {
                    }
                    i31 = i4 & 524288;
                    if (i31 == 0) {
                    }
                    i25 |= i37;
                    if ((i3 & 6) == 0) {
                    }
                    if ((i3 & 48) == 0) {
                    }
                    if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                    }
                    if ((i3 & 3072) == 0) {
                    }
                    int i442222222 = i32;
                    i33 = i4 & 16777216;
                    if (i33 != 0) {
                    }
                    if (startRestartGroup.shouldExecute(((i19 & 306783379) != 306783378 && (i25 & 306783379) == 306783378 && (i34 & 9363) == 9362) ? false : true, i19 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup != null) {
                    }
                }
                z5 = z2;
                if ((i & 24576) != 0) {
                }
                if ((i & ProfileVerifier.CompilationStatus.f197xf2722a21) != 0) {
                }
                i8 = i4 & 64;
                if (i8 == 0) {
                }
                i9 = i4 & 128;
                if (i9 == 0) {
                }
                i10 = i4 & 256;
                if (i10 == 0) {
                }
                i11 = i10;
                i12 = i4 & 512;
                if (i12 != 0) {
                }
                i13 = i12;
                i14 = i4 & 1024;
                if (i14 == 0) {
                }
                i17 = i4 & 2048;
                if (i17 == 0) {
                }
                i18 = i17;
                int i402222 = i16;
                i19 = i5;
                i20 = i4 & 4096;
                if (i20 != 0) {
                }
                i22 = i4 & 8192;
                if (i22 != 0) {
                }
                i24 = i4 & 16384;
                if (i24 != 0) {
                }
                i26 = i4 & 32768;
                int i432222 = ProfileVerifier.CompilationStatus.f197xf2722a21;
                if (i26 == 0) {
                }
                i25 |= i432222;
                i27 = i4 & 65536;
                if (i27 == 0) {
                }
                i25 |= i28;
                i29 = i4 & 131072;
                if (i29 == 0) {
                }
                i25 |= i30;
                if ((i2 & 100663296) == 0) {
                }
                i31 = i4 & 524288;
                if (i31 == 0) {
                }
                i25 |= i37;
                if ((i3 & 6) == 0) {
                }
                if ((i3 & 48) == 0) {
                }
                if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                }
                if ((i3 & 3072) == 0) {
                }
                int i4422222222 = i32;
                i33 = i4 & 16777216;
                if (i33 != 0) {
                }
                if (startRestartGroup.shouldExecute(((i19 & 306783379) != 306783378 && (i25 & 306783379) == 306783378 && (i34 & 9363) == 9362) ? false : true, i19 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup != null) {
                }
            }
            z4 = z;
            i7 = i4 & 8;
            if (i7 != 0) {
            }
            z5 = z2;
            if ((i & 24576) != 0) {
            }
            if ((i & ProfileVerifier.CompilationStatus.f197xf2722a21) != 0) {
            }
            i8 = i4 & 64;
            if (i8 == 0) {
            }
            i9 = i4 & 128;
            if (i9 == 0) {
            }
            i10 = i4 & 256;
            if (i10 == 0) {
            }
            i11 = i10;
            i12 = i4 & 512;
            if (i12 != 0) {
            }
            i13 = i12;
            i14 = i4 & 1024;
            if (i14 == 0) {
            }
            i17 = i4 & 2048;
            if (i17 == 0) {
            }
            i18 = i17;
            int i4022222 = i16;
            i19 = i5;
            i20 = i4 & 4096;
            if (i20 != 0) {
            }
            i22 = i4 & 8192;
            if (i22 != 0) {
            }
            i24 = i4 & 16384;
            if (i24 != 0) {
            }
            i26 = i4 & 32768;
            int i4322222 = ProfileVerifier.CompilationStatus.f197xf2722a21;
            if (i26 == 0) {
            }
            i25 |= i4322222;
            i27 = i4 & 65536;
            if (i27 == 0) {
            }
            i25 |= i28;
            i29 = i4 & 131072;
            if (i29 == 0) {
            }
            i25 |= i30;
            if ((i2 & 100663296) == 0) {
            }
            i31 = i4 & 524288;
            if (i31 == 0) {
            }
            i25 |= i37;
            if ((i3 & 6) == 0) {
            }
            if ((i3 & 48) == 0) {
            }
            if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            }
            if ((i3 & 3072) == 0) {
            }
            int i44222222222 = i32;
            i33 = i4 & 16777216;
            if (i33 != 0) {
            }
            if (startRestartGroup.shouldExecute(((i19 & 306783379) != 306783378 && (i25 & 306783379) == 306783378 && (i34 & 9363) == 9362) ? false : true, i19 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup != null) {
            }
        }
        modifier2 = modifier;
        i6 = i4 & 4;
        if (i6 == 0) {
        }
        z4 = z;
        i7 = i4 & 8;
        if (i7 != 0) {
        }
        z5 = z2;
        if ((i & 24576) != 0) {
        }
        if ((i & ProfileVerifier.CompilationStatus.f197xf2722a21) != 0) {
        }
        i8 = i4 & 64;
        if (i8 == 0) {
        }
        i9 = i4 & 128;
        if (i9 == 0) {
        }
        i10 = i4 & 256;
        if (i10 == 0) {
        }
        i11 = i10;
        i12 = i4 & 512;
        if (i12 != 0) {
        }
        i13 = i12;
        i14 = i4 & 1024;
        if (i14 == 0) {
        }
        i17 = i4 & 2048;
        if (i17 == 0) {
        }
        i18 = i17;
        int i40222222 = i16;
        i19 = i5;
        i20 = i4 & 4096;
        if (i20 != 0) {
        }
        i22 = i4 & 8192;
        if (i22 != 0) {
        }
        i24 = i4 & 16384;
        if (i24 != 0) {
        }
        i26 = i4 & 32768;
        int i43222222 = ProfileVerifier.CompilationStatus.f197xf2722a21;
        if (i26 == 0) {
        }
        i25 |= i43222222;
        i27 = i4 & 65536;
        if (i27 == 0) {
        }
        i25 |= i28;
        i29 = i4 & 131072;
        if (i29 == 0) {
        }
        i25 |= i30;
        if ((i2 & 100663296) == 0) {
        }
        i31 = i4 & 524288;
        if (i31 == 0) {
        }
        i25 |= i37;
        if ((i3 & 6) == 0) {
        }
        if ((i3 & 48) == 0) {
        }
        if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
        }
        if ((i3 & 3072) == 0) {
        }
        int i442222222222 = i32;
        i33 = i4 & 16777216;
        if (i33 != 0) {
        }
        if (startRestartGroup.shouldExecute(((i19 & 306783379) != 306783378 && (i25 & 306783379) == 306783378 && (i34 & 9363) == 9362) ? false : true, i19 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup != null) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:100:0x026e  */
    /* JADX WARN: Removed duplicated region for block: B:103:0x028b  */
    /* JADX WARN: Removed duplicated region for block: B:112:0x02a4  */
    /* JADX WARN: Removed duplicated region for block: B:121:0x02c3  */
    /* JADX WARN: Removed duplicated region for block: B:128:0x02de  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x0071  */
    /* JADX WARN: Removed duplicated region for block: B:156:0x0587  */
    /* JADX WARN: Removed duplicated region for block: B:159:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0090  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x00af  */
    /* JADX WARN: Removed duplicated region for block: B:228:0x0559  */
    /* JADX WARN: Removed duplicated region for block: B:230:0x0271  */
    /* JADX WARN: Removed duplicated region for block: B:242:0x01d6  */
    /* JADX WARN: Removed duplicated region for block: B:248:0x01b4  */
    /* JADX WARN: Removed duplicated region for block: B:255:0x0194  */
    /* JADX WARN: Removed duplicated region for block: B:263:0x0171  */
    /* JADX WARN: Removed duplicated region for block: B:270:0x0150  */
    /* JADX WARN: Removed duplicated region for block: B:278:0x012d  */
    /* JADX WARN: Removed duplicated region for block: B:285:0x010c  */
    /* JADX WARN: Removed duplicated region for block: B:292:0x00f0  */
    /* JADX WARN: Removed duplicated region for block: B:299:0x00d0  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x00cb  */
    /* JADX WARN: Removed duplicated region for block: B:307:0x00c3  */
    /* JADX WARN: Removed duplicated region for block: B:308:0x0093  */
    /* JADX WARN: Removed duplicated region for block: B:315:0x0074  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00eb  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x0109  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x012a  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0149  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x016e  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x0191  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x01b1  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x01d1  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x01ef  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x0208  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x0221  */
    /* JADX WARN: Removed duplicated region for block: B:83:0x023a  */
    /* JADX WARN: Removed duplicated region for block: B:92:0x0255  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void OutlinedTextField(final String str, final Function1<? super String, Unit> function1, Modifier modifier, boolean z, boolean z2, TextStyle textStyle, Function2<? super Composer, ? super Integer, Unit> function2, Function2<? super Composer, ? super Integer, Unit> function22, Function2<? super Composer, ? super Integer, Unit> function23, Function2<? super Composer, ? super Integer, Unit> function24, Function2<? super Composer, ? super Integer, Unit> function25, Function2<? super Composer, ? super Integer, Unit> function26, Function2<? super Composer, ? super Integer, Unit> function27, boolean z3, VisualTransformation visualTransformation, KeyboardOptions keyboardOptions, KeyboardActions keyboardActions, boolean z4, int i, int i2, MutableInteractionSource mutableInteractionSource, Shape shape, TextFieldColors textFieldColors, Composer composer, final int i3, final int i4, final int i5, final int i6) {
        String str2;
        int i7;
        Function1<? super String, Unit> function12;
        Modifier modifier2;
        int i8;
        boolean z5;
        int i9;
        boolean z6;
        TextStyle textStyle2;
        int i10;
        Function2<? super Composer, ? super Integer, Unit> function28;
        int i11;
        Function2<? super Composer, ? super Integer, Unit> function29;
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
        int i23;
        int i24;
        int i25;
        int i26;
        int i27;
        int i28;
        int i29;
        int i30;
        int i31;
        int i32;
        int i33;
        int i34;
        int i35;
        int i36;
        final Function2<? super Composer, ? super Integer, Unit> function210;
        final Function2<? super Composer, ? super Integer, Unit> function211;
        final boolean z7;
        final KeyboardOptions keyboardOptions2;
        final KeyboardActions keyboardActions2;
        final boolean z8;
        final int i37;
        final int i38;
        final MutableInteractionSource mutableInteractionSource2;
        final Shape shape2;
        final TextFieldColors textFieldColors2;
        Composer composer2;
        final boolean z9;
        final boolean z10;
        final TextStyle textStyle3;
        final Function2<? super Composer, ? super Integer, Unit> function212;
        final Function2<? super Composer, ? super Integer, Unit> function213;
        final Modifier modifier3;
        final Function2<? super Composer, ? super Integer, Unit> function214;
        final Function2<? super Composer, ? super Integer, Unit> function215;
        final Function2<? super Composer, ? super Integer, Unit> function216;
        final VisualTransformation visualTransformation2;
        ScopeUpdateScope endRestartGroup;
        int i39;
        int i40;
        Shape shape3;
        Function2<? super Composer, ? super Integer, Unit> function217;
        Function2<? super Composer, ? super Integer, Unit> function218;
        TextStyle textStyle4;
        Function2<? super Composer, ? super Integer, Unit> function219;
        Function2<? super Composer, ? super Integer, Unit> function220;
        Modifier modifier4;
        Function2<? super Composer, ? super Integer, Unit> function221;
        boolean z11;
        int i41;
        Function2<? super Composer, ? super Integer, Unit> function222;
        KeyboardOptions keyboardOptions3;
        KeyboardActions keyboardActions3;
        boolean z12;
        int i42;
        int i43;
        TextFieldColors textFieldColors3;
        VisualTransformation visualTransformation3;
        boolean z13;
        boolean z14;
        int i44;
        MutableInteractionSource mutableInteractionSource3;
        MutableInteractionSource mutableInteractionSource4;
        Composer startRestartGroup = composer.startRestartGroup(1901501544);
        ComposerKt.sourceInformation(startRestartGroup, "C(OutlinedTextField)N(value,onValueChange,modifier,enabled,readOnly,textStyle,label,placeholder,leadingIcon,trailingIcon,prefix,suffix,supportingText,isError,visualTransformation,keyboardOptions,keyboardActions,singleLine,maxLines,minLines,interactionSource,shape,colors)404@23117L2830,404@23030L2917:OutlinedTextField.kt#uh7d8r");
        if ((i6 & 1) != 0) {
            i7 = i3 | 6;
            str2 = str;
        } else {
            str2 = str;
            if ((i3 & 6) == 0) {
                i7 = (startRestartGroup.changed(str2) ? 4 : 2) | i3;
            } else {
                i7 = i3;
            }
        }
        if ((i6 & 2) != 0) {
            i7 |= 48;
            function12 = function1;
        } else {
            function12 = function1;
            if ((i3 & 48) == 0) {
                i7 |= startRestartGroup.changedInstance(function12) ? 32 : 16;
            }
        }
        int i45 = i6 & 4;
        if (i45 != 0) {
            i7 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        } else if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            modifier2 = modifier;
            i7 |= startRestartGroup.changed(modifier2) ? 256 : 128;
            i8 = i6 & 8;
            if (i8 == 0) {
                i7 |= 3072;
            } else if ((i3 & 3072) == 0) {
                z5 = z;
                i7 |= startRestartGroup.changed(z5) ? 2048 : 1024;
                i9 = i6 & 16;
                if (i9 != 0) {
                    i7 |= 24576;
                } else if ((i3 & 24576) == 0) {
                    z6 = z2;
                    i7 |= startRestartGroup.changed(z6) ? 16384 : 8192;
                    int i46 = ProfileVerifier.CompilationStatus.f197xf2722a21;
                    if ((i3 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 0) {
                        textStyle2 = textStyle;
                        i7 |= ((i6 & 32) == 0 && startRestartGroup.changed(textStyle2)) ? 131072 : 65536;
                    } else {
                        textStyle2 = textStyle;
                    }
                    i10 = i6 & 64;
                    if (i10 == 0) {
                        i7 |= 1572864;
                        function28 = function2;
                    } else {
                        function28 = function2;
                        if ((i3 & 1572864) == 0) {
                            i7 |= startRestartGroup.changedInstance(function28) ? 1048576 : 524288;
                        }
                    }
                    i11 = i6 & 128;
                    if (i11 == 0) {
                        i7 |= 12582912;
                        function29 = function22;
                    } else {
                        function29 = function22;
                        if ((i3 & 12582912) == 0) {
                            i7 |= startRestartGroup.changedInstance(function29) ? 8388608 : 4194304;
                        }
                    }
                    i12 = i6 & 256;
                    if (i12 == 0) {
                        i7 |= 100663296;
                    } else if ((i3 & 100663296) == 0) {
                        i13 = i12;
                        i7 |= startRestartGroup.changedInstance(function23) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                        i14 = i6 & 512;
                        if (i14 != 0) {
                            i7 |= 805306368;
                        } else if ((i3 & 805306368) == 0) {
                            i15 = i14;
                            i7 |= startRestartGroup.changedInstance(function24) ? 536870912 : 268435456;
                            i16 = i6 & 1024;
                            if (i16 == 0) {
                                i18 = i4 | 6;
                                i17 = i16;
                            } else if ((i4 & 6) == 0) {
                                i17 = i16;
                                i18 = i4 | (startRestartGroup.changedInstance(function25) ? 4 : 2);
                            } else {
                                i17 = i16;
                                i18 = i4;
                            }
                            i19 = i6 & 2048;
                            if (i19 == 0) {
                                i18 |= 48;
                            } else if ((i4 & 48) == 0) {
                                i20 = i19;
                                i18 |= startRestartGroup.changedInstance(function26) ? 32 : 16;
                                int i47 = i18;
                                i21 = i7;
                                i22 = i6 & 4096;
                                if (i22 != 0) {
                                    i23 = i47 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                                } else {
                                    int i48 = i47;
                                    if ((i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                        i48 |= startRestartGroup.changedInstance(function27) ? 256 : 128;
                                    }
                                    i23 = i48;
                                }
                                i24 = i6 & 8192;
                                if (i24 != 0) {
                                    i25 = i23 | 3072;
                                } else {
                                    int i49 = i23;
                                    if ((i4 & 3072) == 0) {
                                        i25 = i49 | (startRestartGroup.changed(z3) ? 2048 : 1024);
                                    } else {
                                        i25 = i49;
                                    }
                                }
                                i26 = i6 & 16384;
                                if (i26 != 0) {
                                    i27 = i25 | 24576;
                                } else {
                                    i27 = i25;
                                    if ((i4 & 24576) == 0) {
                                        i27 |= startRestartGroup.changed(visualTransformation) ? 16384 : 8192;
                                    }
                                }
                                i28 = i6 & 32768;
                                if (i28 == 0) {
                                    if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                        i46 = startRestartGroup.changed(keyboardOptions) ? 131072 : 65536;
                                    }
                                    i29 = i6 & 65536;
                                    if (i29 == 0) {
                                        i30 = (i4 & 1572864) == 0 ? startRestartGroup.changed(keyboardActions) ? 1048576 : 524288 : 1572864;
                                        i31 = i6 & 131072;
                                        if (i31 == 0) {
                                            i32 = (i4 & 12582912) == 0 ? startRestartGroup.changed(z4) ? 8388608 : 4194304 : 12582912;
                                            if ((i4 & 100663296) == 0) {
                                                i27 |= ((i6 & 262144) == 0 && startRestartGroup.changed(i)) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                                            }
                                            i33 = i6 & 524288;
                                            if (i33 == 0) {
                                                i34 = (i4 & 805306368) == 0 ? startRestartGroup.changed(i2) ? 536870912 : 268435456 : 805306368;
                                                i35 = i6 & 1048576;
                                                if (i35 != 0) {
                                                    i36 = i5 | 6;
                                                } else if ((i5 & 6) == 0) {
                                                    i36 = i5 | (startRestartGroup.changed(mutableInteractionSource) ? 4 : 2);
                                                } else {
                                                    i36 = i5;
                                                }
                                                if ((i5 & 48) == 0) {
                                                    i36 |= ((i6 & 2097152) == 0 && startRestartGroup.changed(shape)) ? 32 : 16;
                                                }
                                                if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                                    i36 |= ((i6 & 4194304) == 0 && startRestartGroup.changed(textFieldColors)) ? 256 : 128;
                                                }
                                                if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                                                    startRestartGroup.startDefaults();
                                                    ComposerKt.sourceInformation(startRestartGroup, "375@21669L7,391@22473L5,392@22536L8");
                                                    if ((i3 & 1) != 0 && !startRestartGroup.getDefaultsInvalid()) {
                                                        startRestartGroup.skipToGroupEnd();
                                                        i44 = (i6 & 32) != 0 ? i21 & (-458753) : i21;
                                                        if ((i6 & 262144) != 0) {
                                                            i27 &= -234881025;
                                                        }
                                                        function217 = function23;
                                                        function218 = function24;
                                                        function219 = function25;
                                                        function221 = function26;
                                                        function222 = function27;
                                                        z11 = z3;
                                                        visualTransformation3 = visualTransformation;
                                                        keyboardActions3 = keyboardActions;
                                                        z12 = z4;
                                                        i42 = i;
                                                        i43 = i2;
                                                        mutableInteractionSource3 = mutableInteractionSource;
                                                        shape3 = shape;
                                                        z14 = z6;
                                                        textStyle4 = textStyle2;
                                                        function220 = function29;
                                                        modifier4 = modifier2;
                                                        i41 = i27;
                                                        keyboardOptions3 = keyboardOptions;
                                                        textFieldColors3 = textFieldColors;
                                                        z13 = z5;
                                                    } else {
                                                        if (i45 != 0) {
                                                            modifier2 = Modifier.INSTANCE;
                                                        }
                                                        if (i8 != 0) {
                                                            z5 = true;
                                                        }
                                                        if (i9 != 0) {
                                                            z6 = false;
                                                        }
                                                        if ((i6 & 32) != 0) {
                                                            ProvidableCompositionLocal<TextStyle> localTextStyle = TextKt.getLocalTextStyle();
                                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                                            Object consume = startRestartGroup.consume(localTextStyle);
                                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                            i39 = i21 & (-458753);
                                                            textStyle2 = (TextStyle) consume;
                                                        } else {
                                                            i39 = i21;
                                                        }
                                                        if (i10 != 0) {
                                                            function28 = null;
                                                        }
                                                        if (i11 != 0) {
                                                            function29 = null;
                                                        }
                                                        Function2<? super Composer, ? super Integer, Unit> function223 = i13 != 0 ? null : function23;
                                                        Function2<? super Composer, ? super Integer, Unit> function224 = i15 != 0 ? null : function24;
                                                        Function2<? super Composer, ? super Integer, Unit> function225 = i17 != 0 ? null : function25;
                                                        Function2<? super Composer, ? super Integer, Unit> function226 = i20 != 0 ? null : function26;
                                                        Function2<? super Composer, ? super Integer, Unit> function227 = i22 != 0 ? null : function27;
                                                        boolean z15 = i24 != 0 ? false : z3;
                                                        VisualTransformation none = i26 != 0 ? VisualTransformation.INSTANCE.getNone() : visualTransformation;
                                                        KeyboardOptions keyboardOptions4 = i28 != 0 ? KeyboardOptions.INSTANCE.getDefault() : keyboardOptions;
                                                        KeyboardActions keyboardActions4 = i29 != 0 ? KeyboardActions.INSTANCE.getDefault() : keyboardActions;
                                                        boolean z16 = i31 != 0 ? false : z4;
                                                        if ((i6 & 262144) != 0) {
                                                            i40 = z16 ? 1 : Integer.MAX_VALUE;
                                                            i27 &= -234881025;
                                                        } else {
                                                            i40 = i;
                                                        }
                                                        int i50 = i33 != 0 ? 1 : i2;
                                                        MutableInteractionSource mutableInteractionSource5 = i35 == 0 ? mutableInteractionSource : null;
                                                        Shape shape4 = (i6 & 2097152) != 0 ? OutlinedTextFieldDefaults.INSTANCE.getShape(startRestartGroup, 6) : shape;
                                                        if ((i6 & 4194304) != 0) {
                                                            shape3 = shape4;
                                                            function217 = function223;
                                                            function218 = function224;
                                                            function219 = function225;
                                                            function220 = function29;
                                                            function221 = function226;
                                                            z11 = z15;
                                                            i41 = i27;
                                                            function222 = function227;
                                                            keyboardOptions3 = keyboardOptions4;
                                                            keyboardActions3 = keyboardActions4;
                                                            z12 = z16;
                                                            i42 = i40;
                                                            i43 = i50;
                                                            textFieldColors3 = OutlinedTextFieldDefaults.INSTANCE.colors(startRestartGroup, 6);
                                                            visualTransformation3 = none;
                                                            z14 = z6;
                                                            textStyle4 = textStyle2;
                                                            modifier4 = modifier2;
                                                            i44 = i39;
                                                            z13 = z5;
                                                        } else {
                                                            shape3 = shape4;
                                                            function217 = function223;
                                                            function218 = function224;
                                                            textStyle4 = textStyle2;
                                                            function219 = function225;
                                                            function220 = function29;
                                                            modifier4 = modifier2;
                                                            function221 = function226;
                                                            z11 = z15;
                                                            i41 = i27;
                                                            function222 = function227;
                                                            keyboardOptions3 = keyboardOptions4;
                                                            keyboardActions3 = keyboardActions4;
                                                            z12 = z16;
                                                            i42 = i40;
                                                            i43 = i50;
                                                            textFieldColors3 = textFieldColors;
                                                            visualTransformation3 = none;
                                                            z13 = z5;
                                                            z14 = z6;
                                                            i44 = i39;
                                                        }
                                                        mutableInteractionSource3 = mutableInteractionSource5;
                                                    }
                                                    startRestartGroup.endDefaults();
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(1901501544, i44, i41, "androidx.compose.material3.OutlinedTextField (OutlinedTextField.kt:393)");
                                                    }
                                                    if (mutableInteractionSource3 == null) {
                                                        startRestartGroup.startReplaceGroup(1310051731);
                                                        ComposerKt.sourceInformation(startRestartGroup, "395@22631L39");
                                                        ComposerKt.sourceInformationMarkerStart(startRestartGroup, 1981922383, "CC(remember):OutlinedTextField.kt#9igjgp");
                                                        Object rememberedValue = startRestartGroup.rememberedValue();
                                                        if (rememberedValue == Composer.INSTANCE.getEmpty()) {
                                                            rememberedValue = InteractionSourceKt.MutableInteractionSource();
                                                            startRestartGroup.updateRememberedValue(rememberedValue);
                                                        }
                                                        ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                        startRestartGroup.endReplaceGroup();
                                                        mutableInteractionSource4 = (MutableInteractionSource) rememberedValue;
                                                    } else {
                                                        startRestartGroup.startReplaceGroup(1981921732);
                                                        startRestartGroup.endReplaceGroup();
                                                        mutableInteractionSource4 = mutableInteractionSource3;
                                                    }
                                                    startRestartGroup.startReplaceGroup(1981927842);
                                                    ComposerKt.sourceInformation(startRestartGroup, "*399@22855L25");
                                                    long m6873getColor0d7_KjU = textStyle4.m6873getColor0d7_KjU();
                                                    if (m6873getColor0d7_KjU == 16) {
                                                        m6873getColor0d7_KjU = textFieldColors3.m2889textColorXeAY9LY$material3(z13, z11, FocusInteractionKt.collectIsFocusedAsState(mutableInteractionSource4, startRestartGroup, 0).getValue().booleanValue());
                                                    }
                                                    startRestartGroup.endReplaceGroup();
                                                    CompositionLocalKt.CompositionLocalProvider(TextSelectionColorsKt.getLocalTextSelectionColors().provides(textFieldColors3.getTextSelectionColors()), ComposableLambdaKt.rememberComposableLambda(1874034984, true, new OutlinedTextFieldKt$OutlinedTextField$3(modifier4, function28, z11, textFieldColors3, str2, function12, z13, z14, textStyle4.merge(new TextStyle(m6873getColor0d7_KjU, 0L, (FontWeight) null, (FontStyle) null, (FontSynthesis) null, (FontFamily) null, (String) null, 0L, (BaselineShift) null, (TextGeometricTransform) null, (LocaleList) null, 0L, (TextDecoration) null, (Shadow) null, (DrawStyle) null, 0, 0, 0L, (TextIndent) null, (PlatformTextStyle) null, (LineHeightStyle) null, 0, 0, (TextMotion) null, 16777214, (DefaultConstructorMarker) null)), keyboardOptions3, keyboardActions3, z12, i42, i43, visualTransformation3, mutableInteractionSource4, function220, function217, function218, function219, function221, function222, shape3), startRestartGroup, 54), startRestartGroup, ProvidedValue.$stable | 48);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                    }
                                                    textStyle3 = textStyle4;
                                                    composer2 = startRestartGroup;
                                                    modifier3 = modifier4;
                                                    function212 = function28;
                                                    z7 = z11;
                                                    z9 = z13;
                                                    z10 = z14;
                                                    keyboardOptions2 = keyboardOptions3;
                                                    keyboardActions2 = keyboardActions3;
                                                    z8 = z12;
                                                    i37 = i42;
                                                    i38 = i43;
                                                    visualTransformation2 = visualTransformation3;
                                                    function213 = function220;
                                                    function214 = function217;
                                                    function215 = function218;
                                                    function210 = function219;
                                                    function211 = function222;
                                                    shape2 = shape3;
                                                    mutableInteractionSource2 = mutableInteractionSource3;
                                                    textFieldColors2 = textFieldColors3;
                                                    function216 = function221;
                                                } else {
                                                    startRestartGroup.skipToGroupEnd();
                                                    function210 = function25;
                                                    function211 = function27;
                                                    z7 = z3;
                                                    keyboardOptions2 = keyboardOptions;
                                                    keyboardActions2 = keyboardActions;
                                                    z8 = z4;
                                                    i37 = i;
                                                    i38 = i2;
                                                    mutableInteractionSource2 = mutableInteractionSource;
                                                    shape2 = shape;
                                                    textFieldColors2 = textFieldColors;
                                                    composer2 = startRestartGroup;
                                                    z9 = z5;
                                                    z10 = z6;
                                                    textStyle3 = textStyle2;
                                                    function212 = function28;
                                                    function213 = function29;
                                                    modifier3 = modifier2;
                                                    function214 = function23;
                                                    function215 = function24;
                                                    function216 = function26;
                                                    visualTransformation2 = visualTransformation;
                                                }
                                                endRestartGroup = composer2.endRestartGroup();
                                                if (endRestartGroup != null) {
                                                    endRestartGroup.updateScope(new Function2() { // from class: androidx.compose.material3.OutlinedTextFieldKt$$ExternalSyntheticLambda2
                                                        @Override // kotlin.jvm.functions.Function2
                                                        public final Object invoke(Object obj, Object obj2) {
                                                            return OutlinedTextFieldKt.OutlinedTextField$lambda$5(str, function1, modifier3, z9, z10, textStyle3, function212, function213, function214, function215, function210, function216, function211, z7, visualTransformation2, keyboardOptions2, keyboardActions2, z8, i37, i38, mutableInteractionSource2, shape2, textFieldColors2, i3, i4, i5, i6, (Composer) obj, ((Integer) obj2).intValue());
                                                        }
                                                    });
                                                    return;
                                                }
                                                return;
                                            }
                                            i27 |= i34;
                                            i35 = i6 & 1048576;
                                            if (i35 != 0) {
                                            }
                                            if ((i5 & 48) == 0) {
                                            }
                                            if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                            }
                                            if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                                            }
                                            endRestartGroup = composer2.endRestartGroup();
                                            if (endRestartGroup != null) {
                                            }
                                        }
                                        i27 |= i32;
                                        if ((i4 & 100663296) == 0) {
                                        }
                                        i33 = i6 & 524288;
                                        if (i33 == 0) {
                                        }
                                        i27 |= i34;
                                        i35 = i6 & 1048576;
                                        if (i35 != 0) {
                                        }
                                        if ((i5 & 48) == 0) {
                                        }
                                        if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                        }
                                        if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                                        }
                                        endRestartGroup = composer2.endRestartGroup();
                                        if (endRestartGroup != null) {
                                        }
                                    }
                                    i27 |= i30;
                                    i31 = i6 & 131072;
                                    if (i31 == 0) {
                                    }
                                    i27 |= i32;
                                    if ((i4 & 100663296) == 0) {
                                    }
                                    i33 = i6 & 524288;
                                    if (i33 == 0) {
                                    }
                                    i27 |= i34;
                                    i35 = i6 & 1048576;
                                    if (i35 != 0) {
                                    }
                                    if ((i5 & 48) == 0) {
                                    }
                                    if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                    }
                                    if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                                    }
                                    endRestartGroup = composer2.endRestartGroup();
                                    if (endRestartGroup != null) {
                                    }
                                }
                                i27 |= i46;
                                i29 = i6 & 65536;
                                if (i29 == 0) {
                                }
                                i27 |= i30;
                                i31 = i6 & 131072;
                                if (i31 == 0) {
                                }
                                i27 |= i32;
                                if ((i4 & 100663296) == 0) {
                                }
                                i33 = i6 & 524288;
                                if (i33 == 0) {
                                }
                                i27 |= i34;
                                i35 = i6 & 1048576;
                                if (i35 != 0) {
                                }
                                if ((i5 & 48) == 0) {
                                }
                                if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                }
                                if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                                }
                                endRestartGroup = composer2.endRestartGroup();
                                if (endRestartGroup != null) {
                                }
                            }
                            i20 = i19;
                            int i472 = i18;
                            i21 = i7;
                            i22 = i6 & 4096;
                            if (i22 != 0) {
                            }
                            i24 = i6 & 8192;
                            if (i24 != 0) {
                            }
                            i26 = i6 & 16384;
                            if (i26 != 0) {
                            }
                            i28 = i6 & 32768;
                            if (i28 == 0) {
                            }
                            i27 |= i46;
                            i29 = i6 & 65536;
                            if (i29 == 0) {
                            }
                            i27 |= i30;
                            i31 = i6 & 131072;
                            if (i31 == 0) {
                            }
                            i27 |= i32;
                            if ((i4 & 100663296) == 0) {
                            }
                            i33 = i6 & 524288;
                            if (i33 == 0) {
                            }
                            i27 |= i34;
                            i35 = i6 & 1048576;
                            if (i35 != 0) {
                            }
                            if ((i5 & 48) == 0) {
                            }
                            if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                            }
                            if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup != null) {
                            }
                        }
                        i15 = i14;
                        i16 = i6 & 1024;
                        if (i16 == 0) {
                        }
                        i19 = i6 & 2048;
                        if (i19 == 0) {
                        }
                        i20 = i19;
                        int i4722 = i18;
                        i21 = i7;
                        i22 = i6 & 4096;
                        if (i22 != 0) {
                        }
                        i24 = i6 & 8192;
                        if (i24 != 0) {
                        }
                        i26 = i6 & 16384;
                        if (i26 != 0) {
                        }
                        i28 = i6 & 32768;
                        if (i28 == 0) {
                        }
                        i27 |= i46;
                        i29 = i6 & 65536;
                        if (i29 == 0) {
                        }
                        i27 |= i30;
                        i31 = i6 & 131072;
                        if (i31 == 0) {
                        }
                        i27 |= i32;
                        if ((i4 & 100663296) == 0) {
                        }
                        i33 = i6 & 524288;
                        if (i33 == 0) {
                        }
                        i27 |= i34;
                        i35 = i6 & 1048576;
                        if (i35 != 0) {
                        }
                        if ((i5 & 48) == 0) {
                        }
                        if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                        }
                        if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup != null) {
                        }
                    }
                    i13 = i12;
                    i14 = i6 & 512;
                    if (i14 != 0) {
                    }
                    i15 = i14;
                    i16 = i6 & 1024;
                    if (i16 == 0) {
                    }
                    i19 = i6 & 2048;
                    if (i19 == 0) {
                    }
                    i20 = i19;
                    int i47222 = i18;
                    i21 = i7;
                    i22 = i6 & 4096;
                    if (i22 != 0) {
                    }
                    i24 = i6 & 8192;
                    if (i24 != 0) {
                    }
                    i26 = i6 & 16384;
                    if (i26 != 0) {
                    }
                    i28 = i6 & 32768;
                    if (i28 == 0) {
                    }
                    i27 |= i46;
                    i29 = i6 & 65536;
                    if (i29 == 0) {
                    }
                    i27 |= i30;
                    i31 = i6 & 131072;
                    if (i31 == 0) {
                    }
                    i27 |= i32;
                    if ((i4 & 100663296) == 0) {
                    }
                    i33 = i6 & 524288;
                    if (i33 == 0) {
                    }
                    i27 |= i34;
                    i35 = i6 & 1048576;
                    if (i35 != 0) {
                    }
                    if ((i5 & 48) == 0) {
                    }
                    if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                    }
                    if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup != null) {
                    }
                }
                z6 = z2;
                int i462 = ProfileVerifier.CompilationStatus.f197xf2722a21;
                if ((i3 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 0) {
                }
                i10 = i6 & 64;
                if (i10 == 0) {
                }
                i11 = i6 & 128;
                if (i11 == 0) {
                }
                i12 = i6 & 256;
                if (i12 == 0) {
                }
                i13 = i12;
                i14 = i6 & 512;
                if (i14 != 0) {
                }
                i15 = i14;
                i16 = i6 & 1024;
                if (i16 == 0) {
                }
                i19 = i6 & 2048;
                if (i19 == 0) {
                }
                i20 = i19;
                int i472222 = i18;
                i21 = i7;
                i22 = i6 & 4096;
                if (i22 != 0) {
                }
                i24 = i6 & 8192;
                if (i24 != 0) {
                }
                i26 = i6 & 16384;
                if (i26 != 0) {
                }
                i28 = i6 & 32768;
                if (i28 == 0) {
                }
                i27 |= i462;
                i29 = i6 & 65536;
                if (i29 == 0) {
                }
                i27 |= i30;
                i31 = i6 & 131072;
                if (i31 == 0) {
                }
                i27 |= i32;
                if ((i4 & 100663296) == 0) {
                }
                i33 = i6 & 524288;
                if (i33 == 0) {
                }
                i27 |= i34;
                i35 = i6 & 1048576;
                if (i35 != 0) {
                }
                if ((i5 & 48) == 0) {
                }
                if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                }
                if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup != null) {
                }
            }
            z5 = z;
            i9 = i6 & 16;
            if (i9 != 0) {
            }
            z6 = z2;
            int i4622 = ProfileVerifier.CompilationStatus.f197xf2722a21;
            if ((i3 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 0) {
            }
            i10 = i6 & 64;
            if (i10 == 0) {
            }
            i11 = i6 & 128;
            if (i11 == 0) {
            }
            i12 = i6 & 256;
            if (i12 == 0) {
            }
            i13 = i12;
            i14 = i6 & 512;
            if (i14 != 0) {
            }
            i15 = i14;
            i16 = i6 & 1024;
            if (i16 == 0) {
            }
            i19 = i6 & 2048;
            if (i19 == 0) {
            }
            i20 = i19;
            int i4722222 = i18;
            i21 = i7;
            i22 = i6 & 4096;
            if (i22 != 0) {
            }
            i24 = i6 & 8192;
            if (i24 != 0) {
            }
            i26 = i6 & 16384;
            if (i26 != 0) {
            }
            i28 = i6 & 32768;
            if (i28 == 0) {
            }
            i27 |= i4622;
            i29 = i6 & 65536;
            if (i29 == 0) {
            }
            i27 |= i30;
            i31 = i6 & 131072;
            if (i31 == 0) {
            }
            i27 |= i32;
            if ((i4 & 100663296) == 0) {
            }
            i33 = i6 & 524288;
            if (i33 == 0) {
            }
            i27 |= i34;
            i35 = i6 & 1048576;
            if (i35 != 0) {
            }
            if ((i5 & 48) == 0) {
            }
            if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            }
            if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup != null) {
            }
        }
        modifier2 = modifier;
        i8 = i6 & 8;
        if (i8 == 0) {
        }
        z5 = z;
        i9 = i6 & 16;
        if (i9 != 0) {
        }
        z6 = z2;
        int i46222 = ProfileVerifier.CompilationStatus.f197xf2722a21;
        if ((i3 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 0) {
        }
        i10 = i6 & 64;
        if (i10 == 0) {
        }
        i11 = i6 & 128;
        if (i11 == 0) {
        }
        i12 = i6 & 256;
        if (i12 == 0) {
        }
        i13 = i12;
        i14 = i6 & 512;
        if (i14 != 0) {
        }
        i15 = i14;
        i16 = i6 & 1024;
        if (i16 == 0) {
        }
        i19 = i6 & 2048;
        if (i19 == 0) {
        }
        i20 = i19;
        int i47222222 = i18;
        i21 = i7;
        i22 = i6 & 4096;
        if (i22 != 0) {
        }
        i24 = i6 & 8192;
        if (i24 != 0) {
        }
        i26 = i6 & 16384;
        if (i26 != 0) {
        }
        i28 = i6 & 32768;
        if (i28 == 0) {
        }
        i27 |= i46222;
        i29 = i6 & 65536;
        if (i29 == 0) {
        }
        i27 |= i30;
        i31 = i6 & 131072;
        if (i31 == 0) {
        }
        i27 |= i32;
        if ((i4 & 100663296) == 0) {
        }
        i33 = i6 & 524288;
        if (i33 == 0) {
        }
        i27 |= i34;
        i35 = i6 & 1048576;
        if (i35 != 0) {
        }
        if ((i5 & 48) == 0) {
        }
        if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
        }
        if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup != null) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:100:0x026e  */
    /* JADX WARN: Removed duplicated region for block: B:103:0x028b  */
    /* JADX WARN: Removed duplicated region for block: B:112:0x02a4  */
    /* JADX WARN: Removed duplicated region for block: B:121:0x02c3  */
    /* JADX WARN: Removed duplicated region for block: B:128:0x02de  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x0071  */
    /* JADX WARN: Removed duplicated region for block: B:156:0x0587  */
    /* JADX WARN: Removed duplicated region for block: B:159:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0090  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x00af  */
    /* JADX WARN: Removed duplicated region for block: B:228:0x0559  */
    /* JADX WARN: Removed duplicated region for block: B:230:0x0271  */
    /* JADX WARN: Removed duplicated region for block: B:242:0x01d6  */
    /* JADX WARN: Removed duplicated region for block: B:248:0x01b4  */
    /* JADX WARN: Removed duplicated region for block: B:255:0x0194  */
    /* JADX WARN: Removed duplicated region for block: B:263:0x0171  */
    /* JADX WARN: Removed duplicated region for block: B:270:0x0150  */
    /* JADX WARN: Removed duplicated region for block: B:278:0x012d  */
    /* JADX WARN: Removed duplicated region for block: B:285:0x010c  */
    /* JADX WARN: Removed duplicated region for block: B:292:0x00f0  */
    /* JADX WARN: Removed duplicated region for block: B:299:0x00d0  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x00cb  */
    /* JADX WARN: Removed duplicated region for block: B:307:0x00c3  */
    /* JADX WARN: Removed duplicated region for block: B:308:0x0093  */
    /* JADX WARN: Removed duplicated region for block: B:315:0x0074  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x00eb  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x0109  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x012a  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x0149  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x016e  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x0191  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x01b1  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x01d1  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x01ef  */
    /* JADX WARN: Removed duplicated region for block: B:67:0x0208  */
    /* JADX WARN: Removed duplicated region for block: B:75:0x0221  */
    /* JADX WARN: Removed duplicated region for block: B:83:0x023a  */
    /* JADX WARN: Removed duplicated region for block: B:92:0x0255  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void OutlinedTextField(final TextFieldValue textFieldValue, final Function1<? super TextFieldValue, Unit> function1, Modifier modifier, boolean z, boolean z2, TextStyle textStyle, Function2<? super Composer, ? super Integer, Unit> function2, Function2<? super Composer, ? super Integer, Unit> function22, Function2<? super Composer, ? super Integer, Unit> function23, Function2<? super Composer, ? super Integer, Unit> function24, Function2<? super Composer, ? super Integer, Unit> function25, Function2<? super Composer, ? super Integer, Unit> function26, Function2<? super Composer, ? super Integer, Unit> function27, boolean z3, VisualTransformation visualTransformation, KeyboardOptions keyboardOptions, KeyboardActions keyboardActions, boolean z4, int i, int i2, MutableInteractionSource mutableInteractionSource, Shape shape, TextFieldColors textFieldColors, Composer composer, final int i3, final int i4, final int i5, final int i6) {
        TextFieldValue textFieldValue2;
        int i7;
        Function1<? super TextFieldValue, Unit> function12;
        Modifier modifier2;
        int i8;
        boolean z5;
        int i9;
        boolean z6;
        TextStyle textStyle2;
        int i10;
        Function2<? super Composer, ? super Integer, Unit> function28;
        int i11;
        Function2<? super Composer, ? super Integer, Unit> function29;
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
        int i23;
        int i24;
        int i25;
        int i26;
        int i27;
        int i28;
        int i29;
        int i30;
        int i31;
        int i32;
        int i33;
        int i34;
        int i35;
        int i36;
        final Function2<? super Composer, ? super Integer, Unit> function210;
        final Function2<? super Composer, ? super Integer, Unit> function211;
        final boolean z7;
        final KeyboardOptions keyboardOptions2;
        final KeyboardActions keyboardActions2;
        final boolean z8;
        final int i37;
        final int i38;
        final MutableInteractionSource mutableInteractionSource2;
        final Shape shape2;
        final TextFieldColors textFieldColors2;
        Composer composer2;
        final boolean z9;
        final boolean z10;
        final TextStyle textStyle3;
        final Function2<? super Composer, ? super Integer, Unit> function212;
        final Function2<? super Composer, ? super Integer, Unit> function213;
        final Modifier modifier3;
        final Function2<? super Composer, ? super Integer, Unit> function214;
        final Function2<? super Composer, ? super Integer, Unit> function215;
        final Function2<? super Composer, ? super Integer, Unit> function216;
        final VisualTransformation visualTransformation2;
        ScopeUpdateScope endRestartGroup;
        int i39;
        int i40;
        Shape shape3;
        Function2<? super Composer, ? super Integer, Unit> function217;
        Function2<? super Composer, ? super Integer, Unit> function218;
        TextStyle textStyle4;
        Function2<? super Composer, ? super Integer, Unit> function219;
        Function2<? super Composer, ? super Integer, Unit> function220;
        Modifier modifier4;
        Function2<? super Composer, ? super Integer, Unit> function221;
        boolean z11;
        int i41;
        Function2<? super Composer, ? super Integer, Unit> function222;
        KeyboardOptions keyboardOptions3;
        KeyboardActions keyboardActions3;
        boolean z12;
        int i42;
        int i43;
        TextFieldColors textFieldColors3;
        VisualTransformation visualTransformation3;
        boolean z13;
        boolean z14;
        int i44;
        MutableInteractionSource mutableInteractionSource3;
        MutableInteractionSource mutableInteractionSource4;
        Composer startRestartGroup = composer.startRestartGroup(2057288437);
        ComposerKt.sourceInformation(startRestartGroup, "C(OutlinedTextField)N(value,onValueChange,modifier,enabled,readOnly,textStyle,label,placeholder,leadingIcon,trailingIcon,prefix,suffix,supportingText,isError,visualTransformation,keyboardOptions,keyboardActions,singleLine,maxLines,minLines,interactionSource,shape,colors)571@32380L2835,571@32293L2922:OutlinedTextField.kt#uh7d8r");
        if ((i6 & 1) != 0) {
            i7 = i3 | 6;
            textFieldValue2 = textFieldValue;
        } else {
            textFieldValue2 = textFieldValue;
            if ((i3 & 6) == 0) {
                i7 = (startRestartGroup.changed(textFieldValue2) ? 4 : 2) | i3;
            } else {
                i7 = i3;
            }
        }
        if ((i6 & 2) != 0) {
            i7 |= 48;
            function12 = function1;
        } else {
            function12 = function1;
            if ((i3 & 48) == 0) {
                i7 |= startRestartGroup.changedInstance(function12) ? 32 : 16;
            }
        }
        int i45 = i6 & 4;
        if (i45 != 0) {
            i7 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        } else if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            modifier2 = modifier;
            i7 |= startRestartGroup.changed(modifier2) ? 256 : 128;
            i8 = i6 & 8;
            if (i8 == 0) {
                i7 |= 3072;
            } else if ((i3 & 3072) == 0) {
                z5 = z;
                i7 |= startRestartGroup.changed(z5) ? 2048 : 1024;
                i9 = i6 & 16;
                if (i9 != 0) {
                    i7 |= 24576;
                } else if ((i3 & 24576) == 0) {
                    z6 = z2;
                    i7 |= startRestartGroup.changed(z6) ? 16384 : 8192;
                    int i46 = ProfileVerifier.CompilationStatus.f197xf2722a21;
                    if ((i3 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 0) {
                        textStyle2 = textStyle;
                        i7 |= ((i6 & 32) == 0 && startRestartGroup.changed(textStyle2)) ? 131072 : 65536;
                    } else {
                        textStyle2 = textStyle;
                    }
                    i10 = i6 & 64;
                    if (i10 == 0) {
                        i7 |= 1572864;
                        function28 = function2;
                    } else {
                        function28 = function2;
                        if ((i3 & 1572864) == 0) {
                            i7 |= startRestartGroup.changedInstance(function28) ? 1048576 : 524288;
                        }
                    }
                    i11 = i6 & 128;
                    if (i11 == 0) {
                        i7 |= 12582912;
                        function29 = function22;
                    } else {
                        function29 = function22;
                        if ((i3 & 12582912) == 0) {
                            i7 |= startRestartGroup.changedInstance(function29) ? 8388608 : 4194304;
                        }
                    }
                    i12 = i6 & 256;
                    if (i12 == 0) {
                        i7 |= 100663296;
                    } else if ((i3 & 100663296) == 0) {
                        i13 = i12;
                        i7 |= startRestartGroup.changedInstance(function23) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                        i14 = i6 & 512;
                        if (i14 != 0) {
                            i7 |= 805306368;
                        } else if ((i3 & 805306368) == 0) {
                            i15 = i14;
                            i7 |= startRestartGroup.changedInstance(function24) ? 536870912 : 268435456;
                            i16 = i6 & 1024;
                            if (i16 == 0) {
                                i18 = i4 | 6;
                                i17 = i16;
                            } else if ((i4 & 6) == 0) {
                                i17 = i16;
                                i18 = i4 | (startRestartGroup.changedInstance(function25) ? 4 : 2);
                            } else {
                                i17 = i16;
                                i18 = i4;
                            }
                            i19 = i6 & 2048;
                            if (i19 == 0) {
                                i18 |= 48;
                            } else if ((i4 & 48) == 0) {
                                i20 = i19;
                                i18 |= startRestartGroup.changedInstance(function26) ? 32 : 16;
                                int i47 = i18;
                                i21 = i7;
                                i22 = i6 & 4096;
                                if (i22 != 0) {
                                    i23 = i47 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                                } else {
                                    int i48 = i47;
                                    if ((i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                        i48 |= startRestartGroup.changedInstance(function27) ? 256 : 128;
                                    }
                                    i23 = i48;
                                }
                                i24 = i6 & 8192;
                                if (i24 != 0) {
                                    i25 = i23 | 3072;
                                } else {
                                    int i49 = i23;
                                    if ((i4 & 3072) == 0) {
                                        i25 = i49 | (startRestartGroup.changed(z3) ? 2048 : 1024);
                                    } else {
                                        i25 = i49;
                                    }
                                }
                                i26 = i6 & 16384;
                                if (i26 != 0) {
                                    i27 = i25 | 24576;
                                } else {
                                    i27 = i25;
                                    if ((i4 & 24576) == 0) {
                                        i27 |= startRestartGroup.changed(visualTransformation) ? 16384 : 8192;
                                    }
                                }
                                i28 = i6 & 32768;
                                if (i28 == 0) {
                                    if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                        i46 = startRestartGroup.changed(keyboardOptions) ? 131072 : 65536;
                                    }
                                    i29 = i6 & 65536;
                                    if (i29 == 0) {
                                        i30 = (i4 & 1572864) == 0 ? startRestartGroup.changed(keyboardActions) ? 1048576 : 524288 : 1572864;
                                        i31 = i6 & 131072;
                                        if (i31 == 0) {
                                            i32 = (i4 & 12582912) == 0 ? startRestartGroup.changed(z4) ? 8388608 : 4194304 : 12582912;
                                            if ((i4 & 100663296) == 0) {
                                                i27 |= ((i6 & 262144) == 0 && startRestartGroup.changed(i)) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                                            }
                                            i33 = i6 & 524288;
                                            if (i33 == 0) {
                                                i34 = (i4 & 805306368) == 0 ? startRestartGroup.changed(i2) ? 536870912 : 268435456 : 805306368;
                                                i35 = i6 & 1048576;
                                                if (i35 != 0) {
                                                    i36 = i5 | 6;
                                                } else if ((i5 & 6) == 0) {
                                                    i36 = i5 | (startRestartGroup.changed(mutableInteractionSource) ? 4 : 2);
                                                } else {
                                                    i36 = i5;
                                                }
                                                if ((i5 & 48) == 0) {
                                                    i36 |= ((i6 & 2097152) == 0 && startRestartGroup.changed(shape)) ? 32 : 16;
                                                }
                                                if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                                    i36 |= ((i6 & 4194304) == 0 && startRestartGroup.changed(textFieldColors)) ? 256 : 128;
                                                }
                                                if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                                                    startRestartGroup.startDefaults();
                                                    ComposerKt.sourceInformation(startRestartGroup, "542@30932L7,558@31736L5,559@31799L8");
                                                    if ((i3 & 1) != 0 && !startRestartGroup.getDefaultsInvalid()) {
                                                        startRestartGroup.skipToGroupEnd();
                                                        i44 = (i6 & 32) != 0 ? i21 & (-458753) : i21;
                                                        if ((i6 & 262144) != 0) {
                                                            i27 &= -234881025;
                                                        }
                                                        function217 = function23;
                                                        function218 = function24;
                                                        function219 = function25;
                                                        function221 = function26;
                                                        function222 = function27;
                                                        z11 = z3;
                                                        visualTransformation3 = visualTransformation;
                                                        keyboardActions3 = keyboardActions;
                                                        z12 = z4;
                                                        i42 = i;
                                                        i43 = i2;
                                                        mutableInteractionSource3 = mutableInteractionSource;
                                                        shape3 = shape;
                                                        z14 = z6;
                                                        textStyle4 = textStyle2;
                                                        function220 = function29;
                                                        modifier4 = modifier2;
                                                        i41 = i27;
                                                        keyboardOptions3 = keyboardOptions;
                                                        textFieldColors3 = textFieldColors;
                                                        z13 = z5;
                                                    } else {
                                                        if (i45 != 0) {
                                                            modifier2 = Modifier.INSTANCE;
                                                        }
                                                        if (i8 != 0) {
                                                            z5 = true;
                                                        }
                                                        if (i9 != 0) {
                                                            z6 = false;
                                                        }
                                                        if ((i6 & 32) != 0) {
                                                            ProvidableCompositionLocal<TextStyle> localTextStyle = TextKt.getLocalTextStyle();
                                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                                            Object consume = startRestartGroup.consume(localTextStyle);
                                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                            i39 = i21 & (-458753);
                                                            textStyle2 = (TextStyle) consume;
                                                        } else {
                                                            i39 = i21;
                                                        }
                                                        if (i10 != 0) {
                                                            function28 = null;
                                                        }
                                                        if (i11 != 0) {
                                                            function29 = null;
                                                        }
                                                        Function2<? super Composer, ? super Integer, Unit> function223 = i13 != 0 ? null : function23;
                                                        Function2<? super Composer, ? super Integer, Unit> function224 = i15 != 0 ? null : function24;
                                                        Function2<? super Composer, ? super Integer, Unit> function225 = i17 != 0 ? null : function25;
                                                        Function2<? super Composer, ? super Integer, Unit> function226 = i20 != 0 ? null : function26;
                                                        Function2<? super Composer, ? super Integer, Unit> function227 = i22 != 0 ? null : function27;
                                                        boolean z15 = i24 != 0 ? false : z3;
                                                        VisualTransformation none = i26 != 0 ? VisualTransformation.INSTANCE.getNone() : visualTransformation;
                                                        KeyboardOptions keyboardOptions4 = i28 != 0 ? KeyboardOptions.INSTANCE.getDefault() : keyboardOptions;
                                                        KeyboardActions keyboardActions4 = i29 != 0 ? KeyboardActions.INSTANCE.getDefault() : keyboardActions;
                                                        boolean z16 = i31 != 0 ? false : z4;
                                                        if ((i6 & 262144) != 0) {
                                                            i40 = z16 ? 1 : Integer.MAX_VALUE;
                                                            i27 &= -234881025;
                                                        } else {
                                                            i40 = i;
                                                        }
                                                        int i50 = i33 != 0 ? 1 : i2;
                                                        MutableInteractionSource mutableInteractionSource5 = i35 == 0 ? mutableInteractionSource : null;
                                                        Shape shape4 = (i6 & 2097152) != 0 ? OutlinedTextFieldDefaults.INSTANCE.getShape(startRestartGroup, 6) : shape;
                                                        if ((i6 & 4194304) != 0) {
                                                            shape3 = shape4;
                                                            function217 = function223;
                                                            function218 = function224;
                                                            function219 = function225;
                                                            function220 = function29;
                                                            function221 = function226;
                                                            z11 = z15;
                                                            i41 = i27;
                                                            function222 = function227;
                                                            keyboardOptions3 = keyboardOptions4;
                                                            keyboardActions3 = keyboardActions4;
                                                            z12 = z16;
                                                            i42 = i40;
                                                            i43 = i50;
                                                            textFieldColors3 = OutlinedTextFieldDefaults.INSTANCE.colors(startRestartGroup, 6);
                                                            visualTransformation3 = none;
                                                            z14 = z6;
                                                            textStyle4 = textStyle2;
                                                            modifier4 = modifier2;
                                                            i44 = i39;
                                                            z13 = z5;
                                                        } else {
                                                            shape3 = shape4;
                                                            function217 = function223;
                                                            function218 = function224;
                                                            textStyle4 = textStyle2;
                                                            function219 = function225;
                                                            function220 = function29;
                                                            modifier4 = modifier2;
                                                            function221 = function226;
                                                            z11 = z15;
                                                            i41 = i27;
                                                            function222 = function227;
                                                            keyboardOptions3 = keyboardOptions4;
                                                            keyboardActions3 = keyboardActions4;
                                                            z12 = z16;
                                                            i42 = i40;
                                                            i43 = i50;
                                                            textFieldColors3 = textFieldColors;
                                                            visualTransformation3 = none;
                                                            z13 = z5;
                                                            z14 = z6;
                                                            i44 = i39;
                                                        }
                                                        mutableInteractionSource3 = mutableInteractionSource5;
                                                    }
                                                    startRestartGroup.endDefaults();
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(2057288437, i44, i41, "androidx.compose.material3.OutlinedTextField (OutlinedTextField.kt:560)");
                                                    }
                                                    if (mutableInteractionSource3 == null) {
                                                        startRestartGroup.startReplaceGroup(-502250010);
                                                        ComposerKt.sourceInformation(startRestartGroup, "562@31894L39");
                                                        ComposerKt.sourceInformationMarkerStart(startRestartGroup, 1369271708, "CC(remember):OutlinedTextField.kt#9igjgp");
                                                        Object rememberedValue = startRestartGroup.rememberedValue();
                                                        if (rememberedValue == Composer.INSTANCE.getEmpty()) {
                                                            rememberedValue = InteractionSourceKt.MutableInteractionSource();
                                                            startRestartGroup.updateRememberedValue(rememberedValue);
                                                        }
                                                        ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                        startRestartGroup.endReplaceGroup();
                                                        mutableInteractionSource4 = (MutableInteractionSource) rememberedValue;
                                                    } else {
                                                        startRestartGroup.startReplaceGroup(1369271057);
                                                        startRestartGroup.endReplaceGroup();
                                                        mutableInteractionSource4 = mutableInteractionSource3;
                                                    }
                                                    startRestartGroup.startReplaceGroup(1369277167);
                                                    ComposerKt.sourceInformation(startRestartGroup, "*566@32118L25");
                                                    long m6873getColor0d7_KjU = textStyle4.m6873getColor0d7_KjU();
                                                    if (m6873getColor0d7_KjU == 16) {
                                                        m6873getColor0d7_KjU = textFieldColors3.m2889textColorXeAY9LY$material3(z13, z11, FocusInteractionKt.collectIsFocusedAsState(mutableInteractionSource4, startRestartGroup, 0).getValue().booleanValue());
                                                    }
                                                    startRestartGroup.endReplaceGroup();
                                                    CompositionLocalKt.CompositionLocalProvider(TextSelectionColorsKt.getLocalTextSelectionColors().provides(textFieldColors3.getTextSelectionColors()), ComposableLambdaKt.rememberComposableLambda(-2094276683, true, new OutlinedTextFieldKt$OutlinedTextField$5(modifier4, function28, z11, textFieldColors3, textFieldValue2, function12, z13, z14, textStyle4.merge(new TextStyle(m6873getColor0d7_KjU, 0L, (FontWeight) null, (FontStyle) null, (FontSynthesis) null, (FontFamily) null, (String) null, 0L, (BaselineShift) null, (TextGeometricTransform) null, (LocaleList) null, 0L, (TextDecoration) null, (Shadow) null, (DrawStyle) null, 0, 0, 0L, (TextIndent) null, (PlatformTextStyle) null, (LineHeightStyle) null, 0, 0, (TextMotion) null, 16777214, (DefaultConstructorMarker) null)), keyboardOptions3, keyboardActions3, z12, i42, i43, visualTransformation3, mutableInteractionSource4, function220, function217, function218, function219, function221, function222, shape3), startRestartGroup, 54), startRestartGroup, ProvidedValue.$stable | 48);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                    }
                                                    textStyle3 = textStyle4;
                                                    composer2 = startRestartGroup;
                                                    modifier3 = modifier4;
                                                    function212 = function28;
                                                    z7 = z11;
                                                    z9 = z13;
                                                    z10 = z14;
                                                    keyboardOptions2 = keyboardOptions3;
                                                    keyboardActions2 = keyboardActions3;
                                                    z8 = z12;
                                                    i37 = i42;
                                                    i38 = i43;
                                                    visualTransformation2 = visualTransformation3;
                                                    function213 = function220;
                                                    function214 = function217;
                                                    function215 = function218;
                                                    function210 = function219;
                                                    function211 = function222;
                                                    shape2 = shape3;
                                                    mutableInteractionSource2 = mutableInteractionSource3;
                                                    textFieldColors2 = textFieldColors3;
                                                    function216 = function221;
                                                } else {
                                                    startRestartGroup.skipToGroupEnd();
                                                    function210 = function25;
                                                    function211 = function27;
                                                    z7 = z3;
                                                    keyboardOptions2 = keyboardOptions;
                                                    keyboardActions2 = keyboardActions;
                                                    z8 = z4;
                                                    i37 = i;
                                                    i38 = i2;
                                                    mutableInteractionSource2 = mutableInteractionSource;
                                                    shape2 = shape;
                                                    textFieldColors2 = textFieldColors;
                                                    composer2 = startRestartGroup;
                                                    z9 = z5;
                                                    z10 = z6;
                                                    textStyle3 = textStyle2;
                                                    function212 = function28;
                                                    function213 = function29;
                                                    modifier3 = modifier2;
                                                    function214 = function23;
                                                    function215 = function24;
                                                    function216 = function26;
                                                    visualTransformation2 = visualTransformation;
                                                }
                                                endRestartGroup = composer2.endRestartGroup();
                                                if (endRestartGroup != null) {
                                                    endRestartGroup.updateScope(new Function2() { // from class: androidx.compose.material3.OutlinedTextFieldKt$$ExternalSyntheticLambda0
                                                        @Override // kotlin.jvm.functions.Function2
                                                        public final Object invoke(Object obj, Object obj2) {
                                                            return OutlinedTextFieldKt.OutlinedTextField$lambda$8(TextFieldValue.this, function1, modifier3, z9, z10, textStyle3, function212, function213, function214, function215, function210, function216, function211, z7, visualTransformation2, keyboardOptions2, keyboardActions2, z8, i37, i38, mutableInteractionSource2, shape2, textFieldColors2, i3, i4, i5, i6, (Composer) obj, ((Integer) obj2).intValue());
                                                        }
                                                    });
                                                    return;
                                                }
                                                return;
                                            }
                                            i27 |= i34;
                                            i35 = i6 & 1048576;
                                            if (i35 != 0) {
                                            }
                                            if ((i5 & 48) == 0) {
                                            }
                                            if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                            }
                                            if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                                            }
                                            endRestartGroup = composer2.endRestartGroup();
                                            if (endRestartGroup != null) {
                                            }
                                        }
                                        i27 |= i32;
                                        if ((i4 & 100663296) == 0) {
                                        }
                                        i33 = i6 & 524288;
                                        if (i33 == 0) {
                                        }
                                        i27 |= i34;
                                        i35 = i6 & 1048576;
                                        if (i35 != 0) {
                                        }
                                        if ((i5 & 48) == 0) {
                                        }
                                        if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                        }
                                        if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                                        }
                                        endRestartGroup = composer2.endRestartGroup();
                                        if (endRestartGroup != null) {
                                        }
                                    }
                                    i27 |= i30;
                                    i31 = i6 & 131072;
                                    if (i31 == 0) {
                                    }
                                    i27 |= i32;
                                    if ((i4 & 100663296) == 0) {
                                    }
                                    i33 = i6 & 524288;
                                    if (i33 == 0) {
                                    }
                                    i27 |= i34;
                                    i35 = i6 & 1048576;
                                    if (i35 != 0) {
                                    }
                                    if ((i5 & 48) == 0) {
                                    }
                                    if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                    }
                                    if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                                    }
                                    endRestartGroup = composer2.endRestartGroup();
                                    if (endRestartGroup != null) {
                                    }
                                }
                                i27 |= i46;
                                i29 = i6 & 65536;
                                if (i29 == 0) {
                                }
                                i27 |= i30;
                                i31 = i6 & 131072;
                                if (i31 == 0) {
                                }
                                i27 |= i32;
                                if ((i4 & 100663296) == 0) {
                                }
                                i33 = i6 & 524288;
                                if (i33 == 0) {
                                }
                                i27 |= i34;
                                i35 = i6 & 1048576;
                                if (i35 != 0) {
                                }
                                if ((i5 & 48) == 0) {
                                }
                                if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                }
                                if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                                }
                                endRestartGroup = composer2.endRestartGroup();
                                if (endRestartGroup != null) {
                                }
                            }
                            i20 = i19;
                            int i472 = i18;
                            i21 = i7;
                            i22 = i6 & 4096;
                            if (i22 != 0) {
                            }
                            i24 = i6 & 8192;
                            if (i24 != 0) {
                            }
                            i26 = i6 & 16384;
                            if (i26 != 0) {
                            }
                            i28 = i6 & 32768;
                            if (i28 == 0) {
                            }
                            i27 |= i46;
                            i29 = i6 & 65536;
                            if (i29 == 0) {
                            }
                            i27 |= i30;
                            i31 = i6 & 131072;
                            if (i31 == 0) {
                            }
                            i27 |= i32;
                            if ((i4 & 100663296) == 0) {
                            }
                            i33 = i6 & 524288;
                            if (i33 == 0) {
                            }
                            i27 |= i34;
                            i35 = i6 & 1048576;
                            if (i35 != 0) {
                            }
                            if ((i5 & 48) == 0) {
                            }
                            if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                            }
                            if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup != null) {
                            }
                        }
                        i15 = i14;
                        i16 = i6 & 1024;
                        if (i16 == 0) {
                        }
                        i19 = i6 & 2048;
                        if (i19 == 0) {
                        }
                        i20 = i19;
                        int i4722 = i18;
                        i21 = i7;
                        i22 = i6 & 4096;
                        if (i22 != 0) {
                        }
                        i24 = i6 & 8192;
                        if (i24 != 0) {
                        }
                        i26 = i6 & 16384;
                        if (i26 != 0) {
                        }
                        i28 = i6 & 32768;
                        if (i28 == 0) {
                        }
                        i27 |= i46;
                        i29 = i6 & 65536;
                        if (i29 == 0) {
                        }
                        i27 |= i30;
                        i31 = i6 & 131072;
                        if (i31 == 0) {
                        }
                        i27 |= i32;
                        if ((i4 & 100663296) == 0) {
                        }
                        i33 = i6 & 524288;
                        if (i33 == 0) {
                        }
                        i27 |= i34;
                        i35 = i6 & 1048576;
                        if (i35 != 0) {
                        }
                        if ((i5 & 48) == 0) {
                        }
                        if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                        }
                        if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup != null) {
                        }
                    }
                    i13 = i12;
                    i14 = i6 & 512;
                    if (i14 != 0) {
                    }
                    i15 = i14;
                    i16 = i6 & 1024;
                    if (i16 == 0) {
                    }
                    i19 = i6 & 2048;
                    if (i19 == 0) {
                    }
                    i20 = i19;
                    int i47222 = i18;
                    i21 = i7;
                    i22 = i6 & 4096;
                    if (i22 != 0) {
                    }
                    i24 = i6 & 8192;
                    if (i24 != 0) {
                    }
                    i26 = i6 & 16384;
                    if (i26 != 0) {
                    }
                    i28 = i6 & 32768;
                    if (i28 == 0) {
                    }
                    i27 |= i46;
                    i29 = i6 & 65536;
                    if (i29 == 0) {
                    }
                    i27 |= i30;
                    i31 = i6 & 131072;
                    if (i31 == 0) {
                    }
                    i27 |= i32;
                    if ((i4 & 100663296) == 0) {
                    }
                    i33 = i6 & 524288;
                    if (i33 == 0) {
                    }
                    i27 |= i34;
                    i35 = i6 & 1048576;
                    if (i35 != 0) {
                    }
                    if ((i5 & 48) == 0) {
                    }
                    if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                    }
                    if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup != null) {
                    }
                }
                z6 = z2;
                int i462 = ProfileVerifier.CompilationStatus.f197xf2722a21;
                if ((i3 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 0) {
                }
                i10 = i6 & 64;
                if (i10 == 0) {
                }
                i11 = i6 & 128;
                if (i11 == 0) {
                }
                i12 = i6 & 256;
                if (i12 == 0) {
                }
                i13 = i12;
                i14 = i6 & 512;
                if (i14 != 0) {
                }
                i15 = i14;
                i16 = i6 & 1024;
                if (i16 == 0) {
                }
                i19 = i6 & 2048;
                if (i19 == 0) {
                }
                i20 = i19;
                int i472222 = i18;
                i21 = i7;
                i22 = i6 & 4096;
                if (i22 != 0) {
                }
                i24 = i6 & 8192;
                if (i24 != 0) {
                }
                i26 = i6 & 16384;
                if (i26 != 0) {
                }
                i28 = i6 & 32768;
                if (i28 == 0) {
                }
                i27 |= i462;
                i29 = i6 & 65536;
                if (i29 == 0) {
                }
                i27 |= i30;
                i31 = i6 & 131072;
                if (i31 == 0) {
                }
                i27 |= i32;
                if ((i4 & 100663296) == 0) {
                }
                i33 = i6 & 524288;
                if (i33 == 0) {
                }
                i27 |= i34;
                i35 = i6 & 1048576;
                if (i35 != 0) {
                }
                if ((i5 & 48) == 0) {
                }
                if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                }
                if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup != null) {
                }
            }
            z5 = z;
            i9 = i6 & 16;
            if (i9 != 0) {
            }
            z6 = z2;
            int i4622 = ProfileVerifier.CompilationStatus.f197xf2722a21;
            if ((i3 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 0) {
            }
            i10 = i6 & 64;
            if (i10 == 0) {
            }
            i11 = i6 & 128;
            if (i11 == 0) {
            }
            i12 = i6 & 256;
            if (i12 == 0) {
            }
            i13 = i12;
            i14 = i6 & 512;
            if (i14 != 0) {
            }
            i15 = i14;
            i16 = i6 & 1024;
            if (i16 == 0) {
            }
            i19 = i6 & 2048;
            if (i19 == 0) {
            }
            i20 = i19;
            int i4722222 = i18;
            i21 = i7;
            i22 = i6 & 4096;
            if (i22 != 0) {
            }
            i24 = i6 & 8192;
            if (i24 != 0) {
            }
            i26 = i6 & 16384;
            if (i26 != 0) {
            }
            i28 = i6 & 32768;
            if (i28 == 0) {
            }
            i27 |= i4622;
            i29 = i6 & 65536;
            if (i29 == 0) {
            }
            i27 |= i30;
            i31 = i6 & 131072;
            if (i31 == 0) {
            }
            i27 |= i32;
            if ((i4 & 100663296) == 0) {
            }
            i33 = i6 & 524288;
            if (i33 == 0) {
            }
            i27 |= i34;
            i35 = i6 & 1048576;
            if (i35 != 0) {
            }
            if ((i5 & 48) == 0) {
            }
            if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            }
            if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup != null) {
            }
        }
        modifier2 = modifier;
        i8 = i6 & 8;
        if (i8 == 0) {
        }
        z5 = z;
        i9 = i6 & 16;
        if (i9 != 0) {
        }
        z6 = z2;
        int i46222 = ProfileVerifier.CompilationStatus.f197xf2722a21;
        if ((i3 & ProfileVerifier.CompilationStatus.f197xf2722a21) != 0) {
        }
        i10 = i6 & 64;
        if (i10 == 0) {
        }
        i11 = i6 & 128;
        if (i11 == 0) {
        }
        i12 = i6 & 256;
        if (i12 == 0) {
        }
        i13 = i12;
        i14 = i6 & 512;
        if (i14 != 0) {
        }
        i15 = i14;
        i16 = i6 & 1024;
        if (i16 == 0) {
        }
        i19 = i6 & 2048;
        if (i19 == 0) {
        }
        i20 = i19;
        int i47222222 = i18;
        i21 = i7;
        i22 = i6 & 4096;
        if (i22 != 0) {
        }
        i24 = i6 & 8192;
        if (i24 != 0) {
        }
        i26 = i6 & 16384;
        if (i26 != 0) {
        }
        i28 = i6 & 32768;
        if (i28 == 0) {
        }
        i27 |= i46222;
        i29 = i6 & 65536;
        if (i29 == 0) {
        }
        i27 |= i30;
        i31 = i6 & 131072;
        if (i31 == 0) {
        }
        i27 |= i32;
        if ((i4 & 100663296) == 0) {
        }
        i33 = i6 & 524288;
        if (i33 == 0) {
        }
        i27 |= i34;
        i35 = i6 & 1048576;
        if (i35 != 0) {
        }
        if ((i5 & 48) == 0) {
        }
        if ((i5 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
        }
        if (startRestartGroup.shouldExecute(((i21 & 306783379) != 306783378 && (i27 & 306783379) == 306783378 && (i36 & 147) == 146) ? false : true, i21 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup != null) {
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:234:0x0855, code lost:
    
        if (r4.changedInstance(r9) != false) goto L271;
     */
    /* JADX WARN: Removed duplicated region for block: B:242:0x08c9  */
    /* JADX WARN: Removed duplicated region for block: B:245:0x08d5  */
    /* JADX WARN: Removed duplicated region for block: B:276:0x08d9  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void OutlinedTextFieldLayout(final Modifier modifier, final Function2<? super Composer, ? super Integer, Unit> function2, final Function3<? super Modifier, ? super Composer, ? super Integer, Unit> function3, final Function2<? super Composer, ? super Integer, Unit> function22, final Function2<? super Composer, ? super Integer, Unit> function23, final Function2<? super Composer, ? super Integer, Unit> function24, final Function2<? super Composer, ? super Integer, Unit> function25, final Function2<? super Composer, ? super Integer, Unit> function26, final boolean z, TextFieldLabelPosition textFieldLabelPosition, FloatProducer floatProducer, final Function1<? super Size, Unit> function1, final Function2<? super Composer, ? super Integer, Unit> function27, Function2<? super Composer, ? super Integer, Unit> function28, PaddingValues paddingValues, Composer composer, final int i, final int i2) {
        int i3;
        int i4;
        TextFieldLabelPosition textFieldLabelPosition2;
        Function2<? super Composer, ? super Integer, Unit> function29;
        final FloatProducer floatProducer2;
        Composer composer2;
        PaddingValues paddingValues2;
        Object outlinedTextFieldMeasurePolicy;
        int i5;
        int i6;
        float f;
        Modifier.Companion companion;
        boolean z2;
        Object rememberedValue;
        int currentCompositeKeyHash;
        Composer m4230constructorimpl;
        Composer startRestartGroup = composer.startRestartGroup(753699262);
        ComposerKt.sourceInformation(startRestartGroup, "C(OutlinedTextFieldLayout)N(modifier,textField,placeholder,label,leading,trailing,prefix,suffix,singleLine,labelPosition,labelProgress,onLabelMeasured,container,supporting,paddingValues)660@36112L32,662@36177L554,679@36779L7,680@36791L4040:OutlinedTextField.kt#uh7d8r");
        if ((i & 6) == 0) {
            i3 = i | (startRestartGroup.changed(modifier) ? 4 : 2);
        } else {
            i3 = i;
        }
        if ((i & 48) == 0) {
            i3 |= startRestartGroup.changedInstance(function2) ? 32 : 16;
        }
        if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            i3 |= startRestartGroup.changedInstance(function3) ? 256 : 128;
        }
        if ((i & 3072) == 0) {
            i3 |= startRestartGroup.changedInstance(function22) ? 2048 : 1024;
        }
        if ((i & 24576) == 0) {
            i3 |= startRestartGroup.changedInstance(function23) ? 16384 : 8192;
        }
        if ((i & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
            i3 |= startRestartGroup.changedInstance(function24) ? 131072 : 65536;
        }
        if ((i & 1572864) == 0) {
            i3 |= startRestartGroup.changedInstance(function25) ? 1048576 : 524288;
        }
        if ((i & 12582912) == 0) {
            i3 |= startRestartGroup.changedInstance(function26) ? 8388608 : 4194304;
        }
        if ((i & 100663296) == 0) {
            i3 |= startRestartGroup.changed(z) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
        }
        if ((i & 805306368) == 0) {
            i3 |= startRestartGroup.changed(textFieldLabelPosition) ? 536870912 : 268435456;
        }
        int i7 = i3;
        if ((i2 & 6) == 0) {
            i4 = i2 | ((i2 & 8) == 0 ? startRestartGroup.changed(floatProducer) : startRestartGroup.changedInstance(floatProducer) ? 4 : 2);
        } else {
            i4 = i2;
        }
        if ((i2 & 48) == 0) {
            i4 |= startRestartGroup.changedInstance(function1) ? 32 : 16;
        }
        if ((i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            i4 |= startRestartGroup.changedInstance(function27) ? 256 : 128;
        }
        if ((i2 & 3072) == 0) {
            i4 |= startRestartGroup.changedInstance(function28) ? 2048 : 1024;
        }
        if ((i2 & 24576) == 0) {
            i4 |= startRestartGroup.changed(paddingValues) ? 16384 : 8192;
        }
        int i8 = i4;
        if (!startRestartGroup.shouldExecute(((i7 & 306783379) == 306783378 && (i8 & 9363) == 9362) ? false : true, i7 & 1)) {
            textFieldLabelPosition2 = textFieldLabelPosition;
            function29 = function28;
            floatProducer2 = floatProducer;
            composer2 = startRestartGroup;
            paddingValues2 = paddingValues;
            composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(753699262, i7, i8, "androidx.compose.material3.OutlinedTextFieldLayout (OutlinedTextField.kt:659)");
            }
            float textFieldHorizontalIconPadding = TextFieldImplKt.textFieldHorizontalIconPadding(startRestartGroup, 0);
            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1544458712, "CC(remember):OutlinedTextField.kt#9igjgp");
            int i9 = i8 & 14;
            boolean changed = ((i8 & 112) == 32) | ((234881024 & i7) == 67108864) | ((1879048192 & i7) == 536870912) | (i9 == 4 || ((i8 & 8) != 0 && startRestartGroup.changed(floatProducer))) | ((i8 & 57344) == 16384) | startRestartGroup.changed(textFieldHorizontalIconPadding);
            Object rememberedValue2 = startRestartGroup.rememberedValue();
            if (changed || rememberedValue2 == Composer.INSTANCE.getEmpty()) {
                i5 = i9;
                i6 = i7;
                composer2 = startRestartGroup;
                paddingValues2 = paddingValues;
                outlinedTextFieldMeasurePolicy = new OutlinedTextFieldMeasurePolicy(function1, z, textFieldLabelPosition, floatProducer, paddingValues2, textFieldHorizontalIconPadding, null);
                composer2.updateRememberedValue(outlinedTextFieldMeasurePolicy);
            } else {
                i5 = i9;
                outlinedTextFieldMeasurePolicy = rememberedValue2;
                i6 = i7;
                composer2 = startRestartGroup;
                paddingValues2 = paddingValues;
            }
            OutlinedTextFieldMeasurePolicy outlinedTextFieldMeasurePolicy2 = (OutlinedTextFieldMeasurePolicy) outlinedTextFieldMeasurePolicy;
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ProvidableCompositionLocal<LayoutDirection> localLayoutDirection = CompositionLocalsKt.getLocalLayoutDirection();
            ComposerKt.sourceInformationMarkerStart(composer2, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object consume = composer2.consume(localLayoutDirection);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            LayoutDirection layoutDirection = (LayoutDirection) consume;
            ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
            CompositionLocalMap currentCompositionLocalMap = composer2.getCurrentCompositionLocalMap();
            Modifier materializeModifier = ComposedModifierKt.materializeModifier(composer2, modifier);
            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composer2.startReusableNode();
            if (composer2.getInserting()) {
                composer2.createNode(constructor);
            } else {
                composer2.useNode();
            }
            Composer m4230constructorimpl2 = Updater.m4230constructorimpl(composer2);
            Updater.m4237setimpl(m4230constructorimpl2, outlinedTextFieldMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m4237setimpl(m4230constructorimpl2, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (m4230constructorimpl2.getInserting() || !Intrinsics.areEqual(m4230constructorimpl2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                m4230constructorimpl2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                m4230constructorimpl2.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash);
            }
            Updater.m4237setimpl(m4230constructorimpl2, materializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composer2, 2145696067, "C683@36860L11,751@39346L187:OutlinedTextField.kt#uh7d8r");
            function27.invoke(composer2, Integer.valueOf((i8 >> 6) & 14));
            if (function23 != null) {
                composer2.startReplaceGroup(2145628269);
                ComposerKt.sourceInformation(composer2, "686@36924L224");
                Modifier minimumInteractiveComponentSize = InteractiveComponentSizeKt.minimumInteractiveComponentSize(LayoutIdKt.layoutId(Modifier.INSTANCE, TextFieldImplKt.LeadingId));
                Alignment center = Alignment.INSTANCE.getCenter();
                ComposerKt.sourceInformationMarkerStart(composer2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                MeasurePolicy maybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(center, false);
                ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int currentCompositeKeyHash3 = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                CompositionLocalMap currentCompositionLocalMap2 = composer2.getCurrentCompositionLocalMap();
                Modifier materializeModifier2 = ComposedModifierKt.materializeModifier(composer2, minimumInteractiveComponentSize);
                Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!(composer2.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composer2.startReusableNode();
                if (composer2.getInserting()) {
                    composer2.createNode(constructor2);
                } else {
                    composer2.useNode();
                }
                Composer m4230constructorimpl3 = Updater.m4230constructorimpl(composer2);
                Updater.m4237setimpl(m4230constructorimpl3, maybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.m4237setimpl(m4230constructorimpl3, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (m4230constructorimpl3.getInserting() || !Intrinsics.areEqual(m4230constructorimpl3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash3))) {
                    m4230constructorimpl3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash3));
                    m4230constructorimpl3.apply(Integer.valueOf(currentCompositeKeyHash3), setCompositeKeyHash2);
                }
                Updater.m4237setimpl(m4230constructorimpl3, materializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScopeInstance boxScopeInstance = BoxScopeInstance.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(composer2, 227456132, "C690@37121L9:OutlinedTextField.kt#uh7d8r");
                function23.invoke(composer2, Integer.valueOf((i6 >> 12) & 14));
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                composer2.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                composer2.endReplaceGroup();
            } else {
                composer2.startReplaceGroup(2145874285);
                composer2.endReplaceGroup();
            }
            if (function24 != null) {
                composer2.startReplaceGroup(2145917003);
                ComposerKt.sourceInformation(composer2, "694@37215L226");
                Modifier minimumInteractiveComponentSize2 = InteractiveComponentSizeKt.minimumInteractiveComponentSize(LayoutIdKt.layoutId(Modifier.INSTANCE, TextFieldImplKt.TrailingId));
                Alignment center2 = Alignment.INSTANCE.getCenter();
                ComposerKt.sourceInformationMarkerStart(composer2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                MeasurePolicy maybeCachedBoxMeasurePolicy2 = BoxKt.maybeCachedBoxMeasurePolicy(center2, false);
                ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int currentCompositeKeyHash4 = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                CompositionLocalMap currentCompositionLocalMap3 = composer2.getCurrentCompositionLocalMap();
                Modifier materializeModifier3 = ComposedModifierKt.materializeModifier(composer2, minimumInteractiveComponentSize2);
                Function0<ComposeUiNode> constructor3 = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!(composer2.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composer2.startReusableNode();
                if (composer2.getInserting()) {
                    composer2.createNode(constructor3);
                } else {
                    composer2.useNode();
                }
                Composer m4230constructorimpl4 = Updater.m4230constructorimpl(composer2);
                Updater.m4237setimpl(m4230constructorimpl4, maybeCachedBoxMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.m4237setimpl(m4230constructorimpl4, currentCompositionLocalMap3, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash3 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (m4230constructorimpl4.getInserting() || !Intrinsics.areEqual(m4230constructorimpl4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash4))) {
                    m4230constructorimpl4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash4));
                    m4230constructorimpl4.apply(Integer.valueOf(currentCompositeKeyHash4), setCompositeKeyHash3);
                }
                Updater.m4237setimpl(m4230constructorimpl4, materializeModifier3, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScopeInstance boxScopeInstance2 = BoxScopeInstance.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(composer2, 531295628, "C698@37413L10:OutlinedTextField.kt#uh7d8r");
                function24.invoke(composer2, Integer.valueOf((i6 >> 15) & 14));
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                composer2.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                composer2.endReplaceGroup();
            } else {
                composer2.startReplaceGroup(2146164941);
                composer2.endReplaceGroup();
            }
            float calculateStartPadding = PaddingKt.calculateStartPadding(paddingValues2, layoutDirection);
            float calculateEndPadding = PaddingKt.calculateEndPadding(paddingValues2, layoutDirection);
            if (function23 != null) {
                calculateStartPadding = C0723Dp.m7377constructorimpl(RangesKt.coerceAtLeast(C0723Dp.m7377constructorimpl(calculateStartPadding - textFieldHorizontalIconPadding), C0723Dp.m7377constructorimpl(0.0f)));
            }
            float f2 = calculateStartPadding;
            if (function24 != null) {
                calculateEndPadding = C0723Dp.m7377constructorimpl(RangesKt.coerceAtLeast(C0723Dp.m7377constructorimpl(calculateEndPadding - textFieldHorizontalIconPadding), C0723Dp.m7377constructorimpl(0.0f)));
            }
            if (function25 != null) {
                composer2.startReplaceGroup(2146868920);
                ComposerKt.sourceInformation(composer2, "719@38172L309");
                Modifier m1102paddingqDBjuR0$default = PaddingKt.m1102paddingqDBjuR0$default(SizeKt.wrapContentHeight$default(SizeKt.m1133heightInVpY3zN4$default(LayoutIdKt.layoutId(Modifier.INSTANCE, TextFieldImplKt.PrefixId), TextFieldImplKt.getMinTextLineHeight(), 0.0f, 2, null), null, false, 3, null), f2, 0.0f, TextFieldImplKt.getPrefixSuffixTextPadding(), 0.0f, 10, null);
                ComposerKt.sourceInformationMarkerStart(composer2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                MeasurePolicy maybeCachedBoxMeasurePolicy3 = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), false);
                ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int currentCompositeKeyHash5 = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                CompositionLocalMap currentCompositionLocalMap4 = composer2.getCurrentCompositionLocalMap();
                Modifier materializeModifier4 = ComposedModifierKt.materializeModifier(composer2, m1102paddingqDBjuR0$default);
                Function0<ComposeUiNode> constructor4 = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!(composer2.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composer2.startReusableNode();
                if (composer2.getInserting()) {
                    composer2.createNode(constructor4);
                } else {
                    composer2.useNode();
                }
                Composer m4230constructorimpl5 = Updater.m4230constructorimpl(composer2);
                Updater.m4237setimpl(m4230constructorimpl5, maybeCachedBoxMeasurePolicy3, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.m4237setimpl(m4230constructorimpl5, currentCompositionLocalMap4, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash4 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (m4230constructorimpl5.getInserting() || !Intrinsics.areEqual(m4230constructorimpl5.rememberedValue(), Integer.valueOf(currentCompositeKeyHash5))) {
                    m4230constructorimpl5.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash5));
                    m4230constructorimpl5.apply(Integer.valueOf(currentCompositeKeyHash5), setCompositeKeyHash4);
                }
                Updater.m4237setimpl(m4230constructorimpl5, materializeModifier4, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScopeInstance boxScopeInstance3 = BoxScopeInstance.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(composer2, 843401773, "C725@38455L8:OutlinedTextField.kt#uh7d8r");
                function25.invoke(composer2, Integer.valueOf((i6 >> 18) & 14));
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                composer2.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                composer2.endReplaceGroup();
            } else {
                composer2.startReplaceGroup(2147196621);
                composer2.endReplaceGroup();
            }
            if (function26 != null) {
                composer2.startReplaceGroup(2147239866);
                ComposerKt.sourceInformation(composer2, "729@38546L307");
                f = calculateEndPadding;
                Modifier m1102paddingqDBjuR0$default2 = PaddingKt.m1102paddingqDBjuR0$default(SizeKt.wrapContentHeight$default(SizeKt.m1133heightInVpY3zN4$default(LayoutIdKt.layoutId(Modifier.INSTANCE, TextFieldImplKt.SuffixId), TextFieldImplKt.getMinTextLineHeight(), 0.0f, 2, null), null, false, 3, null), TextFieldImplKt.getPrefixSuffixTextPadding(), 0.0f, f, 0.0f, 10, null);
                ComposerKt.sourceInformationMarkerStart(composer2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                MeasurePolicy maybeCachedBoxMeasurePolicy4 = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), false);
                ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int currentCompositeKeyHash6 = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                CompositionLocalMap currentCompositionLocalMap5 = composer2.getCurrentCompositionLocalMap();
                Modifier materializeModifier5 = ComposedModifierKt.materializeModifier(composer2, m1102paddingqDBjuR0$default2);
                Function0<ComposeUiNode> constructor5 = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!(composer2.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composer2.startReusableNode();
                if (composer2.getInserting()) {
                    composer2.createNode(constructor5);
                } else {
                    composer2.useNode();
                }
                Composer m4230constructorimpl6 = Updater.m4230constructorimpl(composer2);
                Updater.m4237setimpl(m4230constructorimpl6, maybeCachedBoxMeasurePolicy4, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.m4237setimpl(m4230constructorimpl6, currentCompositionLocalMap5, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash5 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (m4230constructorimpl6.getInserting() || !Intrinsics.areEqual(m4230constructorimpl6.rememberedValue(), Integer.valueOf(currentCompositeKeyHash6))) {
                    m4230constructorimpl6.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash6));
                    m4230constructorimpl6.apply(Integer.valueOf(currentCompositeKeyHash6), setCompositeKeyHash5);
                }
                Updater.m4237setimpl(m4230constructorimpl6, materializeModifier5, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScopeInstance boxScopeInstance4 = BoxScopeInstance.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(composer2, 1155507980, "C735@38827L8:OutlinedTextField.kt#uh7d8r");
                function26.invoke(composer2, Integer.valueOf((i6 >> 21) & 14));
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                composer2.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                composer2.endReplaceGroup();
            } else {
                f = calculateEndPadding;
                composer2.startReplaceGroup(-2147401651);
                composer2.endReplaceGroup();
            }
            Modifier wrapContentHeight$default = SizeKt.wrapContentHeight$default(SizeKt.m1133heightInVpY3zN4$default(Modifier.INSTANCE, TextFieldImplKt.getMinTextLineHeight(), 0.0f, 2, null), null, false, 3, null);
            if (function25 != null) {
                f2 = C0723Dp.m7377constructorimpl(0.0f);
            }
            Modifier m1102paddingqDBjuR0$default3 = PaddingKt.m1102paddingqDBjuR0$default(wrapContentHeight$default, f2, 0.0f, function26 == null ? f : C0723Dp.m7377constructorimpl(0.0f), 0.0f, 10, null);
            if (function3 != null) {
                composer2.startReplaceGroup(-2147031666);
                ComposerKt.sourceInformation(composer2, "748@39255L63");
                function3.invoke(LayoutIdKt.layoutId(Modifier.INSTANCE, TextFieldImplKt.PlaceholderId).then(m1102paddingqDBjuR0$default3), composer2, Integer.valueOf((i6 >> 3) & 112));
                composer2.endReplaceGroup();
            } else {
                composer2.startReplaceGroup(-2146940371);
                composer2.endReplaceGroup();
            }
            Modifier then = LayoutIdKt.layoutId(Modifier.INSTANCE, TextFieldImplKt.TextFieldId).then(m1102paddingqDBjuR0$default3);
            ComposerKt.sourceInformationMarkerStart(composer2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy maybeCachedBoxMeasurePolicy5 = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), true);
            ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash7 = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
            CompositionLocalMap currentCompositionLocalMap6 = composer2.getCurrentCompositionLocalMap();
            Modifier materializeModifier6 = ComposedModifierKt.materializeModifier(composer2, then);
            Function0<ComposeUiNode> constructor6 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composer2.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composer2.startReusableNode();
            if (composer2.getInserting()) {
                composer2.createNode(constructor6);
            } else {
                composer2.useNode();
            }
            Composer m4230constructorimpl7 = Updater.m4230constructorimpl(composer2);
            Updater.m4237setimpl(m4230constructorimpl7, maybeCachedBoxMeasurePolicy5, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m4237setimpl(m4230constructorimpl7, currentCompositionLocalMap6, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash6 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (m4230constructorimpl7.getInserting() || !Intrinsics.areEqual(m4230constructorimpl7.rememberedValue(), Integer.valueOf(currentCompositeKeyHash7))) {
                m4230constructorimpl7.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash7));
                m4230constructorimpl7.apply(Integer.valueOf(currentCompositeKeyHash7), setCompositeKeyHash6);
            }
            Updater.m4237setimpl(m4230constructorimpl7, materializeModifier6, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            BoxScopeInstance boxScopeInstance5 = BoxScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composer2, -332553027, "C755@39508L11:OutlinedTextField.kt#uh7d8r");
            function2.invoke(composer2, Integer.valueOf((i6 >> 3) & 14));
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            textFieldLabelPosition2 = textFieldLabelPosition;
            if (textFieldLabelPosition2 instanceof TextFieldLabelPosition.Above) {
                companion = PaddingKt.m1102paddingqDBjuR0$default(Modifier.INSTANCE, TextFieldImplKt.getAboveLabelHorizontalPadding(), 0.0f, TextFieldImplKt.getAboveLabelHorizontalPadding(), TextFieldImplKt.getAboveLabelBottomPadding(), 2, null);
            } else {
                companion = Modifier.INSTANCE;
            }
            if (function22 != null) {
                composer2.startReplaceGroup(-2146287790);
                ComposerKt.sourceInformation(composer2, "771@40053L123,770@39995L379");
                Modifier.Companion companion2 = Modifier.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(composer2, -2147442928, "CC(remember):OutlinedTextField.kt#9igjgp");
                if (i5 != 4) {
                    if ((i8 & 8) != 0) {
                        floatProducer2 = floatProducer;
                    } else {
                        floatProducer2 = floatProducer;
                    }
                    z2 = false;
                    rememberedValue = composer2.rememberedValue();
                    if (!z2 || rememberedValue == Composer.INSTANCE.getEmpty()) {
                        rememberedValue = new Function0() { // from class: androidx.compose.material3.OutlinedTextFieldKt$$ExternalSyntheticLambda4
                            @Override // kotlin.jvm.functions.Function0
                            public final Object invoke() {
                                C0723Dp m7375boximpl;
                                m7375boximpl = C0723Dp.m7375boximpl(DpKt.m7420lerpMdfbLM(TextFieldImplKt.getMinTextLineHeight(), TextFieldImplKt.getMinFocusedLabelLineHeight(), FloatProducer.this.invoke()));
                                return m7375boximpl;
                            }
                        };
                        composer2.updateRememberedValue(rememberedValue);
                    }
                    ComposerKt.sourceInformationMarkerEnd(composer2);
                    Modifier then2 = LayoutIdKt.layoutId(SizeKt.wrapContentHeight$default(TextFieldImplKt.textFieldLabelMinHeight(companion2, (Function0) rememberedValue), null, false, 3, null), TextFieldImplKt.LabelId).then(companion);
                    ComposerKt.sourceInformationMarkerStart(composer2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                    MeasurePolicy maybeCachedBoxMeasurePolicy6 = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), false);
                    ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                    currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                    CompositionLocalMap currentCompositionLocalMap7 = composer2.getCurrentCompositionLocalMap();
                    Modifier materializeModifier7 = ComposedModifierKt.materializeModifier(composer2, then2);
                    Function0<ComposeUiNode> constructor7 = ComposeUiNode.INSTANCE.getConstructor();
                    ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                    if (!(composer2.getApplier() instanceof Applier)) {
                        ComposablesKt.invalidApplier();
                    }
                    composer2.startReusableNode();
                    if (!composer2.getInserting()) {
                        composer2.createNode(constructor7);
                    } else {
                        composer2.useNode();
                    }
                    m4230constructorimpl = Updater.m4230constructorimpl(composer2);
                    Updater.m4237setimpl(m4230constructorimpl, maybeCachedBoxMeasurePolicy6, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                    Updater.m4237setimpl(m4230constructorimpl, currentCompositionLocalMap7, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                    Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash7 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                    if (!m4230constructorimpl.getInserting() || !Intrinsics.areEqual(m4230constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                        m4230constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                        m4230constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash7);
                    }
                    Updater.m4237setimpl(m4230constructorimpl, materializeModifier7, ComposeUiNode.INSTANCE.getSetModifier());
                    ComposerKt.sourceInformationMarkerStart(composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                    BoxScopeInstance boxScopeInstance6 = BoxScopeInstance.INSTANCE;
                    ComposerKt.sourceInformationMarkerStart(composer2, 1779720363, "C778@40349L7:OutlinedTextField.kt#uh7d8r");
                    function22.invoke(composer2, Integer.valueOf((i6 >> 9) & 14));
                    ComposerKt.sourceInformationMarkerEnd(composer2);
                    ComposerKt.sourceInformationMarkerEnd(composer2);
                    composer2.endNode();
                    ComposerKt.sourceInformationMarkerEnd(composer2);
                    ComposerKt.sourceInformationMarkerEnd(composer2);
                    ComposerKt.sourceInformationMarkerEnd(composer2);
                    composer2.endReplaceGroup();
                } else {
                    floatProducer2 = floatProducer;
                }
                z2 = true;
                rememberedValue = composer2.rememberedValue();
                if (!z2) {
                }
                rememberedValue = new Function0() { // from class: androidx.compose.material3.OutlinedTextFieldKt$$ExternalSyntheticLambda4
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        C0723Dp m7375boximpl;
                        m7375boximpl = C0723Dp.m7375boximpl(DpKt.m7420lerpMdfbLM(TextFieldImplKt.getMinTextLineHeight(), TextFieldImplKt.getMinFocusedLabelLineHeight(), FloatProducer.this.invoke()));
                        return m7375boximpl;
                    }
                };
                composer2.updateRememberedValue(rememberedValue);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                Modifier then22 = LayoutIdKt.layoutId(SizeKt.wrapContentHeight$default(TextFieldImplKt.textFieldLabelMinHeight(companion2, (Function0) rememberedValue), null, false, 3, null), TextFieldImplKt.LabelId).then(companion);
                ComposerKt.sourceInformationMarkerStart(composer2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                MeasurePolicy maybeCachedBoxMeasurePolicy62 = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), false);
                ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                CompositionLocalMap currentCompositionLocalMap72 = composer2.getCurrentCompositionLocalMap();
                Modifier materializeModifier72 = ComposedModifierKt.materializeModifier(composer2, then22);
                Function0<ComposeUiNode> constructor72 = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!(composer2.getApplier() instanceof Applier)) {
                }
                composer2.startReusableNode();
                if (!composer2.getInserting()) {
                }
                m4230constructorimpl = Updater.m4230constructorimpl(composer2);
                Updater.m4237setimpl(m4230constructorimpl, maybeCachedBoxMeasurePolicy62, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.m4237setimpl(m4230constructorimpl, currentCompositionLocalMap72, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash72 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (!m4230constructorimpl.getInserting()) {
                }
                m4230constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                m4230constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash72);
                Updater.m4237setimpl(m4230constructorimpl, materializeModifier72, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScopeInstance boxScopeInstance62 = BoxScopeInstance.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(composer2, 1779720363, "C778@40349L7:OutlinedTextField.kt#uh7d8r");
                function22.invoke(composer2, Integer.valueOf((i6 >> 9) & 14));
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                composer2.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                composer2.endReplaceGroup();
            } else {
                floatProducer2 = floatProducer;
                composer2.startReplaceGroup(-2145892819);
                composer2.endReplaceGroup();
            }
            if (function28 != null) {
                composer2.startReplaceGroup(-2145844304);
                ComposerKt.sourceInformation(composer2, "783@40444L317");
                Modifier padding = PaddingKt.padding(SizeKt.wrapContentHeight$default(SizeKt.m1133heightInVpY3zN4$default(LayoutIdKt.layoutId(Modifier.INSTANCE, TextFieldImplKt.SupportingId), TextFieldImplKt.getMinSupportingTextLineHeight(), 0.0f, 2, null), null, false, 3, null), TextFieldDefaults.m2898supportingTextPaddinga9UjIt4$material3$default(TextFieldDefaults.INSTANCE, 0.0f, 0.0f, 0.0f, 0.0f, 15, null));
                ComposerKt.sourceInformationMarkerStart(composer2, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                MeasurePolicy maybeCachedBoxMeasurePolicy7 = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), false);
                ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int currentCompositeKeyHash8 = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
                CompositionLocalMap currentCompositionLocalMap8 = composer2.getCurrentCompositionLocalMap();
                Modifier materializeModifier8 = ComposedModifierKt.materializeModifier(composer2, padding);
                Function0<ComposeUiNode> constructor8 = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composer2, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!(composer2.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composer2.startReusableNode();
                if (composer2.getInserting()) {
                    composer2.createNode(constructor8);
                } else {
                    composer2.useNode();
                }
                Composer m4230constructorimpl8 = Updater.m4230constructorimpl(composer2);
                Updater.m4237setimpl(m4230constructorimpl8, maybeCachedBoxMeasurePolicy7, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.m4237setimpl(m4230constructorimpl8, currentCompositionLocalMap8, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash8 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (m4230constructorimpl8.getInserting() || !Intrinsics.areEqual(m4230constructorimpl8.rememberedValue(), Integer.valueOf(currentCompositeKeyHash8))) {
                    m4230constructorimpl8.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash8));
                    m4230constructorimpl8.apply(Integer.valueOf(currentCompositeKeyHash8), setCompositeKeyHash8);
                }
                Updater.m4237setimpl(m4230constructorimpl8, materializeModifier8, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composer2, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScopeInstance boxScopeInstance7 = BoxScopeInstance.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(composer2, 2091826725, "C789@40731L12:OutlinedTextField.kt#uh7d8r");
                function29 = function28;
                function29.invoke(composer2, Integer.valueOf((i8 >> 9) & 14));
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                composer2.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                composer2.endReplaceGroup();
            } else {
                function29 = function28;
                composer2.startReplaceGroup(-2145508915);
                composer2.endReplaceGroup();
            }
            ComposerKt.sourceInformationMarkerEnd(composer2);
            composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup != null) {
            final FloatProducer floatProducer3 = floatProducer2;
            final TextFieldLabelPosition textFieldLabelPosition3 = textFieldLabelPosition2;
            final PaddingValues paddingValues3 = paddingValues2;
            final Function2<? super Composer, ? super Integer, Unit> function210 = function29;
            endRestartGroup.updateScope(new Function2() { // from class: androidx.compose.material3.OutlinedTextFieldKt$$ExternalSyntheticLambda5
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return OutlinedTextFieldKt.OutlinedTextFieldLayout$lambda$20(Modifier.this, function2, function3, function22, function23, function24, function25, function26, z, textFieldLabelPosition3, floatProducer3, function1, function27, function210, paddingValues3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    public static final Modifier outlineCutout(Modifier modifier, final Function0<Size> function0, final Alignment.Horizontal horizontal, final PaddingValues paddingValues) {
        return DrawModifierKt.drawWithContent(modifier, new Function1() { // from class: androidx.compose.material3.OutlinedTextFieldKt$$ExternalSyntheticLambda1
            @Override // kotlin.jvm.functions.Function1
            public final Object invoke(Object obj) {
                return OutlinedTextFieldKt.outlineCutout$lambda$22(Function0.this, paddingValues, horizontal, (ContentDrawScope) obj);
            }
        });
    }

    static final Unit outlineCutout$lambda$22(Function0 function0, PaddingValues paddingValues, Alignment.Horizontal horizontal, ContentDrawScope contentDrawScope) {
        long m4625unboximpl = ((Size) function0.invoke()).m4625unboximpl();
        float intBitsToFloat = Float.intBitsToFloat((int) (m4625unboximpl >> 32));
        if (intBitsToFloat > 0.0f) {
            float f = contentDrawScope.mo749toPx0680j_4(OutlinedTextFieldInnerPadding);
            float align = horizontal.align(MathKt.roundToInt(intBitsToFloat), MathKt.roundToInt((Float.intBitsToFloat((int) (contentDrawScope.mo5343getSizeNHjbRc() >> 32)) - r5) - contentDrawScope.mo749toPx0680j_4(paddingValues.mo1049calculateRightPaddingu2uoSUM(contentDrawScope.getLayoutDirection()))), contentDrawScope.getLayoutDirection()) + contentDrawScope.mo749toPx0680j_4(paddingValues.mo1048calculateLeftPaddingu2uoSUM(contentDrawScope.getLayoutDirection()));
            float f2 = intBitsToFloat / 2.0f;
            float f3 = align + f2;
            float coerceAtLeast = RangesKt.coerceAtLeast((f3 - f2) - f, 0.0f);
            float coerceAtMost = RangesKt.coerceAtMost(f3 + f2 + f, Float.intBitsToFloat((int) (contentDrawScope.mo5343getSizeNHjbRc() >> 32)));
            float intBitsToFloat2 = Float.intBitsToFloat((int) (m4625unboximpl & 4294967295L));
            float f4 = (-intBitsToFloat2) / 2.0f;
            float f5 = intBitsToFloat2 / 2.0f;
            int m4780getDifferencertfAjoo = ClipOp.INSTANCE.m4780getDifferencertfAjoo();
            DrawContext drawContext = contentDrawScope.getDrawContext();
            long mo5264getSizeNHjbRc = drawContext.mo5264getSizeNHjbRc();
            drawContext.getCanvas().save();
            try {
                drawContext.getTransform().mo5267clipRectN_I0leg(coerceAtLeast, f4, coerceAtMost, f5, m4780getDifferencertfAjoo);
                contentDrawScope.drawContent();
            } finally {
                drawContext.getCanvas().restore();
                drawContext.mo5265setSizeuvyYCjk(mo5264getSizeNHjbRc);
            }
        } else {
            contentDrawScope.drawContent();
        }
        return Unit.INSTANCE;
    }
}
