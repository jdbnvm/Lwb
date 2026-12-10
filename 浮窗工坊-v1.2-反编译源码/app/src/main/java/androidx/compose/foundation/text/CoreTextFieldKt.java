package androidx.compose.foundation.text;

import androidx.compose.foundation.gestures.Orientation;
import androidx.compose.foundation.gestures.TapGestureDetectorKt;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.relocation.BringIntoViewRequester;
import androidx.compose.foundation.relocation.BringIntoViewRequesterKt;
import androidx.compose.foundation.text.handwriting.StylusHandwritingKt;
import androidx.compose.foundation.text.input.internal.CoreTextFieldSemanticsModifier;
import androidx.compose.foundation.text.input.internal.LegacyAdaptingPlatformTextInputModifierNodeKt;
import androidx.compose.foundation.text.input.internal.LegacyPlatformTextInputServiceAdapter;
import androidx.compose.foundation.text.input.internal.LegacyPlatformTextInputServiceAdapter_androidKt;
import androidx.compose.foundation.text.selection.OffsetProvider;
import androidx.compose.foundation.text.selection.SelectionGesturesKt;
import androidx.compose.foundation.text.selection.SelectionHandleAnchor;
import androidx.compose.foundation.text.selection.SelectionHandleInfo;
import androidx.compose.foundation.text.selection.SelectionHandlesKt;
import androidx.compose.foundation.text.selection.SimpleLayoutKt;
import androidx.compose.foundation.text.selection.TextFieldSelectionManager;
import androidx.compose.foundation.text.selection.TextFieldSelectionManagerKt;
import androidx.compose.foundation.text.selection.TextFieldSelectionManager_androidKt;
import androidx.compose.foundation.text.selection.TextSelectionColors;
import androidx.compose.foundation.text.selection.TextSelectionColorsKt;
import androidx.compose.p000ui.Alignment;
import androidx.compose.p000ui.ComposedModifierKt;
import androidx.compose.p000ui.Modifier;
import androidx.compose.p000ui.draw.DrawModifierKt;
import androidx.compose.p000ui.focus.FocusManager;
import androidx.compose.p000ui.focus.FocusRequester;
import androidx.compose.p000ui.focus.FocusState;
import androidx.compose.p000ui.geometry.Offset;
import androidx.compose.p000ui.geometry.Rect;
import androidx.compose.p000ui.graphics.Brush;
import androidx.compose.p000ui.graphics.Color;
import androidx.compose.p000ui.graphics.SolidColor;
import androidx.compose.p000ui.graphics.drawscope.DrawScope;
import androidx.compose.p000ui.hapticfeedback.HapticFeedback;
import androidx.compose.p000ui.input.key.KeyEvent;
import androidx.compose.p000ui.input.key.KeyInputModifierKt;
import androidx.compose.p000ui.input.pointer.PointerIconKt;
import androidx.compose.p000ui.input.pointer.PointerInputEventHandler;
import androidx.compose.p000ui.input.pointer.PointerInputScope;
import androidx.compose.p000ui.input.pointer.SuspendingPointerInputFilterKt;
import androidx.compose.p000ui.layout.AlignmentLineKt;
import androidx.compose.p000ui.layout.IntrinsicMeasurable;
import androidx.compose.p000ui.layout.IntrinsicMeasureScope;
import androidx.compose.p000ui.layout.LayoutCoordinates;
import androidx.compose.p000ui.layout.Measurable;
import androidx.compose.p000ui.layout.MeasurePolicy;
import androidx.compose.p000ui.layout.MeasureResult;
import androidx.compose.p000ui.layout.MeasureScope;
import androidx.compose.p000ui.layout.OnGloballyPositionedModifierKt;
import androidx.compose.p000ui.layout.Placeable;
import androidx.compose.p000ui.node.ComposeUiNode;
import androidx.compose.p000ui.platform.Clipboard;
import androidx.compose.p000ui.platform.CompositionLocalsKt;
import androidx.compose.p000ui.platform.SoftwareKeyboardController;
import androidx.compose.p000ui.platform.TextToolbar;
import androidx.compose.p000ui.platform.WindowInfo;
import androidx.compose.p000ui.semantics.SemanticsModifierKt;
import androidx.compose.p000ui.semantics.SemanticsPropertyReceiver;
import androidx.compose.p000ui.text.AnnotatedString;
import androidx.compose.p000ui.text.TextLayoutResult;
import androidx.compose.p000ui.text.TextRange;
import androidx.compose.p000ui.text.TextStyle;
import androidx.compose.p000ui.text.font.FontFamily;
import androidx.compose.p000ui.text.input.ImeOptions;
import androidx.compose.p000ui.text.input.KeyboardType;
import androidx.compose.p000ui.text.input.OffsetMapping;
import androidx.compose.p000ui.text.input.PasswordVisualTransformation;
import androidx.compose.p000ui.text.input.TextFieldValue;
import androidx.compose.p000ui.text.input.TextInputService;
import androidx.compose.p000ui.text.input.TextInputSession;
import androidx.compose.p000ui.text.input.TransformedText;
import androidx.compose.p000ui.text.input.VisualTransformation;
import androidx.compose.p000ui.text.style.ResolvedTextDirection;
import androidx.compose.p000ui.unit.Density;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.DisposableEffectResult;
import androidx.compose.runtime.DisposableEffectScope;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.ProvidableCompositionLocal;
import androidx.compose.runtime.RecomposeScope;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.runtime.saveable.RememberSaveableKt;
import androidx.compose.runtime.saveable.Saver;
import androidx.compose.runtime.snapshots.Snapshot;
import androidx.core.view.accessibility.AccessibilityEventCompat;
import androidx.profileinstaller.ProfileVerifier;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import com.android.apksig.internal.apk.p006v4.V4Signature;
import com.reandroid.arsc.value.ResTableEntry;
import java.util.List;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Triple;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.MapsKt;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.CoroutineScopeKt;
import kotlinx.coroutines.CoroutineStart;

/* compiled from: CoreTextField.kt */
@Metadata(m216d1 = {"\u0000¢\u0001\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0000\n\u0002\u0010\b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\t\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0005\u001aú\u0001\u0010\u0000\u001a\u00020\u00012\u0006\u0010\u0002\u001a\u00020\u00032\u0012\u0010\u0004\u001a\u000e\u0012\u0004\u0012\u00020\u0003\u0012\u0004\u0012\u00020\u00010\u00052\b\b\u0002\u0010\u0006\u001a\u00020\u00072\b\b\u0002\u0010\b\u001a\u00020\t2\b\b\u0002\u0010\n\u001a\u00020\u000b2\u0014\b\u0002\u0010\f\u001a\u000e\u0012\u0004\u0012\u00020\r\u0012\u0004\u0012\u00020\u00010\u00052\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\b\b\u0002\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u00132\b\b\u0002\u0010\u0014\u001a\u00020\u00152\b\b\u0002\u0010\u0016\u001a\u00020\u00152\b\b\u0002\u0010\u0017\u001a\u00020\u00182\b\b\u0002\u0010\u0019\u001a\u00020\u001a2\b\b\u0002\u0010\u001b\u001a\u00020\u00132\b\b\u0002\u0010\u001c\u001a\u00020\u001323\b\u0002\u0010\u001d\u001a-\u0012\u001e\u0012\u001c\u0012\u0004\u0012\u00020\u00010\u001e¢\u0006\u0002\b\u001f¢\u0006\f\b \u0012\b\b!\u0012\u0004\b\b(\"\u0012\u0004\u0012\u00020\u00010\u0005¢\u0006\u0002\b\u001f2\n\b\u0002\u0010#\u001a\u0004\u0018\u00010$H\u0001¢\u0006\u0002\u0010%\u001a0\u0010&\u001a\u00020\u00012\u0006\u0010\u0006\u001a\u00020\u00072\u0006\u0010'\u001a\u00020(2\u0011\u0010)\u001a\r\u0012\u0004\u0012\u00020\u00010\u001e¢\u0006\u0002\b\u001fH\u0003¢\u0006\u0002\u0010*\u001a\u001d\u0010+\u001a\u00020\u00012\u0006\u0010'\u001a\u00020(2\u0006\u0010,\u001a\u00020\u0013H\u0003¢\u0006\u0002\u0010-\u001a\u0015\u0010.\u001a\u00020\u00012\u0006\u0010'\u001a\u00020(H\u0001¢\u0006\u0002\u0010/\u001a\u0010\u00100\u001a\u00020\u00012\u0006\u00101\u001a\u000202H\u0002\u001a \u00103\u001a\u00020\u00012\u0006\u00101\u001a\u0002022\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u00104\u001a\u000205H\u0002\u001a0\u00106\u001a\u00020\u00012\u0006\u00107\u001a\u0002082\u0006\u00101\u001a\u0002022\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010\u0017\u001a\u00020\u00182\u0006\u00104\u001a\u000205H\u0002\u001a \u00109\u001a\u00020\u00012\u0006\u00101\u001a\u0002022\u0006\u0010:\u001a\u00020;2\u0006\u0010<\u001a\u00020\u0013H\u0000\u001a2\u0010=\u001a\u00020\u0001*\u00020>2\u0006\u0010\u0002\u001a\u00020\u00032\u0006\u0010?\u001a\u00020@2\u0006\u0010A\u001a\u00020\r2\u0006\u00104\u001a\u000205H\u0080@¢\u0006\u0002\u0010B\u001a\u001c\u0010C\u001a\u00020\u0007*\u00020\u00072\u0006\u00101\u001a\u0002022\u0006\u0010'\u001a\u00020(H\u0002¨\u0006D²\u0006\n\u0010E\u001a\u00020\u0013X\u008a\u0084\u0002"}, m217d2 = {"CoreTextField", "", ResTableEntry.NAME_value, "Landroidx/compose/ui/text/input/TextFieldValue;", "onValueChange", "Lkotlin/Function1;", "modifier", "Landroidx/compose/ui/Modifier;", "textStyle", "Landroidx/compose/ui/text/TextStyle;", "visualTransformation", "Landroidx/compose/ui/text/input/VisualTransformation;", "onTextLayout", "Landroidx/compose/ui/text/TextLayoutResult;", "interactionSource", "Landroidx/compose/foundation/interaction/MutableInteractionSource;", "cursorBrush", "Landroidx/compose/ui/graphics/Brush;", "softWrap", "", "maxLines", "", "minLines", "imeOptions", "Landroidx/compose/ui/text/input/ImeOptions;", "keyboardActions", "Landroidx/compose/foundation/text/KeyboardActions;", "enabled", "readOnly", "decorationBox", "Lkotlin/Function0;", "Landroidx/compose/runtime/Composable;", "Lkotlin/ParameterName;", "name", "innerTextField", "textScrollerPosition", "Landroidx/compose/foundation/text/TextFieldScrollerPosition;", "(Landroidx/compose/ui/text/input/TextFieldValue;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/ui/text/input/VisualTransformation;Lkotlin/jvm/functions/Function1;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/ui/graphics/Brush;ZIILandroidx/compose/ui/text/input/ImeOptions;Landroidx/compose/foundation/text/KeyboardActions;ZZLkotlin/jvm/functions/Function3;Landroidx/compose/foundation/text/TextFieldScrollerPosition;Landroidx/compose/runtime/Composer;III)V", "CoreTextFieldRootBox", "manager", "Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;", "content", "(Landroidx/compose/ui/Modifier;Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;Lkotlin/jvm/functions/Function2;Landroidx/compose/runtime/Composer;I)V", "SelectionToolbarAndHandles", "show", "(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;ZLandroidx/compose/runtime/Composer;I)V", "TextFieldCursorHandle", "(Landroidx/compose/foundation/text/selection/TextFieldSelectionManager;Landroidx/compose/runtime/Composer;I)V", "endInputSession", "state", "Landroidx/compose/foundation/text/LegacyTextFieldState;", "notifyFocusedRect", "offsetMapping", "Landroidx/compose/ui/text/input/OffsetMapping;", "startInputSession", "textInputService", "Landroidx/compose/ui/text/input/TextInputService;", "tapToFocus", "focusRequester", "Landroidx/compose/ui/focus/FocusRequester;", "allowKeyboard", "bringSelectionEndIntoView", "Landroidx/compose/foundation/relocation/BringIntoViewRequester;", "textDelegate", "Landroidx/compose/foundation/text/TextDelegate;", "textLayoutResult", "(Landroidx/compose/foundation/relocation/BringIntoViewRequester;Landroidx/compose/ui/text/input/TextFieldValue;Landroidx/compose/foundation/text/TextDelegate;Landroidx/compose/ui/text/TextLayoutResult;Landroidx/compose/ui/text/input/OffsetMapping;Lkotlin/coroutines/Continuation;)Ljava/lang/Object;", "previewKeyEventToDeselectOnBack", "foundation_release", "writeable"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class CoreTextFieldKt {
    /* JADX WARN: Code restructure failed: missing block: B:110:0x0441, code lost:
    
        if (r0 == androidx.compose.runtime.Composer.INSTANCE.getEmpty()) goto L262;
     */
    /* JADX WARN: Code restructure failed: missing block: B:229:0x09c3, code lost:
    
        if (r3 == androidx.compose.runtime.Composer.INSTANCE.getEmpty()) goto L417;
     */
    /* JADX WARN: Code restructure failed: missing block: B:253:0x0aaf, code lost:
    
        if (r10 == androidx.compose.runtime.Composer.INSTANCE.getEmpty()) goto L451;
     */
    /* JADX WARN: Removed duplicated region for block: B:13:0x0068  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x0085  */
    /* JADX WARN: Removed duplicated region for block: B:181:0x07c9  */
    /* JADX WARN: Removed duplicated region for block: B:186:0x0818  */
    /* JADX WARN: Removed duplicated region for block: B:190:0x0842  */
    /* JADX WARN: Removed duplicated region for block: B:193:0x084a  */
    /* JADX WARN: Removed duplicated region for block: B:196:0x085e  */
    /* JADX WARN: Removed duplicated region for block: B:201:0x08c1  */
    /* JADX WARN: Removed duplicated region for block: B:204:0x08d0  */
    /* JADX WARN: Removed duplicated region for block: B:209:0x0905  */
    /* JADX WARN: Removed duplicated region for block: B:20:0x00a1  */
    /* JADX WARN: Removed duplicated region for block: B:212:0x0918  */
    /* JADX WARN: Removed duplicated region for block: B:215:0x0927  */
    /* JADX WARN: Removed duplicated region for block: B:220:0x0976 A[ADDED_TO_REGION] */
    /* JADX WARN: Removed duplicated region for block: B:228:0x09bb  */
    /* JADX WARN: Removed duplicated region for block: B:232:0x09ee  */
    /* JADX WARN: Removed duplicated region for block: B:235:0x09f6  */
    /* JADX WARN: Removed duplicated region for block: B:23:0x00bf  */
    /* JADX WARN: Removed duplicated region for block: B:240:0x0a0a  */
    /* JADX WARN: Removed duplicated region for block: B:244:0x0a39  */
    /* JADX WARN: Removed duplicated region for block: B:247:0x0a6e  */
    /* JADX WARN: Removed duplicated region for block: B:252:0x0aa7  */
    /* JADX WARN: Removed duplicated region for block: B:256:0x0afb  */
    /* JADX WARN: Removed duplicated region for block: B:260:0x0b54  */
    /* JADX WARN: Removed duplicated region for block: B:268:0x0b6b  */
    /* JADX WARN: Removed duplicated region for block: B:26:0x00dd  */
    /* JADX WARN: Removed duplicated region for block: B:271:0x0bc3  */
    /* JADX WARN: Removed duplicated region for block: B:275:0x0c0b  */
    /* JADX WARN: Removed duplicated region for block: B:277:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:278:0x0b74  */
    /* JADX WARN: Removed duplicated region for block: B:282:0x0ab2  */
    /* JADX WARN: Removed duplicated region for block: B:284:0x0a3c  */
    /* JADX WARN: Removed duplicated region for block: B:289:0x09f0  */
    /* JADX WARN: Removed duplicated region for block: B:291:0x09c6  */
    /* JADX WARN: Removed duplicated region for block: B:294:0x091a  */
    /* JADX WARN: Removed duplicated region for block: B:295:0x0907  */
    /* JADX WARN: Removed duplicated region for block: B:297:0x08c3  */
    /* JADX WARN: Removed duplicated region for block: B:299:0x084c  */
    /* JADX WARN: Removed duplicated region for block: B:29:0x00fb  */
    /* JADX WARN: Removed duplicated region for block: B:300:0x0844  */
    /* JADX WARN: Removed duplicated region for block: B:305:0x07c1  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x011c  */
    /* JADX WARN: Removed duplicated region for block: B:372:0x0be6  */
    /* JADX WARN: Removed duplicated region for block: B:376:0x01c1  */
    /* JADX WARN: Removed duplicated region for block: B:37:0x013b  */
    /* JADX WARN: Removed duplicated region for block: B:383:0x019f  */
    /* JADX WARN: Removed duplicated region for block: B:390:0x017c  */
    /* JADX WARN: Removed duplicated region for block: B:398:0x0142  */
    /* JADX WARN: Removed duplicated region for block: B:406:0x011f  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x0160  */
    /* JADX WARN: Removed duplicated region for block: B:413:0x00fe  */
    /* JADX WARN: Removed duplicated region for block: B:420:0x00e2  */
    /* JADX WARN: Removed duplicated region for block: B:427:0x00c4  */
    /* JADX WARN: Removed duplicated region for block: B:434:0x00a6  */
    /* JADX WARN: Removed duplicated region for block: B:441:0x0088  */
    /* JADX WARN: Removed duplicated region for block: B:448:0x006b  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x0179  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x019c  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x01bc  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x01dd  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x01f6  */
    /* JADX WARN: Removed duplicated region for block: B:74:0x0215  */
    /* JADX WARN: Removed duplicated region for block: B:79:0x022a  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void CoreTextField(final TextFieldValue textFieldValue, final Function1<? super TextFieldValue, Unit> function1, Modifier modifier, TextStyle textStyle, VisualTransformation visualTransformation, Function1<? super TextLayoutResult, Unit> function12, MutableInteractionSource mutableInteractionSource, Brush brush, boolean z, int i, int i2, ImeOptions imeOptions, KeyboardActions keyboardActions, boolean z2, boolean z3, Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit> function3, TextFieldScrollerPosition textFieldScrollerPosition, Composer composer, final int i3, final int i4, final int i5) {
        int i6;
        Modifier modifier2;
        int i7;
        TextStyle textStyle2;
        int i8;
        int i9;
        CoreTextFieldKt$CoreTextField$1 coreTextFieldKt$CoreTextField$1;
        int i10;
        MutableInteractionSource mutableInteractionSource2;
        int i11;
        SolidColor solidColor;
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
        final int i28;
        final KeyboardActions keyboardActions2;
        final boolean z4;
        final Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit> function32;
        final TextFieldScrollerPosition textFieldScrollerPosition2;
        Composer composer2;
        final Brush brush2;
        final MutableInteractionSource mutableInteractionSource3;
        final Function1<? super TextLayoutResult, Unit> function13;
        final TextStyle textStyle3;
        final Modifier modifier3;
        final VisualTransformation visualTransformation2;
        final boolean z5;
        final int i29;
        final ImeOptions imeOptions2;
        final boolean z6;
        ScopeUpdateScope endRestartGroup;
        MutableInteractionSource mutableInteractionSource4;
        ImeOptions imeOptions3;
        KeyboardActions keyboardActions3;
        Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit> m1418getLambda1$foundation_release;
        TextFieldScrollerPosition textFieldScrollerPosition3;
        boolean z7;
        boolean z8;
        int i30;
        final Function1<? super TextLayoutResult, Unit> function14;
        boolean z9;
        VisualTransformation visualTransformation3;
        Modifier modifier4;
        ImeOptions imeOptions4;
        int i31;
        int i32;
        Brush brush3;
        MutableInteractionSource mutableInteractionSource5;
        LegacyPlatformTextInputServiceAdapter legacyPlatformTextInputServiceAdapter;
        TextFieldScrollerPosition textFieldScrollerPosition4;
        WindowInfo windowInfo;
        int i33;
        TransformedText transformedText;
        Object obj;
        AnnotatedString annotatedString;
        TextStyle textStyle4;
        boolean z10;
        FontFamily.Resolver resolver;
        FocusManager focusManager;
        final LegacyTextFieldState legacyTextFieldState;
        boolean z11;
        boolean changedInstance;
        final LegacyTextFieldState legacyTextFieldState2;
        boolean z12;
        TextInputService textInputService;
        ImeOptions imeOptions5;
        final TextFieldSelectionManager textFieldSelectionManager;
        BringIntoViewRequester bringIntoViewRequester;
        VisualTransformation visualTransformation4;
        String str;
        boolean z13;
        Object obj2;
        ImeOptions imeOptions6;
        boolean z14;
        boolean z15;
        State state;
        final TextInputService textInputService2;
        ImeOptions imeOptions7;
        CoreTextFieldKt$CoreTextField$2$1 coreTextFieldKt$CoreTextField$2$1;
        final ImeOptions imeOptions8;
        boolean changedInstance2;
        Object rememberedValue;
        boolean changedInstance3;
        FocusRequester focusRequester;
        boolean z16;
        Object obj3;
        final boolean z17;
        boolean changedInstance4;
        final TextFieldValue textFieldValue2;
        Object obj4;
        final WindowInfo windowInfo2;
        boolean changedInstance5;
        Object rememberedValue2;
        boolean z18;
        WindowInfo windowInfo3;
        final LegacyTextFieldState legacyTextFieldState3;
        boolean changedInstance6;
        Modifier modifier5;
        boolean changedInstance7;
        Object rememberedValue3;
        boolean changed;
        OffsetMapping offsetMapping;
        boolean changedInstance8;
        Object rememberedValue4;
        final boolean z19;
        Modifier.Companion companion;
        String str2;
        Composer startRestartGroup = composer.startRestartGroup(-244533042);
        ComposerKt.sourceInformation(startRestartGroup, "C(CoreTextField)P(15,10,8,14,16,9,4!1,12,6,7,3,5,2,11)205@11555L29,206@11625L58,207@11729L72,212@11859L7,213@11920L7,214@11988L7,215@12053L7,216@12098L7,217@12167L7,238@13009L277,250@13591L21,252@13637L451,281@14487L26,284@14580L24,285@14638L37,287@14695L51,293@14984L7,295@15079L7,296@15136L7,307@15466L1513,342@17086L42,343@17154L970,343@17133L991,369@18194L28,370@18290L991,399@19571L576,417@20218L1605,470@22434L48,470@22408L74,472@22517L502,472@22488L531,504@23693L987,521@24743L7,523@24812L151,554@26109L5402,554@26056L5455:CoreTextField.kt#423gt5");
        if ((i5 & 1) != 0) {
            i6 = i3 | 6;
        } else if ((i3 & 6) == 0) {
            i6 = (startRestartGroup.changed(textFieldValue) ? 4 : 2) | i3;
        } else {
            i6 = i3;
        }
        if ((i5 & 2) != 0) {
            i6 |= 48;
        } else if ((i3 & 48) == 0) {
            i6 |= startRestartGroup.changedInstance(function1) ? 32 : 16;
        }
        int i34 = i5 & 4;
        if (i34 != 0) {
            i6 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        } else if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            modifier2 = modifier;
            i6 |= startRestartGroup.changed(modifier2) ? 256 : 128;
            i7 = i5 & 8;
            if (i7 == 0) {
                i6 |= 3072;
            } else if ((i3 & 3072) == 0) {
                textStyle2 = textStyle;
                i6 |= startRestartGroup.changed(textStyle2) ? 2048 : 1024;
                i8 = i5 & 16;
                if (i8 != 0) {
                    i6 |= 24576;
                } else if ((i3 & 24576) == 0) {
                    i6 |= startRestartGroup.changed(visualTransformation) ? 16384 : 8192;
                }
                i9 = i5 & 32;
                int i35 = ProfileVerifier.CompilationStatus.f197xf2722a21;
                if (i9 != 0) {
                    i6 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                    coreTextFieldKt$CoreTextField$1 = function12;
                } else {
                    coreTextFieldKt$CoreTextField$1 = function12;
                    if ((i3 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                        i6 |= startRestartGroup.changedInstance(coreTextFieldKt$CoreTextField$1) ? 131072 : 65536;
                    }
                }
                i10 = i5 & 64;
                if (i10 != 0) {
                    i6 |= 1572864;
                    mutableInteractionSource2 = mutableInteractionSource;
                } else {
                    mutableInteractionSource2 = mutableInteractionSource;
                    if ((i3 & 1572864) == 0) {
                        i6 |= startRestartGroup.changed(mutableInteractionSource2) ? 1048576 : 524288;
                    }
                }
                i11 = i5 & 128;
                if (i11 != 0) {
                    i6 |= 12582912;
                    solidColor = brush;
                } else {
                    solidColor = brush;
                    if ((i3 & 12582912) == 0) {
                        i6 |= startRestartGroup.changed(solidColor) ? 8388608 : 4194304;
                    }
                }
                i12 = i5 & 256;
                if (i12 != 0) {
                    i6 |= 100663296;
                } else if ((i3 & 100663296) == 0) {
                    i13 = i12;
                    i6 |= startRestartGroup.changed(z) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                    i14 = i5 & 512;
                    if (i14 == 0) {
                        i6 |= 805306368;
                    } else if ((i3 & 805306368) == 0) {
                        i15 = i14;
                        i6 |= startRestartGroup.changed(i) ? 536870912 : 268435456;
                        i16 = i5 & 1024;
                        if (i16 != 0) {
                            i18 = i4 | 6;
                            i17 = i16;
                        } else if ((i4 & 6) == 0) {
                            i17 = i16;
                            i18 = i4 | (startRestartGroup.changed(i2) ? 4 : 2);
                        } else {
                            i17 = i16;
                            i18 = i4;
                        }
                        if ((i4 & 48) == 0) {
                            i18 |= ((i5 & 2048) == 0 && startRestartGroup.changed(imeOptions)) ? 32 : 16;
                        }
                        int i36 = i18;
                        i19 = i5 & 4096;
                        if (i19 != 0) {
                            i20 = i36 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                        } else if ((i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                            i20 = i36 | (startRestartGroup.changed(keyboardActions) ? 256 : 128);
                        } else {
                            i20 = i36;
                        }
                        i21 = i5 & 8192;
                        if (i21 != 0) {
                            i22 = i20 | 3072;
                        } else {
                            int i37 = i20;
                            if ((i4 & 3072) == 0) {
                                i22 = i37 | (startRestartGroup.changed(z2) ? 2048 : 1024);
                            } else {
                                i22 = i37;
                            }
                        }
                        i23 = i5 & 16384;
                        if (i23 != 0) {
                            i24 = i22 | 24576;
                        } else {
                            i24 = i22;
                            if ((i4 & 24576) == 0) {
                                i24 |= startRestartGroup.changed(z3) ? 16384 : 8192;
                            }
                        }
                        i25 = i5 & 32768;
                        if (i25 == 0) {
                            if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                i35 = startRestartGroup.changedInstance(function3) ? 131072 : 65536;
                            }
                            i26 = i5 & 65536;
                            if (i26 == 0) {
                                i27 = (i4 & 1572864) == 0 ? startRestartGroup.changed(textFieldScrollerPosition) ? 1048576 : 524288 : 1572864;
                                if (startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (i24 & 599187) != 599186, i6 & 1)) {
                                    startRestartGroup.startDefaults();
                                    ComposerKt.sourceInformation(startRestartGroup, "");
                                    if ((i3 & 1) == 0 || startRestartGroup.getDefaultsInvalid()) {
                                        if (i34 != 0) {
                                            modifier2 = Modifier.INSTANCE;
                                        }
                                        if (i7 != 0) {
                                            textStyle2 = TextStyle.INSTANCE.getDefault();
                                        }
                                        VisualTransformation none = i8 != 0 ? VisualTransformation.INSTANCE.getNone() : visualTransformation;
                                        if (i9 != 0) {
                                            coreTextFieldKt$CoreTextField$1 = new Function1<TextLayoutResult, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$1
                                                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                public final void invoke2(TextLayoutResult textLayoutResult) {
                                                }

                                                @Override // kotlin.jvm.functions.Function1
                                                public /* bridge */ /* synthetic */ Unit invoke(TextLayoutResult textLayoutResult) {
                                                    invoke2(textLayoutResult);
                                                    return Unit.INSTANCE;
                                                }
                                            };
                                        }
                                        if (i10 != 0) {
                                            mutableInteractionSource2 = null;
                                        }
                                        if (i11 != 0) {
                                            mutableInteractionSource4 = mutableInteractionSource2;
                                            solidColor = new SolidColor(Color.INSTANCE.m4828getUnspecified0d7_KjU(), null);
                                        } else {
                                            mutableInteractionSource4 = mutableInteractionSource2;
                                        }
                                        boolean z20 = i13 != 0 ? true : z;
                                        int i38 = i15 != 0 ? Integer.MAX_VALUE : i;
                                        int i39 = i17 != 0 ? 1 : i2;
                                        if ((i5 & 2048) != 0) {
                                            imeOptions3 = ImeOptions.INSTANCE.getDefault();
                                            i24 &= -113;
                                        } else {
                                            imeOptions3 = imeOptions;
                                        }
                                        keyboardActions3 = i19 != 0 ? KeyboardActions.INSTANCE.getDefault() : keyboardActions;
                                        boolean z21 = i21 != 0 ? true : z2;
                                        boolean z22 = i23 != 0 ? false : z3;
                                        m1418getLambda1$foundation_release = i25 != 0 ? ComposableSingletons$CoreTextFieldKt.INSTANCE.m1418getLambda1$foundation_release() : function3;
                                        textFieldScrollerPosition3 = i26 != 0 ? null : textFieldScrollerPosition;
                                        z7 = z21;
                                        z8 = z22;
                                        i30 = i24;
                                        function14 = coreTextFieldKt$CoreTextField$1;
                                        z9 = z20;
                                        visualTransformation3 = none;
                                        modifier4 = modifier2;
                                        imeOptions4 = imeOptions3;
                                        i31 = i39;
                                        i32 = i38;
                                        brush3 = solidColor;
                                        mutableInteractionSource5 = mutableInteractionSource4;
                                    } else {
                                        startRestartGroup.skipToGroupEnd();
                                        if ((i5 & 2048) != 0) {
                                            i24 &= -113;
                                        }
                                        MutableInteractionSource mutableInteractionSource6 = mutableInteractionSource2;
                                        brush3 = solidColor;
                                        mutableInteractionSource5 = mutableInteractionSource6;
                                        visualTransformation3 = visualTransformation;
                                        i32 = i;
                                        i31 = i2;
                                        keyboardActions3 = keyboardActions;
                                        z7 = z2;
                                        z8 = z3;
                                        m1418getLambda1$foundation_release = function3;
                                        textFieldScrollerPosition3 = textFieldScrollerPosition;
                                        function14 = coreTextFieldKt$CoreTextField$1;
                                        modifier4 = modifier2;
                                        i30 = i24;
                                        z9 = z;
                                        imeOptions4 = imeOptions;
                                    }
                                    startRestartGroup.endDefaults();
                                    if (ComposerKt.isTraceInProgress()) {
                                        ComposerKt.traceEventStart(-244533042, i6, i30, "androidx.compose.foundation.text.CoreTextField (CoreTextField.kt:204)");
                                    }
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705381372, "CC(remember):CoreTextField.kt#9igjgp");
                                    Object rememberedValue5 = startRestartGroup.rememberedValue();
                                    int i40 = i6;
                                    if (rememberedValue5 == Composer.INSTANCE.getEmpty()) {
                                        rememberedValue5 = new FocusRequester();
                                        startRestartGroup.updateRememberedValue(rememberedValue5);
                                    }
                                    final FocusRequester focusRequester2 = (FocusRequester) rememberedValue5;
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705379103, "CC(remember):CoreTextField.kt#9igjgp");
                                    Object rememberedValue6 = startRestartGroup.rememberedValue();
                                    Brush brush4 = brush3;
                                    if (rememberedValue6 == Composer.INSTANCE.getEmpty()) {
                                        rememberedValue6 = LegacyPlatformTextInputServiceAdapter_androidKt.createLegacyPlatformTextInputServiceAdapter();
                                        startRestartGroup.updateRememberedValue(rememberedValue6);
                                    }
                                    LegacyPlatformTextInputServiceAdapter legacyPlatformTextInputServiceAdapter2 = (LegacyPlatformTextInputServiceAdapter) rememberedValue6;
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705375761, "CC(remember):CoreTextField.kt#9igjgp");
                                    Object rememberedValue7 = startRestartGroup.rememberedValue();
                                    boolean z23 = z9;
                                    if (rememberedValue7 == Composer.INSTANCE.getEmpty()) {
                                        rememberedValue7 = new TextInputService(legacyPlatformTextInputServiceAdapter2);
                                        startRestartGroup.updateRememberedValue(rememberedValue7);
                                    }
                                    final TextInputService textInputService3 = (TextInputService) rememberedValue7;
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    ProvidableCompositionLocal<Density> localDensity = CompositionLocalsKt.getLocalDensity();
                                    TextStyle textStyle5 = textStyle2;
                                    final int i41 = i31;
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                    Object consume = startRestartGroup.consume(localDensity);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    Density density = (Density) consume;
                                    ProvidableCompositionLocal<FontFamily.Resolver> localFontFamilyResolver = CompositionLocalsKt.getLocalFontFamilyResolver();
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                    Object consume2 = startRestartGroup.consume(localFontFamilyResolver);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    FontFamily.Resolver resolver2 = (FontFamily.Resolver) consume2;
                                    ProvidableCompositionLocal<TextSelectionColors> localTextSelectionColors = TextSelectionColorsKt.getLocalTextSelectionColors();
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                    Object consume3 = startRestartGroup.consume(localTextSelectionColors);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    long backgroundColor = ((TextSelectionColors) consume3).getBackgroundColor();
                                    ProvidableCompositionLocal<FocusManager> localFocusManager = CompositionLocalsKt.getLocalFocusManager();
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                    Object consume4 = startRestartGroup.consume(localFocusManager);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    FocusManager focusManager2 = (FocusManager) consume4;
                                    ProvidableCompositionLocal<WindowInfo> localWindowInfo = CompositionLocalsKt.getLocalWindowInfo();
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                    Object consume5 = startRestartGroup.consume(localWindowInfo);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    WindowInfo windowInfo4 = (WindowInfo) consume5;
                                    KeyboardActions keyboardActions4 = keyboardActions3;
                                    ProvidableCompositionLocal<SoftwareKeyboardController> localSoftwareKeyboardController = CompositionLocalsKt.getLocalSoftwareKeyboardController();
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                    Object consume6 = startRestartGroup.consume(localSoftwareKeyboardController);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    SoftwareKeyboardController softwareKeyboardController = (SoftwareKeyboardController) consume6;
                                    final Orientation orientation = (i32 == 1 && !z23 && imeOptions4.getSingleLine()) ? Orientation.Horizontal : Orientation.Vertical;
                                    Modifier modifier6 = modifier4;
                                    if (textFieldScrollerPosition3 != null) {
                                        legacyPlatformTextInputServiceAdapter = legacyPlatformTextInputServiceAdapter2;
                                        startRestartGroup.startReplaceGroup(-1705354472);
                                        startRestartGroup.endReplaceGroup();
                                        textFieldScrollerPosition4 = textFieldScrollerPosition3;
                                    } else {
                                        startRestartGroup.startReplaceGroup(-1705353356);
                                        ComposerKt.sourceInformation(startRestartGroup, "224@12498L70,224@12427L141");
                                        Object[] objArr = {orientation};
                                        Saver<TextFieldScrollerPosition, Object> saver = TextFieldScrollerPosition.INSTANCE.getSaver();
                                        ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705351155, "CC(remember):CoreTextField.kt#9igjgp");
                                        boolean changed2 = startRestartGroup.changed(orientation);
                                        Object rememberedValue8 = startRestartGroup.rememberedValue();
                                        if (changed2) {
                                            legacyPlatformTextInputServiceAdapter = legacyPlatformTextInputServiceAdapter2;
                                        } else {
                                            legacyPlatformTextInputServiceAdapter = legacyPlatformTextInputServiceAdapter2;
                                        }
                                        rememberedValue8 = (Function0) new Function0<TextFieldScrollerPosition>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$scrollerPosition$1$1
                                            {
                                                super(0);
                                            }

                                            /* JADX WARN: Can't rename method to resolve collision */
                                            @Override // kotlin.jvm.functions.Function0
                                            public final TextFieldScrollerPosition invoke() {
                                                return new TextFieldScrollerPosition(Orientation.this, 0.0f, 2, null);
                                            }
                                        };
                                        startRestartGroup.updateRememberedValue(rememberedValue8);
                                        ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                        textFieldScrollerPosition4 = (TextFieldScrollerPosition) RememberSaveableKt.m4346rememberSaveable(objArr, (Saver) saver, (String) null, (Function0) rememberedValue8, startRestartGroup, 0, 4);
                                        startRestartGroup.endReplaceGroup();
                                    }
                                    if (textFieldScrollerPosition4.getOrientation() != orientation) {
                                        if (orientation == Orientation.Vertical) {
                                            str2 = "only single-line, non-wrap text fields can scroll horizontally";
                                        } else {
                                            str2 = "single-line, non-wrap text fields can only scroll horizontally";
                                        }
                                        throw new IllegalArgumentException("Mismatching scroller orientation; ".concat(str2));
                                    }
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705334596, "CC(remember):CoreTextField.kt#9igjgp");
                                    int i42 = i40 & 14;
                                    int i43 = i40 & 57344;
                                    final TextFieldScrollerPosition textFieldScrollerPosition5 = textFieldScrollerPosition4;
                                    boolean z24 = (i42 == 4) | (i43 == 16384);
                                    Object rememberedValue9 = startRestartGroup.rememberedValue();
                                    if (z24 || rememberedValue9 == Composer.INSTANCE.getEmpty()) {
                                        TransformedText filterWithValidation = ValidatingOffsetMappingKt.filterWithValidation(visualTransformation3, textFieldValue.getAnnotatedString());
                                        TextRange composition = textFieldValue.getComposition();
                                        if (composition != null) {
                                            i33 = i32;
                                            windowInfo = windowInfo4;
                                            TransformedText m1512applyCompositionDecoration72CqOWE = TextFieldDelegate.INSTANCE.m1512applyCompositionDecoration72CqOWE(composition.getPackedValue(), filterWithValidation);
                                            transformedText = filterWithValidation;
                                            if (m1512applyCompositionDecoration72CqOWE != null) {
                                                transformedText = m1512applyCompositionDecoration72CqOWE;
                                            }
                                        } else {
                                            windowInfo = windowInfo4;
                                            i33 = i32;
                                            transformedText = filterWithValidation;
                                        }
                                        startRestartGroup.updateRememberedValue(transformedText);
                                        obj = transformedText;
                                    } else {
                                        windowInfo = windowInfo4;
                                        i33 = i32;
                                        obj = rememberedValue9;
                                    }
                                    TransformedText transformedText2 = (TransformedText) obj;
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    AnnotatedString text = transformedText2.getText();
                                    final OffsetMapping offsetMapping2 = transformedText2.getOffsetMapping();
                                    RecomposeScope currentRecomposeScope = ComposablesKt.getCurrentRecomposeScope(startRestartGroup, 0);
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705314326, "CC(remember):CoreTextField.kt#9igjgp");
                                    boolean changed3 = startRestartGroup.changed(softwareKeyboardController);
                                    Object rememberedValue10 = startRestartGroup.rememberedValue();
                                    if (changed3 || rememberedValue10 == Composer.INSTANCE.getEmpty()) {
                                        TextDelegate textDelegate = new TextDelegate(text, textStyle5, 0, 0, z23, 0, density, resolver2, null, 300, null);
                                        annotatedString = text;
                                        textStyle4 = textStyle5;
                                        z10 = z23;
                                        density = density;
                                        resolver = resolver2;
                                        rememberedValue10 = new LegacyTextFieldState(textDelegate, currentRecomposeScope, softwareKeyboardController);
                                        startRestartGroup.updateRememberedValue(rememberedValue10);
                                    } else {
                                        annotatedString = text;
                                        z10 = z23;
                                        textStyle4 = textStyle5;
                                        resolver = resolver2;
                                    }
                                    LegacyTextFieldState legacyTextFieldState4 = (LegacyTextFieldState) rememberedValue10;
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    final Density density2 = density;
                                    legacyTextFieldState4.m1449updatefnh65Uc(textFieldValue.getAnnotatedString(), annotatedString, textStyle4, z10, density2, resolver, function1, keyboardActions4, focusManager2, backgroundColor);
                                    legacyTextFieldState4.getProcessor().reset(textFieldValue, legacyTextFieldState4.getInputSession());
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705287551, "CC(remember):CoreTextField.kt#9igjgp");
                                    Object rememberedValue11 = startRestartGroup.rememberedValue();
                                    if (rememberedValue11 == Composer.INSTANCE.getEmpty()) {
                                        focusManager = focusManager2;
                                        rememberedValue11 = new UndoManager(0, 1, null);
                                        startRestartGroup.updateRememberedValue(rememberedValue11);
                                    } else {
                                        focusManager = focusManager2;
                                    }
                                    UndoManager undoManager = (UndoManager) rememberedValue11;
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    UndoManager.snapshotIfNeeded$default(undoManager, textFieldValue, 0L, 2, null);
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                                    Object rememberedValue12 = startRestartGroup.rememberedValue();
                                    if (rememberedValue12 == Composer.INSTANCE.getEmpty()) {
                                        rememberedValue12 = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, startRestartGroup);
                                        startRestartGroup.updateRememberedValue(rememberedValue12);
                                    }
                                    final CoroutineScope coroutineScope = (CoroutineScope) rememberedValue12;
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705282708, "CC(remember):CoreTextField.kt#9igjgp");
                                    Object rememberedValue13 = startRestartGroup.rememberedValue();
                                    MutableInteractionSource mutableInteractionSource7 = mutableInteractionSource5;
                                    if (rememberedValue13 == Composer.INSTANCE.getEmpty()) {
                                        rememberedValue13 = BringIntoViewRequesterKt.BringIntoViewRequester();
                                        startRestartGroup.updateRememberedValue(rememberedValue13);
                                    }
                                    final BringIntoViewRequester bringIntoViewRequester2 = (BringIntoViewRequester) rememberedValue13;
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705280870, "CC(remember):CoreTextField.kt#9igjgp");
                                    Object rememberedValue14 = startRestartGroup.rememberedValue();
                                    if (rememberedValue14 == Composer.INSTANCE.getEmpty()) {
                                        rememberedValue14 = new TextFieldSelectionManager(undoManager);
                                        startRestartGroup.updateRememberedValue(rememberedValue14);
                                    }
                                    final TextFieldSelectionManager textFieldSelectionManager2 = (TextFieldSelectionManager) rememberedValue14;
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    textFieldSelectionManager2.setOffsetMapping$foundation_release(offsetMapping2);
                                    textFieldSelectionManager2.setVisualTransformation$foundation_release(visualTransformation3);
                                    textFieldSelectionManager2.setOnValueChange$foundation_release(legacyTextFieldState4.getOnValueChange());
                                    textFieldSelectionManager2.setState$foundation_release(legacyTextFieldState4);
                                    textFieldSelectionManager2.setValue$foundation_release(textFieldValue);
                                    ProvidableCompositionLocal<Clipboard> localClipboard = CompositionLocalsKt.getLocalClipboard();
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                    Object consume7 = startRestartGroup.consume(localClipboard);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    textFieldSelectionManager2.setClipboard$foundation_release((Clipboard) consume7);
                                    textFieldSelectionManager2.setCoroutineScope$foundation_release(coroutineScope);
                                    ProvidableCompositionLocal<TextToolbar> localTextToolbar = CompositionLocalsKt.getLocalTextToolbar();
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                    Object consume8 = startRestartGroup.consume(localTextToolbar);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    textFieldSelectionManager2.setTextToolbar((TextToolbar) consume8);
                                    ProvidableCompositionLocal<HapticFeedback> localHapticFeedback = CompositionLocalsKt.getLocalHapticFeedback();
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                    Object consume9 = startRestartGroup.consume(localHapticFeedback);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    textFieldSelectionManager2.setHapticFeedBack((HapticFeedback) consume9);
                                    textFieldSelectionManager2.setFocusRequester(focusRequester2);
                                    textFieldSelectionManager2.setEditable(!z8);
                                    final boolean z25 = z7;
                                    textFieldSelectionManager2.setEnabled(z25);
                                    Modifier.Companion companion2 = Modifier.INSTANCE;
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705254736, "CC(remember):CoreTextField.kt#9igjgp");
                                    boolean changedInstance9 = startRestartGroup.changedInstance(legacyTextFieldState4);
                                    int i44 = i30 & V4Signature.MAX_SIGNING_INFOS_SIZE;
                                    int i45 = i30;
                                    int i46 = i45 & 57344;
                                    boolean changedInstance10 = changedInstance9 | (i44 == 2048) | (i46 == 16384) | startRestartGroup.changedInstance(textInputService3) | (i42 == 4);
                                    int i47 = (i45 & 112) ^ 48;
                                    if (i47 <= 32 || !startRestartGroup.changed(imeOptions4)) {
                                        legacyTextFieldState = legacyTextFieldState4;
                                        if ((i45 & 48) != 32) {
                                            z11 = false;
                                            changedInstance = changedInstance10 | z11 | startRestartGroup.changedInstance(offsetMapping2) | startRestartGroup.changedInstance(coroutineScope) | startRestartGroup.changedInstance(bringIntoViewRequester2) | startRestartGroup.changedInstance(textFieldSelectionManager2);
                                            Object rememberedValue15 = startRestartGroup.rememberedValue();
                                            if (!changedInstance || rememberedValue15 == Composer.INSTANCE.getEmpty()) {
                                                final ImeOptions imeOptions9 = imeOptions4;
                                                final boolean z26 = z8;
                                                Object obj5 = new Function1<FocusState, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$focusModifier$1$1
                                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                    {
                                                        super(1);
                                                    }

                                                    @Override // kotlin.jvm.functions.Function1
                                                    public /* bridge */ /* synthetic */ Unit invoke(FocusState focusState) {
                                                        invoke2(focusState);
                                                        return Unit.INSTANCE;
                                                    }

                                                    /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                    public final void invoke2(FocusState focusState) {
                                                        TextLayoutResultProxy layoutResult;
                                                        if (LegacyTextFieldState.this.getHasFocus() != focusState.isFocused()) {
                                                            LegacyTextFieldState.this.setHasFocus(focusState.isFocused());
                                                            if (!LegacyTextFieldState.this.getHasFocus() || !z25 || z26) {
                                                                CoreTextFieldKt.endInputSession(LegacyTextFieldState.this);
                                                            } else {
                                                                CoreTextFieldKt.startInputSession(textInputService3, LegacyTextFieldState.this, textFieldValue, imeOptions9, offsetMapping2);
                                                            }
                                                            if (focusState.isFocused() && (layoutResult = LegacyTextFieldState.this.getLayoutResult()) != null) {
                                                                BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new CoreTextFieldKt$CoreTextField$focusModifier$1$1$1$1(bringIntoViewRequester2, textFieldValue, LegacyTextFieldState.this, layoutResult, offsetMapping2, null), 3, null);
                                                            }
                                                            if (focusState.isFocused()) {
                                                                return;
                                                            }
                                                            TextFieldSelectionManager.m1871deselect_kEHs6E$foundation_release$default(textFieldSelectionManager2, null, 1, null);
                                                        }
                                                    }
                                                };
                                                legacyTextFieldState2 = legacyTextFieldState;
                                                z12 = z26;
                                                textInputService = textInputService3;
                                                imeOptions5 = imeOptions9;
                                                textFieldSelectionManager = textFieldSelectionManager2;
                                                bringIntoViewRequester = bringIntoViewRequester2;
                                                visualTransformation4 = visualTransformation3;
                                                str = "CC(<get-current>):CompositionLocal.kt#9igjgp";
                                                z13 = z25;
                                                obj2 = (Function1) obj5;
                                                startRestartGroup.updateRememberedValue(obj2);
                                            } else {
                                                visualTransformation4 = visualTransformation3;
                                                str = "CC(<get-current>):CompositionLocal.kt#9igjgp";
                                                imeOptions5 = imeOptions4;
                                                z12 = z8;
                                                z13 = z25;
                                                obj2 = rememberedValue15;
                                                textFieldSelectionManager = textFieldSelectionManager2;
                                                bringIntoViewRequester = bringIntoViewRequester2;
                                                legacyTextFieldState2 = legacyTextFieldState;
                                                textInputService = textInputService3;
                                            }
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            Modifier textFieldFocusModifier = TextFieldGestureModifiersKt.textFieldFocusModifier(companion2, z13, focusRequester2, mutableInteractionSource7, (Function1) obj2);
                                            State rememberUpdatedState = SnapshotStateKt.rememberUpdatedState(Boolean.valueOf((z13 || z12) ? false : true), startRestartGroup, 0);
                                            Unit unit = Unit.INSTANCE;
                                            final boolean z27 = z13;
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705201263, "CC(remember):CoreTextField.kt#9igjgp");
                                            boolean changed4 = startRestartGroup.changed(rememberUpdatedState) | startRestartGroup.changedInstance(legacyTextFieldState2) | startRestartGroup.changedInstance(textInputService) | startRestartGroup.changedInstance(textFieldSelectionManager);
                                            TextInputService textInputService4 = textInputService;
                                            if (i47 > 32 || !startRestartGroup.changed(imeOptions5)) {
                                                imeOptions6 = imeOptions5;
                                                if ((i45 & 48) != 32) {
                                                    z14 = false;
                                                    z15 = changed4 | z14;
                                                    Object rememberedValue16 = startRestartGroup.rememberedValue();
                                                    if (!z15 || rememberedValue16 == Composer.INSTANCE.getEmpty()) {
                                                        ImeOptions imeOptions10 = imeOptions6;
                                                        state = rememberUpdatedState;
                                                        textInputService2 = textInputService4;
                                                        imeOptions7 = imeOptions10;
                                                        coreTextFieldKt$CoreTextField$2$1 = new CoreTextFieldKt$CoreTextField$2$1(legacyTextFieldState2, rememberUpdatedState, textInputService4, textFieldSelectionManager, imeOptions10, null);
                                                        startRestartGroup.updateRememberedValue(coreTextFieldKt$CoreTextField$2$1);
                                                    } else {
                                                        imeOptions7 = imeOptions6;
                                                        state = rememberUpdatedState;
                                                        coreTextFieldKt$CoreTextField$2$1 = rememberedValue16;
                                                        textInputService2 = textInputService4;
                                                    }
                                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                    imeOptions8 = imeOptions7;
                                                    EffectsKt.LaunchedEffect(unit, (Function2<? super CoroutineScope, ? super Continuation<? super Unit>, ? extends Object>) coreTextFieldKt$CoreTextField$2$1, startRestartGroup, 6);
                                                    Modifier.Companion companion3 = Modifier.INSTANCE;
                                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705168925, "CC(remember):CoreTextField.kt#9igjgp");
                                                    changedInstance2 = startRestartGroup.changedInstance(legacyTextFieldState2);
                                                    rememberedValue = startRestartGroup.rememberedValue();
                                                    if (!changedInstance2 || rememberedValue == Composer.INSTANCE.getEmpty()) {
                                                        rememberedValue = (Function1) new Function1<Boolean, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$pointerModifier$1$1
                                                            {
                                                                super(1);
                                                            }

                                                            @Override // kotlin.jvm.functions.Function1
                                                            public /* bridge */ /* synthetic */ Unit invoke(Boolean bool) {
                                                                invoke(bool.booleanValue());
                                                                return Unit.INSTANCE;
                                                            }

                                                            public final void invoke(boolean z28) {
                                                                LegacyTextFieldState.this.setInTouchMode(z28);
                                                            }
                                                        };
                                                        startRestartGroup.updateRememberedValue(rememberedValue);
                                                    }
                                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                    Modifier updateSelectionTouchMode = SelectionGesturesKt.updateSelectionTouchMode(companion3, (Function1) rememberedValue);
                                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705164890, "CC(remember):CoreTextField.kt#9igjgp");
                                                    changedInstance3 = startRestartGroup.changedInstance(legacyTextFieldState2) | (i46 == 16384) | (i44 == 2048) | startRestartGroup.changedInstance(offsetMapping2) | startRestartGroup.changedInstance(textFieldSelectionManager);
                                                    Object rememberedValue17 = startRestartGroup.rememberedValue();
                                                    if (!changedInstance3 || rememberedValue17 == Composer.INSTANCE.getEmpty()) {
                                                        final LegacyTextFieldState legacyTextFieldState5 = legacyTextFieldState2;
                                                        final TextFieldSelectionManager textFieldSelectionManager3 = textFieldSelectionManager;
                                                        final boolean z28 = z12;
                                                        focusRequester = focusRequester2;
                                                        z16 = z27;
                                                        obj3 = (Function1) new Function1<Offset, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$pointerModifier$2$1
                                                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                            {
                                                                super(1);
                                                            }

                                                            @Override // kotlin.jvm.functions.Function1
                                                            public /* bridge */ /* synthetic */ Unit invoke(Offset offset) {
                                                                m1419invokek4lQ0M(offset.m4561unboximpl());
                                                                return Unit.INSTANCE;
                                                            }

                                                            /* renamed from: invoke-k-4lQ0M, reason: not valid java name */
                                                            public final void m1419invokek4lQ0M(long j) {
                                                                CoreTextFieldKt.tapToFocus(LegacyTextFieldState.this, focusRequester2, !z28);
                                                                if (LegacyTextFieldState.this.getHasFocus() && z27) {
                                                                    if (LegacyTextFieldState.this.getHandleState() != HandleState.Selection) {
                                                                        TextLayoutResultProxy layoutResult = LegacyTextFieldState.this.getLayoutResult();
                                                                        if (layoutResult != null) {
                                                                            LegacyTextFieldState legacyTextFieldState6 = LegacyTextFieldState.this;
                                                                            TextFieldDelegate.INSTANCE.m1515setCursorOffsetULxng0E$foundation_release(j, layoutResult, legacyTextFieldState6.getProcessor(), offsetMapping2, legacyTextFieldState6.getOnValueChange());
                                                                            if (legacyTextFieldState6.getTextDelegate().getText().length() > 0) {
                                                                                legacyTextFieldState6.setHandleState(HandleState.Cursor);
                                                                                return;
                                                                            }
                                                                            return;
                                                                        }
                                                                        return;
                                                                    }
                                                                    textFieldSelectionManager3.m1874deselect_kEHs6E$foundation_release(Offset.m4540boximpl(j));
                                                                }
                                                            }
                                                        };
                                                        startRestartGroup.updateRememberedValue(obj3);
                                                    } else {
                                                        obj3 = rememberedValue17;
                                                        z16 = z27;
                                                        focusRequester = focusRequester2;
                                                    }
                                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                    FocusRequester focusRequester3 = focusRequester;
                                                    z17 = z16;
                                                    State state2 = state;
                                                    Modifier pointerHoverIcon$default = PointerIconKt.pointerHoverIcon$default(SelectionGesturesKt.selectionGestureInput(TextFieldPressGestureFilterKt.tapPressTextFieldModifier(updateSelectionTouchMode, mutableInteractionSource7, z16, (Function1) obj3), textFieldSelectionManager.getMouseSelectionObserver(), textFieldSelectionManager.getTouchSelectionObserver()), TextPointerIcon_androidKt.getTextPointerIcon(), false, 2, null);
                                                    Modifier.Companion companion4 = Modifier.INSTANCE;
                                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705124313, "CC(remember):CoreTextField.kt#9igjgp");
                                                    changedInstance4 = startRestartGroup.changedInstance(legacyTextFieldState2) | (i42 == 4) | startRestartGroup.changedInstance(offsetMapping2);
                                                    Object rememberedValue18 = startRestartGroup.rememberedValue();
                                                    if (!changedInstance4 || rememberedValue18 == Composer.INSTANCE.getEmpty()) {
                                                        textFieldValue2 = textFieldValue;
                                                        obj4 = (Function1) new Function1<DrawScope, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$drawModifier$1$1
                                                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                            {
                                                                super(1);
                                                            }

                                                            @Override // kotlin.jvm.functions.Function1
                                                            public /* bridge */ /* synthetic */ Unit invoke(DrawScope drawScope) {
                                                                invoke2(drawScope);
                                                                return Unit.INSTANCE;
                                                            }

                                                            /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                            public final void invoke2(DrawScope drawScope) {
                                                                TextLayoutResultProxy layoutResult = LegacyTextFieldState.this.getLayoutResult();
                                                                if (layoutResult != null) {
                                                                    TextFieldValue textFieldValue3 = textFieldValue2;
                                                                    LegacyTextFieldState legacyTextFieldState6 = LegacyTextFieldState.this;
                                                                    OffsetMapping offsetMapping3 = offsetMapping2;
                                                                    TextFieldDelegate.INSTANCE.m1513drawQ1vqE60$foundation_release(drawScope.getDrawContext().getCanvas(), textFieldValue3, legacyTextFieldState6.m1444getSelectionPreviewHighlightRanged9O1mEE(), legacyTextFieldState6.m1441getDeletionPreviewHighlightRanged9O1mEE(), offsetMapping3, layoutResult.getValue(), legacyTextFieldState6.getHighlightPaint(), legacyTextFieldState6.getSelectionBackgroundColor());
                                                                }
                                                            }
                                                        };
                                                        startRestartGroup.updateRememberedValue(obj4);
                                                    } else {
                                                        obj4 = rememberedValue18;
                                                        textFieldValue2 = textFieldValue;
                                                    }
                                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                    final Modifier drawBehind = DrawModifierKt.drawBehind(companion4, (Function1) obj4);
                                                    Modifier.Companion companion5 = Modifier.INSTANCE;
                                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705102580, "CC(remember):CoreTextField.kt#9igjgp");
                                                    windowInfo2 = windowInfo;
                                                    changedInstance5 = startRestartGroup.changedInstance(legacyTextFieldState2) | (i44 == 2048) | startRestartGroup.changed(windowInfo2) | startRestartGroup.changedInstance(textFieldSelectionManager) | (i42 == 4) | startRestartGroup.changedInstance(offsetMapping2);
                                                    rememberedValue2 = startRestartGroup.rememberedValue();
                                                    if (!changedInstance5 || rememberedValue2 == Composer.INSTANCE.getEmpty()) {
                                                        final LegacyTextFieldState legacyTextFieldState6 = legacyTextFieldState2;
                                                        final TextFieldValue textFieldValue3 = textFieldValue2;
                                                        final TextFieldSelectionManager textFieldSelectionManager4 = textFieldSelectionManager;
                                                        z18 = z17;
                                                        windowInfo3 = windowInfo2;
                                                        rememberedValue2 = (Function1) new Function1<LayoutCoordinates, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$onPositionedModifier$1$1
                                                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                            {
                                                                super(1);
                                                            }

                                                            @Override // kotlin.jvm.functions.Function1
                                                            public /* bridge */ /* synthetic */ Unit invoke(LayoutCoordinates layoutCoordinates) {
                                                                invoke2(layoutCoordinates);
                                                                return Unit.INSTANCE;
                                                            }

                                                            /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                            public final void invoke2(LayoutCoordinates layoutCoordinates) {
                                                                LegacyTextFieldState.this.setLayoutCoordinates(layoutCoordinates);
                                                                TextLayoutResultProxy layoutResult = LegacyTextFieldState.this.getLayoutResult();
                                                                if (layoutResult != null) {
                                                                    layoutResult.setInnerTextFieldCoordinates(layoutCoordinates);
                                                                }
                                                                if (z17) {
                                                                    HandleState handleState = LegacyTextFieldState.this.getHandleState();
                                                                    HandleState handleState2 = HandleState.Selection;
                                                                    LegacyTextFieldState legacyTextFieldState7 = LegacyTextFieldState.this;
                                                                    if (handleState == handleState2) {
                                                                        if (legacyTextFieldState7.getShowFloatingToolbar() && windowInfo2.isWindowFocused()) {
                                                                            textFieldSelectionManager4.showSelectionToolbar$foundation_release();
                                                                        } else {
                                                                            textFieldSelectionManager4.hideSelectionToolbar$foundation_release();
                                                                        }
                                                                        LegacyTextFieldState.this.setShowSelectionHandleStart(TextFieldSelectionManagerKt.isSelectionHandleInVisibleBound(textFieldSelectionManager4, true));
                                                                        LegacyTextFieldState.this.setShowSelectionHandleEnd(TextFieldSelectionManagerKt.isSelectionHandleInVisibleBound(textFieldSelectionManager4, false));
                                                                        LegacyTextFieldState.this.setShowCursorHandle(TextRange.m6837getCollapsedimpl(textFieldValue3.getSelection()));
                                                                    } else if (legacyTextFieldState7.getHandleState() == HandleState.Cursor) {
                                                                        LegacyTextFieldState.this.setShowCursorHandle(TextFieldSelectionManagerKt.isSelectionHandleInVisibleBound(textFieldSelectionManager4, true));
                                                                    }
                                                                    CoreTextFieldKt.notifyFocusedRect(LegacyTextFieldState.this, textFieldValue3, offsetMapping2);
                                                                    TextLayoutResultProxy layoutResult2 = LegacyTextFieldState.this.getLayoutResult();
                                                                    if (layoutResult2 != null) {
                                                                        LegacyTextFieldState legacyTextFieldState8 = LegacyTextFieldState.this;
                                                                        TextFieldValue textFieldValue4 = textFieldValue3;
                                                                        OffsetMapping offsetMapping3 = offsetMapping2;
                                                                        TextInputSession inputSession = legacyTextFieldState8.getInputSession();
                                                                        if (inputSession == null || !legacyTextFieldState8.getHasFocus()) {
                                                                            return;
                                                                        }
                                                                        TextFieldDelegate.INSTANCE.updateTextLayoutResult$foundation_release(inputSession, textFieldValue4, offsetMapping3, layoutResult2);
                                                                    }
                                                                }
                                                            }
                                                        };
                                                        startRestartGroup.updateRememberedValue(rememberedValue2);
                                                    } else {
                                                        z18 = z17;
                                                        windowInfo3 = windowInfo2;
                                                    }
                                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                    final Modifier onGloballyPositioned = OnGloballyPositionedModifierKt.onGloballyPositioned(companion5, (Function1) rememberedValue2);
                                                    final VisualTransformation visualTransformation5 = visualTransformation4;
                                                    CoreTextFieldSemanticsModifier coreTextFieldSemanticsModifier = new CoreTextFieldSemanticsModifier(transformedText2, textFieldValue, legacyTextFieldState2, z12, z18, visualTransformation5 instanceof PasswordVisualTransformation, offsetMapping2, textFieldSelectionManager, imeOptions8, focusRequester3);
                                                    legacyTextFieldState3 = legacyTextFieldState2;
                                                    Modifier cursor = TextFieldCursorKt.cursor(Modifier.INSTANCE, legacyTextFieldState3, textFieldValue, offsetMapping2, brush4, (z18 || z12 || !windowInfo3.isWindowFocused() || legacyTextFieldState2.hasHighlight()) ? false : true);
                                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705033225, "CC(remember):CoreTextField.kt#9igjgp");
                                                    changedInstance6 = startRestartGroup.changedInstance(textFieldSelectionManager);
                                                    Object rememberedValue19 = startRestartGroup.rememberedValue();
                                                    if (changedInstance6) {
                                                        modifier5 = cursor;
                                                    } else {
                                                        modifier5 = cursor;
                                                    }
                                                    rememberedValue19 = (Function1) new Function1<DisposableEffectScope, DisposableEffectResult>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$3$1
                                                        {
                                                            super(1);
                                                        }

                                                        @Override // kotlin.jvm.functions.Function1
                                                        public final DisposableEffectResult invoke(DisposableEffectScope disposableEffectScope) {
                                                            final TextFieldSelectionManager textFieldSelectionManager5 = TextFieldSelectionManager.this;
                                                            return new DisposableEffectResult() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$3$1$invoke$$inlined$onDispose$1
                                                                @Override // androidx.compose.runtime.DisposableEffectResult
                                                                public void dispose() {
                                                                    TextFieldSelectionManager.this.hideSelectionToolbar$foundation_release();
                                                                }
                                                            };
                                                        }
                                                    };
                                                    startRestartGroup.updateRememberedValue(rememberedValue19);
                                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                    EffectsKt.DisposableEffect(textFieldSelectionManager, (Function1<? super DisposableEffectScope, ? extends DisposableEffectResult>) rememberedValue19, startRestartGroup, 0);
                                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705030115, "CC(remember):CoreTextField.kt#9igjgp");
                                                    changedInstance7 = startRestartGroup.changedInstance(legacyTextFieldState3) | startRestartGroup.changedInstance(textInputService2) | (i42 == 4) | ((i47 <= 32 && startRestartGroup.changed(imeOptions8)) || (i45 & 48) == 32);
                                                    rememberedValue3 = startRestartGroup.rememberedValue();
                                                    if (!changedInstance7 || rememberedValue3 == Composer.INSTANCE.getEmpty()) {
                                                        rememberedValue3 = (Function1) new Function1<DisposableEffectScope, DisposableEffectResult>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$4$1
                                                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                            {
                                                                super(1);
                                                            }

                                                            @Override // kotlin.jvm.functions.Function1
                                                            public final DisposableEffectResult invoke(DisposableEffectScope disposableEffectScope) {
                                                                if (LegacyTextFieldState.this.getHasFocus()) {
                                                                    LegacyTextFieldState.this.setInputSession(TextFieldDelegate.INSTANCE.restartInput$foundation_release(textInputService2, textFieldValue, LegacyTextFieldState.this.getProcessor(), imeOptions8, LegacyTextFieldState.this.getOnValueChange(), LegacyTextFieldState.this.getOnImeActionPerformed()));
                                                                }
                                                                return new DisposableEffectResult() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$4$1$invoke$$inlined$onDispose$1
                                                                    @Override // androidx.compose.runtime.DisposableEffectResult
                                                                    public void dispose() {
                                                                    }
                                                                };
                                                            }
                                                        };
                                                        startRestartGroup.updateRememberedValue(rememberedValue3);
                                                    }
                                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                    EffectsKt.DisposableEffect(imeOptions8, (Function1<? super DisposableEffectScope, ? extends DisposableEffectResult>) rememberedValue3, startRestartGroup, (i45 >> 3) & 14);
                                                    final int i48 = i33;
                                                    Modifier m1522textFieldKeyInput2WJ9YEU = TextFieldKeyInputKt.m1522textFieldKeyInput2WJ9YEU(Modifier.INSTANCE, legacyTextFieldState3, textFieldSelectionManager, textFieldValue, legacyTextFieldState3.getOnValueChange(), !z12, i48 == 1, offsetMapping2, undoManager, imeOptions8.getImeAction());
                                                    final boolean z29 = KeyboardType.m7062equalsimpl0(imeOptions8.getKeyboardType(), KeyboardType.INSTANCE.m7081getPasswordPjHm6EE()) && !KeyboardType.m7062equalsimpl0(imeOptions8.getKeyboardType(), KeyboardType.INSTANCE.m7080getNumberPasswordPjHm6EE());
                                                    Modifier.Companion companion6 = Modifier.INSTANCE;
                                                    boolean CoreTextField$lambda$11 = CoreTextField$lambda$11(state2);
                                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1704991998, "CC(remember):CoreTextField.kt#9igjgp");
                                                    final LegacyPlatformTextInputServiceAdapter legacyPlatformTextInputServiceAdapter3 = legacyPlatformTextInputServiceAdapter;
                                                    changed = startRestartGroup.changed(z29) | startRestartGroup.changedInstance(legacyPlatformTextInputServiceAdapter3);
                                                    Object rememberedValue20 = startRestartGroup.rememberedValue();
                                                    if (changed) {
                                                        offsetMapping = offsetMapping2;
                                                    } else {
                                                        offsetMapping = offsetMapping2;
                                                    }
                                                    rememberedValue20 = (Function0) new Function0<Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$stylusHandwritingModifier$1$1
                                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                        {
                                                            super(0);
                                                        }

                                                        @Override // kotlin.jvm.functions.Function0
                                                        public /* bridge */ /* synthetic */ Unit invoke() {
                                                            invoke2();
                                                            return Unit.INSTANCE;
                                                        }

                                                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                        public final void invoke2() {
                                                            if (z29) {
                                                                legacyPlatformTextInputServiceAdapter3.startStylusHandwriting();
                                                            }
                                                        }
                                                    };
                                                    startRestartGroup.updateRememberedValue(rememberedValue20);
                                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                    Modifier stylusHandwriting = StylusHandwritingKt.stylusHandwriting(companion6, CoreTextField$lambda$11, z29, (Function0) rememberedValue20);
                                                    ProvidableCompositionLocal<Color> localAutofillHighlightColor = AutofillHighlightKt.getLocalAutofillHighlightColor();
                                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, str);
                                                    Object consume10 = startRestartGroup.consume(localAutofillHighlightColor);
                                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                    final long m4802unboximpl = ((Color) consume10).m4802unboximpl();
                                                    Modifier.Companion companion7 = Modifier.INSTANCE;
                                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1704957026, "CC(remember):CoreTextField.kt#9igjgp");
                                                    changedInstance8 = startRestartGroup.changedInstance(legacyTextFieldState3) | startRestartGroup.changed(m4802unboximpl);
                                                    rememberedValue4 = startRestartGroup.rememberedValue();
                                                    if (!changedInstance8 || rememberedValue4 == Composer.INSTANCE.getEmpty()) {
                                                        rememberedValue4 = (Function1) new Function1<DrawScope, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$drawDecorationModifier$1$1
                                                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                            {
                                                                super(1);
                                                            }

                                                            @Override // kotlin.jvm.functions.Function1
                                                            public /* bridge */ /* synthetic */ Unit invoke(DrawScope drawScope) {
                                                                invoke2(drawScope);
                                                                return Unit.INSTANCE;
                                                            }

                                                            /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                            public final void invoke2(DrawScope drawScope) {
                                                                if (LegacyTextFieldState.this.getAutofillHighlightOn() || LegacyTextFieldState.this.getJustAutofilled()) {
                                                                    DrawScope.m5337drawRectnJ9OG0$default(drawScope, m4802unboximpl, 0L, 0L, 0.0f, null, null, 0, 126, null);
                                                                }
                                                            }
                                                        };
                                                        startRestartGroup.updateRememberedValue(rememberedValue4);
                                                    }
                                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                    Modifier onGloballyPositioned2 = OnGloballyPositionedModifierKt.onGloballyPositioned(TextFieldScrollKt.textFieldScrollable(previewKeyEventToDeselectOnBack(TextFieldFocusModifier_androidKt.interceptDPadAndMoveFocus(LegacyAdaptingPlatformTextInputModifierNodeKt.legacyTextInputAdapter(modifier6.then(DrawModifierKt.drawBehind(companion7, (Function1) rememberedValue4)), legacyPlatformTextInputServiceAdapter3, legacyTextFieldState3, textFieldSelectionManager).then(stylusHandwriting).then(textFieldFocusModifier), legacyTextFieldState3, focusManager), legacyTextFieldState3, textFieldSelectionManager).then(m1522textFieldKeyInput2WJ9YEU), textFieldScrollerPosition5, mutableInteractionSource7, z18).then(pointerHoverIcon$default).then(coreTextFieldSemanticsModifier), new Function1<LayoutCoordinates, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$decorationBoxModifier$1
                                                        {
                                                            super(1);
                                                        }

                                                        @Override // kotlin.jvm.functions.Function1
                                                        public /* bridge */ /* synthetic */ Unit invoke(LayoutCoordinates layoutCoordinates) {
                                                            invoke2(layoutCoordinates);
                                                            return Unit.INSTANCE;
                                                        }

                                                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                        public final void invoke2(LayoutCoordinates layoutCoordinates) {
                                                            TextLayoutResultProxy layoutResult = LegacyTextFieldState.this.getLayoutResult();
                                                            if (layoutResult == null) {
                                                                return;
                                                            }
                                                            layoutResult.setDecorationBoxCoordinates(layoutCoordinates);
                                                        }
                                                    });
                                                    z19 = !z18 && legacyTextFieldState3.getHasFocus() && legacyTextFieldState3.isInTouchMode() && windowInfo3.isWindowFocused();
                                                    if (z19) {
                                                        companion = TextFieldSelectionManager_androidKt.textFieldMagnifier(Modifier.INSTANCE, textFieldSelectionManager);
                                                    } else {
                                                        companion = Modifier.INSTANCE;
                                                    }
                                                    final Modifier modifier7 = companion;
                                                    final Modifier modifier8 = modifier5;
                                                    boolean z30 = z18;
                                                    final BringIntoViewRequester bringIntoViewRequester3 = bringIntoViewRequester;
                                                    final boolean z31 = z12;
                                                    final TextStyle textStyle6 = textStyle4;
                                                    final Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit> function33 = m1418getLambda1$foundation_release;
                                                    final OffsetMapping offsetMapping3 = offsetMapping;
                                                    CoreTextFieldRootBox(onGloballyPositioned2, textFieldSelectionManager, ComposableLambdaKt.rememberComposableLambda(-492537660, true, new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$5
                                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                        /* JADX WARN: Multi-variable type inference failed */
                                                        {
                                                            super(2);
                                                        }

                                                        @Override // kotlin.jvm.functions.Function2
                                                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                                                            invoke(composer3, num.intValue());
                                                            return Unit.INSTANCE;
                                                        }

                                                        public final void invoke(Composer composer3, int i49) {
                                                            ComposerKt.sourceInformation(composer3, "C555@26133L5372,555@26119L5386:CoreTextField.kt#423gt5");
                                                            if (!composer3.shouldExecute((i49 & 3) != 2, i49 & 1)) {
                                                                composer3.skipToGroupEnd();
                                                                return;
                                                            }
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventStart(-492537660, i49, -1, "androidx.compose.foundation.text.CoreTextField.<anonymous> (CoreTextField.kt:555)");
                                                            }
                                                            Function3<Function2<? super Composer, ? super Integer, Unit>, Composer, Integer, Unit> function34 = function33;
                                                            final LegacyTextFieldState legacyTextFieldState7 = legacyTextFieldState3;
                                                            final TextStyle textStyle7 = textStyle6;
                                                            final int i50 = i41;
                                                            final int i51 = i48;
                                                            final TextFieldScrollerPosition textFieldScrollerPosition6 = textFieldScrollerPosition5;
                                                            final TextFieldValue textFieldValue4 = textFieldValue;
                                                            final VisualTransformation visualTransformation6 = visualTransformation5;
                                                            final Modifier modifier9 = modifier8;
                                                            final Modifier modifier10 = drawBehind;
                                                            final Modifier modifier11 = onGloballyPositioned;
                                                            final Modifier modifier12 = modifier7;
                                                            final BringIntoViewRequester bringIntoViewRequester4 = bringIntoViewRequester3;
                                                            final TextFieldSelectionManager textFieldSelectionManager5 = textFieldSelectionManager;
                                                            final boolean z32 = z19;
                                                            final boolean z33 = z31;
                                                            final Function1<TextLayoutResult, Unit> function15 = function14;
                                                            final OffsetMapping offsetMapping4 = offsetMapping3;
                                                            final Density density3 = density2;
                                                            function34.invoke(ComposableLambdaKt.rememberComposableLambda(-1835647873, true, new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$5.1
                                                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                                /* JADX WARN: Multi-variable type inference failed */
                                                                {
                                                                    super(2);
                                                                }

                                                                @Override // kotlin.jvm.functions.Function2
                                                                public /* bridge */ /* synthetic */ Unit invoke(Composer composer4, Integer num) {
                                                                    invoke(composer4, num.intValue());
                                                                    return Unit.INSTANCE;
                                                                }

                                                                public final void invoke(Composer composer4, int i52) {
                                                                    ComposerKt.sourceInformation(composer4, "C569@26984L22,578@27371L4124,578@27335L4160:CoreTextField.kt#423gt5");
                                                                    if (composer4.shouldExecute((i52 & 3) != 2, i52 & 1)) {
                                                                        if (ComposerKt.isTraceInProgress()) {
                                                                            ComposerKt.traceEventStart(-1835647873, i52, -1, "androidx.compose.foundation.text.CoreTextField.<anonymous>.<anonymous> (CoreTextField.kt:558)");
                                                                        }
                                                                        Modifier heightInLines = HeightInLinesModifierKt.heightInLines(SizeKt.m1133heightInVpY3zN4$default(Modifier.INSTANCE, LegacyTextFieldState.this.m1442getMinHeightForSingleLineFieldD9Ej5fM(), 0.0f, 2, null), textStyle7, i50, i51);
                                                                        TextFieldScrollerPosition textFieldScrollerPosition7 = textFieldScrollerPosition6;
                                                                        TextFieldValue textFieldValue5 = textFieldValue4;
                                                                        VisualTransformation visualTransformation7 = visualTransformation6;
                                                                        ComposerKt.sourceInformationMarkerStart(composer4, 713003803, "CC(remember):CoreTextField.kt#9igjgp");
                                                                        boolean changedInstance11 = composer4.changedInstance(LegacyTextFieldState.this);
                                                                        final LegacyTextFieldState legacyTextFieldState8 = LegacyTextFieldState.this;
                                                                        Object rememberedValue21 = composer4.rememberedValue();
                                                                        if (changedInstance11 || rememberedValue21 == Composer.INSTANCE.getEmpty()) {
                                                                            rememberedValue21 = (Function0) new Function0<TextLayoutResultProxy>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$5$1$coreTextFieldModifier$1$1
                                                                                {
                                                                                    super(0);
                                                                                }

                                                                                /* JADX WARN: Can't rename method to resolve collision */
                                                                                @Override // kotlin.jvm.functions.Function0
                                                                                public final TextLayoutResultProxy invoke() {
                                                                                    return LegacyTextFieldState.this.getLayoutResult();
                                                                                }
                                                                            };
                                                                            composer4.updateRememberedValue(rememberedValue21);
                                                                        }
                                                                        ComposerKt.sourceInformationMarkerEnd(composer4);
                                                                        Modifier bringIntoViewRequester5 = BringIntoViewRequesterKt.bringIntoViewRequester(TextFieldSizeKt.textFieldMinSize(TextFieldScroll_androidKt.textFieldScroll(heightInLines, textFieldScrollerPosition7, textFieldValue5, visualTransformation7, (Function0) rememberedValue21).then(modifier9).then(modifier10), textStyle7).then(modifier11).then(modifier12), bringIntoViewRequester4);
                                                                        final TextFieldSelectionManager textFieldSelectionManager6 = textFieldSelectionManager5;
                                                                        final LegacyTextFieldState legacyTextFieldState9 = LegacyTextFieldState.this;
                                                                        final boolean z34 = z32;
                                                                        final boolean z35 = z33;
                                                                        final Function1<TextLayoutResult, Unit> function16 = function15;
                                                                        final TextFieldValue textFieldValue6 = textFieldValue4;
                                                                        final OffsetMapping offsetMapping5 = offsetMapping4;
                                                                        final Density density4 = density3;
                                                                        final int i53 = i51;
                                                                        SimpleLayoutKt.SimpleLayout(bringIntoViewRequester5, ComposableLambdaKt.rememberComposableLambda(-1172467467, true, new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt.CoreTextField.5.1.1
                                                                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                                            /* JADX WARN: Multi-variable type inference failed */
                                                                            {
                                                                                super(2);
                                                                            }

                                                                            @Override // kotlin.jvm.functions.Function2
                                                                            public /* bridge */ /* synthetic */ Unit invoke(Composer composer5, Integer num) {
                                                                                invoke(composer5, num.intValue());
                                                                                return Unit.INSTANCE;
                                                                            }

                                                                            /* JADX WARN: Code restructure failed: missing block: B:26:0x00fa, code lost:
                                                                            
                                                                                if (r3 != false) goto L32;
                                                                             */
                                                                            /*
                                                                                Code decompiled incorrectly, please refer to instructions dump.
                                                                            */
                                                                            public final void invoke(Composer composer5, int i54) {
                                                                                ComposerKt.sourceInformation(composer5, "C579@27389L3496,644@30903L358:CoreTextField.kt#423gt5");
                                                                                boolean z36 = true;
                                                                                if (!composer5.shouldExecute((i54 & 3) != 2, i54 & 1)) {
                                                                                    composer5.skipToGroupEnd();
                                                                                    return;
                                                                                }
                                                                                if (ComposerKt.isTraceInProgress()) {
                                                                                    ComposerKt.traceEventStart(-1172467467, i54, -1, "androidx.compose.foundation.text.CoreTextField.<anonymous>.<anonymous>.<anonymous> (CoreTextField.kt:579)");
                                                                                }
                                                                                final LegacyTextFieldState legacyTextFieldState10 = legacyTextFieldState9;
                                                                                final Function1<TextLayoutResult, Unit> function17 = function16;
                                                                                final TextFieldValue textFieldValue7 = textFieldValue6;
                                                                                final OffsetMapping offsetMapping6 = offsetMapping5;
                                                                                final Density density5 = density4;
                                                                                final int i55 = i53;
                                                                                MeasurePolicy measurePolicy = new MeasurePolicy() { // from class: androidx.compose.foundation.text.CoreTextFieldKt.CoreTextField.5.1.1.2
                                                                                    @Override // androidx.compose.p000ui.layout.MeasurePolicy
                                                                                    /* renamed from: measure-3p2s80s */
                                                                                    public MeasureResult mo405measure3p2s80s(MeasureScope measureScope, List<? extends Measurable> list, long j) {
                                                                                        Snapshot.Companion companion8 = Snapshot.INSTANCE;
                                                                                        LegacyTextFieldState legacyTextFieldState11 = LegacyTextFieldState.this;
                                                                                        Snapshot currentThreadSnapshot = companion8.getCurrentThreadSnapshot();
                                                                                        Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                                                                                        Snapshot makeCurrentNonObservable = companion8.makeCurrentNonObservable(currentThreadSnapshot);
                                                                                        try {
                                                                                            TextLayoutResultProxy layoutResult = legacyTextFieldState11.getLayoutResult();
                                                                                            TextLayoutResult value = layoutResult != null ? layoutResult.getValue() : null;
                                                                                            Triple<Integer, Integer, TextLayoutResult> m1514layout_EkL_Y$foundation_release = TextFieldDelegate.INSTANCE.m1514layout_EkL_Y$foundation_release(LegacyTextFieldState.this.getTextDelegate(), j, measureScope.getLayoutDirection(), value);
                                                                                            int intValue = m1514layout_EkL_Y$foundation_release.component1().intValue();
                                                                                            int intValue2 = m1514layout_EkL_Y$foundation_release.component2().intValue();
                                                                                            TextLayoutResult component3 = m1514layout_EkL_Y$foundation_release.component3();
                                                                                            if (!Intrinsics.areEqual(value, component3)) {
                                                                                                LegacyTextFieldState.this.setLayoutResult(new TextLayoutResultProxy(component3, null, layoutResult != null ? layoutResult.getDecorationBoxCoordinates() : null, 2, null));
                                                                                                function17.invoke(component3);
                                                                                                CoreTextFieldKt.notifyFocusedRect(LegacyTextFieldState.this, textFieldValue7, offsetMapping6);
                                                                                            }
                                                                                            LegacyTextFieldState.this.m1446setMinHeightForSingleLineField0680j_4(density5.mo746toDpu2uoSUM(i55 == 1 ? TextDelegateKt.ceilToIntPx(component3.getLineBottom(0)) : 0));
                                                                                            return measureScope.layout(intValue, intValue2, MapsKt.mapOf(TuplesKt.m224to(AlignmentLineKt.getFirstBaseline(), Integer.valueOf(Math.round(component3.getFirstBaseline()))), TuplesKt.m224to(AlignmentLineKt.getLastBaseline(), Integer.valueOf(Math.round(component3.getLastBaseline())))), new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$5$1$1$2$measure$2
                                                                                                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                                                                public final void invoke2(Placeable.PlacementScope placementScope) {
                                                                                                }

                                                                                                @Override // kotlin.jvm.functions.Function1
                                                                                                public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope) {
                                                                                                    invoke2(placementScope);
                                                                                                    return Unit.INSTANCE;
                                                                                                }
                                                                                            });
                                                                                        } finally {
                                                                                            companion8.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                                                                        }
                                                                                    }

                                                                                    @Override // androidx.compose.p000ui.layout.MeasurePolicy
                                                                                    public int maxIntrinsicWidth(IntrinsicMeasureScope intrinsicMeasureScope, List<? extends IntrinsicMeasurable> list, int i56) {
                                                                                        LegacyTextFieldState.this.getTextDelegate().layoutIntrinsics(intrinsicMeasureScope.getLayoutDirection());
                                                                                        return LegacyTextFieldState.this.getTextDelegate().getMaxIntrinsicWidth();
                                                                                    }
                                                                                };
                                                                                ComposerKt.sourceInformationMarkerStart(composer5, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                                                                                Modifier.Companion companion8 = Modifier.INSTANCE;
                                                                                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer5, 0);
                                                                                CompositionLocalMap currentCompositionLocalMap = composer5.getCurrentCompositionLocalMap();
                                                                                Modifier materializeModifier = ComposedModifierKt.materializeModifier(composer5, companion8);
                                                                                Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                                                                ComposerKt.sourceInformationMarkerStart(composer5, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                                                                                if (!(composer5.getApplier() instanceof Applier)) {
                                                                                    ComposablesKt.invalidApplier();
                                                                                }
                                                                                composer5.startReusableNode();
                                                                                if (composer5.getInserting()) {
                                                                                    composer5.createNode(constructor);
                                                                                } else {
                                                                                    composer5.useNode();
                                                                                }
                                                                                Composer m4230constructorimpl = Updater.m4230constructorimpl(composer5);
                                                                                Updater.m4237setimpl(m4230constructorimpl, measurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                                                                Updater.m4237setimpl(m4230constructorimpl, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                                                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                                                                if (m4230constructorimpl.getInserting() || !Intrinsics.areEqual(m4230constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                                                                    m4230constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                                                                    m4230constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                                                                }
                                                                                Updater.m4237setimpl(m4230constructorimpl, materializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                                                                ComposerKt.sourceInformationMarkerStart(composer5, -1679992992, "C:CoreTextField.kt#423gt5");
                                                                                ComposerKt.sourceInformationMarkerEnd(composer5);
                                                                                composer5.endNode();
                                                                                ComposerKt.sourceInformationMarkerEnd(composer5);
                                                                                ComposerKt.sourceInformationMarkerEnd(composer5);
                                                                                TextFieldSelectionManager textFieldSelectionManager7 = TextFieldSelectionManager.this;
                                                                                if (legacyTextFieldState9.getHandleState() != HandleState.None && legacyTextFieldState9.getLayoutCoordinates() != null) {
                                                                                    LayoutCoordinates layoutCoordinates = legacyTextFieldState9.getLayoutCoordinates();
                                                                                    Intrinsics.checkNotNull(layoutCoordinates);
                                                                                    if (layoutCoordinates.isAttached()) {
                                                                                    }
                                                                                }
                                                                                z36 = false;
                                                                                CoreTextFieldKt.SelectionToolbarAndHandles(textFieldSelectionManager7, z36, composer5, 0);
                                                                                if (legacyTextFieldState9.getHandleState() == HandleState.Cursor && !z35 && z34) {
                                                                                    composer5.startReplaceGroup(-7167858);
                                                                                    ComposerKt.sourceInformation(composer5, "656@31423L40");
                                                                                    CoreTextFieldKt.TextFieldCursorHandle(TextFieldSelectionManager.this, composer5, 0);
                                                                                    composer5.endReplaceGroup();
                                                                                } else {
                                                                                    composer5.startReplaceGroup(-7090978);
                                                                                    composer5.endReplaceGroup();
                                                                                }
                                                                                if (ComposerKt.isTraceInProgress()) {
                                                                                    ComposerKt.traceEventEnd();
                                                                                }
                                                                            }
                                                                        }, composer4, 54), composer4, 48, 0);
                                                                        if (ComposerKt.isTraceInProgress()) {
                                                                            ComposerKt.traceEventEnd();
                                                                            return;
                                                                        }
                                                                        return;
                                                                    }
                                                                    composer4.skipToGroupEnd();
                                                                }
                                                            }, composer3, 54), composer3, 6);
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventEnd();
                                                            }
                                                        }
                                                    }, startRestartGroup, 54), startRestartGroup, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                    }
                                                    function32 = function33;
                                                    i28 = i41;
                                                    composer2 = startRestartGroup;
                                                    function13 = function14;
                                                    imeOptions2 = imeOptions8;
                                                    textFieldScrollerPosition2 = textFieldScrollerPosition3;
                                                    mutableInteractionSource3 = mutableInteractionSource7;
                                                    brush2 = brush4;
                                                    z6 = z30;
                                                    keyboardActions2 = keyboardActions4;
                                                    modifier3 = modifier6;
                                                    i29 = i48;
                                                    z4 = z12;
                                                    z5 = z10;
                                                    textStyle3 = textStyle4;
                                                    visualTransformation2 = visualTransformation5;
                                                }
                                            } else {
                                                imeOptions6 = imeOptions5;
                                            }
                                            z14 = true;
                                            z15 = changed4 | z14;
                                            Object rememberedValue162 = startRestartGroup.rememberedValue();
                                            if (z15) {
                                            }
                                            ImeOptions imeOptions102 = imeOptions6;
                                            state = rememberUpdatedState;
                                            textInputService2 = textInputService4;
                                            imeOptions7 = imeOptions102;
                                            coreTextFieldKt$CoreTextField$2$1 = new CoreTextFieldKt$CoreTextField$2$1(legacyTextFieldState2, rememberUpdatedState, textInputService4, textFieldSelectionManager, imeOptions102, null);
                                            startRestartGroup.updateRememberedValue(coreTextFieldKt$CoreTextField$2$1);
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            imeOptions8 = imeOptions7;
                                            EffectsKt.LaunchedEffect(unit, (Function2<? super CoroutineScope, ? super Continuation<? super Unit>, ? extends Object>) coreTextFieldKt$CoreTextField$2$1, startRestartGroup, 6);
                                            Modifier.Companion companion32 = Modifier.INSTANCE;
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705168925, "CC(remember):CoreTextField.kt#9igjgp");
                                            changedInstance2 = startRestartGroup.changedInstance(legacyTextFieldState2);
                                            rememberedValue = startRestartGroup.rememberedValue();
                                            if (!changedInstance2) {
                                            }
                                            rememberedValue = (Function1) new Function1<Boolean, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$pointerModifier$1$1
                                                {
                                                    super(1);
                                                }

                                                @Override // kotlin.jvm.functions.Function1
                                                public /* bridge */ /* synthetic */ Unit invoke(Boolean bool) {
                                                    invoke(bool.booleanValue());
                                                    return Unit.INSTANCE;
                                                }

                                                public final void invoke(boolean z282) {
                                                    LegacyTextFieldState.this.setInTouchMode(z282);
                                                }
                                            };
                                            startRestartGroup.updateRememberedValue(rememberedValue);
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            Modifier updateSelectionTouchMode2 = SelectionGesturesKt.updateSelectionTouchMode(companion32, (Function1) rememberedValue);
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705164890, "CC(remember):CoreTextField.kt#9igjgp");
                                            changedInstance3 = startRestartGroup.changedInstance(legacyTextFieldState2) | (i46 == 16384) | (i44 == 2048) | startRestartGroup.changedInstance(offsetMapping2) | startRestartGroup.changedInstance(textFieldSelectionManager);
                                            Object rememberedValue172 = startRestartGroup.rememberedValue();
                                            if (changedInstance3) {
                                            }
                                            final LegacyTextFieldState legacyTextFieldState52 = legacyTextFieldState2;
                                            final TextFieldSelectionManager textFieldSelectionManager32 = textFieldSelectionManager;
                                            final boolean z282 = z12;
                                            focusRequester = focusRequester2;
                                            z16 = z27;
                                            obj3 = (Function1) new Function1<Offset, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$pointerModifier$2$1
                                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                {
                                                    super(1);
                                                }

                                                @Override // kotlin.jvm.functions.Function1
                                                public /* bridge */ /* synthetic */ Unit invoke(Offset offset) {
                                                    m1419invokek4lQ0M(offset.m4561unboximpl());
                                                    return Unit.INSTANCE;
                                                }

                                                /* renamed from: invoke-k-4lQ0M, reason: not valid java name */
                                                public final void m1419invokek4lQ0M(long j) {
                                                    CoreTextFieldKt.tapToFocus(LegacyTextFieldState.this, focusRequester2, !z282);
                                                    if (LegacyTextFieldState.this.getHasFocus() && z27) {
                                                        if (LegacyTextFieldState.this.getHandleState() != HandleState.Selection) {
                                                            TextLayoutResultProxy layoutResult = LegacyTextFieldState.this.getLayoutResult();
                                                            if (layoutResult != null) {
                                                                LegacyTextFieldState legacyTextFieldState62 = LegacyTextFieldState.this;
                                                                TextFieldDelegate.INSTANCE.m1515setCursorOffsetULxng0E$foundation_release(j, layoutResult, legacyTextFieldState62.getProcessor(), offsetMapping2, legacyTextFieldState62.getOnValueChange());
                                                                if (legacyTextFieldState62.getTextDelegate().getText().length() > 0) {
                                                                    legacyTextFieldState62.setHandleState(HandleState.Cursor);
                                                                    return;
                                                                }
                                                                return;
                                                            }
                                                            return;
                                                        }
                                                        textFieldSelectionManager32.m1874deselect_kEHs6E$foundation_release(Offset.m4540boximpl(j));
                                                    }
                                                }
                                            };
                                            startRestartGroup.updateRememberedValue(obj3);
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            FocusRequester focusRequester32 = focusRequester;
                                            z17 = z16;
                                            State state22 = state;
                                            Modifier pointerHoverIcon$default2 = PointerIconKt.pointerHoverIcon$default(SelectionGesturesKt.selectionGestureInput(TextFieldPressGestureFilterKt.tapPressTextFieldModifier(updateSelectionTouchMode2, mutableInteractionSource7, z16, (Function1) obj3), textFieldSelectionManager.getMouseSelectionObserver(), textFieldSelectionManager.getTouchSelectionObserver()), TextPointerIcon_androidKt.getTextPointerIcon(), false, 2, null);
                                            Modifier.Companion companion42 = Modifier.INSTANCE;
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705124313, "CC(remember):CoreTextField.kt#9igjgp");
                                            changedInstance4 = startRestartGroup.changedInstance(legacyTextFieldState2) | (i42 == 4) | startRestartGroup.changedInstance(offsetMapping2);
                                            Object rememberedValue182 = startRestartGroup.rememberedValue();
                                            if (changedInstance4) {
                                            }
                                            textFieldValue2 = textFieldValue;
                                            obj4 = (Function1) new Function1<DrawScope, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$drawModifier$1$1
                                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                {
                                                    super(1);
                                                }

                                                @Override // kotlin.jvm.functions.Function1
                                                public /* bridge */ /* synthetic */ Unit invoke(DrawScope drawScope) {
                                                    invoke2(drawScope);
                                                    return Unit.INSTANCE;
                                                }

                                                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                public final void invoke2(DrawScope drawScope) {
                                                    TextLayoutResultProxy layoutResult = LegacyTextFieldState.this.getLayoutResult();
                                                    if (layoutResult != null) {
                                                        TextFieldValue textFieldValue32 = textFieldValue2;
                                                        LegacyTextFieldState legacyTextFieldState62 = LegacyTextFieldState.this;
                                                        OffsetMapping offsetMapping32 = offsetMapping2;
                                                        TextFieldDelegate.INSTANCE.m1513drawQ1vqE60$foundation_release(drawScope.getDrawContext().getCanvas(), textFieldValue32, legacyTextFieldState62.m1444getSelectionPreviewHighlightRanged9O1mEE(), legacyTextFieldState62.m1441getDeletionPreviewHighlightRanged9O1mEE(), offsetMapping32, layoutResult.getValue(), legacyTextFieldState62.getHighlightPaint(), legacyTextFieldState62.getSelectionBackgroundColor());
                                                    }
                                                }
                                            };
                                            startRestartGroup.updateRememberedValue(obj4);
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            final Modifier drawBehind2 = DrawModifierKt.drawBehind(companion42, (Function1) obj4);
                                            Modifier.Companion companion52 = Modifier.INSTANCE;
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705102580, "CC(remember):CoreTextField.kt#9igjgp");
                                            windowInfo2 = windowInfo;
                                            changedInstance5 = startRestartGroup.changedInstance(legacyTextFieldState2) | (i44 == 2048) | startRestartGroup.changed(windowInfo2) | startRestartGroup.changedInstance(textFieldSelectionManager) | (i42 == 4) | startRestartGroup.changedInstance(offsetMapping2);
                                            rememberedValue2 = startRestartGroup.rememberedValue();
                                            if (changedInstance5) {
                                            }
                                            final LegacyTextFieldState legacyTextFieldState62 = legacyTextFieldState2;
                                            final TextFieldValue textFieldValue32 = textFieldValue2;
                                            final TextFieldSelectionManager textFieldSelectionManager42 = textFieldSelectionManager;
                                            z18 = z17;
                                            windowInfo3 = windowInfo2;
                                            rememberedValue2 = (Function1) new Function1<LayoutCoordinates, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$onPositionedModifier$1$1
                                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                {
                                                    super(1);
                                                }

                                                @Override // kotlin.jvm.functions.Function1
                                                public /* bridge */ /* synthetic */ Unit invoke(LayoutCoordinates layoutCoordinates) {
                                                    invoke2(layoutCoordinates);
                                                    return Unit.INSTANCE;
                                                }

                                                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                public final void invoke2(LayoutCoordinates layoutCoordinates) {
                                                    LegacyTextFieldState.this.setLayoutCoordinates(layoutCoordinates);
                                                    TextLayoutResultProxy layoutResult = LegacyTextFieldState.this.getLayoutResult();
                                                    if (layoutResult != null) {
                                                        layoutResult.setInnerTextFieldCoordinates(layoutCoordinates);
                                                    }
                                                    if (z17) {
                                                        HandleState handleState = LegacyTextFieldState.this.getHandleState();
                                                        HandleState handleState2 = HandleState.Selection;
                                                        LegacyTextFieldState legacyTextFieldState7 = LegacyTextFieldState.this;
                                                        if (handleState == handleState2) {
                                                            if (legacyTextFieldState7.getShowFloatingToolbar() && windowInfo2.isWindowFocused()) {
                                                                textFieldSelectionManager42.showSelectionToolbar$foundation_release();
                                                            } else {
                                                                textFieldSelectionManager42.hideSelectionToolbar$foundation_release();
                                                            }
                                                            LegacyTextFieldState.this.setShowSelectionHandleStart(TextFieldSelectionManagerKt.isSelectionHandleInVisibleBound(textFieldSelectionManager42, true));
                                                            LegacyTextFieldState.this.setShowSelectionHandleEnd(TextFieldSelectionManagerKt.isSelectionHandleInVisibleBound(textFieldSelectionManager42, false));
                                                            LegacyTextFieldState.this.setShowCursorHandle(TextRange.m6837getCollapsedimpl(textFieldValue32.getSelection()));
                                                        } else if (legacyTextFieldState7.getHandleState() == HandleState.Cursor) {
                                                            LegacyTextFieldState.this.setShowCursorHandle(TextFieldSelectionManagerKt.isSelectionHandleInVisibleBound(textFieldSelectionManager42, true));
                                                        }
                                                        CoreTextFieldKt.notifyFocusedRect(LegacyTextFieldState.this, textFieldValue32, offsetMapping2);
                                                        TextLayoutResultProxy layoutResult2 = LegacyTextFieldState.this.getLayoutResult();
                                                        if (layoutResult2 != null) {
                                                            LegacyTextFieldState legacyTextFieldState8 = LegacyTextFieldState.this;
                                                            TextFieldValue textFieldValue4 = textFieldValue32;
                                                            OffsetMapping offsetMapping32 = offsetMapping2;
                                                            TextInputSession inputSession = legacyTextFieldState8.getInputSession();
                                                            if (inputSession == null || !legacyTextFieldState8.getHasFocus()) {
                                                                return;
                                                            }
                                                            TextFieldDelegate.INSTANCE.updateTextLayoutResult$foundation_release(inputSession, textFieldValue4, offsetMapping32, layoutResult2);
                                                        }
                                                    }
                                                }
                                            };
                                            startRestartGroup.updateRememberedValue(rememberedValue2);
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            final Modifier onGloballyPositioned3 = OnGloballyPositionedModifierKt.onGloballyPositioned(companion52, (Function1) rememberedValue2);
                                            final VisualTransformation visualTransformation52 = visualTransformation4;
                                            CoreTextFieldSemanticsModifier coreTextFieldSemanticsModifier2 = new CoreTextFieldSemanticsModifier(transformedText2, textFieldValue, legacyTextFieldState2, z12, z18, visualTransformation52 instanceof PasswordVisualTransformation, offsetMapping2, textFieldSelectionManager, imeOptions8, focusRequester32);
                                            legacyTextFieldState3 = legacyTextFieldState2;
                                            Modifier cursor2 = TextFieldCursorKt.cursor(Modifier.INSTANCE, legacyTextFieldState3, textFieldValue, offsetMapping2, brush4, (z18 || z12 || !windowInfo3.isWindowFocused() || legacyTextFieldState2.hasHighlight()) ? false : true);
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705033225, "CC(remember):CoreTextField.kt#9igjgp");
                                            changedInstance6 = startRestartGroup.changedInstance(textFieldSelectionManager);
                                            Object rememberedValue192 = startRestartGroup.rememberedValue();
                                            if (changedInstance6) {
                                            }
                                            rememberedValue192 = (Function1) new Function1<DisposableEffectScope, DisposableEffectResult>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$3$1
                                                {
                                                    super(1);
                                                }

                                                @Override // kotlin.jvm.functions.Function1
                                                public final DisposableEffectResult invoke(DisposableEffectScope disposableEffectScope) {
                                                    final TextFieldSelectionManager textFieldSelectionManager5 = TextFieldSelectionManager.this;
                                                    return new DisposableEffectResult() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$3$1$invoke$$inlined$onDispose$1
                                                        @Override // androidx.compose.runtime.DisposableEffectResult
                                                        public void dispose() {
                                                            TextFieldSelectionManager.this.hideSelectionToolbar$foundation_release();
                                                        }
                                                    };
                                                }
                                            };
                                            startRestartGroup.updateRememberedValue(rememberedValue192);
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            EffectsKt.DisposableEffect(textFieldSelectionManager, (Function1<? super DisposableEffectScope, ? extends DisposableEffectResult>) rememberedValue192, startRestartGroup, 0);
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705030115, "CC(remember):CoreTextField.kt#9igjgp");
                                            changedInstance7 = startRestartGroup.changedInstance(legacyTextFieldState3) | startRestartGroup.changedInstance(textInputService2) | (i42 == 4) | ((i47 <= 32 && startRestartGroup.changed(imeOptions8)) || (i45 & 48) == 32);
                                            rememberedValue3 = startRestartGroup.rememberedValue();
                                            if (!changedInstance7) {
                                            }
                                            rememberedValue3 = (Function1) new Function1<DisposableEffectScope, DisposableEffectResult>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$4$1
                                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                {
                                                    super(1);
                                                }

                                                @Override // kotlin.jvm.functions.Function1
                                                public final DisposableEffectResult invoke(DisposableEffectScope disposableEffectScope) {
                                                    if (LegacyTextFieldState.this.getHasFocus()) {
                                                        LegacyTextFieldState.this.setInputSession(TextFieldDelegate.INSTANCE.restartInput$foundation_release(textInputService2, textFieldValue, LegacyTextFieldState.this.getProcessor(), imeOptions8, LegacyTextFieldState.this.getOnValueChange(), LegacyTextFieldState.this.getOnImeActionPerformed()));
                                                    }
                                                    return new DisposableEffectResult() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$4$1$invoke$$inlined$onDispose$1
                                                        @Override // androidx.compose.runtime.DisposableEffectResult
                                                        public void dispose() {
                                                        }
                                                    };
                                                }
                                            };
                                            startRestartGroup.updateRememberedValue(rememberedValue3);
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            EffectsKt.DisposableEffect(imeOptions8, (Function1<? super DisposableEffectScope, ? extends DisposableEffectResult>) rememberedValue3, startRestartGroup, (i45 >> 3) & 14);
                                            final int i482 = i33;
                                            Modifier m1522textFieldKeyInput2WJ9YEU2 = TextFieldKeyInputKt.m1522textFieldKeyInput2WJ9YEU(Modifier.INSTANCE, legacyTextFieldState3, textFieldSelectionManager, textFieldValue, legacyTextFieldState3.getOnValueChange(), !z12, i482 == 1, offsetMapping2, undoManager, imeOptions8.getImeAction());
                                            if (KeyboardType.m7062equalsimpl0(imeOptions8.getKeyboardType(), KeyboardType.INSTANCE.m7081getPasswordPjHm6EE())) {
                                            }
                                            Modifier.Companion companion62 = Modifier.INSTANCE;
                                            boolean CoreTextField$lambda$112 = CoreTextField$lambda$11(state22);
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1704991998, "CC(remember):CoreTextField.kt#9igjgp");
                                            final LegacyPlatformTextInputServiceAdapter legacyPlatformTextInputServiceAdapter32 = legacyPlatformTextInputServiceAdapter;
                                            changed = startRestartGroup.changed(z29) | startRestartGroup.changedInstance(legacyPlatformTextInputServiceAdapter32);
                                            Object rememberedValue202 = startRestartGroup.rememberedValue();
                                            if (changed) {
                                            }
                                            rememberedValue202 = (Function0) new Function0<Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$stylusHandwritingModifier$1$1
                                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                {
                                                    super(0);
                                                }

                                                @Override // kotlin.jvm.functions.Function0
                                                public /* bridge */ /* synthetic */ Unit invoke() {
                                                    invoke2();
                                                    return Unit.INSTANCE;
                                                }

                                                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                public final void invoke2() {
                                                    if (z29) {
                                                        legacyPlatformTextInputServiceAdapter32.startStylusHandwriting();
                                                    }
                                                }
                                            };
                                            startRestartGroup.updateRememberedValue(rememberedValue202);
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            Modifier stylusHandwriting2 = StylusHandwritingKt.stylusHandwriting(companion62, CoreTextField$lambda$112, z29, (Function0) rememberedValue202);
                                            ProvidableCompositionLocal<Color> localAutofillHighlightColor2 = AutofillHighlightKt.getLocalAutofillHighlightColor();
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, str);
                                            Object consume102 = startRestartGroup.consume(localAutofillHighlightColor2);
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            final long m4802unboximpl2 = ((Color) consume102).m4802unboximpl();
                                            Modifier.Companion companion72 = Modifier.INSTANCE;
                                            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1704957026, "CC(remember):CoreTextField.kt#9igjgp");
                                            changedInstance8 = startRestartGroup.changedInstance(legacyTextFieldState3) | startRestartGroup.changed(m4802unboximpl2);
                                            rememberedValue4 = startRestartGroup.rememberedValue();
                                            if (!changedInstance8) {
                                            }
                                            rememberedValue4 = (Function1) new Function1<DrawScope, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$drawDecorationModifier$1$1
                                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                {
                                                    super(1);
                                                }

                                                @Override // kotlin.jvm.functions.Function1
                                                public /* bridge */ /* synthetic */ Unit invoke(DrawScope drawScope) {
                                                    invoke2(drawScope);
                                                    return Unit.INSTANCE;
                                                }

                                                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                public final void invoke2(DrawScope drawScope) {
                                                    if (LegacyTextFieldState.this.getAutofillHighlightOn() || LegacyTextFieldState.this.getJustAutofilled()) {
                                                        DrawScope.m5337drawRectnJ9OG0$default(drawScope, m4802unboximpl2, 0L, 0L, 0.0f, null, null, 0, 126, null);
                                                    }
                                                }
                                            };
                                            startRestartGroup.updateRememberedValue(rememberedValue4);
                                            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                            Modifier onGloballyPositioned22 = OnGloballyPositionedModifierKt.onGloballyPositioned(TextFieldScrollKt.textFieldScrollable(previewKeyEventToDeselectOnBack(TextFieldFocusModifier_androidKt.interceptDPadAndMoveFocus(LegacyAdaptingPlatformTextInputModifierNodeKt.legacyTextInputAdapter(modifier6.then(DrawModifierKt.drawBehind(companion72, (Function1) rememberedValue4)), legacyPlatformTextInputServiceAdapter32, legacyTextFieldState3, textFieldSelectionManager).then(stylusHandwriting2).then(textFieldFocusModifier), legacyTextFieldState3, focusManager), legacyTextFieldState3, textFieldSelectionManager).then(m1522textFieldKeyInput2WJ9YEU2), textFieldScrollerPosition5, mutableInteractionSource7, z18).then(pointerHoverIcon$default2).then(coreTextFieldSemanticsModifier2), new Function1<LayoutCoordinates, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$decorationBoxModifier$1
                                                {
                                                    super(1);
                                                }

                                                @Override // kotlin.jvm.functions.Function1
                                                public /* bridge */ /* synthetic */ Unit invoke(LayoutCoordinates layoutCoordinates) {
                                                    invoke2(layoutCoordinates);
                                                    return Unit.INSTANCE;
                                                }

                                                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                public final void invoke2(LayoutCoordinates layoutCoordinates) {
                                                    TextLayoutResultProxy layoutResult = LegacyTextFieldState.this.getLayoutResult();
                                                    if (layoutResult == null) {
                                                        return;
                                                    }
                                                    layoutResult.setDecorationBoxCoordinates(layoutCoordinates);
                                                }
                                            });
                                            if (z18) {
                                            }
                                            if (z19) {
                                            }
                                            final Modifier modifier72 = companion;
                                            final Modifier modifier82 = modifier5;
                                            boolean z302 = z18;
                                            final BringIntoViewRequester bringIntoViewRequester32 = bringIntoViewRequester;
                                            final boolean z312 = z12;
                                            final TextStyle textStyle62 = textStyle4;
                                            final Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit> function332 = m1418getLambda1$foundation_release;
                                            final OffsetMapping offsetMapping32 = offsetMapping;
                                            CoreTextFieldRootBox(onGloballyPositioned22, textFieldSelectionManager, ComposableLambdaKt.rememberComposableLambda(-492537660, true, new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$5
                                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                /* JADX WARN: Multi-variable type inference failed */
                                                {
                                                    super(2);
                                                }

                                                @Override // kotlin.jvm.functions.Function2
                                                public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                                                    invoke(composer3, num.intValue());
                                                    return Unit.INSTANCE;
                                                }

                                                public final void invoke(Composer composer3, int i49) {
                                                    ComposerKt.sourceInformation(composer3, "C555@26133L5372,555@26119L5386:CoreTextField.kt#423gt5");
                                                    if (!composer3.shouldExecute((i49 & 3) != 2, i49 & 1)) {
                                                        composer3.skipToGroupEnd();
                                                        return;
                                                    }
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventStart(-492537660, i49, -1, "androidx.compose.foundation.text.CoreTextField.<anonymous> (CoreTextField.kt:555)");
                                                    }
                                                    Function3<Function2<? super Composer, ? super Integer, Unit>, Composer, Integer, Unit> function34 = function332;
                                                    final LegacyTextFieldState legacyTextFieldState7 = legacyTextFieldState3;
                                                    final TextStyle textStyle7 = textStyle62;
                                                    final int i50 = i41;
                                                    final int i51 = i482;
                                                    final TextFieldScrollerPosition textFieldScrollerPosition6 = textFieldScrollerPosition5;
                                                    final TextFieldValue textFieldValue4 = textFieldValue;
                                                    final VisualTransformation visualTransformation6 = visualTransformation52;
                                                    final Modifier modifier9 = modifier82;
                                                    final Modifier modifier10 = drawBehind2;
                                                    final Modifier modifier11 = onGloballyPositioned3;
                                                    final Modifier modifier12 = modifier72;
                                                    final BringIntoViewRequester bringIntoViewRequester4 = bringIntoViewRequester32;
                                                    final TextFieldSelectionManager textFieldSelectionManager5 = textFieldSelectionManager;
                                                    final boolean z32 = z19;
                                                    final boolean z33 = z312;
                                                    final Function1<? super TextLayoutResult, Unit> function15 = function14;
                                                    final OffsetMapping offsetMapping4 = offsetMapping32;
                                                    final Density density3 = density2;
                                                    function34.invoke(ComposableLambdaKt.rememberComposableLambda(-1835647873, true, new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$5.1
                                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                        /* JADX WARN: Multi-variable type inference failed */
                                                        {
                                                            super(2);
                                                        }

                                                        @Override // kotlin.jvm.functions.Function2
                                                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer4, Integer num) {
                                                            invoke(composer4, num.intValue());
                                                            return Unit.INSTANCE;
                                                        }

                                                        public final void invoke(Composer composer4, int i52) {
                                                            ComposerKt.sourceInformation(composer4, "C569@26984L22,578@27371L4124,578@27335L4160:CoreTextField.kt#423gt5");
                                                            if (composer4.shouldExecute((i52 & 3) != 2, i52 & 1)) {
                                                                if (ComposerKt.isTraceInProgress()) {
                                                                    ComposerKt.traceEventStart(-1835647873, i52, -1, "androidx.compose.foundation.text.CoreTextField.<anonymous>.<anonymous> (CoreTextField.kt:558)");
                                                                }
                                                                Modifier heightInLines = HeightInLinesModifierKt.heightInLines(SizeKt.m1133heightInVpY3zN4$default(Modifier.INSTANCE, LegacyTextFieldState.this.m1442getMinHeightForSingleLineFieldD9Ej5fM(), 0.0f, 2, null), textStyle7, i50, i51);
                                                                TextFieldScrollerPosition textFieldScrollerPosition7 = textFieldScrollerPosition6;
                                                                TextFieldValue textFieldValue5 = textFieldValue4;
                                                                VisualTransformation visualTransformation7 = visualTransformation6;
                                                                ComposerKt.sourceInformationMarkerStart(composer4, 713003803, "CC(remember):CoreTextField.kt#9igjgp");
                                                                boolean changedInstance11 = composer4.changedInstance(LegacyTextFieldState.this);
                                                                final LegacyTextFieldState legacyTextFieldState8 = LegacyTextFieldState.this;
                                                                Object rememberedValue21 = composer4.rememberedValue();
                                                                if (changedInstance11 || rememberedValue21 == Composer.INSTANCE.getEmpty()) {
                                                                    rememberedValue21 = (Function0) new Function0<TextLayoutResultProxy>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$5$1$coreTextFieldModifier$1$1
                                                                        {
                                                                            super(0);
                                                                        }

                                                                        /* JADX WARN: Can't rename method to resolve collision */
                                                                        @Override // kotlin.jvm.functions.Function0
                                                                        public final TextLayoutResultProxy invoke() {
                                                                            return LegacyTextFieldState.this.getLayoutResult();
                                                                        }
                                                                    };
                                                                    composer4.updateRememberedValue(rememberedValue21);
                                                                }
                                                                ComposerKt.sourceInformationMarkerEnd(composer4);
                                                                Modifier bringIntoViewRequester5 = BringIntoViewRequesterKt.bringIntoViewRequester(TextFieldSizeKt.textFieldMinSize(TextFieldScroll_androidKt.textFieldScroll(heightInLines, textFieldScrollerPosition7, textFieldValue5, visualTransformation7, (Function0) rememberedValue21).then(modifier9).then(modifier10), textStyle7).then(modifier11).then(modifier12), bringIntoViewRequester4);
                                                                final TextFieldSelectionManager textFieldSelectionManager6 = textFieldSelectionManager5;
                                                                final LegacyTextFieldState legacyTextFieldState9 = LegacyTextFieldState.this;
                                                                final boolean z34 = z32;
                                                                final boolean z35 = z33;
                                                                final Function1<? super TextLayoutResult, Unit> function16 = function15;
                                                                final TextFieldValue textFieldValue6 = textFieldValue4;
                                                                final OffsetMapping offsetMapping5 = offsetMapping4;
                                                                final Density density4 = density3;
                                                                final int i53 = i51;
                                                                SimpleLayoutKt.SimpleLayout(bringIntoViewRequester5, ComposableLambdaKt.rememberComposableLambda(-1172467467, true, new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt.CoreTextField.5.1.1
                                                                    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                                    /* JADX WARN: Multi-variable type inference failed */
                                                                    {
                                                                        super(2);
                                                                    }

                                                                    @Override // kotlin.jvm.functions.Function2
                                                                    public /* bridge */ /* synthetic */ Unit invoke(Composer composer5, Integer num) {
                                                                        invoke(composer5, num.intValue());
                                                                        return Unit.INSTANCE;
                                                                    }

                                                                    /* JADX WARN: Code restructure failed: missing block: B:26:0x00fa, code lost:
                                                                    
                                                                        if (r3 != false) goto L32;
                                                                     */
                                                                    /*
                                                                        Code decompiled incorrectly, please refer to instructions dump.
                                                                    */
                                                                    public final void invoke(Composer composer5, int i54) {
                                                                        ComposerKt.sourceInformation(composer5, "C579@27389L3496,644@30903L358:CoreTextField.kt#423gt5");
                                                                        boolean z36 = true;
                                                                        if (!composer5.shouldExecute((i54 & 3) != 2, i54 & 1)) {
                                                                            composer5.skipToGroupEnd();
                                                                            return;
                                                                        }
                                                                        if (ComposerKt.isTraceInProgress()) {
                                                                            ComposerKt.traceEventStart(-1172467467, i54, -1, "androidx.compose.foundation.text.CoreTextField.<anonymous>.<anonymous>.<anonymous> (CoreTextField.kt:579)");
                                                                        }
                                                                        final LegacyTextFieldState legacyTextFieldState10 = legacyTextFieldState9;
                                                                        final Function1<? super TextLayoutResult, Unit> function17 = function16;
                                                                        final TextFieldValue textFieldValue7 = textFieldValue6;
                                                                        final OffsetMapping offsetMapping6 = offsetMapping5;
                                                                        final Density density5 = density4;
                                                                        final int i55 = i53;
                                                                        MeasurePolicy measurePolicy = new MeasurePolicy() { // from class: androidx.compose.foundation.text.CoreTextFieldKt.CoreTextField.5.1.1.2
                                                                            @Override // androidx.compose.p000ui.layout.MeasurePolicy
                                                                            /* renamed from: measure-3p2s80s */
                                                                            public MeasureResult mo405measure3p2s80s(MeasureScope measureScope, List<? extends Measurable> list, long j) {
                                                                                Snapshot.Companion companion8 = Snapshot.INSTANCE;
                                                                                LegacyTextFieldState legacyTextFieldState11 = LegacyTextFieldState.this;
                                                                                Snapshot currentThreadSnapshot = companion8.getCurrentThreadSnapshot();
                                                                                Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                                                                                Snapshot makeCurrentNonObservable = companion8.makeCurrentNonObservable(currentThreadSnapshot);
                                                                                try {
                                                                                    TextLayoutResultProxy layoutResult = legacyTextFieldState11.getLayoutResult();
                                                                                    TextLayoutResult value = layoutResult != null ? layoutResult.getValue() : null;
                                                                                    Triple<Integer, Integer, TextLayoutResult> m1514layout_EkL_Y$foundation_release = TextFieldDelegate.INSTANCE.m1514layout_EkL_Y$foundation_release(LegacyTextFieldState.this.getTextDelegate(), j, measureScope.getLayoutDirection(), value);
                                                                                    int intValue = m1514layout_EkL_Y$foundation_release.component1().intValue();
                                                                                    int intValue2 = m1514layout_EkL_Y$foundation_release.component2().intValue();
                                                                                    TextLayoutResult component3 = m1514layout_EkL_Y$foundation_release.component3();
                                                                                    if (!Intrinsics.areEqual(value, component3)) {
                                                                                        LegacyTextFieldState.this.setLayoutResult(new TextLayoutResultProxy(component3, null, layoutResult != null ? layoutResult.getDecorationBoxCoordinates() : null, 2, null));
                                                                                        function17.invoke(component3);
                                                                                        CoreTextFieldKt.notifyFocusedRect(LegacyTextFieldState.this, textFieldValue7, offsetMapping6);
                                                                                    }
                                                                                    LegacyTextFieldState.this.m1446setMinHeightForSingleLineField0680j_4(density5.mo746toDpu2uoSUM(i55 == 1 ? TextDelegateKt.ceilToIntPx(component3.getLineBottom(0)) : 0));
                                                                                    return measureScope.layout(intValue, intValue2, MapsKt.mapOf(TuplesKt.m224to(AlignmentLineKt.getFirstBaseline(), Integer.valueOf(Math.round(component3.getFirstBaseline()))), TuplesKt.m224to(AlignmentLineKt.getLastBaseline(), Integer.valueOf(Math.round(component3.getLastBaseline())))), new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$5$1$1$2$measure$2
                                                                                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                                                        public final void invoke2(Placeable.PlacementScope placementScope) {
                                                                                        }

                                                                                        @Override // kotlin.jvm.functions.Function1
                                                                                        public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope) {
                                                                                            invoke2(placementScope);
                                                                                            return Unit.INSTANCE;
                                                                                        }
                                                                                    });
                                                                                } finally {
                                                                                    companion8.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                                                                }
                                                                            }

                                                                            @Override // androidx.compose.p000ui.layout.MeasurePolicy
                                                                            public int maxIntrinsicWidth(IntrinsicMeasureScope intrinsicMeasureScope, List<? extends IntrinsicMeasurable> list, int i56) {
                                                                                LegacyTextFieldState.this.getTextDelegate().layoutIntrinsics(intrinsicMeasureScope.getLayoutDirection());
                                                                                return LegacyTextFieldState.this.getTextDelegate().getMaxIntrinsicWidth();
                                                                            }
                                                                        };
                                                                        ComposerKt.sourceInformationMarkerStart(composer5, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                                                                        Modifier.Companion companion8 = Modifier.INSTANCE;
                                                                        int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer5, 0);
                                                                        CompositionLocalMap currentCompositionLocalMap = composer5.getCurrentCompositionLocalMap();
                                                                        Modifier materializeModifier = ComposedModifierKt.materializeModifier(composer5, companion8);
                                                                        Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                                                        ComposerKt.sourceInformationMarkerStart(composer5, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                                                                        if (!(composer5.getApplier() instanceof Applier)) {
                                                                            ComposablesKt.invalidApplier();
                                                                        }
                                                                        composer5.startReusableNode();
                                                                        if (composer5.getInserting()) {
                                                                            composer5.createNode(constructor);
                                                                        } else {
                                                                            composer5.useNode();
                                                                        }
                                                                        Composer m4230constructorimpl = Updater.m4230constructorimpl(composer5);
                                                                        Updater.m4237setimpl(m4230constructorimpl, measurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                                                        Updater.m4237setimpl(m4230constructorimpl, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                                                        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                                                        if (m4230constructorimpl.getInserting() || !Intrinsics.areEqual(m4230constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                                                            m4230constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                                                            m4230constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                                                        }
                                                                        Updater.m4237setimpl(m4230constructorimpl, materializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                                                        ComposerKt.sourceInformationMarkerStart(composer5, -1679992992, "C:CoreTextField.kt#423gt5");
                                                                        ComposerKt.sourceInformationMarkerEnd(composer5);
                                                                        composer5.endNode();
                                                                        ComposerKt.sourceInformationMarkerEnd(composer5);
                                                                        ComposerKt.sourceInformationMarkerEnd(composer5);
                                                                        TextFieldSelectionManager textFieldSelectionManager7 = TextFieldSelectionManager.this;
                                                                        if (legacyTextFieldState9.getHandleState() != HandleState.None && legacyTextFieldState9.getLayoutCoordinates() != null) {
                                                                            LayoutCoordinates layoutCoordinates = legacyTextFieldState9.getLayoutCoordinates();
                                                                            Intrinsics.checkNotNull(layoutCoordinates);
                                                                            if (layoutCoordinates.isAttached()) {
                                                                            }
                                                                        }
                                                                        z36 = false;
                                                                        CoreTextFieldKt.SelectionToolbarAndHandles(textFieldSelectionManager7, z36, composer5, 0);
                                                                        if (legacyTextFieldState9.getHandleState() == HandleState.Cursor && !z35 && z34) {
                                                                            composer5.startReplaceGroup(-7167858);
                                                                            ComposerKt.sourceInformation(composer5, "656@31423L40");
                                                                            CoreTextFieldKt.TextFieldCursorHandle(TextFieldSelectionManager.this, composer5, 0);
                                                                            composer5.endReplaceGroup();
                                                                        } else {
                                                                            composer5.startReplaceGroup(-7090978);
                                                                            composer5.endReplaceGroup();
                                                                        }
                                                                        if (ComposerKt.isTraceInProgress()) {
                                                                            ComposerKt.traceEventEnd();
                                                                        }
                                                                    }
                                                                }, composer4, 54), composer4, 48, 0);
                                                                if (ComposerKt.isTraceInProgress()) {
                                                                    ComposerKt.traceEventEnd();
                                                                    return;
                                                                }
                                                                return;
                                                            }
                                                            composer4.skipToGroupEnd();
                                                        }
                                                    }, composer3, 54), composer3, 6);
                                                    if (ComposerKt.isTraceInProgress()) {
                                                        ComposerKt.traceEventEnd();
                                                    }
                                                }
                                            }, startRestartGroup, 54), startRestartGroup, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP);
                                            if (ComposerKt.isTraceInProgress()) {
                                            }
                                            function32 = function332;
                                            i28 = i41;
                                            composer2 = startRestartGroup;
                                            function13 = function14;
                                            imeOptions2 = imeOptions8;
                                            textFieldScrollerPosition2 = textFieldScrollerPosition3;
                                            mutableInteractionSource3 = mutableInteractionSource7;
                                            brush2 = brush4;
                                            z6 = z302;
                                            keyboardActions2 = keyboardActions4;
                                            modifier3 = modifier6;
                                            i29 = i482;
                                            z4 = z12;
                                            z5 = z10;
                                            textStyle3 = textStyle4;
                                            visualTransformation2 = visualTransformation52;
                                        }
                                    } else {
                                        legacyTextFieldState = legacyTextFieldState4;
                                    }
                                    z11 = true;
                                    changedInstance = changedInstance10 | z11 | startRestartGroup.changedInstance(offsetMapping2) | startRestartGroup.changedInstance(coroutineScope) | startRestartGroup.changedInstance(bringIntoViewRequester2) | startRestartGroup.changedInstance(textFieldSelectionManager2);
                                    Object rememberedValue152 = startRestartGroup.rememberedValue();
                                    if (!changedInstance) {
                                    }
                                    final ImeOptions imeOptions92 = imeOptions4;
                                    final boolean z262 = z8;
                                    Object obj52 = new Function1<FocusState, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$focusModifier$1$1
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        {
                                            super(1);
                                        }

                                        @Override // kotlin.jvm.functions.Function1
                                        public /* bridge */ /* synthetic */ Unit invoke(FocusState focusState) {
                                            invoke2(focusState);
                                            return Unit.INSTANCE;
                                        }

                                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                        public final void invoke2(FocusState focusState) {
                                            TextLayoutResultProxy layoutResult;
                                            if (LegacyTextFieldState.this.getHasFocus() != focusState.isFocused()) {
                                                LegacyTextFieldState.this.setHasFocus(focusState.isFocused());
                                                if (!LegacyTextFieldState.this.getHasFocus() || !z25 || z262) {
                                                    CoreTextFieldKt.endInputSession(LegacyTextFieldState.this);
                                                } else {
                                                    CoreTextFieldKt.startInputSession(textInputService3, LegacyTextFieldState.this, textFieldValue, imeOptions92, offsetMapping2);
                                                }
                                                if (focusState.isFocused() && (layoutResult = LegacyTextFieldState.this.getLayoutResult()) != null) {
                                                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new CoreTextFieldKt$CoreTextField$focusModifier$1$1$1$1(bringIntoViewRequester2, textFieldValue, LegacyTextFieldState.this, layoutResult, offsetMapping2, null), 3, null);
                                                }
                                                if (focusState.isFocused()) {
                                                    return;
                                                }
                                                TextFieldSelectionManager.m1871deselect_kEHs6E$foundation_release$default(textFieldSelectionManager2, null, 1, null);
                                            }
                                        }
                                    };
                                    legacyTextFieldState2 = legacyTextFieldState;
                                    z12 = z262;
                                    textInputService = textInputService3;
                                    imeOptions5 = imeOptions92;
                                    textFieldSelectionManager = textFieldSelectionManager2;
                                    bringIntoViewRequester = bringIntoViewRequester2;
                                    visualTransformation4 = visualTransformation3;
                                    str = "CC(<get-current>):CompositionLocal.kt#9igjgp";
                                    z13 = z25;
                                    obj2 = (Function1) obj52;
                                    startRestartGroup.updateRememberedValue(obj2);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    Modifier textFieldFocusModifier2 = TextFieldGestureModifiersKt.textFieldFocusModifier(companion2, z13, focusRequester2, mutableInteractionSource7, (Function1) obj2);
                                    State rememberUpdatedState2 = SnapshotStateKt.rememberUpdatedState(Boolean.valueOf((z13 || z12) ? false : true), startRestartGroup, 0);
                                    Unit unit2 = Unit.INSTANCE;
                                    final boolean z272 = z13;
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705201263, "CC(remember):CoreTextField.kt#9igjgp");
                                    boolean changed42 = startRestartGroup.changed(rememberUpdatedState2) | startRestartGroup.changedInstance(legacyTextFieldState2) | startRestartGroup.changedInstance(textInputService) | startRestartGroup.changedInstance(textFieldSelectionManager);
                                    TextInputService textInputService42 = textInputService;
                                    if (i47 > 32) {
                                    }
                                    imeOptions6 = imeOptions5;
                                    if ((i45 & 48) != 32) {
                                    }
                                    z14 = true;
                                    z15 = changed42 | z14;
                                    Object rememberedValue1622 = startRestartGroup.rememberedValue();
                                    if (z15) {
                                    }
                                    ImeOptions imeOptions1022 = imeOptions6;
                                    state = rememberUpdatedState2;
                                    textInputService2 = textInputService42;
                                    imeOptions7 = imeOptions1022;
                                    coreTextFieldKt$CoreTextField$2$1 = new CoreTextFieldKt$CoreTextField$2$1(legacyTextFieldState2, rememberUpdatedState2, textInputService42, textFieldSelectionManager, imeOptions1022, null);
                                    startRestartGroup.updateRememberedValue(coreTextFieldKt$CoreTextField$2$1);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    imeOptions8 = imeOptions7;
                                    EffectsKt.LaunchedEffect(unit2, (Function2<? super CoroutineScope, ? super Continuation<? super Unit>, ? extends Object>) coreTextFieldKt$CoreTextField$2$1, startRestartGroup, 6);
                                    Modifier.Companion companion322 = Modifier.INSTANCE;
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705168925, "CC(remember):CoreTextField.kt#9igjgp");
                                    changedInstance2 = startRestartGroup.changedInstance(legacyTextFieldState2);
                                    rememberedValue = startRestartGroup.rememberedValue();
                                    if (!changedInstance2) {
                                    }
                                    rememberedValue = (Function1) new Function1<Boolean, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$pointerModifier$1$1
                                        {
                                            super(1);
                                        }

                                        @Override // kotlin.jvm.functions.Function1
                                        public /* bridge */ /* synthetic */ Unit invoke(Boolean bool) {
                                            invoke(bool.booleanValue());
                                            return Unit.INSTANCE;
                                        }

                                        public final void invoke(boolean z2822) {
                                            LegacyTextFieldState.this.setInTouchMode(z2822);
                                        }
                                    };
                                    startRestartGroup.updateRememberedValue(rememberedValue);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    Modifier updateSelectionTouchMode22 = SelectionGesturesKt.updateSelectionTouchMode(companion322, (Function1) rememberedValue);
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705164890, "CC(remember):CoreTextField.kt#9igjgp");
                                    changedInstance3 = startRestartGroup.changedInstance(legacyTextFieldState2) | (i46 == 16384) | (i44 == 2048) | startRestartGroup.changedInstance(offsetMapping2) | startRestartGroup.changedInstance(textFieldSelectionManager);
                                    Object rememberedValue1722 = startRestartGroup.rememberedValue();
                                    if (changedInstance3) {
                                    }
                                    final LegacyTextFieldState legacyTextFieldState522 = legacyTextFieldState2;
                                    final TextFieldSelectionManager textFieldSelectionManager322 = textFieldSelectionManager;
                                    final boolean z2822 = z12;
                                    focusRequester = focusRequester2;
                                    z16 = z272;
                                    obj3 = (Function1) new Function1<Offset, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$pointerModifier$2$1
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        {
                                            super(1);
                                        }

                                        @Override // kotlin.jvm.functions.Function1
                                        public /* bridge */ /* synthetic */ Unit invoke(Offset offset) {
                                            m1419invokek4lQ0M(offset.m4561unboximpl());
                                            return Unit.INSTANCE;
                                        }

                                        /* renamed from: invoke-k-4lQ0M, reason: not valid java name */
                                        public final void m1419invokek4lQ0M(long j) {
                                            CoreTextFieldKt.tapToFocus(LegacyTextFieldState.this, focusRequester2, !z2822);
                                            if (LegacyTextFieldState.this.getHasFocus() && z272) {
                                                if (LegacyTextFieldState.this.getHandleState() != HandleState.Selection) {
                                                    TextLayoutResultProxy layoutResult = LegacyTextFieldState.this.getLayoutResult();
                                                    if (layoutResult != null) {
                                                        LegacyTextFieldState legacyTextFieldState622 = LegacyTextFieldState.this;
                                                        TextFieldDelegate.INSTANCE.m1515setCursorOffsetULxng0E$foundation_release(j, layoutResult, legacyTextFieldState622.getProcessor(), offsetMapping2, legacyTextFieldState622.getOnValueChange());
                                                        if (legacyTextFieldState622.getTextDelegate().getText().length() > 0) {
                                                            legacyTextFieldState622.setHandleState(HandleState.Cursor);
                                                            return;
                                                        }
                                                        return;
                                                    }
                                                    return;
                                                }
                                                textFieldSelectionManager322.m1874deselect_kEHs6E$foundation_release(Offset.m4540boximpl(j));
                                            }
                                        }
                                    };
                                    startRestartGroup.updateRememberedValue(obj3);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    FocusRequester focusRequester322 = focusRequester;
                                    z17 = z16;
                                    State state222 = state;
                                    Modifier pointerHoverIcon$default22 = PointerIconKt.pointerHoverIcon$default(SelectionGesturesKt.selectionGestureInput(TextFieldPressGestureFilterKt.tapPressTextFieldModifier(updateSelectionTouchMode22, mutableInteractionSource7, z16, (Function1) obj3), textFieldSelectionManager.getMouseSelectionObserver(), textFieldSelectionManager.getTouchSelectionObserver()), TextPointerIcon_androidKt.getTextPointerIcon(), false, 2, null);
                                    Modifier.Companion companion422 = Modifier.INSTANCE;
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705124313, "CC(remember):CoreTextField.kt#9igjgp");
                                    changedInstance4 = startRestartGroup.changedInstance(legacyTextFieldState2) | (i42 == 4) | startRestartGroup.changedInstance(offsetMapping2);
                                    Object rememberedValue1822 = startRestartGroup.rememberedValue();
                                    if (changedInstance4) {
                                    }
                                    textFieldValue2 = textFieldValue;
                                    obj4 = (Function1) new Function1<DrawScope, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$drawModifier$1$1
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        {
                                            super(1);
                                        }

                                        @Override // kotlin.jvm.functions.Function1
                                        public /* bridge */ /* synthetic */ Unit invoke(DrawScope drawScope) {
                                            invoke2(drawScope);
                                            return Unit.INSTANCE;
                                        }

                                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                        public final void invoke2(DrawScope drawScope) {
                                            TextLayoutResultProxy layoutResult = LegacyTextFieldState.this.getLayoutResult();
                                            if (layoutResult != null) {
                                                TextFieldValue textFieldValue322 = textFieldValue2;
                                                LegacyTextFieldState legacyTextFieldState622 = LegacyTextFieldState.this;
                                                OffsetMapping offsetMapping322 = offsetMapping2;
                                                TextFieldDelegate.INSTANCE.m1513drawQ1vqE60$foundation_release(drawScope.getDrawContext().getCanvas(), textFieldValue322, legacyTextFieldState622.m1444getSelectionPreviewHighlightRanged9O1mEE(), legacyTextFieldState622.m1441getDeletionPreviewHighlightRanged9O1mEE(), offsetMapping322, layoutResult.getValue(), legacyTextFieldState622.getHighlightPaint(), legacyTextFieldState622.getSelectionBackgroundColor());
                                            }
                                        }
                                    };
                                    startRestartGroup.updateRememberedValue(obj4);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    final Modifier drawBehind22 = DrawModifierKt.drawBehind(companion422, (Function1) obj4);
                                    Modifier.Companion companion522 = Modifier.INSTANCE;
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705102580, "CC(remember):CoreTextField.kt#9igjgp");
                                    windowInfo2 = windowInfo;
                                    changedInstance5 = startRestartGroup.changedInstance(legacyTextFieldState2) | (i44 == 2048) | startRestartGroup.changed(windowInfo2) | startRestartGroup.changedInstance(textFieldSelectionManager) | (i42 == 4) | startRestartGroup.changedInstance(offsetMapping2);
                                    rememberedValue2 = startRestartGroup.rememberedValue();
                                    if (changedInstance5) {
                                    }
                                    final LegacyTextFieldState legacyTextFieldState622 = legacyTextFieldState2;
                                    final TextFieldValue textFieldValue322 = textFieldValue2;
                                    final TextFieldSelectionManager textFieldSelectionManager422 = textFieldSelectionManager;
                                    z18 = z17;
                                    windowInfo3 = windowInfo2;
                                    rememberedValue2 = (Function1) new Function1<LayoutCoordinates, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$onPositionedModifier$1$1
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        {
                                            super(1);
                                        }

                                        @Override // kotlin.jvm.functions.Function1
                                        public /* bridge */ /* synthetic */ Unit invoke(LayoutCoordinates layoutCoordinates) {
                                            invoke2(layoutCoordinates);
                                            return Unit.INSTANCE;
                                        }

                                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                        public final void invoke2(LayoutCoordinates layoutCoordinates) {
                                            LegacyTextFieldState.this.setLayoutCoordinates(layoutCoordinates);
                                            TextLayoutResultProxy layoutResult = LegacyTextFieldState.this.getLayoutResult();
                                            if (layoutResult != null) {
                                                layoutResult.setInnerTextFieldCoordinates(layoutCoordinates);
                                            }
                                            if (z17) {
                                                HandleState handleState = LegacyTextFieldState.this.getHandleState();
                                                HandleState handleState2 = HandleState.Selection;
                                                LegacyTextFieldState legacyTextFieldState7 = LegacyTextFieldState.this;
                                                if (handleState == handleState2) {
                                                    if (legacyTextFieldState7.getShowFloatingToolbar() && windowInfo2.isWindowFocused()) {
                                                        textFieldSelectionManager422.showSelectionToolbar$foundation_release();
                                                    } else {
                                                        textFieldSelectionManager422.hideSelectionToolbar$foundation_release();
                                                    }
                                                    LegacyTextFieldState.this.setShowSelectionHandleStart(TextFieldSelectionManagerKt.isSelectionHandleInVisibleBound(textFieldSelectionManager422, true));
                                                    LegacyTextFieldState.this.setShowSelectionHandleEnd(TextFieldSelectionManagerKt.isSelectionHandleInVisibleBound(textFieldSelectionManager422, false));
                                                    LegacyTextFieldState.this.setShowCursorHandle(TextRange.m6837getCollapsedimpl(textFieldValue322.getSelection()));
                                                } else if (legacyTextFieldState7.getHandleState() == HandleState.Cursor) {
                                                    LegacyTextFieldState.this.setShowCursorHandle(TextFieldSelectionManagerKt.isSelectionHandleInVisibleBound(textFieldSelectionManager422, true));
                                                }
                                                CoreTextFieldKt.notifyFocusedRect(LegacyTextFieldState.this, textFieldValue322, offsetMapping2);
                                                TextLayoutResultProxy layoutResult2 = LegacyTextFieldState.this.getLayoutResult();
                                                if (layoutResult2 != null) {
                                                    LegacyTextFieldState legacyTextFieldState8 = LegacyTextFieldState.this;
                                                    TextFieldValue textFieldValue4 = textFieldValue322;
                                                    OffsetMapping offsetMapping322 = offsetMapping2;
                                                    TextInputSession inputSession = legacyTextFieldState8.getInputSession();
                                                    if (inputSession == null || !legacyTextFieldState8.getHasFocus()) {
                                                        return;
                                                    }
                                                    TextFieldDelegate.INSTANCE.updateTextLayoutResult$foundation_release(inputSession, textFieldValue4, offsetMapping322, layoutResult2);
                                                }
                                            }
                                        }
                                    };
                                    startRestartGroup.updateRememberedValue(rememberedValue2);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    final Modifier onGloballyPositioned32 = OnGloballyPositionedModifierKt.onGloballyPositioned(companion522, (Function1) rememberedValue2);
                                    final VisualTransformation visualTransformation522 = visualTransformation4;
                                    CoreTextFieldSemanticsModifier coreTextFieldSemanticsModifier22 = new CoreTextFieldSemanticsModifier(transformedText2, textFieldValue, legacyTextFieldState2, z12, z18, visualTransformation522 instanceof PasswordVisualTransformation, offsetMapping2, textFieldSelectionManager, imeOptions8, focusRequester322);
                                    legacyTextFieldState3 = legacyTextFieldState2;
                                    Modifier cursor22 = TextFieldCursorKt.cursor(Modifier.INSTANCE, legacyTextFieldState3, textFieldValue, offsetMapping2, brush4, (z18 || z12 || !windowInfo3.isWindowFocused() || legacyTextFieldState2.hasHighlight()) ? false : true);
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705033225, "CC(remember):CoreTextField.kt#9igjgp");
                                    changedInstance6 = startRestartGroup.changedInstance(textFieldSelectionManager);
                                    Object rememberedValue1922 = startRestartGroup.rememberedValue();
                                    if (changedInstance6) {
                                    }
                                    rememberedValue1922 = (Function1) new Function1<DisposableEffectScope, DisposableEffectResult>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$3$1
                                        {
                                            super(1);
                                        }

                                        @Override // kotlin.jvm.functions.Function1
                                        public final DisposableEffectResult invoke(DisposableEffectScope disposableEffectScope) {
                                            final TextFieldSelectionManager textFieldSelectionManager5 = TextFieldSelectionManager.this;
                                            return new DisposableEffectResult() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$3$1$invoke$$inlined$onDispose$1
                                                @Override // androidx.compose.runtime.DisposableEffectResult
                                                public void dispose() {
                                                    TextFieldSelectionManager.this.hideSelectionToolbar$foundation_release();
                                                }
                                            };
                                        }
                                    };
                                    startRestartGroup.updateRememberedValue(rememberedValue1922);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    EffectsKt.DisposableEffect(textFieldSelectionManager, (Function1<? super DisposableEffectScope, ? extends DisposableEffectResult>) rememberedValue1922, startRestartGroup, 0);
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1705030115, "CC(remember):CoreTextField.kt#9igjgp");
                                    changedInstance7 = startRestartGroup.changedInstance(legacyTextFieldState3) | startRestartGroup.changedInstance(textInputService2) | (i42 == 4) | ((i47 <= 32 && startRestartGroup.changed(imeOptions8)) || (i45 & 48) == 32);
                                    rememberedValue3 = startRestartGroup.rememberedValue();
                                    if (!changedInstance7) {
                                    }
                                    rememberedValue3 = (Function1) new Function1<DisposableEffectScope, DisposableEffectResult>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$4$1
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        {
                                            super(1);
                                        }

                                        @Override // kotlin.jvm.functions.Function1
                                        public final DisposableEffectResult invoke(DisposableEffectScope disposableEffectScope) {
                                            if (LegacyTextFieldState.this.getHasFocus()) {
                                                LegacyTextFieldState.this.setInputSession(TextFieldDelegate.INSTANCE.restartInput$foundation_release(textInputService2, textFieldValue, LegacyTextFieldState.this.getProcessor(), imeOptions8, LegacyTextFieldState.this.getOnValueChange(), LegacyTextFieldState.this.getOnImeActionPerformed()));
                                            }
                                            return new DisposableEffectResult() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$4$1$invoke$$inlined$onDispose$1
                                                @Override // androidx.compose.runtime.DisposableEffectResult
                                                public void dispose() {
                                                }
                                            };
                                        }
                                    };
                                    startRestartGroup.updateRememberedValue(rememberedValue3);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    EffectsKt.DisposableEffect(imeOptions8, (Function1<? super DisposableEffectScope, ? extends DisposableEffectResult>) rememberedValue3, startRestartGroup, (i45 >> 3) & 14);
                                    final int i4822 = i33;
                                    Modifier m1522textFieldKeyInput2WJ9YEU22 = TextFieldKeyInputKt.m1522textFieldKeyInput2WJ9YEU(Modifier.INSTANCE, legacyTextFieldState3, textFieldSelectionManager, textFieldValue, legacyTextFieldState3.getOnValueChange(), !z12, i4822 == 1, offsetMapping2, undoManager, imeOptions8.getImeAction());
                                    if (KeyboardType.m7062equalsimpl0(imeOptions8.getKeyboardType(), KeyboardType.INSTANCE.m7081getPasswordPjHm6EE())) {
                                    }
                                    Modifier.Companion companion622 = Modifier.INSTANCE;
                                    boolean CoreTextField$lambda$1122 = CoreTextField$lambda$11(state222);
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1704991998, "CC(remember):CoreTextField.kt#9igjgp");
                                    final LegacyPlatformTextInputServiceAdapter legacyPlatformTextInputServiceAdapter322 = legacyPlatformTextInputServiceAdapter;
                                    changed = startRestartGroup.changed(z29) | startRestartGroup.changedInstance(legacyPlatformTextInputServiceAdapter322);
                                    Object rememberedValue2022 = startRestartGroup.rememberedValue();
                                    if (changed) {
                                    }
                                    rememberedValue2022 = (Function0) new Function0<Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$stylusHandwritingModifier$1$1
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        {
                                            super(0);
                                        }

                                        @Override // kotlin.jvm.functions.Function0
                                        public /* bridge */ /* synthetic */ Unit invoke() {
                                            invoke2();
                                            return Unit.INSTANCE;
                                        }

                                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                        public final void invoke2() {
                                            if (z29) {
                                                legacyPlatformTextInputServiceAdapter322.startStylusHandwriting();
                                            }
                                        }
                                    };
                                    startRestartGroup.updateRememberedValue(rememberedValue2022);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    Modifier stylusHandwriting22 = StylusHandwritingKt.stylusHandwriting(companion622, CoreTextField$lambda$1122, z29, (Function0) rememberedValue2022);
                                    ProvidableCompositionLocal<Color> localAutofillHighlightColor22 = AutofillHighlightKt.getLocalAutofillHighlightColor();
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, str);
                                    Object consume1022 = startRestartGroup.consume(localAutofillHighlightColor22);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    final long m4802unboximpl22 = ((Color) consume1022).m4802unboximpl();
                                    Modifier.Companion companion722 = Modifier.INSTANCE;
                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1704957026, "CC(remember):CoreTextField.kt#9igjgp");
                                    changedInstance8 = startRestartGroup.changedInstance(legacyTextFieldState3) | startRestartGroup.changed(m4802unboximpl22);
                                    rememberedValue4 = startRestartGroup.rememberedValue();
                                    if (!changedInstance8) {
                                    }
                                    rememberedValue4 = (Function1) new Function1<DrawScope, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$drawDecorationModifier$1$1
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        {
                                            super(1);
                                        }

                                        @Override // kotlin.jvm.functions.Function1
                                        public /* bridge */ /* synthetic */ Unit invoke(DrawScope drawScope) {
                                            invoke2(drawScope);
                                            return Unit.INSTANCE;
                                        }

                                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                        public final void invoke2(DrawScope drawScope) {
                                            if (LegacyTextFieldState.this.getAutofillHighlightOn() || LegacyTextFieldState.this.getJustAutofilled()) {
                                                DrawScope.m5337drawRectnJ9OG0$default(drawScope, m4802unboximpl22, 0L, 0L, 0.0f, null, null, 0, 126, null);
                                            }
                                        }
                                    };
                                    startRestartGroup.updateRememberedValue(rememberedValue4);
                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                    Modifier onGloballyPositioned222 = OnGloballyPositionedModifierKt.onGloballyPositioned(TextFieldScrollKt.textFieldScrollable(previewKeyEventToDeselectOnBack(TextFieldFocusModifier_androidKt.interceptDPadAndMoveFocus(LegacyAdaptingPlatformTextInputModifierNodeKt.legacyTextInputAdapter(modifier6.then(DrawModifierKt.drawBehind(companion722, (Function1) rememberedValue4)), legacyPlatformTextInputServiceAdapter322, legacyTextFieldState3, textFieldSelectionManager).then(stylusHandwriting22).then(textFieldFocusModifier2), legacyTextFieldState3, focusManager), legacyTextFieldState3, textFieldSelectionManager).then(m1522textFieldKeyInput2WJ9YEU22), textFieldScrollerPosition5, mutableInteractionSource7, z18).then(pointerHoverIcon$default22).then(coreTextFieldSemanticsModifier22), new Function1<LayoutCoordinates, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$decorationBoxModifier$1
                                        {
                                            super(1);
                                        }

                                        @Override // kotlin.jvm.functions.Function1
                                        public /* bridge */ /* synthetic */ Unit invoke(LayoutCoordinates layoutCoordinates) {
                                            invoke2(layoutCoordinates);
                                            return Unit.INSTANCE;
                                        }

                                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                        public final void invoke2(LayoutCoordinates layoutCoordinates) {
                                            TextLayoutResultProxy layoutResult = LegacyTextFieldState.this.getLayoutResult();
                                            if (layoutResult == null) {
                                                return;
                                            }
                                            layoutResult.setDecorationBoxCoordinates(layoutCoordinates);
                                        }
                                    });
                                    if (z18) {
                                    }
                                    if (z19) {
                                    }
                                    final Modifier modifier722 = companion;
                                    final Modifier modifier822 = modifier5;
                                    boolean z3022 = z18;
                                    final BringIntoViewRequester bringIntoViewRequester322 = bringIntoViewRequester;
                                    final boolean z3122 = z12;
                                    final TextStyle textStyle622 = textStyle4;
                                    final Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit> function3322 = m1418getLambda1$foundation_release;
                                    final OffsetMapping offsetMapping322 = offsetMapping;
                                    CoreTextFieldRootBox(onGloballyPositioned222, textFieldSelectionManager, ComposableLambdaKt.rememberComposableLambda(-492537660, true, new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$5
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        /* JADX WARN: Multi-variable type inference failed */
                                        {
                                            super(2);
                                        }

                                        @Override // kotlin.jvm.functions.Function2
                                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                                            invoke(composer3, num.intValue());
                                            return Unit.INSTANCE;
                                        }

                                        public final void invoke(Composer composer3, int i49) {
                                            ComposerKt.sourceInformation(composer3, "C555@26133L5372,555@26119L5386:CoreTextField.kt#423gt5");
                                            if (!composer3.shouldExecute((i49 & 3) != 2, i49 & 1)) {
                                                composer3.skipToGroupEnd();
                                                return;
                                            }
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(-492537660, i49, -1, "androidx.compose.foundation.text.CoreTextField.<anonymous> (CoreTextField.kt:555)");
                                            }
                                            Function3<Function2<? super Composer, ? super Integer, Unit>, Composer, Integer, Unit> function34 = function3322;
                                            final LegacyTextFieldState legacyTextFieldState7 = legacyTextFieldState3;
                                            final TextStyle textStyle7 = textStyle622;
                                            final int i50 = i41;
                                            final int i51 = i4822;
                                            final TextFieldScrollerPosition textFieldScrollerPosition6 = textFieldScrollerPosition5;
                                            final TextFieldValue textFieldValue4 = textFieldValue;
                                            final VisualTransformation visualTransformation6 = visualTransformation522;
                                            final Modifier modifier9 = modifier822;
                                            final Modifier modifier10 = drawBehind22;
                                            final Modifier modifier11 = onGloballyPositioned32;
                                            final Modifier modifier12 = modifier722;
                                            final BringIntoViewRequester bringIntoViewRequester4 = bringIntoViewRequester322;
                                            final TextFieldSelectionManager textFieldSelectionManager5 = textFieldSelectionManager;
                                            final boolean z32 = z19;
                                            final boolean z33 = z3122;
                                            final Function1<? super TextLayoutResult, Unit> function15 = function14;
                                            final OffsetMapping offsetMapping4 = offsetMapping322;
                                            final Density density3 = density2;
                                            function34.invoke(ComposableLambdaKt.rememberComposableLambda(-1835647873, true, new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$5.1
                                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                /* JADX WARN: Multi-variable type inference failed */
                                                {
                                                    super(2);
                                                }

                                                @Override // kotlin.jvm.functions.Function2
                                                public /* bridge */ /* synthetic */ Unit invoke(Composer composer4, Integer num) {
                                                    invoke(composer4, num.intValue());
                                                    return Unit.INSTANCE;
                                                }

                                                public final void invoke(Composer composer4, int i52) {
                                                    ComposerKt.sourceInformation(composer4, "C569@26984L22,578@27371L4124,578@27335L4160:CoreTextField.kt#423gt5");
                                                    if (composer4.shouldExecute((i52 & 3) != 2, i52 & 1)) {
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventStart(-1835647873, i52, -1, "androidx.compose.foundation.text.CoreTextField.<anonymous>.<anonymous> (CoreTextField.kt:558)");
                                                        }
                                                        Modifier heightInLines = HeightInLinesModifierKt.heightInLines(SizeKt.m1133heightInVpY3zN4$default(Modifier.INSTANCE, LegacyTextFieldState.this.m1442getMinHeightForSingleLineFieldD9Ej5fM(), 0.0f, 2, null), textStyle7, i50, i51);
                                                        TextFieldScrollerPosition textFieldScrollerPosition7 = textFieldScrollerPosition6;
                                                        TextFieldValue textFieldValue5 = textFieldValue4;
                                                        VisualTransformation visualTransformation7 = visualTransformation6;
                                                        ComposerKt.sourceInformationMarkerStart(composer4, 713003803, "CC(remember):CoreTextField.kt#9igjgp");
                                                        boolean changedInstance11 = composer4.changedInstance(LegacyTextFieldState.this);
                                                        final LegacyTextFieldState legacyTextFieldState8 = LegacyTextFieldState.this;
                                                        Object rememberedValue21 = composer4.rememberedValue();
                                                        if (changedInstance11 || rememberedValue21 == Composer.INSTANCE.getEmpty()) {
                                                            rememberedValue21 = (Function0) new Function0<TextLayoutResultProxy>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$5$1$coreTextFieldModifier$1$1
                                                                {
                                                                    super(0);
                                                                }

                                                                /* JADX WARN: Can't rename method to resolve collision */
                                                                @Override // kotlin.jvm.functions.Function0
                                                                public final TextLayoutResultProxy invoke() {
                                                                    return LegacyTextFieldState.this.getLayoutResult();
                                                                }
                                                            };
                                                            composer4.updateRememberedValue(rememberedValue21);
                                                        }
                                                        ComposerKt.sourceInformationMarkerEnd(composer4);
                                                        Modifier bringIntoViewRequester5 = BringIntoViewRequesterKt.bringIntoViewRequester(TextFieldSizeKt.textFieldMinSize(TextFieldScroll_androidKt.textFieldScroll(heightInLines, textFieldScrollerPosition7, textFieldValue5, visualTransformation7, (Function0) rememberedValue21).then(modifier9).then(modifier10), textStyle7).then(modifier11).then(modifier12), bringIntoViewRequester4);
                                                        final TextFieldSelectionManager textFieldSelectionManager6 = textFieldSelectionManager5;
                                                        final LegacyTextFieldState legacyTextFieldState9 = LegacyTextFieldState.this;
                                                        final boolean z34 = z32;
                                                        final boolean z35 = z33;
                                                        final Function1<? super TextLayoutResult, Unit> function16 = function15;
                                                        final TextFieldValue textFieldValue6 = textFieldValue4;
                                                        final OffsetMapping offsetMapping5 = offsetMapping4;
                                                        final Density density4 = density3;
                                                        final int i53 = i51;
                                                        SimpleLayoutKt.SimpleLayout(bringIntoViewRequester5, ComposableLambdaKt.rememberComposableLambda(-1172467467, true, new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt.CoreTextField.5.1.1
                                                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                                            /* JADX WARN: Multi-variable type inference failed */
                                                            {
                                                                super(2);
                                                            }

                                                            @Override // kotlin.jvm.functions.Function2
                                                            public /* bridge */ /* synthetic */ Unit invoke(Composer composer5, Integer num) {
                                                                invoke(composer5, num.intValue());
                                                                return Unit.INSTANCE;
                                                            }

                                                            /* JADX WARN: Code restructure failed: missing block: B:26:0x00fa, code lost:
                                                            
                                                                if (r3 != false) goto L32;
                                                             */
                                                            /*
                                                                Code decompiled incorrectly, please refer to instructions dump.
                                                            */
                                                            public final void invoke(Composer composer5, int i54) {
                                                                ComposerKt.sourceInformation(composer5, "C579@27389L3496,644@30903L358:CoreTextField.kt#423gt5");
                                                                boolean z36 = true;
                                                                if (!composer5.shouldExecute((i54 & 3) != 2, i54 & 1)) {
                                                                    composer5.skipToGroupEnd();
                                                                    return;
                                                                }
                                                                if (ComposerKt.isTraceInProgress()) {
                                                                    ComposerKt.traceEventStart(-1172467467, i54, -1, "androidx.compose.foundation.text.CoreTextField.<anonymous>.<anonymous>.<anonymous> (CoreTextField.kt:579)");
                                                                }
                                                                final LegacyTextFieldState legacyTextFieldState10 = legacyTextFieldState9;
                                                                final Function1<? super TextLayoutResult, Unit> function17 = function16;
                                                                final TextFieldValue textFieldValue7 = textFieldValue6;
                                                                final OffsetMapping offsetMapping6 = offsetMapping5;
                                                                final Density density5 = density4;
                                                                final int i55 = i53;
                                                                MeasurePolicy measurePolicy = new MeasurePolicy() { // from class: androidx.compose.foundation.text.CoreTextFieldKt.CoreTextField.5.1.1.2
                                                                    @Override // androidx.compose.p000ui.layout.MeasurePolicy
                                                                    /* renamed from: measure-3p2s80s */
                                                                    public MeasureResult mo405measure3p2s80s(MeasureScope measureScope, List<? extends Measurable> list, long j) {
                                                                        Snapshot.Companion companion8 = Snapshot.INSTANCE;
                                                                        LegacyTextFieldState legacyTextFieldState11 = LegacyTextFieldState.this;
                                                                        Snapshot currentThreadSnapshot = companion8.getCurrentThreadSnapshot();
                                                                        Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
                                                                        Snapshot makeCurrentNonObservable = companion8.makeCurrentNonObservable(currentThreadSnapshot);
                                                                        try {
                                                                            TextLayoutResultProxy layoutResult = legacyTextFieldState11.getLayoutResult();
                                                                            TextLayoutResult value = layoutResult != null ? layoutResult.getValue() : null;
                                                                            Triple<Integer, Integer, TextLayoutResult> m1514layout_EkL_Y$foundation_release = TextFieldDelegate.INSTANCE.m1514layout_EkL_Y$foundation_release(LegacyTextFieldState.this.getTextDelegate(), j, measureScope.getLayoutDirection(), value);
                                                                            int intValue = m1514layout_EkL_Y$foundation_release.component1().intValue();
                                                                            int intValue2 = m1514layout_EkL_Y$foundation_release.component2().intValue();
                                                                            TextLayoutResult component3 = m1514layout_EkL_Y$foundation_release.component3();
                                                                            if (!Intrinsics.areEqual(value, component3)) {
                                                                                LegacyTextFieldState.this.setLayoutResult(new TextLayoutResultProxy(component3, null, layoutResult != null ? layoutResult.getDecorationBoxCoordinates() : null, 2, null));
                                                                                function17.invoke(component3);
                                                                                CoreTextFieldKt.notifyFocusedRect(LegacyTextFieldState.this, textFieldValue7, offsetMapping6);
                                                                            }
                                                                            LegacyTextFieldState.this.m1446setMinHeightForSingleLineField0680j_4(density5.mo746toDpu2uoSUM(i55 == 1 ? TextDelegateKt.ceilToIntPx(component3.getLineBottom(0)) : 0));
                                                                            return measureScope.layout(intValue, intValue2, MapsKt.mapOf(TuplesKt.m224to(AlignmentLineKt.getFirstBaseline(), Integer.valueOf(Math.round(component3.getFirstBaseline()))), TuplesKt.m224to(AlignmentLineKt.getLastBaseline(), Integer.valueOf(Math.round(component3.getLastBaseline())))), new Function1<Placeable.PlacementScope, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$5$1$1$2$measure$2
                                                                                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                                                                public final void invoke2(Placeable.PlacementScope placementScope) {
                                                                                }

                                                                                @Override // kotlin.jvm.functions.Function1
                                                                                public /* bridge */ /* synthetic */ Unit invoke(Placeable.PlacementScope placementScope) {
                                                                                    invoke2(placementScope);
                                                                                    return Unit.INSTANCE;
                                                                                }
                                                                            });
                                                                        } finally {
                                                                            companion8.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
                                                                        }
                                                                    }

                                                                    @Override // androidx.compose.p000ui.layout.MeasurePolicy
                                                                    public int maxIntrinsicWidth(IntrinsicMeasureScope intrinsicMeasureScope, List<? extends IntrinsicMeasurable> list, int i56) {
                                                                        LegacyTextFieldState.this.getTextDelegate().layoutIntrinsics(intrinsicMeasureScope.getLayoutDirection());
                                                                        return LegacyTextFieldState.this.getTextDelegate().getMaxIntrinsicWidth();
                                                                    }
                                                                };
                                                                ComposerKt.sourceInformationMarkerStart(composer5, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                                                                Modifier.Companion companion8 = Modifier.INSTANCE;
                                                                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer5, 0);
                                                                CompositionLocalMap currentCompositionLocalMap = composer5.getCurrentCompositionLocalMap();
                                                                Modifier materializeModifier = ComposedModifierKt.materializeModifier(composer5, companion8);
                                                                Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                                                                ComposerKt.sourceInformationMarkerStart(composer5, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                                                                if (!(composer5.getApplier() instanceof Applier)) {
                                                                    ComposablesKt.invalidApplier();
                                                                }
                                                                composer5.startReusableNode();
                                                                if (composer5.getInserting()) {
                                                                    composer5.createNode(constructor);
                                                                } else {
                                                                    composer5.useNode();
                                                                }
                                                                Composer m4230constructorimpl = Updater.m4230constructorimpl(composer5);
                                                                Updater.m4237setimpl(m4230constructorimpl, measurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                                                Updater.m4237setimpl(m4230constructorimpl, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                                                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                                                if (m4230constructorimpl.getInserting() || !Intrinsics.areEqual(m4230constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                                                                    m4230constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                                                                    m4230constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                                                                }
                                                                Updater.m4237setimpl(m4230constructorimpl, materializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                                                                ComposerKt.sourceInformationMarkerStart(composer5, -1679992992, "C:CoreTextField.kt#423gt5");
                                                                ComposerKt.sourceInformationMarkerEnd(composer5);
                                                                composer5.endNode();
                                                                ComposerKt.sourceInformationMarkerEnd(composer5);
                                                                ComposerKt.sourceInformationMarkerEnd(composer5);
                                                                TextFieldSelectionManager textFieldSelectionManager7 = TextFieldSelectionManager.this;
                                                                if (legacyTextFieldState9.getHandleState() != HandleState.None && legacyTextFieldState9.getLayoutCoordinates() != null) {
                                                                    LayoutCoordinates layoutCoordinates = legacyTextFieldState9.getLayoutCoordinates();
                                                                    Intrinsics.checkNotNull(layoutCoordinates);
                                                                    if (layoutCoordinates.isAttached()) {
                                                                    }
                                                                }
                                                                z36 = false;
                                                                CoreTextFieldKt.SelectionToolbarAndHandles(textFieldSelectionManager7, z36, composer5, 0);
                                                                if (legacyTextFieldState9.getHandleState() == HandleState.Cursor && !z35 && z34) {
                                                                    composer5.startReplaceGroup(-7167858);
                                                                    ComposerKt.sourceInformation(composer5, "656@31423L40");
                                                                    CoreTextFieldKt.TextFieldCursorHandle(TextFieldSelectionManager.this, composer5, 0);
                                                                    composer5.endReplaceGroup();
                                                                } else {
                                                                    composer5.startReplaceGroup(-7090978);
                                                                    composer5.endReplaceGroup();
                                                                }
                                                                if (ComposerKt.isTraceInProgress()) {
                                                                    ComposerKt.traceEventEnd();
                                                                }
                                                            }
                                                        }, composer4, 54), composer4, 48, 0);
                                                        if (ComposerKt.isTraceInProgress()) {
                                                            ComposerKt.traceEventEnd();
                                                            return;
                                                        }
                                                        return;
                                                    }
                                                    composer4.skipToGroupEnd();
                                                }
                                            }, composer3, 54), composer3, 6);
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventEnd();
                                            }
                                        }
                                    }, startRestartGroup, 54), startRestartGroup, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP);
                                    if (ComposerKt.isTraceInProgress()) {
                                    }
                                    function32 = function3322;
                                    i28 = i41;
                                    composer2 = startRestartGroup;
                                    function13 = function14;
                                    imeOptions2 = imeOptions8;
                                    textFieldScrollerPosition2 = textFieldScrollerPosition3;
                                    mutableInteractionSource3 = mutableInteractionSource7;
                                    brush2 = brush4;
                                    z6 = z3022;
                                    keyboardActions2 = keyboardActions4;
                                    modifier3 = modifier6;
                                    i29 = i4822;
                                    z4 = z12;
                                    z5 = z10;
                                    textStyle3 = textStyle4;
                                    visualTransformation2 = visualTransformation522;
                                } else {
                                    startRestartGroup.skipToGroupEnd();
                                    i28 = i2;
                                    keyboardActions2 = keyboardActions;
                                    z4 = z3;
                                    function32 = function3;
                                    textFieldScrollerPosition2 = textFieldScrollerPosition;
                                    composer2 = startRestartGroup;
                                    brush2 = solidColor;
                                    mutableInteractionSource3 = mutableInteractionSource2;
                                    function13 = coreTextFieldKt$CoreTextField$1;
                                    textStyle3 = textStyle2;
                                    modifier3 = modifier2;
                                    visualTransformation2 = visualTransformation;
                                    z5 = z;
                                    i29 = i;
                                    imeOptions2 = imeOptions;
                                    z6 = z2;
                                }
                                endRestartGroup = composer2.endRestartGroup();
                                if (endRestartGroup != null) {
                                    endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextField$6
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        /* JADX WARN: Multi-variable type inference failed */
                                        {
                                            super(2);
                                        }

                                        @Override // kotlin.jvm.functions.Function2
                                        public /* bridge */ /* synthetic */ Unit invoke(Composer composer3, Integer num) {
                                            invoke(composer3, num.intValue());
                                            return Unit.INSTANCE;
                                        }

                                        public final void invoke(Composer composer3, int i49) {
                                            CoreTextFieldKt.CoreTextField(TextFieldValue.this, function1, modifier3, textStyle3, visualTransformation2, function13, mutableInteractionSource3, brush2, z5, i29, i28, imeOptions2, keyboardActions2, z6, z4, function32, textFieldScrollerPosition2, composer3, RecomposeScopeImplKt.updateChangedFlags(i3 | 1), RecomposeScopeImplKt.updateChangedFlags(i4), i5);
                                        }
                                    });
                                    return;
                                }
                                return;
                            }
                            i24 |= i27;
                            if (startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (i24 & 599187) != 599186, i6 & 1)) {
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup != null) {
                            }
                        }
                        i24 |= i35;
                        i26 = i5 & 65536;
                        if (i26 == 0) {
                        }
                        i24 |= i27;
                        if (startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (i24 & 599187) != 599186, i6 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup != null) {
                        }
                    }
                    i15 = i14;
                    i16 = i5 & 1024;
                    if (i16 != 0) {
                    }
                    if ((i4 & 48) == 0) {
                    }
                    int i362 = i18;
                    i19 = i5 & 4096;
                    if (i19 != 0) {
                    }
                    i21 = i5 & 8192;
                    if (i21 != 0) {
                    }
                    i23 = i5 & 16384;
                    if (i23 != 0) {
                    }
                    i25 = i5 & 32768;
                    if (i25 == 0) {
                    }
                    i24 |= i35;
                    i26 = i5 & 65536;
                    if (i26 == 0) {
                    }
                    i24 |= i27;
                    if (startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (i24 & 599187) != 599186, i6 & 1)) {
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
                i16 = i5 & 1024;
                if (i16 != 0) {
                }
                if ((i4 & 48) == 0) {
                }
                int i3622 = i18;
                i19 = i5 & 4096;
                if (i19 != 0) {
                }
                i21 = i5 & 8192;
                if (i21 != 0) {
                }
                i23 = i5 & 16384;
                if (i23 != 0) {
                }
                i25 = i5 & 32768;
                if (i25 == 0) {
                }
                i24 |= i35;
                i26 = i5 & 65536;
                if (i26 == 0) {
                }
                i24 |= i27;
                if (startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (i24 & 599187) != 599186, i6 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup != null) {
                }
            }
            textStyle2 = textStyle;
            i8 = i5 & 16;
            if (i8 != 0) {
            }
            i9 = i5 & 32;
            int i352 = ProfileVerifier.CompilationStatus.f197xf2722a21;
            if (i9 != 0) {
            }
            i10 = i5 & 64;
            if (i10 != 0) {
            }
            i11 = i5 & 128;
            if (i11 != 0) {
            }
            i12 = i5 & 256;
            if (i12 != 0) {
            }
            i13 = i12;
            i14 = i5 & 512;
            if (i14 == 0) {
            }
            i15 = i14;
            i16 = i5 & 1024;
            if (i16 != 0) {
            }
            if ((i4 & 48) == 0) {
            }
            int i36222 = i18;
            i19 = i5 & 4096;
            if (i19 != 0) {
            }
            i21 = i5 & 8192;
            if (i21 != 0) {
            }
            i23 = i5 & 16384;
            if (i23 != 0) {
            }
            i25 = i5 & 32768;
            if (i25 == 0) {
            }
            i24 |= i352;
            i26 = i5 & 65536;
            if (i26 == 0) {
            }
            i24 |= i27;
            if (startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (i24 & 599187) != 599186, i6 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup != null) {
            }
        }
        modifier2 = modifier;
        i7 = i5 & 8;
        if (i7 == 0) {
        }
        textStyle2 = textStyle;
        i8 = i5 & 16;
        if (i8 != 0) {
        }
        i9 = i5 & 32;
        int i3522 = ProfileVerifier.CompilationStatus.f197xf2722a21;
        if (i9 != 0) {
        }
        i10 = i5 & 64;
        if (i10 != 0) {
        }
        i11 = i5 & 128;
        if (i11 != 0) {
        }
        i12 = i5 & 256;
        if (i12 != 0) {
        }
        i13 = i12;
        i14 = i5 & 512;
        if (i14 == 0) {
        }
        i15 = i14;
        i16 = i5 & 1024;
        if (i16 != 0) {
        }
        if ((i4 & 48) == 0) {
        }
        int i362222 = i18;
        i19 = i5 & 4096;
        if (i19 != 0) {
        }
        i21 = i5 & 8192;
        if (i21 != 0) {
        }
        i23 = i5 & 16384;
        if (i23 != 0) {
        }
        i25 = i5 & 32768;
        if (i25 == 0) {
        }
        i24 |= i3522;
        i26 = i5 & 65536;
        if (i26 == 0) {
        }
        i24 |= i27;
        if (startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (i24 & 599187) != 599186, i6 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup != null) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void CoreTextFieldRootBox(final Modifier modifier, final TextFieldSelectionManager textFieldSelectionManager, final Function2<? super Composer, ? super Integer, Unit> function2, Composer composer, final int i) {
        int i2;
        Composer startRestartGroup = composer.startRestartGroup(-20551815);
        ComposerKt.sourceInformation(startRestartGroup, "C(CoreTextFieldRootBox)P(2,1)669@31669L83:CoreTextField.kt#423gt5");
        if ((i & 6) == 0) {
            i2 = (startRestartGroup.changed(modifier) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= startRestartGroup.changedInstance(textFieldSelectionManager) ? 32 : 16;
        }
        if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            i2 |= startRestartGroup.changedInstance(function2) ? 256 : 128;
        }
        if (!startRestartGroup.shouldExecute((i2 & 147) != 146, i2 & 1)) {
            startRestartGroup.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-20551815, i2, -1, "androidx.compose.foundation.text.CoreTextFieldRootBox (CoreTextField.kt:668)");
            }
            ComposerKt.sourceInformationMarkerStart(startRestartGroup, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy maybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), true);
            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(startRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap = startRestartGroup.getCurrentCompositionLocalMap();
            Modifier materializeModifier = ComposedModifierKt.materializeModifier(startRestartGroup, modifier);
            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(startRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            startRestartGroup.startReusableNode();
            if (startRestartGroup.getInserting()) {
                startRestartGroup.createNode(constructor);
            } else {
                startRestartGroup.useNode();
            }
            Composer m4230constructorimpl = Updater.m4230constructorimpl(startRestartGroup);
            Updater.m4237setimpl(m4230constructorimpl, maybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m4237setimpl(m4230constructorimpl, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (m4230constructorimpl.getInserting() || !Intrinsics.areEqual(m4230constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                m4230constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                m4230constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.m4237setimpl(m4230constructorimpl, materializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            BoxScopeInstance boxScopeInstance = BoxScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1189059391, "C669@31717L33:CoreTextField.kt#423gt5");
            ContextMenu_androidKt.ContextMenuArea(textFieldSelectionManager, function2, startRestartGroup, (i2 >> 3) & 126);
            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
            startRestartGroup.endNode();
            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope endRestartGroup = startRestartGroup.endRestartGroup();
        if (endRestartGroup != null) {
            endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$CoreTextFieldRootBox$2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                /* JADX WARN: Multi-variable type inference failed */
                {
                    super(2);
                }

                @Override // kotlin.jvm.functions.Function2
                public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                    invoke(composer2, num.intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer2, int i3) {
                    CoreTextFieldKt.CoreTextFieldRootBox(Modifier.this, textFieldSelectionManager, function2, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1));
                }
            });
        }
    }

    private static final Modifier previewKeyEventToDeselectOnBack(Modifier modifier, final LegacyTextFieldState legacyTextFieldState, final TextFieldSelectionManager textFieldSelectionManager) {
        return KeyInputModifierKt.onPreviewKeyEvent(modifier, new Function1<KeyEvent, Boolean>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$previewKeyEventToDeselectOnBack$1
            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            {
                super(1);
            }

            @Override // kotlin.jvm.functions.Function1
            public /* bridge */ /* synthetic */ Boolean invoke(KeyEvent keyEvent) {
                return m1421invokeZmokQxo(keyEvent.m5860unboximpl());
            }

            /* renamed from: invoke-ZmokQxo, reason: not valid java name */
            public final Boolean m1421invokeZmokQxo(android.view.KeyEvent keyEvent) {
                boolean z;
                if (LegacyTextFieldState.this.getHandleState() == HandleState.Selection && KeyEventHelpers_androidKt.m1423cancelsTextSelectionZmokQxo(keyEvent)) {
                    z = true;
                    TextFieldSelectionManager.m1871deselect_kEHs6E$foundation_release$default(textFieldSelectionManager, null, 1, null);
                } else {
                    z = false;
                }
                return Boolean.valueOf(z);
            }
        });
    }

    public static final void tapToFocus(LegacyTextFieldState legacyTextFieldState, FocusRequester focusRequester, boolean z) {
        SoftwareKeyboardController keyboardController;
        if (!legacyTextFieldState.getHasFocus()) {
            FocusRequester.m4462requestFocus3ESFkO8$default(focusRequester, 0, 1, null);
        } else {
            if (!z || (keyboardController = legacyTextFieldState.getKeyboardController()) == null) {
                return;
            }
            keyboardController.show();
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void startInputSession(TextInputService textInputService, LegacyTextFieldState legacyTextFieldState, TextFieldValue textFieldValue, ImeOptions imeOptions, OffsetMapping offsetMapping) {
        legacyTextFieldState.setInputSession(TextFieldDelegate.INSTANCE.onFocus$foundation_release(textInputService, textFieldValue, legacyTextFieldState.getProcessor(), imeOptions, legacyTextFieldState.getOnValueChange(), legacyTextFieldState.getOnImeActionPerformed()));
        notifyFocusedRect(legacyTextFieldState, textFieldValue, offsetMapping);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void endInputSession(LegacyTextFieldState legacyTextFieldState) {
        TextInputSession inputSession = legacyTextFieldState.getInputSession();
        if (inputSession != null) {
            TextFieldDelegate.INSTANCE.onBlur$foundation_release(inputSession, legacyTextFieldState.getProcessor(), legacyTextFieldState.getOnValueChange());
        }
        legacyTextFieldState.setInputSession(null);
    }

    public static final Object bringSelectionEndIntoView(BringIntoViewRequester bringIntoViewRequester, TextFieldValue textFieldValue, TextDelegate textDelegate, TextLayoutResult textLayoutResult, OffsetMapping offsetMapping, Continuation<? super Unit> continuation) {
        Rect rect;
        int originalToTransformed = offsetMapping.originalToTransformed(TextRange.m6840getMaximpl(textFieldValue.getSelection()));
        if (originalToTransformed < textLayoutResult.getLayoutInput().getText().length()) {
            rect = textLayoutResult.getBoundingBox(originalToTransformed);
        } else if (originalToTransformed != 0) {
            rect = textLayoutResult.getBoundingBox(originalToTransformed - 1);
        } else {
            rect = new Rect(0.0f, 0.0f, 1.0f, (int) (TextFieldDelegateKt.computeSizeForDefaultText$default(textDelegate.getStyle(), textDelegate.getDensity(), textDelegate.getFontFamilyResolver(), null, 0, 24, null) & 4294967295L));
        }
        Object bringIntoView = bringIntoViewRequester.bringIntoView(rect, continuation);
        return bringIntoView == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? bringIntoView : Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void SelectionToolbarAndHandles(final TextFieldSelectionManager textFieldSelectionManager, final boolean z, Composer composer, final int i) {
        int i2;
        TextLayoutResultProxy layoutResult;
        TextLayoutResult value;
        Composer startRestartGroup = composer.startRestartGroup(626339208);
        ComposerKt.sourceInformation(startRestartGroup, "C(SelectionToolbarAndHandles):CoreTextField.kt#423gt5");
        if ((i & 6) == 0) {
            i2 = (startRestartGroup.changedInstance(textFieldSelectionManager) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= startRestartGroup.changed(z) ? 32 : 16;
        }
        if (startRestartGroup.shouldExecute((i2 & 19) != 18, i2 & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(626339208, i2, -1, "androidx.compose.foundation.text.SelectionToolbarAndHandles (CoreTextField.kt:1018)");
            }
            if (z) {
                startRestartGroup.startReplaceGroup(-1290924834);
                ComposerKt.sourceInformation(startRestartGroup, "");
                LegacyTextFieldState state = textFieldSelectionManager.getState();
                TextLayoutResult textLayoutResult = null;
                if (state != null && (layoutResult = state.getLayoutResult()) != null && (value = layoutResult.getValue()) != null) {
                    LegacyTextFieldState state2 = textFieldSelectionManager.getState();
                    if (!(state2 != null ? state2.getIsLayoutResultStale() : true)) {
                        textLayoutResult = value;
                    }
                }
                if (textLayoutResult == null) {
                    startRestartGroup.startReplaceGroup(-1290601288);
                } else {
                    startRestartGroup.startReplaceGroup(-1290601287);
                    ComposerKt.sourceInformation(startRestartGroup, "");
                    if (!TextRange.m6837getCollapsedimpl(textFieldSelectionManager.getValue$foundation_release().getSelection())) {
                        startRestartGroup.startReplaceGroup(-1685230508);
                        ComposerKt.sourceInformation(startRestartGroup, "");
                        int originalToTransformed = textFieldSelectionManager.getOffsetMapping().originalToTransformed(TextRange.m6843getStartimpl(textFieldSelectionManager.getValue$foundation_release().getSelection()));
                        int originalToTransformed2 = textFieldSelectionManager.getOffsetMapping().originalToTransformed(TextRange.m6838getEndimpl(textFieldSelectionManager.getValue$foundation_release().getSelection()));
                        ResolvedTextDirection bidiRunDirection = textLayoutResult.getBidiRunDirection(originalToTransformed);
                        ResolvedTextDirection bidiRunDirection2 = textLayoutResult.getBidiRunDirection(Math.max(originalToTransformed2 - 1, 0));
                        LegacyTextFieldState state3 = textFieldSelectionManager.getState();
                        if (state3 != null && state3.getShowSelectionHandleStart()) {
                            startRestartGroup.startReplaceGroup(-1684812473);
                            ComposerKt.sourceInformation(startRestartGroup, "1034@46819L219");
                            TextFieldSelectionManagerKt.TextFieldSelectionHandle(true, bidiRunDirection, textFieldSelectionManager, startRestartGroup, ((i2 << 6) & 896) | 6);
                            startRestartGroup.endReplaceGroup();
                        } else {
                            startRestartGroup.startReplaceGroup(-1684548198);
                            startRestartGroup.endReplaceGroup();
                        }
                        LegacyTextFieldState state4 = textFieldSelectionManager.getState();
                        if (state4 != null && state4.getShowSelectionHandleEnd()) {
                            startRestartGroup.startReplaceGroup(-1684464312);
                            ComposerKt.sourceInformation(startRestartGroup, "1041@47170L218");
                            TextFieldSelectionManagerKt.TextFieldSelectionHandle(false, bidiRunDirection2, textFieldSelectionManager, startRestartGroup, ((i2 << 6) & 896) | 6);
                            startRestartGroup.endReplaceGroup();
                        } else {
                            startRestartGroup.startReplaceGroup(-1684200998);
                            startRestartGroup.endReplaceGroup();
                        }
                        startRestartGroup.endReplaceGroup();
                    } else {
                        startRestartGroup.startReplaceGroup(-1684179174);
                        startRestartGroup.endReplaceGroup();
                    }
                    LegacyTextFieldState state5 = textFieldSelectionManager.getState();
                    if (state5 != null) {
                        if (textFieldSelectionManager.isTextChanged$foundation_release()) {
                            state5.setShowFloatingToolbar(false);
                        }
                        if (state5.getHasFocus()) {
                            if (state5.getShowFloatingToolbar()) {
                                textFieldSelectionManager.showSelectionToolbar$foundation_release();
                            } else {
                                textFieldSelectionManager.hideSelectionToolbar$foundation_release();
                            }
                        }
                        Unit unit = Unit.INSTANCE;
                    }
                }
                startRestartGroup.endReplaceGroup();
                startRestartGroup.endReplaceGroup();
            } else {
                startRestartGroup.startReplaceGroup(651160447);
                startRestartGroup.endReplaceGroup();
                textFieldSelectionManager.hideSelectionToolbar$foundation_release();
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            startRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope endRestartGroup = startRestartGroup.endRestartGroup();
        if (endRestartGroup != null) {
            endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$SelectionToolbarAndHandles$2
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                @Override // kotlin.jvm.functions.Function2
                public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                    invoke(composer2, num.intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer2, int i3) {
                    CoreTextFieldKt.SelectionToolbarAndHandles(TextFieldSelectionManager.this, z, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1));
                }
            });
        }
    }

    public static final void TextFieldCursorHandle(final TextFieldSelectionManager textFieldSelectionManager, Composer composer, final int i) {
        int i2;
        AnnotatedString transformedText$foundation_release;
        Composer startRestartGroup = composer.startRestartGroup(-1436003720);
        ComposerKt.sourceInformation(startRestartGroup, "C(TextFieldCursorHandle):CoreTextField.kt#423gt5");
        if ((i & 6) == 0) {
            i2 = (startRestartGroup.changedInstance(textFieldSelectionManager) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if (startRestartGroup.shouldExecute((i2 & 3) != 2, i2 & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1436003720, i2, -1, "androidx.compose.foundation.text.TextFieldCursorHandle (CoreTextField.kt:1065)");
            }
            LegacyTextFieldState state = textFieldSelectionManager.getState();
            if (state != null && state.getShowCursorHandle() && (transformedText$foundation_release = textFieldSelectionManager.getTransformedText$foundation_release()) != null && transformedText$foundation_release.length() > 0) {
                startRestartGroup.startReplaceGroup(-289940723);
                ComposerKt.sourceInformation(startRestartGroup, "1067@48332L50,1068@48445L7,1070@48505L12,1072@48590L645,1084@49267L385,1069@48462L1200");
                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -424995434, "CC(remember):CoreTextField.kt#9igjgp");
                boolean changed = startRestartGroup.changed(textFieldSelectionManager);
                Object rememberedValue = startRestartGroup.rememberedValue();
                if (changed || rememberedValue == Composer.INSTANCE.getEmpty()) {
                    rememberedValue = textFieldSelectionManager.cursorDragObserver$foundation_release();
                    startRestartGroup.updateRememberedValue(rememberedValue);
                }
                final TextDragObserver textDragObserver = (TextDragObserver) rememberedValue;
                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                ProvidableCompositionLocal<Density> localDensity = CompositionLocalsKt.getLocalDensity();
                ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                Object consume = startRestartGroup.consume(localDensity);
                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                final long m1876getCursorPositiontuRUvjQ$foundation_release = textFieldSelectionManager.m1876getCursorPositiontuRUvjQ$foundation_release((Density) consume);
                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -424989936, "CC(remember):CoreTextField.kt#9igjgp");
                boolean changed2 = startRestartGroup.changed(m1876getCursorPositiontuRUvjQ$foundation_release);
                OffsetProvider rememberedValue2 = startRestartGroup.rememberedValue();
                if (changed2 || rememberedValue2 == Composer.INSTANCE.getEmpty()) {
                    rememberedValue2 = new OffsetProvider() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$TextFieldCursorHandle$1$1
                        @Override // androidx.compose.foundation.text.selection.OffsetProvider
                        /* renamed from: provide-F1C5BW0 */
                        public final long mo1400provideF1C5BW0() {
                            return m1876getCursorPositiontuRUvjQ$foundation_release;
                        }
                    };
                    startRestartGroup.updateRememberedValue(rememberedValue2);
                }
                OffsetProvider offsetProvider = (OffsetProvider) rememberedValue2;
                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                Modifier.Companion companion = Modifier.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -424986583, "CC(remember):CoreTextField.kt#9igjgp");
                boolean changedInstance = startRestartGroup.changedInstance(textDragObserver) | startRestartGroup.changedInstance(textFieldSelectionManager);
                PointerInputEventHandler rememberedValue3 = startRestartGroup.rememberedValue();
                if (changedInstance || rememberedValue3 == Composer.INSTANCE.getEmpty()) {
                    rememberedValue3 = new PointerInputEventHandler() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$TextFieldCursorHandle$2$1

                        /* compiled from: CoreTextField.kt */
                        @Metadata(m216d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, m217d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
                        @DebugMetadata(m227c = "androidx.compose.foundation.text.CoreTextFieldKt$TextFieldCursorHandle$2$1$1", m228f = "CoreTextField.kt", m229i = {}, m230l = {}, m231m = "invokeSuspend", m232n = {}, m234s = {})
                        /* renamed from: androidx.compose.foundation.text.CoreTextFieldKt$TextFieldCursorHandle$2$1$1 */
                        static final class C02851 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
                            final /* synthetic */ TextFieldSelectionManager $manager;
                            final /* synthetic */ TextDragObserver $observer;
                            final /* synthetic */ PointerInputScope $this_pointerInput;
                            private /* synthetic */ Object L$0;
                            int label;

                            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                            C02851(PointerInputScope pointerInputScope, TextDragObserver textDragObserver, TextFieldSelectionManager textFieldSelectionManager, Continuation<? super C02851> continuation) {
                                super(2, continuation);
                                this.$this_pointerInput = pointerInputScope;
                                this.$observer = textDragObserver;
                                this.$manager = textFieldSelectionManager;
                            }

                            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                            public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                                C02851 c02851 = new C02851(this.$this_pointerInput, this.$observer, this.$manager, continuation);
                                c02851.L$0 = obj;
                                return c02851;
                            }

                            @Override // kotlin.jvm.functions.Function2
                            public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                                return ((C02851) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
                            }

                            @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                            public final Object invokeSuspend(Object obj) {
                                IntrinsicsKt.getCOROUTINE_SUSPENDED();
                                if (this.label == 0) {
                                    ResultKt.throwOnFailure(obj);
                                    CoroutineScope coroutineScope = (CoroutineScope) this.L$0;
                                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, CoroutineStart.UNDISPATCHED, new AnonymousClass1(this.$this_pointerInput, this.$observer, null), 1, null);
                                    BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, CoroutineStart.UNDISPATCHED, new AnonymousClass2(this.$this_pointerInput, this.$manager, null), 1, null);
                                    return Unit.INSTANCE;
                                }
                                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                            }

                            /* compiled from: CoreTextField.kt */
                            @Metadata(m216d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, m217d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
                            @DebugMetadata(m227c = "androidx.compose.foundation.text.CoreTextFieldKt$TextFieldCursorHandle$2$1$1$1", m228f = "CoreTextField.kt", m229i = {}, m230l = {1078}, m231m = "invokeSuspend", m232n = {}, m234s = {})
                            /* renamed from: androidx.compose.foundation.text.CoreTextFieldKt$TextFieldCursorHandle$2$1$1$1, reason: invalid class name */
                            static final class AnonymousClass1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
                                final /* synthetic */ TextDragObserver $observer;
                                final /* synthetic */ PointerInputScope $this_pointerInput;
                                int label;

                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                AnonymousClass1(PointerInputScope pointerInputScope, TextDragObserver textDragObserver, Continuation<? super AnonymousClass1> continuation) {
                                    super(2, continuation);
                                    this.$this_pointerInput = pointerInputScope;
                                    this.$observer = textDragObserver;
                                }

                                @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                                public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                                    return new AnonymousClass1(this.$this_pointerInput, this.$observer, continuation);
                                }

                                @Override // kotlin.jvm.functions.Function2
                                public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                                    return ((AnonymousClass1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
                                }

                                @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                                public final Object invokeSuspend(Object obj) {
                                    Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                                    int i = this.label;
                                    if (i == 0) {
                                        ResultKt.throwOnFailure(obj);
                                        this.label = 1;
                                        if (LongPressTextDragObserverKt.detectDownAndDragGesturesWithObserver(this.$this_pointerInput, this.$observer, this) == coroutine_suspended) {
                                            return coroutine_suspended;
                                        }
                                    } else {
                                        if (i != 1) {
                                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                                        }
                                        ResultKt.throwOnFailure(obj);
                                    }
                                    return Unit.INSTANCE;
                                }
                            }

                            /* compiled from: CoreTextField.kt */
                            @Metadata(m216d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\u008a@"}, m217d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, m218k = 3, m219mv = {1, 9, 0}, m221xi = 48)
                            @DebugMetadata(m227c = "androidx.compose.foundation.text.CoreTextFieldKt$TextFieldCursorHandle$2$1$1$2", m228f = "CoreTextField.kt", m229i = {}, m230l = {1081}, m231m = "invokeSuspend", m232n = {}, m234s = {})
                            /* renamed from: androidx.compose.foundation.text.CoreTextFieldKt$TextFieldCursorHandle$2$1$1$2, reason: invalid class name */
                            static final class AnonymousClass2 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
                                final /* synthetic */ TextFieldSelectionManager $manager;
                                final /* synthetic */ PointerInputScope $this_pointerInput;
                                int label;

                                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                AnonymousClass2(PointerInputScope pointerInputScope, TextFieldSelectionManager textFieldSelectionManager, Continuation<? super AnonymousClass2> continuation) {
                                    super(2, continuation);
                                    this.$this_pointerInput = pointerInputScope;
                                    this.$manager = textFieldSelectionManager;
                                }

                                @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                                public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
                                    return new AnonymousClass2(this.$this_pointerInput, this.$manager, continuation);
                                }

                                @Override // kotlin.jvm.functions.Function2
                                public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
                                    return ((AnonymousClass2) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
                                }

                                @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
                                public final Object invokeSuspend(Object obj) {
                                    Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
                                    int i = this.label;
                                    if (i == 0) {
                                        ResultKt.throwOnFailure(obj);
                                        PointerInputScope pointerInputScope = this.$this_pointerInput;
                                        final TextFieldSelectionManager textFieldSelectionManager = this.$manager;
                                        this.label = 1;
                                        if (TapGestureDetectorKt.detectTapGestures$default(pointerInputScope, null, null, null, new Function1<Offset, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt.TextFieldCursorHandle.2.1.1.2.1
                                            {
                                                super(1);
                                            }

                                            @Override // kotlin.jvm.functions.Function1
                                            public /* bridge */ /* synthetic */ Unit invoke(Offset offset) {
                                                m1420invokek4lQ0M(offset.m4561unboximpl());
                                                return Unit.INSTANCE;
                                            }

                                            /* renamed from: invoke-k-4lQ0M, reason: not valid java name */
                                            public final void m1420invokek4lQ0M(long j) {
                                                TextFieldSelectionManager.this.showSelectionToolbar$foundation_release();
                                            }
                                        }, this, 7, null) == coroutine_suspended) {
                                            return coroutine_suspended;
                                        }
                                    } else {
                                        if (i != 1) {
                                            throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                                        }
                                        ResultKt.throwOnFailure(obj);
                                    }
                                    return Unit.INSTANCE;
                                }
                            }
                        }

                        @Override // androidx.compose.p000ui.input.pointer.PointerInputEventHandler
                        public final Object invoke(PointerInputScope pointerInputScope, Continuation<? super Unit> continuation) {
                            Object coroutineScope = CoroutineScopeKt.coroutineScope(new C02851(pointerInputScope, TextDragObserver.this, textFieldSelectionManager, null), continuation);
                            return coroutineScope == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? coroutineScope : Unit.INSTANCE;
                        }
                    };
                    startRestartGroup.updateRememberedValue(rememberedValue3);
                }
                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                Modifier pointerInput = SuspendingPointerInputFilterKt.pointerInput(companion, textDragObserver, (PointerInputEventHandler) rememberedValue3);
                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -424965179, "CC(remember):CoreTextField.kt#9igjgp");
                boolean changed3 = startRestartGroup.changed(m1876getCursorPositiontuRUvjQ$foundation_release);
                Object rememberedValue4 = startRestartGroup.rememberedValue();
                if (changed3 || rememberedValue4 == Composer.INSTANCE.getEmpty()) {
                    rememberedValue4 = (Function1) new Function1<SemanticsPropertyReceiver, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$TextFieldCursorHandle$3$1
                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                        {
                            super(1);
                        }

                        @Override // kotlin.jvm.functions.Function1
                        public /* bridge */ /* synthetic */ Unit invoke(SemanticsPropertyReceiver semanticsPropertyReceiver) {
                            invoke2(semanticsPropertyReceiver);
                            return Unit.INSTANCE;
                        }

                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                        public final void invoke2(SemanticsPropertyReceiver semanticsPropertyReceiver) {
                            semanticsPropertyReceiver.set(SelectionHandlesKt.getSelectionHandleInfoKey(), new SelectionHandleInfo(Handle.Cursor, m1876getCursorPositiontuRUvjQ$foundation_release, SelectionHandleAnchor.Middle, true, null));
                        }
                    };
                    startRestartGroup.updateRememberedValue(rememberedValue4);
                }
                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                AndroidCursorHandle_androidKt.m1394CursorHandleUSBMPiE(offsetProvider, SemanticsModifierKt.semantics$default(pointerInput, false, (Function1) rememberedValue4, 1, null), 0L, startRestartGroup, 0, 4);
                startRestartGroup.endReplaceGroup();
            } else {
                startRestartGroup.startReplaceGroup(-288632802);
                startRestartGroup.endReplaceGroup();
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            startRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope endRestartGroup = startRestartGroup.endRestartGroup();
        if (endRestartGroup != null) {
            endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.CoreTextFieldKt$TextFieldCursorHandle$4
                /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                {
                    super(2);
                }

                @Override // kotlin.jvm.functions.Function2
                public /* bridge */ /* synthetic */ Unit invoke(Composer composer2, Integer num) {
                    invoke(composer2, num.intValue());
                    return Unit.INSTANCE;
                }

                public final void invoke(Composer composer2, int i3) {
                    CoreTextFieldKt.TextFieldCursorHandle(TextFieldSelectionManager.this, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1));
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void notifyFocusedRect(LegacyTextFieldState legacyTextFieldState, TextFieldValue textFieldValue, OffsetMapping offsetMapping) {
        TextInputSession inputSession;
        LayoutCoordinates layoutCoordinates;
        Snapshot.Companion companion = Snapshot.INSTANCE;
        Snapshot currentThreadSnapshot = companion.getCurrentThreadSnapshot();
        Function1<Object, Unit> readObserver = currentThreadSnapshot != null ? currentThreadSnapshot.getReadObserver() : null;
        Snapshot makeCurrentNonObservable = companion.makeCurrentNonObservable(currentThreadSnapshot);
        try {
            TextLayoutResultProxy layoutResult = legacyTextFieldState.getLayoutResult();
            if (layoutResult != null && (inputSession = legacyTextFieldState.getInputSession()) != null && (layoutCoordinates = legacyTextFieldState.getLayoutCoordinates()) != null) {
                TextFieldDelegate.INSTANCE.notifyFocusedRect$foundation_release(textFieldValue, legacyTextFieldState.getTextDelegate(), layoutResult.getValue(), layoutCoordinates, inputSession, legacyTextFieldState.getHasFocus(), offsetMapping);
                Unit unit = Unit.INSTANCE;
            }
        } finally {
            companion.restoreNonObservable(currentThreadSnapshot, makeCurrentNonObservable, readObserver);
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean CoreTextField$lambda$11(State<Boolean> state) {
        return state.getValue().booleanValue();
    }
}
