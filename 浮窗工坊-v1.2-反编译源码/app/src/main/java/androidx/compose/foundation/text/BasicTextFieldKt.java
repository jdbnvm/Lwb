package androidx.compose.foundation.text;

import androidx.compose.foundation.FocusableKt;
import androidx.compose.foundation.ScrollKt;
import androidx.compose.foundation.ScrollState;
import androidx.compose.foundation.gestures.Orientation;
import androidx.compose.foundation.gestures.ScrollableDefaults;
import androidx.compose.foundation.gestures.ScrollableKt;
import androidx.compose.foundation.interaction.FocusInteractionKt;
import androidx.compose.foundation.interaction.HoverInteractionKt;
import androidx.compose.foundation.interaction.InteractionSourceKt;
import androidx.compose.foundation.interaction.MutableInteractionSource;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.relocation.BringIntoViewRequesterKt;
import androidx.compose.foundation.text.handwriting.StylusHandwritingKt;
import androidx.compose.foundation.text.input.InputTransformation;
import androidx.compose.foundation.text.input.KeyboardActionHandler;
import androidx.compose.foundation.text.input.OutputTransformation;
import androidx.compose.foundation.text.input.TextFieldDecorator;
import androidx.compose.foundation.text.input.TextFieldLineLimits;
import androidx.compose.foundation.text.input.TextFieldState;
import androidx.compose.foundation.text.input.internal.CodepointTransformation;
import androidx.compose.foundation.text.input.internal.SingleLineCodepointTransformation;
import androidx.compose.foundation.text.input.internal.TextFieldCoreModifier;
import androidx.compose.foundation.text.input.internal.TextFieldDecoratorModifier;
import androidx.compose.foundation.text.input.internal.TextFieldTextLayoutModifier;
import androidx.compose.foundation.text.input.internal.TextLayoutState;
import androidx.compose.foundation.text.input.internal.TransformedTextFieldState;
import androidx.compose.foundation.text.input.internal.selection.TextFieldHandleState;
import androidx.compose.foundation.text.input.internal.selection.TextFieldSelectionState;
import androidx.compose.foundation.text.selection.AndroidSelectionHandles_androidKt;
import androidx.compose.foundation.text.selection.OffsetProvider;
import androidx.compose.p000ui.Alignment;
import androidx.compose.p000ui.ComposedModifierKt;
import androidx.compose.p000ui.Modifier;
import androidx.compose.p000ui.draw.ClipKt;
import androidx.compose.p000ui.graphics.Brush;
import androidx.compose.p000ui.graphics.Color;
import androidx.compose.p000ui.graphics.SolidColor;
import androidx.compose.p000ui.hapticfeedback.HapticFeedback;
import androidx.compose.p000ui.input.pointer.PointerIconKt;
import androidx.compose.p000ui.input.pointer.PointerInputEventHandler;
import androidx.compose.p000ui.input.pointer.PointerInputScope;
import androidx.compose.p000ui.input.pointer.SuspendingPointerInputFilterKt;
import androidx.compose.p000ui.layout.MeasurePolicy;
import androidx.compose.p000ui.node.ComposeUiNode;
import androidx.compose.p000ui.platform.Clipboard;
import androidx.compose.p000ui.platform.CompositionLocalsKt;
import androidx.compose.p000ui.platform.TextToolbar;
import androidx.compose.p000ui.platform.WindowInfo;
import androidx.compose.p000ui.text.TextLayoutResult;
import androidx.compose.p000ui.text.TextRange;
import androidx.compose.p000ui.text.TextStyle;
import androidx.compose.p000ui.text.input.ImeOptions;
import androidx.compose.p000ui.text.input.KeyboardType;
import androidx.compose.p000ui.text.input.TextFieldValue;
import androidx.compose.p000ui.text.input.VisualTransformation;
import androidx.compose.p000ui.text.style.ResolvedTextDirection;
import androidx.compose.p000ui.unit.C0723Dp;
import androidx.compose.p000ui.unit.Density;
import androidx.compose.p000ui.unit.DpKt;
import androidx.compose.p000ui.unit.LayoutDirection;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.DisposableEffectResult;
import androidx.compose.runtime.DisposableEffectScope;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.ProvidableCompositionLocal;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotStateKt;
import androidx.compose.runtime.SnapshotStateKt__SnapshotStateKt;
import androidx.compose.runtime.State;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.core.view.accessibility.AccessibilityEventCompat;
import androidx.profileinstaller.ProfileVerifier;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import com.android.apksig.internal.apk.p006v4.V4Signature;
import com.reandroid.arsc.value.ResTableEntry;
import kotlin.Deprecated;
import kotlin.DeprecationLevel;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.channels.BufferOverflow;
import kotlinx.coroutines.flow.MutableSharedFlow;
import kotlinx.coroutines.flow.SharedFlowKt;

/* compiled from: BasicTextField.kt */
@Metadata(m216d1 = {"\u0000Ê\u0001\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000b\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\b\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\u000e\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0018\u0002\n\u0002\b\u0004\u001aÛ\u0001\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010\r\u001a\u00020\f2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\b\b\u0002\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u00132\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00152\b\b\u0002\u0010\u0016\u001a\u00020\u001728\b\u0002\u0010\u0018\u001a2\u0012\u0004\u0012\u00020\u001a\u0012\u001b\u0012\u0019\u0012\u0006\u0012\u0004\u0018\u00010\u001c0\u001b¢\u0006\f\b\u001d\u0012\b\b\u001e\u0012\u0004\b\b(\u001f\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0019¢\u0006\u0002\b 2\n\b\u0002\u0010!\u001a\u0004\u0018\u00010\"2\b\b\u0002\u0010#\u001a\u00020$2\n\b\u0002\u0010%\u001a\u0004\u0018\u00010&2\n\b\u0002\u0010'\u001a\u0004\u0018\u00010\u00012\b\b\u0002\u0010(\u001a\u00020)H\u0007¢\u0006\u0002\u0010*\u001añ\u0001\u0010\u0005\u001a\u00020\u00062\u0006\u0010\u0007\u001a\u00020\b2\b\b\u0002\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010\r\u001a\u00020\f2\n\b\u0002\u0010\u000e\u001a\u0004\u0018\u00010\u000f2\b\b\u0002\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u00132\n\b\u0002\u0010\u0014\u001a\u0004\u0018\u00010\u00152\b\b\u0002\u0010\u0016\u001a\u00020\u001728\b\u0002\u0010\u0018\u001a2\u0012\u0004\u0012\u00020\u001a\u0012\u001b\u0012\u0019\u0012\u0006\u0012\u0004\u0018\u00010\u001c0\u001b¢\u0006\f\b\u001d\u0012\b\b\u001e\u0012\u0004\b\b(\u001f\u0012\u0004\u0012\u00020\u0006\u0018\u00010\u0019¢\u0006\u0002\b 2\n\b\u0002\u0010!\u001a\u0004\u0018\u00010\"2\b\b\u0002\u0010#\u001a\u00020$2\n\b\u0002\u0010+\u001a\u0004\u0018\u00010,2\n\b\u0002\u0010%\u001a\u0004\u0018\u00010&2\n\b\u0002\u0010'\u001a\u0004\u0018\u00010\u00012\b\b\u0002\u0010(\u001a\u00020)2\b\b\u0002\u0010-\u001a\u00020\fH\u0001¢\u0006\u0002\u0010.\u001aâ\u0001\u0010\u0005\u001a\u00020\u00062\u0006\u0010/\u001a\u0002002\u0012\u00101\u001a\u000e\u0012\u0004\u0012\u000200\u0012\u0004\u0012\u00020\u0006022\b\b\u0002\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010\r\u001a\u00020\f2\b\b\u0002\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u00132\b\b\u0002\u00103\u001a\u0002042\b\b\u0002\u00105\u001a\u00020\f2\b\b\u0002\u00106\u001a\u0002072\b\b\u0002\u00108\u001a\u0002092\u0014\b\u0002\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u001c\u0012\u0004\u0012\u00020\u0006022\b\b\u0002\u0010!\u001a\u00020\"2\b\b\u0002\u0010#\u001a\u00020$23\b\u0002\u0010:\u001a-\u0012\u001e\u0012\u001c\u0012\u0004\u0012\u00020\u00060\u001b¢\u0006\u0002\b;¢\u0006\f\b\u001d\u0012\b\b\u001e\u0012\u0004\b\b(<\u0012\u0004\u0012\u00020\u000602¢\u0006\u0002\b;H\u0007¢\u0006\u0002\u0010=\u001aî\u0001\u0010\u0005\u001a\u00020\u00062\u0006\u0010/\u001a\u0002002\u0012\u00101\u001a\u000e\u0012\u0004\u0012\u000200\u0012\u0004\u0012\u00020\u0006022\b\b\u0002\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010\r\u001a\u00020\f2\b\b\u0002\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u00132\b\b\u0002\u00103\u001a\u0002042\b\b\u0002\u00105\u001a\u00020\f2\b\b\u0002\u00106\u001a\u0002072\b\b\u0002\u0010>\u001a\u0002072\b\b\u0002\u00108\u001a\u0002092\u0014\b\u0002\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u001c\u0012\u0004\u0012\u00020\u0006022\n\b\u0002\u0010!\u001a\u0004\u0018\u00010\"2\b\b\u0002\u0010#\u001a\u00020$23\b\u0002\u0010:\u001a-\u0012\u001e\u0012\u001c\u0012\u0004\u0012\u00020\u00060\u001b¢\u0006\u0002\b;¢\u0006\f\b\u001d\u0012\b\b\u001e\u0012\u0004\b\b(<\u0012\u0004\u0012\u00020\u000602¢\u0006\u0002\b;H\u0007¢\u0006\u0002\u0010?\u001aâ\u0001\u0010\u0005\u001a\u00020\u00062\u0006\u0010/\u001a\u00020@2\u0012\u00101\u001a\u000e\u0012\u0004\u0012\u00020@\u0012\u0004\u0012\u00020\u0006022\b\b\u0002\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010\r\u001a\u00020\f2\b\b\u0002\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u00132\b\b\u0002\u00103\u001a\u0002042\b\b\u0002\u00105\u001a\u00020\f2\b\b\u0002\u00106\u001a\u0002072\b\b\u0002\u00108\u001a\u0002092\u0014\b\u0002\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u001c\u0012\u0004\u0012\u00020\u0006022\b\b\u0002\u0010!\u001a\u00020\"2\b\b\u0002\u0010#\u001a\u00020$23\b\u0002\u0010:\u001a-\u0012\u001e\u0012\u001c\u0012\u0004\u0012\u00020\u00060\u001b¢\u0006\u0002\b;¢\u0006\f\b\u001d\u0012\b\b\u001e\u0012\u0004\b\b(<\u0012\u0004\u0012\u00020\u000602¢\u0006\u0002\b;H\u0007¢\u0006\u0002\u0010A\u001aî\u0001\u0010\u0005\u001a\u00020\u00062\u0006\u0010/\u001a\u00020@2\u0012\u00101\u001a\u000e\u0012\u0004\u0012\u00020@\u0012\u0004\u0012\u00020\u0006022\b\b\u0002\u0010\t\u001a\u00020\n2\b\b\u0002\u0010\u000b\u001a\u00020\f2\b\b\u0002\u0010\r\u001a\u00020\f2\b\b\u0002\u0010\u0010\u001a\u00020\u00112\b\b\u0002\u0010\u0012\u001a\u00020\u00132\b\b\u0002\u00103\u001a\u0002042\b\b\u0002\u00105\u001a\u00020\f2\b\b\u0002\u00106\u001a\u0002072\b\b\u0002\u0010>\u001a\u0002072\b\b\u0002\u00108\u001a\u0002092\u0014\b\u0002\u0010\u0018\u001a\u000e\u0012\u0004\u0012\u00020\u001c\u0012\u0004\u0012\u00020\u0006022\n\b\u0002\u0010!\u001a\u0004\u0018\u00010\"2\b\b\u0002\u0010#\u001a\u00020$23\b\u0002\u0010:\u001a-\u0012\u001e\u0012\u001c\u0012\u0004\u0012\u00020\u00060\u001b¢\u0006\u0002\b;¢\u0006\f\b\u001d\u0012\b\b\u001e\u0012\u0004\b\b(<\u0012\u0004\u0012\u00020\u000602¢\u0006\u0002\b;H\u0007¢\u0006\u0002\u0010B\u001a\u0015\u0010C\u001a\u00020\u00062\u0006\u0010D\u001a\u00020EH\u0001¢\u0006\u0002\u0010F\u001a\u0015\u0010G\u001a\u00020\u00062\u0006\u0010D\u001a\u00020EH\u0001¢\u0006\u0002\u0010F\"\u000e\u0010\u0000\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0002\n\u0000\"\u0010\u0010\u0002\u001a\u00020\u0003X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0004¨\u0006H²\u0006\n\u0010I\u001a\u00020JX\u008a\u0084\u0002²\u0006\n\u0010K\u001a\u00020JX\u008a\u0084\u0002²\u0006\n\u0010L\u001a\u00020JX\u008a\u0084\u0002²\u0006\n\u0010M\u001a\u000200X\u008a\u008e\u0002²\u0006\n\u0010N\u001a\u00020@X\u008a\u008e\u0002"}, m217d2 = {"DefaultTextFieldDecorator", "Landroidx/compose/foundation/text/input/TextFieldDecorator;", "MinTouchTargetSizeForHandles", "Landroidx/compose/ui/unit/DpSize;", "J", "BasicTextField", "", "state", "Landroidx/compose/foundation/text/input/TextFieldState;", "modifier", "Landroidx/compose/ui/Modifier;", "enabled", "", "readOnly", "inputTransformation", "Landroidx/compose/foundation/text/input/InputTransformation;", "textStyle", "Landroidx/compose/ui/text/TextStyle;", "keyboardOptions", "Landroidx/compose/foundation/text/KeyboardOptions;", "onKeyboardAction", "Landroidx/compose/foundation/text/input/KeyboardActionHandler;", "lineLimits", "Landroidx/compose/foundation/text/input/TextFieldLineLimits;", "onTextLayout", "Lkotlin/Function2;", "Landroidx/compose/ui/unit/Density;", "Lkotlin/Function0;", "Landroidx/compose/ui/text/TextLayoutResult;", "Lkotlin/ParameterName;", "name", "getResult", "Lkotlin/ExtensionFunctionType;", "interactionSource", "Landroidx/compose/foundation/interaction/MutableInteractionSource;", "cursorBrush", "Landroidx/compose/ui/graphics/Brush;", "outputTransformation", "Landroidx/compose/foundation/text/input/OutputTransformation;", "decorator", "scrollState", "Landroidx/compose/foundation/ScrollState;", "(Landroidx/compose/foundation/text/input/TextFieldState;Landroidx/compose/ui/Modifier;ZZLandroidx/compose/foundation/text/input/InputTransformation;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/foundation/text/KeyboardOptions;Landroidx/compose/foundation/text/input/KeyboardActionHandler;Landroidx/compose/foundation/text/input/TextFieldLineLimits;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/ui/graphics/Brush;Landroidx/compose/foundation/text/input/OutputTransformation;Landroidx/compose/foundation/text/input/TextFieldDecorator;Landroidx/compose/foundation/ScrollState;Landroidx/compose/runtime/Composer;III)V", "codepointTransformation", "Landroidx/compose/foundation/text/input/internal/CodepointTransformation;", "isPassword", "(Landroidx/compose/foundation/text/input/TextFieldState;Landroidx/compose/ui/Modifier;ZZLandroidx/compose/foundation/text/input/InputTransformation;Landroidx/compose/ui/text/TextStyle;Landroidx/compose/foundation/text/KeyboardOptions;Landroidx/compose/foundation/text/input/KeyboardActionHandler;Landroidx/compose/foundation/text/input/TextFieldLineLimits;Lkotlin/jvm/functions/Function2;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/ui/graphics/Brush;Landroidx/compose/foundation/text/input/internal/CodepointTransformation;Landroidx/compose/foundation/text/input/OutputTransformation;Landroidx/compose/foundation/text/input/TextFieldDecorator;Landroidx/compose/foundation/ScrollState;ZLandroidx/compose/runtime/Composer;III)V", ResTableEntry.NAME_value, "Landroidx/compose/ui/text/input/TextFieldValue;", "onValueChange", "Lkotlin/Function1;", "keyboardActions", "Landroidx/compose/foundation/text/KeyboardActions;", "singleLine", "maxLines", "", "visualTransformation", "Landroidx/compose/ui/text/input/VisualTransformation;", "decorationBox", "Landroidx/compose/runtime/Composable;", "innerTextField", "(Landroidx/compose/ui/text/input/TextFieldValue;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;ZZLandroidx/compose/ui/text/TextStyle;Landroidx/compose/foundation/text/KeyboardOptions;Landroidx/compose/foundation/text/KeyboardActions;ZILandroidx/compose/ui/text/input/VisualTransformation;Lkotlin/jvm/functions/Function1;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/ui/graphics/Brush;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V", "minLines", "(Landroidx/compose/ui/text/input/TextFieldValue;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;ZZLandroidx/compose/ui/text/TextStyle;Landroidx/compose/foundation/text/KeyboardOptions;Landroidx/compose/foundation/text/KeyboardActions;ZIILandroidx/compose/ui/text/input/VisualTransformation;Lkotlin/jvm/functions/Function1;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/ui/graphics/Brush;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V", "", "(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;ZZLandroidx/compose/ui/text/TextStyle;Landroidx/compose/foundation/text/KeyboardOptions;Landroidx/compose/foundation/text/KeyboardActions;ZILandroidx/compose/ui/text/input/VisualTransformation;Lkotlin/jvm/functions/Function1;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/ui/graphics/Brush;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V", "(Ljava/lang/String;Lkotlin/jvm/functions/Function1;Landroidx/compose/ui/Modifier;ZZLandroidx/compose/ui/text/TextStyle;Landroidx/compose/foundation/text/KeyboardOptions;Landroidx/compose/foundation/text/KeyboardActions;ZIILandroidx/compose/ui/text/input/VisualTransformation;Lkotlin/jvm/functions/Function1;Landroidx/compose/foundation/interaction/MutableInteractionSource;Landroidx/compose/ui/graphics/Brush;Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;III)V", "TextFieldCursorHandle", "selectionState", "Landroidx/compose/foundation/text/input/internal/selection/TextFieldSelectionState;", "(Landroidx/compose/foundation/text/input/internal/selection/TextFieldSelectionState;Landroidx/compose/runtime/Composer;I)V", "TextFieldSelectionHandles", "foundation_release", "cursorHandleState", "Landroidx/compose/foundation/text/input/internal/selection/TextFieldHandleState;", "startHandleState", "endHandleState", "textFieldValueState", "lastTextValue"}, m218k = 2, m219mv = {1, 9, 0}, m221xi = 48)
/* loaded from: classes.dex */
public final class BasicTextFieldKt {
    private static final TextFieldDecorator DefaultTextFieldDecorator = new TextFieldDecorator() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$DefaultTextFieldDecorator$1
        @Override // androidx.compose.foundation.text.input.TextFieldDecorator
        public final void Decoration(Function2<? super Composer, ? super Integer, Unit> function2, Composer composer, int i) {
            composer.startReplaceGroup(-1669748801);
            ComposerKt.sourceInformation(composer, "C(Decoration)582@28932L4:BasicTextField.kt#423gt5");
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1669748801, i, -1, "androidx.compose.foundation.text.DefaultTextFieldDecorator.<no name provided>.Decoration (BasicTextField.kt:582)");
            }
            function2.invoke(composer, Integer.valueOf(i & 14));
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
            composer.endReplaceGroup();
        }
    };
    private static final long MinTouchTargetSizeForHandles = DpKt.m7399DpSizeYgX7TsA(C0723Dp.m7377constructorimpl(40.0f), C0723Dp.m7377constructorimpl(40.0f));

    /* JADX WARN: Removed duplicated region for block: B:10:0x0056  */
    /* JADX WARN: Removed duplicated region for block: B:130:0x0304  */
    /* JADX WARN: Removed duplicated region for block: B:132:0x01b5  */
    /* JADX WARN: Removed duplicated region for block: B:142:0x0195  */
    /* JADX WARN: Removed duplicated region for block: B:149:0x0172  */
    /* JADX WARN: Removed duplicated region for block: B:14:0x0077  */
    /* JADX WARN: Removed duplicated region for block: B:156:0x0151  */
    /* JADX WARN: Removed duplicated region for block: B:164:0x0130  */
    /* JADX WARN: Removed duplicated region for block: B:171:0x010f  */
    /* JADX WARN: Removed duplicated region for block: B:179:0x00da  */
    /* JADX WARN: Removed duplicated region for block: B:186:0x00bc  */
    /* JADX WARN: Removed duplicated region for block: B:18:0x0098  */
    /* JADX WARN: Removed duplicated region for block: B:193:0x009b  */
    /* JADX WARN: Removed duplicated region for block: B:200:0x007a  */
    /* JADX WARN: Removed duplicated region for block: B:207:0x0059  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x00b7  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x00d5  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x00f3  */
    /* JADX WARN: Removed duplicated region for block: B:36:0x010c  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x012d  */
    /* JADX WARN: Removed duplicated region for block: B:44:0x014c  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x016f  */
    /* JADX WARN: Removed duplicated region for block: B:51:0x0192  */
    /* JADX WARN: Removed duplicated region for block: B:54:0x01b2  */
    /* JADX WARN: Removed duplicated region for block: B:57:0x01d5  */
    /* JADX WARN: Removed duplicated region for block: B:65:0x01f2  */
    /* JADX WARN: Removed duplicated region for block: B:70:0x0203  */
    /* JADX WARN: Removed duplicated region for block: B:87:0x0325  */
    /* JADX WARN: Removed duplicated region for block: B:90:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void BasicTextField(final TextFieldState textFieldState, Modifier modifier, boolean z, boolean z2, InputTransformation inputTransformation, TextStyle textStyle, KeyboardOptions keyboardOptions, KeyboardActionHandler keyboardActionHandler, TextFieldLineLimits textFieldLineLimits, Function2<? super Density, ? super Function0<TextLayoutResult>, Unit> function2, MutableInteractionSource mutableInteractionSource, Brush brush, OutputTransformation outputTransformation, TextFieldDecorator textFieldDecorator, ScrollState scrollState, Composer composer, final int i, final int i2, final int i3) {
        TextFieldState textFieldState2;
        int i4;
        Modifier modifier2;
        int i5;
        boolean z3;
        int i6;
        boolean z4;
        int i7;
        InputTransformation inputTransformation2;
        int i8;
        TextStyle textStyle2;
        int i9;
        KeyboardOptions keyboardOptions2;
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
        Composer composer2;
        final TextFieldLineLimits textFieldLineLimits2;
        final Function2<? super Density, ? super Function0<TextLayoutResult>, Unit> function22;
        final TextFieldDecorator textFieldDecorator2;
        final boolean z5;
        final boolean z6;
        final InputTransformation inputTransformation3;
        final TextStyle textStyle3;
        final Modifier modifier3;
        final KeyboardOptions keyboardOptions3;
        final KeyboardActionHandler keyboardActionHandler2;
        final MutableInteractionSource mutableInteractionSource2;
        final Brush brush2;
        final OutputTransformation outputTransformation2;
        final ScrollState scrollState2;
        ScopeUpdateScope endRestartGroup;
        Function2<? super Density, ? super Function0<TextLayoutResult>, Unit> function23;
        MutableInteractionSource mutableInteractionSource3;
        ScrollState scrollState3;
        TextFieldLineLimits textFieldLineLimits3;
        OutputTransformation outputTransformation3;
        Brush brush3;
        TextFieldDecorator textFieldDecorator3;
        KeyboardActionHandler keyboardActionHandler3;
        TextStyle textStyle4;
        Composer startRestartGroup = composer.startRestartGroup(469439921);
        ComposerKt.sourceInformation(startRestartGroup, "C(BasicTextField)P(13,7,2,11,3,14,5,8,6,9,4!1,10)195@11756L610:BasicTextField.kt#423gt5");
        if ((i3 & 1) != 0) {
            i4 = i | 6;
            textFieldState2 = textFieldState;
        } else if ((i & 6) == 0) {
            textFieldState2 = textFieldState;
            i4 = (startRestartGroup.changed(textFieldState2) ? 4 : 2) | i;
        } else {
            textFieldState2 = textFieldState;
            i4 = i;
        }
        int i25 = i3 & 2;
        if (i25 != 0) {
            i4 |= 48;
        } else if ((i & 48) == 0) {
            modifier2 = modifier;
            i4 |= startRestartGroup.changed(modifier2) ? 32 : 16;
            i5 = i3 & 4;
            if (i5 == 0) {
                i4 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            } else if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                z3 = z;
                i4 |= startRestartGroup.changed(z3) ? 256 : 128;
                i6 = i3 & 8;
                if (i6 != 0) {
                    i4 |= 3072;
                } else if ((i & 3072) == 0) {
                    z4 = z2;
                    i4 |= startRestartGroup.changed(z4) ? 2048 : 1024;
                    i7 = i3 & 16;
                    int i26 = 8192;
                    if (i7 == 0) {
                        i4 |= 24576;
                    } else if ((i & 24576) == 0) {
                        inputTransformation2 = inputTransformation;
                        i4 |= startRestartGroup.changed(inputTransformation2) ? 16384 : 8192;
                        i8 = i3 & 32;
                        if (i8 != 0) {
                            i4 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                            textStyle2 = textStyle;
                        } else {
                            textStyle2 = textStyle;
                            if ((i & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                i4 |= startRestartGroup.changed(textStyle2) ? 131072 : 65536;
                            }
                        }
                        i9 = i3 & 64;
                        if (i9 != 0) {
                            i4 |= 1572864;
                            keyboardOptions2 = keyboardOptions;
                        } else {
                            keyboardOptions2 = keyboardOptions;
                            if ((i & 1572864) == 0) {
                                i4 |= startRestartGroup.changed(keyboardOptions2) ? 1048576 : 524288;
                            }
                        }
                        i10 = i3 & 128;
                        if (i10 == 0) {
                            i11 = (i & 12582912) == 0 ? startRestartGroup.changed(keyboardActionHandler) ? 8388608 : 4194304 : 12582912;
                            i12 = i3 & 256;
                            if (i12 == 0) {
                                i4 |= 100663296;
                            } else if ((i & 100663296) == 0) {
                                i13 = i12;
                                i4 |= startRestartGroup.changed(textFieldLineLimits) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                                i14 = i3 & 512;
                                if (i14 != 0) {
                                    i4 |= 805306368;
                                } else if ((i & 805306368) == 0) {
                                    i15 = i14;
                                    i4 |= startRestartGroup.changedInstance(function2) ? 536870912 : 268435456;
                                    i16 = i3 & 1024;
                                    if (i16 == 0) {
                                        i18 = i2 | 6;
                                        i17 = i16;
                                    } else if ((i2 & 6) == 0) {
                                        i17 = i16;
                                        i18 = i2 | (startRestartGroup.changed(mutableInteractionSource) ? 4 : 2);
                                    } else {
                                        i17 = i16;
                                        i18 = i2;
                                    }
                                    i19 = i3 & 2048;
                                    if (i19 == 0) {
                                        i18 |= 48;
                                    } else if ((i2 & 48) == 0) {
                                        i20 = i19;
                                        i18 |= startRestartGroup.changed(brush) ? 32 : 16;
                                        int i27 = i18;
                                        i21 = i3 & 4096;
                                        if (i21 != 0) {
                                            i22 = i27 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                                        } else if ((i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                            i22 = i27 | (startRestartGroup.changed(outputTransformation) ? 256 : 128);
                                        } else {
                                            i22 = i27;
                                        }
                                        i23 = i3 & 8192;
                                        if (i23 != 0) {
                                            i24 = i22 | 3072;
                                        } else {
                                            int i28 = i22;
                                            if ((i2 & 3072) == 0) {
                                                i24 = i28 | ((i2 & 4096) == 0 ? startRestartGroup.changed(textFieldDecorator) : startRestartGroup.changedInstance(textFieldDecorator) ? 2048 : 1024);
                                            } else {
                                                i24 = i28;
                                            }
                                        }
                                        if ((i2 & 24576) == 0) {
                                            if ((i3 & 16384) == 0 && startRestartGroup.changed(scrollState)) {
                                                i26 = 16384;
                                            }
                                            i24 |= i26;
                                        }
                                        if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i24 & 9363) != 9362, i4 & 1)) {
                                            startRestartGroup.startDefaults();
                                            ComposerKt.sourceInformation(startRestartGroup, "191@11610L21");
                                            if ((i & 1) == 0 || startRestartGroup.getDefaultsInvalid()) {
                                                if (i25 != 0) {
                                                    modifier2 = Modifier.INSTANCE;
                                                }
                                                if (i5 != 0) {
                                                    z3 = true;
                                                }
                                                if (i6 != 0) {
                                                    z4 = false;
                                                }
                                                if (i7 != 0) {
                                                    inputTransformation2 = null;
                                                }
                                                TextStyle textStyle5 = i8 != 0 ? TextStyle.INSTANCE.getDefault() : textStyle2;
                                                if (i9 != 0) {
                                                    keyboardOptions2 = KeyboardOptions.INSTANCE.getDefault();
                                                }
                                                KeyboardActionHandler keyboardActionHandler4 = i10 != 0 ? null : keyboardActionHandler;
                                                TextFieldLineLimits textFieldLineLimits4 = i13 != 0 ? TextFieldLineLimits.INSTANCE.getDefault() : textFieldLineLimits;
                                                function23 = i15 != 0 ? null : function2;
                                                mutableInteractionSource3 = i17 != 0 ? null : mutableInteractionSource;
                                                SolidColor cursorBrush = i20 != 0 ? BasicTextFieldDefaults.INSTANCE.getCursorBrush() : brush;
                                                OutputTransformation outputTransformation4 = i21 != 0 ? null : outputTransformation;
                                                TextFieldDecorator textFieldDecorator4 = i23 == 0 ? textFieldDecorator : null;
                                                if ((i3 & 16384) != 0) {
                                                    i24 &= -57345;
                                                    scrollState3 = ScrollKt.rememberScrollState(0, startRestartGroup, 0, 1);
                                                } else {
                                                    scrollState3 = scrollState;
                                                }
                                                textFieldLineLimits3 = textFieldLineLimits4;
                                                outputTransformation3 = outputTransformation4;
                                                brush3 = cursorBrush;
                                                textFieldDecorator3 = textFieldDecorator4;
                                                keyboardActionHandler3 = keyboardActionHandler4;
                                                textStyle4 = textStyle5;
                                            } else {
                                                startRestartGroup.skipToGroupEnd();
                                                if ((i3 & 16384) != 0) {
                                                    i24 &= -57345;
                                                }
                                                textFieldLineLimits3 = textFieldLineLimits;
                                                function23 = function2;
                                                mutableInteractionSource3 = mutableInteractionSource;
                                                brush3 = brush;
                                                outputTransformation3 = outputTransformation;
                                                textFieldDecorator3 = textFieldDecorator;
                                                scrollState3 = scrollState;
                                                textStyle4 = textStyle2;
                                                keyboardActionHandler3 = keyboardActionHandler;
                                            }
                                            startRestartGroup.endDefaults();
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventStart(469439921, i4, i24, "androidx.compose.foundation.text.BasicTextField (BasicTextField.kt:194)");
                                            }
                                            int i29 = (i24 & 14) | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP | (i24 & 112);
                                            int i30 = i24 << 3;
                                            InputTransformation inputTransformation4 = inputTransformation2;
                                            KeyboardOptions keyboardOptions4 = keyboardOptions2;
                                            MutableInteractionSource mutableInteractionSource4 = mutableInteractionSource3;
                                            composer2 = startRestartGroup;
                                            TextFieldState textFieldState3 = textFieldState2;
                                            Modifier modifier4 = modifier2;
                                            TextFieldLineLimits textFieldLineLimits5 = textFieldLineLimits3;
                                            BasicTextField(textFieldState3, modifier4, z3, z4, inputTransformation4, textStyle4, keyboardOptions4, keyboardActionHandler3, textFieldLineLimits5, function23, mutableInteractionSource4, brush3, null, outputTransformation3, textFieldDecorator3, scrollState3, false, composer2, i4 & 2147483646, i29 | (i30 & V4Signature.MAX_SIGNING_INFOS_SIZE) | (57344 & i30) | (i30 & 458752), 65536);
                                            if (ComposerKt.isTraceInProgress()) {
                                                ComposerKt.traceEventEnd();
                                            }
                                            modifier3 = modifier4;
                                            z5 = z3;
                                            z6 = z4;
                                            inputTransformation3 = inputTransformation4;
                                            textStyle3 = textStyle4;
                                            keyboardOptions3 = keyboardOptions4;
                                            keyboardActionHandler2 = keyboardActionHandler3;
                                            textFieldLineLimits2 = textFieldLineLimits5;
                                            function22 = function23;
                                            mutableInteractionSource2 = mutableInteractionSource4;
                                            brush2 = brush3;
                                            outputTransformation2 = outputTransformation3;
                                            textFieldDecorator2 = textFieldDecorator3;
                                            scrollState2 = scrollState3;
                                        } else {
                                            composer2 = startRestartGroup;
                                            composer2.skipToGroupEnd();
                                            textFieldLineLimits2 = textFieldLineLimits;
                                            function22 = function2;
                                            textFieldDecorator2 = textFieldDecorator;
                                            z5 = z3;
                                            z6 = z4;
                                            inputTransformation3 = inputTransformation2;
                                            textStyle3 = textStyle2;
                                            modifier3 = modifier2;
                                            keyboardOptions3 = keyboardOptions2;
                                            keyboardActionHandler2 = keyboardActionHandler;
                                            mutableInteractionSource2 = mutableInteractionSource;
                                            brush2 = brush;
                                            outputTransformation2 = outputTransformation;
                                            scrollState2 = scrollState;
                                        }
                                        endRestartGroup = composer2.endRestartGroup();
                                        if (endRestartGroup != null) {
                                            endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$1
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

                                                public final void invoke(Composer composer3, int i31) {
                                                    BasicTextFieldKt.BasicTextField(TextFieldState.this, modifier3, z5, z6, inputTransformation3, textStyle3, keyboardOptions3, keyboardActionHandler2, textFieldLineLimits2, function22, mutableInteractionSource2, brush2, outputTransformation2, textFieldDecorator2, scrollState2, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                                                }
                                            });
                                            return;
                                        }
                                        return;
                                    }
                                    i20 = i19;
                                    int i272 = i18;
                                    i21 = i3 & 4096;
                                    if (i21 != 0) {
                                    }
                                    i23 = i3 & 8192;
                                    if (i23 != 0) {
                                    }
                                    if ((i2 & 24576) == 0) {
                                    }
                                    if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i24 & 9363) != 9362, i4 & 1)) {
                                    }
                                    endRestartGroup = composer2.endRestartGroup();
                                    if (endRestartGroup != null) {
                                    }
                                }
                                i15 = i14;
                                i16 = i3 & 1024;
                                if (i16 == 0) {
                                }
                                i19 = i3 & 2048;
                                if (i19 == 0) {
                                }
                                i20 = i19;
                                int i2722 = i18;
                                i21 = i3 & 4096;
                                if (i21 != 0) {
                                }
                                i23 = i3 & 8192;
                                if (i23 != 0) {
                                }
                                if ((i2 & 24576) == 0) {
                                }
                                if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i24 & 9363) != 9362, i4 & 1)) {
                                }
                                endRestartGroup = composer2.endRestartGroup();
                                if (endRestartGroup != null) {
                                }
                            }
                            i13 = i12;
                            i14 = i3 & 512;
                            if (i14 != 0) {
                            }
                            i15 = i14;
                            i16 = i3 & 1024;
                            if (i16 == 0) {
                            }
                            i19 = i3 & 2048;
                            if (i19 == 0) {
                            }
                            i20 = i19;
                            int i27222 = i18;
                            i21 = i3 & 4096;
                            if (i21 != 0) {
                            }
                            i23 = i3 & 8192;
                            if (i23 != 0) {
                            }
                            if ((i2 & 24576) == 0) {
                            }
                            if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i24 & 9363) != 9362, i4 & 1)) {
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup != null) {
                            }
                        }
                        i4 |= i11;
                        i12 = i3 & 256;
                        if (i12 == 0) {
                        }
                        i13 = i12;
                        i14 = i3 & 512;
                        if (i14 != 0) {
                        }
                        i15 = i14;
                        i16 = i3 & 1024;
                        if (i16 == 0) {
                        }
                        i19 = i3 & 2048;
                        if (i19 == 0) {
                        }
                        i20 = i19;
                        int i272222 = i18;
                        i21 = i3 & 4096;
                        if (i21 != 0) {
                        }
                        i23 = i3 & 8192;
                        if (i23 != 0) {
                        }
                        if ((i2 & 24576) == 0) {
                        }
                        if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i24 & 9363) != 9362, i4 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup != null) {
                        }
                    }
                    inputTransformation2 = inputTransformation;
                    i8 = i3 & 32;
                    if (i8 != 0) {
                    }
                    i9 = i3 & 64;
                    if (i9 != 0) {
                    }
                    i10 = i3 & 128;
                    if (i10 == 0) {
                    }
                    i4 |= i11;
                    i12 = i3 & 256;
                    if (i12 == 0) {
                    }
                    i13 = i12;
                    i14 = i3 & 512;
                    if (i14 != 0) {
                    }
                    i15 = i14;
                    i16 = i3 & 1024;
                    if (i16 == 0) {
                    }
                    i19 = i3 & 2048;
                    if (i19 == 0) {
                    }
                    i20 = i19;
                    int i2722222 = i18;
                    i21 = i3 & 4096;
                    if (i21 != 0) {
                    }
                    i23 = i3 & 8192;
                    if (i23 != 0) {
                    }
                    if ((i2 & 24576) == 0) {
                    }
                    if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i24 & 9363) != 9362, i4 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup != null) {
                    }
                }
                z4 = z2;
                i7 = i3 & 16;
                int i262 = 8192;
                if (i7 == 0) {
                }
                inputTransformation2 = inputTransformation;
                i8 = i3 & 32;
                if (i8 != 0) {
                }
                i9 = i3 & 64;
                if (i9 != 0) {
                }
                i10 = i3 & 128;
                if (i10 == 0) {
                }
                i4 |= i11;
                i12 = i3 & 256;
                if (i12 == 0) {
                }
                i13 = i12;
                i14 = i3 & 512;
                if (i14 != 0) {
                }
                i15 = i14;
                i16 = i3 & 1024;
                if (i16 == 0) {
                }
                i19 = i3 & 2048;
                if (i19 == 0) {
                }
                i20 = i19;
                int i27222222 = i18;
                i21 = i3 & 4096;
                if (i21 != 0) {
                }
                i23 = i3 & 8192;
                if (i23 != 0) {
                }
                if ((i2 & 24576) == 0) {
                }
                if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i24 & 9363) != 9362, i4 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup != null) {
                }
            }
            z3 = z;
            i6 = i3 & 8;
            if (i6 != 0) {
            }
            z4 = z2;
            i7 = i3 & 16;
            int i2622 = 8192;
            if (i7 == 0) {
            }
            inputTransformation2 = inputTransformation;
            i8 = i3 & 32;
            if (i8 != 0) {
            }
            i9 = i3 & 64;
            if (i9 != 0) {
            }
            i10 = i3 & 128;
            if (i10 == 0) {
            }
            i4 |= i11;
            i12 = i3 & 256;
            if (i12 == 0) {
            }
            i13 = i12;
            i14 = i3 & 512;
            if (i14 != 0) {
            }
            i15 = i14;
            i16 = i3 & 1024;
            if (i16 == 0) {
            }
            i19 = i3 & 2048;
            if (i19 == 0) {
            }
            i20 = i19;
            int i272222222 = i18;
            i21 = i3 & 4096;
            if (i21 != 0) {
            }
            i23 = i3 & 8192;
            if (i23 != 0) {
            }
            if ((i2 & 24576) == 0) {
            }
            if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i24 & 9363) != 9362, i4 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup != null) {
            }
        }
        modifier2 = modifier;
        i5 = i3 & 4;
        if (i5 == 0) {
        }
        z3 = z;
        i6 = i3 & 8;
        if (i6 != 0) {
        }
        z4 = z2;
        i7 = i3 & 16;
        int i26222 = 8192;
        if (i7 == 0) {
        }
        inputTransformation2 = inputTransformation;
        i8 = i3 & 32;
        if (i8 != 0) {
        }
        i9 = i3 & 64;
        if (i9 != 0) {
        }
        i10 = i3 & 128;
        if (i10 == 0) {
        }
        i4 |= i11;
        i12 = i3 & 256;
        if (i12 == 0) {
        }
        i13 = i12;
        i14 = i3 & 512;
        if (i14 != 0) {
        }
        i15 = i14;
        i16 = i3 & 1024;
        if (i16 == 0) {
        }
        i19 = i3 & 2048;
        if (i19 == 0) {
        }
        i20 = i19;
        int i2722222222 = i18;
        i21 = i3 & 4096;
        if (i21 != 0) {
        }
        i23 = i3 & 8192;
        if (i23 != 0) {
        }
        if ((i2 & 24576) == 0) {
        }
        if (startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i24 & 9363) != 9362, i4 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup != null) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:10:0x004f  */
    /* JADX WARN: Removed duplicated region for block: B:14:0x006e  */
    /* JADX WARN: Removed duplicated region for block: B:183:0x082d  */
    /* JADX WARN: Removed duplicated region for block: B:186:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:18:0x008b  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x00aa  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x00c8  */
    /* JADX WARN: Removed duplicated region for block: B:267:0x0808  */
    /* JADX WARN: Removed duplicated region for block: B:270:0x01cb  */
    /* JADX WARN: Removed duplicated region for block: B:281:0x01a8  */
    /* JADX WARN: Removed duplicated region for block: B:288:0x0188  */
    /* JADX WARN: Removed duplicated region for block: B:296:0x0167  */
    /* JADX WARN: Removed duplicated region for block: B:303:0x0146  */
    /* JADX WARN: Removed duplicated region for block: B:311:0x0123  */
    /* JADX WARN: Removed duplicated region for block: B:318:0x0102  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x00ff  */
    /* JADX WARN: Removed duplicated region for block: B:325:0x00e7  */
    /* JADX WARN: Removed duplicated region for block: B:331:0x00cb  */
    /* JADX WARN: Removed duplicated region for block: B:338:0x00af  */
    /* JADX WARN: Removed duplicated region for block: B:345:0x008e  */
    /* JADX WARN: Removed duplicated region for block: B:352:0x0071  */
    /* JADX WARN: Removed duplicated region for block: B:359:0x0052  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x0120  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x013f  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x0164  */
    /* JADX WARN: Removed duplicated region for block: B:46:0x0185  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x01a5  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x01c8  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x01f0  */
    /* JADX WARN: Removed duplicated region for block: B:64:0x0209  */
    /* JADX WARN: Removed duplicated region for block: B:72:0x0229  */
    /* JADX WARN: Removed duplicated region for block: B:77:0x023e  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void BasicTextField(final TextFieldState textFieldState, Modifier modifier, boolean z, boolean z2, InputTransformation inputTransformation, TextStyle textStyle, KeyboardOptions keyboardOptions, KeyboardActionHandler keyboardActionHandler, TextFieldLineLimits textFieldLineLimits, Function2<? super Density, ? super Function0<TextLayoutResult>, Unit> function2, MutableInteractionSource mutableInteractionSource, Brush brush, CodepointTransformation codepointTransformation, OutputTransformation outputTransformation, TextFieldDecorator textFieldDecorator, ScrollState scrollState, boolean z3, Composer composer, final int i, final int i2, final int i3) {
        int i4;
        Modifier modifier2;
        int i5;
        boolean z4;
        int i6;
        boolean z5;
        int i7;
        InputTransformation inputTransformation2;
        int i8;
        TextStyle textStyle2;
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
        final KeyboardOptions keyboardOptions2;
        final KeyboardActionHandler keyboardActionHandler2;
        final TextFieldLineLimits textFieldLineLimits2;
        final CodepointTransformation codepointTransformation2;
        final ScrollState scrollState2;
        final boolean z6;
        Composer composer2;
        final boolean z7;
        final InputTransformation inputTransformation3;
        final Modifier modifier3;
        final boolean z8;
        final TextStyle textStyle3;
        final Function2<? super Density, ? super Function0<TextLayoutResult>, Unit> function22;
        final MutableInteractionSource mutableInteractionSource2;
        final Brush brush2;
        final OutputTransformation outputTransformation2;
        final TextFieldDecorator textFieldDecorator2;
        ScopeUpdateScope endRestartGroup;
        KeyboardOptions keyboardOptions3;
        KeyboardActionHandler keyboardActionHandler3;
        TextFieldLineLimits textFieldLineLimits3;
        MutableInteractionSource mutableInteractionSource3;
        CodepointTransformation codepointTransformation3;
        ScrollState scrollState3;
        int i29;
        final TextFieldDecorator textFieldDecorator3;
        boolean z9;
        final Function2<? super Density, ? super Function0<TextLayoutResult>, Unit> function23;
        final boolean z10;
        final TextStyle textStyle4;
        final Brush brush3;
        final ScrollState scrollState4;
        boolean z11;
        int i30;
        OutputTransformation outputTransformation3;
        boolean z12;
        MutableInteractionSource mutableInteractionSource4;
        LayoutDirection layoutDirection;
        final TextFieldLineLimits textFieldLineLimits4;
        Density density;
        SingleLineCodepointTransformation singleLineCodepointTransformation;
        Density density2;
        boolean z13;
        final TransformedTextFieldState transformedTextFieldState;
        boolean z14;
        int i31;
        Composer startRestartGroup = composer.startRestartGroup(965149429);
        ComposerKt.sourceInformation(startRestartGroup, "C(BasicTextField)P(15,9,3,13,4,16,7,10,8,11,5,1!1,12!1,14)245@13732L7,246@13787L7,247@13832L7,253@14202L25,254@14276L25,256@14396L107,261@14540L845,279@15583L48,287@15976L397,298@16399L24,299@16476L7,300@16526L7,301@16580L7,304@16626L2068,348@18711L509,348@18700L520,364@19268L51,364@19226L93,389@20448L1339,429@22642L3263:BasicTextField.kt#423gt5");
        if ((i3 & 1) != 0) {
            i4 = i | 6;
        } else if ((i & 6) == 0) {
            i4 = (startRestartGroup.changed(textFieldState) ? 4 : 2) | i;
        } else {
            i4 = i;
        }
        int i32 = i3 & 2;
        if (i32 != 0) {
            i4 |= 48;
        } else if ((i & 48) == 0) {
            modifier2 = modifier;
            i4 |= startRestartGroup.changed(modifier2) ? 32 : 16;
            i5 = i3 & 4;
            if (i5 == 0) {
                i4 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
            } else if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                z4 = z;
                i4 |= startRestartGroup.changed(z4) ? 256 : 128;
                i6 = i3 & 8;
                if (i6 != 0) {
                    i4 |= 3072;
                } else if ((i & 3072) == 0) {
                    z5 = z2;
                    i4 |= startRestartGroup.changed(z5) ? 2048 : 1024;
                    i7 = i3 & 16;
                    if (i7 == 0) {
                        i4 |= 24576;
                    } else if ((i & 24576) == 0) {
                        inputTransformation2 = inputTransformation;
                        i4 |= startRestartGroup.changed(inputTransformation2) ? 16384 : 8192;
                        i8 = i3 & 32;
                        if (i8 != 0) {
                            i4 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                            textStyle2 = textStyle;
                        } else {
                            textStyle2 = textStyle;
                            if ((i & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                i4 |= startRestartGroup.changed(textStyle2) ? 131072 : 65536;
                            }
                        }
                        i9 = i3 & 64;
                        if (i9 != 0) {
                            i4 |= 1572864;
                        } else if ((i & 1572864) == 0) {
                            i4 |= startRestartGroup.changed(keyboardOptions) ? 1048576 : 524288;
                        }
                        i10 = i3 & 128;
                        if (i10 == 0) {
                            i31 = (i & 12582912) == 0 ? startRestartGroup.changed(keyboardActionHandler) ? 8388608 : 4194304 : 12582912;
                            i11 = i3 & 256;
                            if (i11 == 0) {
                                i4 |= 100663296;
                            } else if ((i & 100663296) == 0) {
                                i12 = i11;
                                i4 |= startRestartGroup.changed(textFieldLineLimits) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432;
                                i13 = i3 & 512;
                                if (i13 != 0) {
                                    i4 |= 805306368;
                                } else if ((i & 805306368) == 0) {
                                    i14 = i13;
                                    i4 |= startRestartGroup.changedInstance(function2) ? 536870912 : 268435456;
                                    i15 = i3 & 1024;
                                    if (i15 == 0) {
                                        i17 = i2 | 6;
                                        i16 = i15;
                                    } else if ((i2 & 6) == 0) {
                                        i16 = i15;
                                        i17 = i2 | (startRestartGroup.changed(mutableInteractionSource) ? 4 : 2);
                                    } else {
                                        i16 = i15;
                                        i17 = i2;
                                    }
                                    i18 = i3 & 2048;
                                    if (i18 == 0) {
                                        i17 |= 48;
                                    } else if ((i2 & 48) == 0) {
                                        i19 = i18;
                                        i17 |= startRestartGroup.changed(brush) ? 32 : 16;
                                        int i33 = i17;
                                        i20 = i3 & 4096;
                                        if (i20 != 0) {
                                            i21 = i33 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                                        } else {
                                            int i34 = i33;
                                            if ((i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                                i34 |= startRestartGroup.changed(codepointTransformation) ? 256 : 128;
                                            }
                                            i21 = i34;
                                        }
                                        i22 = i3 & 8192;
                                        if (i22 != 0) {
                                            i23 = i21 | 3072;
                                        } else {
                                            int i35 = i21;
                                            if ((i2 & 3072) == 0) {
                                                i23 = i35 | (startRestartGroup.changed(outputTransformation) ? 2048 : 1024);
                                            } else {
                                                i23 = i35;
                                            }
                                        }
                                        i24 = i3 & 16384;
                                        if (i24 != 0) {
                                            i25 = i23 | 24576;
                                        } else {
                                            int i36 = i23;
                                            if ((i2 & 24576) == 0) {
                                                i25 = i36 | ((i2 & 32768) == 0 ? startRestartGroup.changed(textFieldDecorator) : startRestartGroup.changedInstance(textFieldDecorator) ? 16384 : 8192);
                                            } else {
                                                i25 = i36;
                                            }
                                        }
                                        if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                            i25 |= ((i3 & 32768) == 0 && startRestartGroup.changed(scrollState)) ? 131072 : 65536;
                                        }
                                        i26 = i3 & 65536;
                                        if (i26 == 0) {
                                            i27 = (i2 & 1572864) == 0 ? startRestartGroup.changed(z3) ? 1048576 : 524288 : 1572864;
                                            i28 = i25;
                                            if (!startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i28 & 599187) != 599186, i4 & 1)) {
                                                startRestartGroup.startDefaults();
                                                ComposerKt.sourceInformation(startRestartGroup, "240@13526L21");
                                                if ((i & 1) == 0 || startRestartGroup.getDefaultsInvalid()) {
                                                    if (i32 != 0) {
                                                        modifier2 = Modifier.INSTANCE;
                                                    }
                                                    if (i5 != 0) {
                                                        z4 = true;
                                                    }
                                                    if (i6 != 0) {
                                                        z5 = false;
                                                    }
                                                    if (i7 != 0) {
                                                        inputTransformation2 = null;
                                                    }
                                                    if (i8 != 0) {
                                                        textStyle2 = TextStyle.INSTANCE.getDefault();
                                                    }
                                                    keyboardOptions3 = i9 != 0 ? KeyboardOptions.INSTANCE.getDefault() : keyboardOptions;
                                                    keyboardActionHandler3 = i10 != 0 ? null : keyboardActionHandler;
                                                    textFieldLineLimits3 = i12 != 0 ? TextFieldLineLimits.INSTANCE.getDefault() : textFieldLineLimits;
                                                    Function2<? super Density, ? super Function0<TextLayoutResult>, Unit> function24 = i14 != 0 ? null : function2;
                                                    mutableInteractionSource3 = i16 != 0 ? null : mutableInteractionSource;
                                                    SolidColor cursorBrush = i19 != 0 ? BasicTextFieldDefaults.INSTANCE.getCursorBrush() : brush;
                                                    codepointTransformation3 = i20 != 0 ? null : codepointTransformation;
                                                    OutputTransformation outputTransformation4 = i22 != 0 ? null : outputTransformation;
                                                    TextFieldDecorator textFieldDecorator4 = i24 != 0 ? null : textFieldDecorator;
                                                    if ((i3 & 32768) != 0) {
                                                        scrollState3 = ScrollKt.rememberScrollState(0, startRestartGroup, 0, 1);
                                                        i29 = i28 & (-458753);
                                                    } else {
                                                        scrollState3 = scrollState;
                                                        i29 = i28;
                                                    }
                                                    textFieldDecorator3 = textFieldDecorator4;
                                                    z9 = z4;
                                                    function23 = function24;
                                                    z10 = z5;
                                                    textStyle4 = textStyle2;
                                                    brush3 = cursorBrush;
                                                    scrollState4 = scrollState3;
                                                    z11 = i26 != 0 ? false : z3;
                                                    i30 = i29;
                                                    outputTransformation3 = outputTransformation4;
                                                } else {
                                                    startRestartGroup.skipToGroupEnd();
                                                    if ((i3 & 32768) != 0) {
                                                        keyboardActionHandler3 = keyboardActionHandler;
                                                        textFieldLineLimits3 = textFieldLineLimits;
                                                        function23 = function2;
                                                        mutableInteractionSource3 = mutableInteractionSource;
                                                        brush3 = brush;
                                                        codepointTransformation3 = codepointTransformation;
                                                        outputTransformation3 = outputTransformation;
                                                        textFieldDecorator3 = textFieldDecorator;
                                                        scrollState4 = scrollState;
                                                        z11 = z3;
                                                        z9 = z4;
                                                        z10 = z5;
                                                        textStyle4 = textStyle2;
                                                        i30 = i28 & (-458753);
                                                        keyboardOptions3 = keyboardOptions;
                                                    } else {
                                                        keyboardOptions3 = keyboardOptions;
                                                        keyboardActionHandler3 = keyboardActionHandler;
                                                        textFieldLineLimits3 = textFieldLineLimits;
                                                        function23 = function2;
                                                        mutableInteractionSource3 = mutableInteractionSource;
                                                        brush3 = brush;
                                                        codepointTransformation3 = codepointTransformation;
                                                        outputTransformation3 = outputTransformation;
                                                        textFieldDecorator3 = textFieldDecorator;
                                                        scrollState4 = scrollState;
                                                        z11 = z3;
                                                        z9 = z4;
                                                        z10 = z5;
                                                        textStyle4 = textStyle2;
                                                        i30 = i28;
                                                    }
                                                }
                                                startRestartGroup.endDefaults();
                                                if (ComposerKt.isTraceInProgress()) {
                                                    ComposerKt.traceEventStart(965149429, i4, i30, "androidx.compose.foundation.text.BasicTextField (BasicTextField.kt:244)");
                                                }
                                                ProvidableCompositionLocal<Density> localDensity = CompositionLocalsKt.getLocalDensity();
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                                Object consume = startRestartGroup.consume(localDensity);
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                Density density3 = (Density) consume;
                                                ProvidableCompositionLocal<LayoutDirection> localLayoutDirection = CompositionLocalsKt.getLocalLayoutDirection();
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                                Object consume2 = startRestartGroup.consume(localLayoutDirection);
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                LayoutDirection layoutDirection2 = (LayoutDirection) consume2;
                                                ProvidableCompositionLocal<WindowInfo> localWindowInfo = CompositionLocalsKt.getLocalWindowInfo();
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                                Object consume3 = startRestartGroup.consume(localWindowInfo);
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                WindowInfo windowInfo = (WindowInfo) consume3;
                                                final boolean areEqual = Intrinsics.areEqual(textFieldLineLimits3, TextFieldLineLimits.SingleLine.INSTANCE);
                                                if (mutableInteractionSource3 == null) {
                                                    startRestartGroup.startReplaceGroup(97517141);
                                                    ComposerKt.sourceInformation(startRestartGroup, "251@14037L39");
                                                    ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1243780275, "CC(remember):BasicTextField.kt#9igjgp");
                                                    Object rememberedValue = startRestartGroup.rememberedValue();
                                                    z12 = z11;
                                                    if (rememberedValue == Composer.INSTANCE.getEmpty()) {
                                                        rememberedValue = InteractionSourceKt.MutableInteractionSource();
                                                        startRestartGroup.updateRememberedValue(rememberedValue);
                                                    }
                                                    ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                    startRestartGroup.endReplaceGroup();
                                                    mutableInteractionSource4 = (MutableInteractionSource) rememberedValue;
                                                } else {
                                                    z12 = z11;
                                                    startRestartGroup.startReplaceGroup(-1243780926);
                                                    startRestartGroup.endReplaceGroup();
                                                    mutableInteractionSource4 = mutableInteractionSource3;
                                                }
                                                Orientation orientation = areEqual ? Orientation.Horizontal : Orientation.Vertical;
                                                MutableInteractionSource mutableInteractionSource5 = mutableInteractionSource4;
                                                KeyboardActionHandler keyboardActionHandler4 = keyboardActionHandler3;
                                                final boolean booleanValue = FocusInteractionKt.collectIsFocusedAsState(mutableInteractionSource5, startRestartGroup, 0).getValue().booleanValue();
                                                final boolean booleanValue2 = HoverInteractionKt.collectIsHoveredAsState(mutableInteractionSource5, startRestartGroup, 0).getValue().booleanValue();
                                                final boolean isWindowFocused = windowInfo.isWindowFocused();
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1243768719, "CC(remember):BasicTextField.kt#9igjgp");
                                                Object rememberedValue2 = startRestartGroup.rememberedValue();
                                                if (rememberedValue2 == Composer.INSTANCE.getEmpty()) {
                                                    layoutDirection = layoutDirection2;
                                                    textFieldLineLimits4 = textFieldLineLimits3;
                                                    density = density3;
                                                    rememberedValue2 = SharedFlowKt.MutableSharedFlow$default(1, 0, BufferOverflow.DROP_LATEST, 2, null);
                                                    startRestartGroup.updateRememberedValue(rememberedValue2);
                                                } else {
                                                    layoutDirection = layoutDirection2;
                                                    textFieldLineLimits4 = textFieldLineLimits3;
                                                    density = density3;
                                                }
                                                final MutableSharedFlow mutableSharedFlow = (MutableSharedFlow) rememberedValue2;
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1243763373, "CC(remember):BasicTextField.kt#9igjgp");
                                                boolean z15 = ((i4 & 14) == 4) | ((i30 & 896) == 256) | ((i30 & V4Signature.MAX_SIGNING_INFOS_SIZE) == 2048);
                                                Object rememberedValue3 = startRestartGroup.rememberedValue();
                                                if (z15 || rememberedValue3 == Composer.INSTANCE.getEmpty()) {
                                                    if (codepointTransformation3 == null) {
                                                        SingleLineCodepointTransformation singleLineCodepointTransformation2 = SingleLineCodepointTransformation.INSTANCE;
                                                        if (!areEqual) {
                                                            singleLineCodepointTransformation2 = null;
                                                        }
                                                        singleLineCodepointTransformation = singleLineCodepointTransformation2;
                                                    } else {
                                                        singleLineCodepointTransformation = codepointTransformation3;
                                                    }
                                                    rememberedValue3 = new TransformedTextFieldState(textFieldState, inputTransformation2, singleLineCodepointTransformation, outputTransformation3);
                                                    startRestartGroup.updateRememberedValue(rememberedValue3);
                                                }
                                                TransformedTextFieldState transformedTextFieldState2 = (TransformedTextFieldState) rememberedValue3;
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1243730794, "CC(remember):BasicTextField.kt#9igjgp");
                                                boolean changed = startRestartGroup.changed(transformedTextFieldState2);
                                                Object rememberedValue4 = startRestartGroup.rememberedValue();
                                                if (changed || rememberedValue4 == Composer.INSTANCE.getEmpty()) {
                                                    rememberedValue4 = new TextLayoutState();
                                                    startRestartGroup.updateRememberedValue(rememberedValue4);
                                                }
                                                final TextLayoutState textLayoutState = (TextLayoutState) rememberedValue4;
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                final KeyboardOptions fillUnspecifiedValuesWith$foundation_release = keyboardOptions3.fillUnspecifiedValuesWith$foundation_release(inputTransformation2 != null ? inputTransformation2.getKeyboardOptions() : null);
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1243717869, "CC(remember):BasicTextField.kt#9igjgp");
                                                boolean changed2 = startRestartGroup.changed(transformedTextFieldState2);
                                                Object rememberedValue5 = startRestartGroup.rememberedValue();
                                                if (changed2 || rememberedValue5 == Composer.INSTANCE.getEmpty()) {
                                                    boolean z16 = z9;
                                                    boolean z17 = z10;
                                                    rememberedValue5 = new TextFieldSelectionState(transformedTextFieldState2, textLayoutState, density, z16, z17, booleanValue && isWindowFocused, z12);
                                                    transformedTextFieldState2 = transformedTextFieldState2;
                                                    textLayoutState = textLayoutState;
                                                    density2 = density;
                                                    z9 = z16;
                                                    z10 = z17;
                                                    z13 = z12;
                                                    startRestartGroup.updateRememberedValue(rememberedValue5);
                                                } else {
                                                    density2 = density;
                                                    z13 = z12;
                                                }
                                                final TextFieldSelectionState textFieldSelectionState = (TextFieldSelectionState) rememberedValue5;
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                KeyboardOptions keyboardOptions4 = keyboardOptions3;
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, 773894976, "CC(rememberCoroutineScope)558@25470L68:Effects.kt#9igjgp");
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -954203484, "CC(remember):Effects.kt#9igjgp");
                                                Object rememberedValue6 = startRestartGroup.rememberedValue();
                                                if (rememberedValue6 == Composer.INSTANCE.getEmpty()) {
                                                    rememberedValue6 = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, startRestartGroup);
                                                    startRestartGroup.updateRememberedValue(rememberedValue6);
                                                }
                                                CoroutineScope coroutineScope = (CoroutineScope) rememberedValue6;
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                ProvidableCompositionLocal<HapticFeedback> localHapticFeedback = CompositionLocalsKt.getLocalHapticFeedback();
                                                OutputTransformation outputTransformation5 = outputTransformation3;
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                                Object consume4 = startRestartGroup.consume(localHapticFeedback);
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                final HapticFeedback hapticFeedback = (HapticFeedback) consume4;
                                                final boolean z18 = z13;
                                                ProvidableCompositionLocal<Clipboard> localClipboard = CompositionLocalsKt.getLocalClipboard();
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                                Object consume5 = startRestartGroup.consume(localClipboard);
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                final Clipboard clipboard = (Clipboard) consume5;
                                                ProvidableCompositionLocal<TextToolbar> localTextToolbar = CompositionLocalsKt.getLocalTextToolbar();
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
                                                Object consume6 = startRestartGroup.consume(localTextToolbar);
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                TextToolbar textToolbar = (TextToolbar) consume6;
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1243695398, "CC(remember):BasicTextField.kt#9igjgp");
                                                boolean changed3 = startRestartGroup.changed(coroutineScope) | startRestartGroup.changed(textToolbar);
                                                Object rememberedValue7 = startRestartGroup.rememberedValue();
                                                if (changed3 || rememberedValue7 == Composer.INSTANCE.getEmpty()) {
                                                    rememberedValue7 = new BasicTextFieldKt$BasicTextField$textToolbarHandler$1$1(textToolbar, coroutineScope);
                                                    startRestartGroup.updateRememberedValue(rememberedValue7);
                                                }
                                                final BasicTextFieldKt$BasicTextField$textToolbarHandler$1$1 basicTextFieldKt$BasicTextField$textToolbarHandler$1$1 = (BasicTextFieldKt$BasicTextField$textToolbarHandler$1$1) rememberedValue7;
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1243630237, "CC(remember):BasicTextField.kt#9igjgp");
                                                boolean changed4 = startRestartGroup.changed(transformedTextFieldState2) | ((57344 & i4) == 16384) | startRestartGroup.changedInstance(textFieldSelectionState) | startRestartGroup.changedInstance(hapticFeedback) | startRestartGroup.changedInstance(clipboard) | startRestartGroup.changed(basicTextFieldKt$BasicTextField$textToolbarHandler$1$1) | startRestartGroup.changed(density2) | ((i4 & 896) == 256) | ((i4 & V4Signature.MAX_SIGNING_INFOS_SIZE) == 2048) | ((i30 & 3670016) == 1048576);
                                                Object rememberedValue8 = startRestartGroup.rememberedValue();
                                                if (changed4 || rememberedValue8 == Composer.INSTANCE.getEmpty()) {
                                                    final TransformedTextFieldState transformedTextFieldState3 = transformedTextFieldState2;
                                                    final InputTransformation inputTransformation4 = inputTransformation2;
                                                    final Density density4 = density2;
                                                    final boolean z19 = z9;
                                                    final boolean z20 = z10;
                                                    Object obj = new Function0<Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$2$1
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
                                                            TransformedTextFieldState.this.update(inputTransformation4);
                                                            textFieldSelectionState.update(hapticFeedback, clipboard, basicTextFieldKt$BasicTextField$textToolbarHandler$1$1, density4, z19, z20, z18);
                                                        }
                                                    };
                                                    transformedTextFieldState = transformedTextFieldState3;
                                                    z14 = z18;
                                                    rememberedValue8 = (Function0) obj;
                                                    startRestartGroup.updateRememberedValue(rememberedValue8);
                                                } else {
                                                    z14 = z18;
                                                    transformedTextFieldState = transformedTextFieldState2;
                                                }
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                EffectsKt.SideEffect((Function0) rememberedValue8, startRestartGroup, 0);
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1243612871, "CC(remember):BasicTextField.kt#9igjgp");
                                                boolean changedInstance = startRestartGroup.changedInstance(textFieldSelectionState);
                                                Object rememberedValue9 = startRestartGroup.rememberedValue();
                                                if (changedInstance || rememberedValue9 == Composer.INSTANCE.getEmpty()) {
                                                    rememberedValue9 = (Function1) new Function1<DisposableEffectScope, DisposableEffectResult>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$3$1
                                                        {
                                                            super(1);
                                                        }

                                                        @Override // kotlin.jvm.functions.Function1
                                                        public final DisposableEffectResult invoke(DisposableEffectScope disposableEffectScope) {
                                                            final TextFieldSelectionState textFieldSelectionState2 = TextFieldSelectionState.this;
                                                            return new DisposableEffectResult() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$3$1$invoke$$inlined$onDispose$1
                                                                @Override // androidx.compose.runtime.DisposableEffectResult
                                                                public void dispose() {
                                                                    TextFieldSelectionState.this.dispose();
                                                                }
                                                            };
                                                        }
                                                    };
                                                    startRestartGroup.updateRememberedValue(rememberedValue9);
                                                }
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                EffectsKt.DisposableEffect(textFieldSelectionState, (Function1<? super DisposableEffectScope, ? extends DisposableEffectResult>) rememberedValue9, startRestartGroup, 0);
                                                final boolean z21 = (z14 || KeyboardType.m7062equalsimpl0(keyboardOptions4.getKeyboardType(), KeyboardType.INSTANCE.m7081getPasswordPjHm6EE()) || KeyboardType.m7062equalsimpl0(keyboardOptions4.getKeyboardType(), KeyboardType.INSTANCE.m7080getNumberPasswordPjHm6EE())) ? false : true;
                                                final boolean z22 = z9;
                                                MutableInteractionSource mutableInteractionSource6 = mutableInteractionSource4;
                                                Modifier then = modifier2.then(new TextFieldDecoratorModifier(transformedTextFieldState, textLayoutState, textFieldSelectionState, inputTransformation2, z22, z10, fillUnspecifiedValuesWith$foundation_release, keyboardActionHandler4, areEqual, mutableInteractionSource6, z14, mutableSharedFlow));
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1243573823, "CC(remember):BasicTextField.kt#9igjgp");
                                                boolean changed5 = startRestartGroup.changed(z21) | startRestartGroup.changedInstance(mutableSharedFlow);
                                                Object rememberedValue10 = startRestartGroup.rememberedValue();
                                                if (changed5 || rememberedValue10 == Composer.INSTANCE.getEmpty()) {
                                                    rememberedValue10 = (Function0) new Function0<Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$decorationModifiers$1$1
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
                                                            if (z21) {
                                                                mutableSharedFlow.tryEmit(Unit.INSTANCE);
                                                            }
                                                        }
                                                    };
                                                    startRestartGroup.updateRememberedValue(rememberedValue10);
                                                }
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                final Orientation orientation2 = orientation;
                                                Modifier pointerHoverIcon$default = PointerIconKt.pointerHoverIcon$default(ScrollableKt.scrollable$default(FocusableKt.focusable(StylusHandwritingKt.stylusHandwriting(then, z22, z21, (Function0) rememberedValue10), z22, mutableInteractionSource6), scrollState4, orientation2, z22 && textFieldSelectionState.getDirectDragGestureInitiator() == TextFieldSelectionState.InputType.None, ScrollableDefaults.INSTANCE.reverseDirection(layoutDirection, orientation, false), null, mutableInteractionSource6, 16, null), TextPointerIcon_androidKt.getTextPointerIcon(), false, 2, null);
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                                                MeasurePolicy maybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), true);
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                                                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(startRestartGroup, 0);
                                                CompositionLocalMap currentCompositionLocalMap = startRestartGroup.getCurrentCompositionLocalMap();
                                                Modifier materializeModifier = ComposedModifierKt.materializeModifier(startRestartGroup, pointerHoverIcon$default);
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
                                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, 1241724616, "C430@22759L3140,430@22709L3190:BasicTextField.kt#423gt5");
                                                ContextMenu_androidKt.ContextMenuArea(textFieldSelectionState, z22, ComposableLambdaKt.rememberComposableLambda(-673241599, true, new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$4$1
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

                                                    public final void invoke(Composer composer3, int i37) {
                                                        ComposerKt.sourceInformation(composer3, "C432@22875L3014,432@22864L3025:BasicTextField.kt#423gt5");
                                                        if (composer3.shouldExecute((i37 & 3) != 2, i37 & 1)) {
                                                            if (ComposerKt.isTraceInProgress()) {
                                                                ComposerKt.traceEventStart(-673241599, i37, -1, "androidx.compose.foundation.text.BasicTextField.<anonymous>.<anonymous> (BasicTextField.kt:431)");
                                                            }
                                                            TextFieldDecorator textFieldDecorator5 = TextFieldDecorator.this;
                                                            if (textFieldDecorator5 == null) {
                                                                textFieldDecorator5 = BasicTextFieldKt.DefaultTextFieldDecorator;
                                                            }
                                                            final TextFieldLineLimits textFieldLineLimits5 = textFieldLineLimits4;
                                                            final TextLayoutState textLayoutState2 = textLayoutState;
                                                            final TextStyle textStyle5 = textStyle4;
                                                            final boolean z23 = booleanValue;
                                                            final boolean z24 = isWindowFocused;
                                                            final boolean z25 = booleanValue2;
                                                            final TransformedTextFieldState transformedTextFieldState4 = transformedTextFieldState;
                                                            final TextFieldSelectionState textFieldSelectionState2 = textFieldSelectionState;
                                                            final Brush brush4 = brush3;
                                                            final boolean z26 = z22;
                                                            final boolean z27 = z10;
                                                            final ScrollState scrollState5 = scrollState4;
                                                            final Orientation orientation3 = orientation2;
                                                            final boolean z28 = areEqual;
                                                            final Function2<Density, Function0<TextLayoutResult>, Unit> function25 = function23;
                                                            final KeyboardOptions keyboardOptions5 = fillUnspecifiedValuesWith$foundation_release;
                                                            textFieldDecorator5.Decoration(ComposableLambdaKt.rememberComposableLambda(1969169726, true, new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$4$1.1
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

                                                                public final void invoke(Composer composer4, int i38) {
                                                                    int i39;
                                                                    int i40;
                                                                    ComposerKt.sourceInformation(composer4, "C443@23236L2639:BasicTextField.kt#423gt5");
                                                                    if (composer4.shouldExecute((i38 & 3) != 2, i38 & 1)) {
                                                                        if (ComposerKt.isTraceInProgress()) {
                                                                            ComposerKt.traceEventStart(1969169726, i38, -1, "androidx.compose.foundation.text.BasicTextField.<anonymous>.<anonymous>.<anonymous> (BasicTextField.kt:433)");
                                                                        }
                                                                        TextFieldLineLimits textFieldLineLimits6 = TextFieldLineLimits.this;
                                                                        if (textFieldLineLimits6 instanceof TextFieldLineLimits.MultiLine) {
                                                                            i39 = ((TextFieldLineLimits.MultiLine) textFieldLineLimits6).getMinHeightInLines();
                                                                            i40 = ((TextFieldLineLimits.MultiLine) TextFieldLineLimits.this).getMaxHeightInLines();
                                                                        } else {
                                                                            i39 = 1;
                                                                            i40 = 1;
                                                                        }
                                                                        Modifier then2 = ClipKt.clipToBounds(TextFieldSizeKt.textFieldMinSize(HeightInLinesModifierKt.heightInLines(SizeKt.m1133heightInVpY3zN4$default(Modifier.INSTANCE, textLayoutState2.m1671getMinHeightForSingleLineFieldD9Ej5fM(), 0.0f, 2, null), textStyle5, i39, i40), textStyle5)).then(new TextFieldCoreModifier(z23 && z24, z25, textLayoutState2, transformedTextFieldState4, textFieldSelectionState2, brush4, z26 && !z27, scrollState5, orientation3));
                                                                        TextLayoutState textLayoutState3 = textLayoutState2;
                                                                        TransformedTextFieldState transformedTextFieldState5 = transformedTextFieldState4;
                                                                        TextStyle textStyle6 = textStyle5;
                                                                        boolean z29 = z28;
                                                                        Function2<Density, Function0<TextLayoutResult>, Unit> function26 = function25;
                                                                        KeyboardOptions keyboardOptions6 = keyboardOptions5;
                                                                        boolean z30 = z26;
                                                                        boolean z31 = z23;
                                                                        boolean z32 = z24;
                                                                        TextFieldSelectionState textFieldSelectionState3 = textFieldSelectionState2;
                                                                        boolean z33 = z27;
                                                                        ComposerKt.sourceInformationMarkerStart(composer4, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
                                                                        MeasurePolicy maybeCachedBoxMeasurePolicy2 = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), true);
                                                                        ComposerKt.sourceInformationMarkerStart(composer4, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                                                                        int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer4, 0);
                                                                        CompositionLocalMap currentCompositionLocalMap2 = composer4.getCurrentCompositionLocalMap();
                                                                        Modifier materializeModifier2 = ComposedModifierKt.materializeModifier(composer4, then2);
                                                                        Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
                                                                        ComposerKt.sourceInformationMarkerStart(composer4, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                                                                        if (!(composer4.getApplier() instanceof Applier)) {
                                                                            ComposablesKt.invalidApplier();
                                                                        }
                                                                        composer4.startReusableNode();
                                                                        if (composer4.getInserting()) {
                                                                            composer4.createNode(constructor2);
                                                                        } else {
                                                                            composer4.useNode();
                                                                        }
                                                                        Composer m4230constructorimpl2 = Updater.m4230constructorimpl(composer4);
                                                                        Updater.m4237setimpl(m4230constructorimpl2, maybeCachedBoxMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                                                                        Updater.m4237setimpl(m4230constructorimpl2, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                                                                        Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                                                                        if (m4230constructorimpl2.getInserting() || !Intrinsics.areEqual(m4230constructorimpl2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                                                                            m4230constructorimpl2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                                                                            m4230constructorimpl2.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
                                                                        }
                                                                        Updater.m4237setimpl(m4230constructorimpl2, materializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
                                                                        ComposerKt.sourceInformationMarkerStart(composer4, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                                                                        BoxScopeInstance boxScopeInstance2 = BoxScopeInstance.INSTANCE;
                                                                        ComposerKt.sourceInformationMarkerStart(composer4, -1321122462, "C468@24578L767:BasicTextField.kt#423gt5");
                                                                        BoxKt.Box(BringIntoViewRequesterKt.bringIntoViewRequester(Modifier.INSTANCE, textLayoutState3.getBringIntoViewRequester()).then(new TextFieldTextLayoutModifier(textLayoutState3, transformedTextFieldState5, textStyle6, z29, function26, keyboardOptions6)), composer4, 0);
                                                                        if (z30 && z31 && z32 && textFieldSelectionState3.isInTouchMode()) {
                                                                            composer4.startReplaceGroup(-1320156658);
                                                                            ComposerKt.sourceInformation(composer4, "489@25609L67");
                                                                            BasicTextFieldKt.TextFieldSelectionHandles(textFieldSelectionState3, composer4, 0);
                                                                            if (!z33) {
                                                                                composer4.startReplaceGroup(-1320029527);
                                                                                ComposerKt.sourceInformation(composer4, "491@25746L63");
                                                                                BasicTextFieldKt.TextFieldCursorHandle(textFieldSelectionState3, composer4, 0);
                                                                                composer4.endReplaceGroup();
                                                                            } else {
                                                                                composer4.startReplaceGroup(-1319915168);
                                                                                composer4.endReplaceGroup();
                                                                            }
                                                                            composer4.endReplaceGroup();
                                                                        } else {
                                                                            composer4.startReplaceGroup(-1319893344);
                                                                            composer4.endReplaceGroup();
                                                                        }
                                                                        ComposerKt.sourceInformationMarkerEnd(composer4);
                                                                        ComposerKt.sourceInformationMarkerEnd(composer4);
                                                                        composer4.endNode();
                                                                        ComposerKt.sourceInformationMarkerEnd(composer4);
                                                                        ComposerKt.sourceInformationMarkerEnd(composer4);
                                                                        ComposerKt.sourceInformationMarkerEnd(composer4);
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
                                                                return;
                                                            }
                                                            return;
                                                        }
                                                        composer3.skipToGroupEnd();
                                                    }
                                                }, startRestartGroup, 54), startRestartGroup, ((i4 >> 3) & 112) | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP);
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                startRestartGroup.endNode();
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                                if (ComposerKt.isTraceInProgress()) {
                                                    ComposerKt.traceEventEnd();
                                                }
                                                composer2 = startRestartGroup;
                                                keyboardActionHandler2 = keyboardActionHandler4;
                                                inputTransformation3 = inputTransformation2;
                                                modifier3 = modifier2;
                                                mutableInteractionSource2 = mutableInteractionSource3;
                                                keyboardOptions2 = keyboardOptions4;
                                                codepointTransformation2 = codepointTransformation3;
                                                outputTransformation2 = outputTransformation5;
                                                textFieldDecorator2 = textFieldDecorator3;
                                                textFieldLineLimits2 = textFieldLineLimits4;
                                                textStyle3 = textStyle4;
                                                brush2 = brush3;
                                                z8 = z10;
                                                scrollState2 = scrollState4;
                                                z6 = z14;
                                                z7 = z22;
                                                function22 = function23;
                                            } else {
                                                startRestartGroup.skipToGroupEnd();
                                                keyboardOptions2 = keyboardOptions;
                                                keyboardActionHandler2 = keyboardActionHandler;
                                                textFieldLineLimits2 = textFieldLineLimits;
                                                codepointTransformation2 = codepointTransformation;
                                                scrollState2 = scrollState;
                                                z6 = z3;
                                                composer2 = startRestartGroup;
                                                z7 = z4;
                                                inputTransformation3 = inputTransformation2;
                                                modifier3 = modifier2;
                                                z8 = z5;
                                                textStyle3 = textStyle2;
                                                function22 = function2;
                                                mutableInteractionSource2 = mutableInteractionSource;
                                                brush2 = brush;
                                                outputTransformation2 = outputTransformation;
                                                textFieldDecorator2 = textFieldDecorator;
                                            }
                                            endRestartGroup = composer2.endRestartGroup();
                                            if (endRestartGroup == null) {
                                                endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$5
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

                                                    public final void invoke(Composer composer3, int i37) {
                                                        BasicTextFieldKt.BasicTextField(TextFieldState.this, modifier3, z7, z8, inputTransformation3, textStyle3, keyboardOptions2, keyboardActionHandler2, textFieldLineLimits2, function22, mutableInteractionSource2, brush2, codepointTransformation2, outputTransformation2, textFieldDecorator2, scrollState2, z6, composer3, RecomposeScopeImplKt.updateChangedFlags(i | 1), RecomposeScopeImplKt.updateChangedFlags(i2), i3);
                                                    }
                                                });
                                                return;
                                            }
                                            return;
                                        }
                                        i25 |= i27;
                                        i28 = i25;
                                        if (!startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i28 & 599187) != 599186, i4 & 1)) {
                                        }
                                        endRestartGroup = composer2.endRestartGroup();
                                        if (endRestartGroup == null) {
                                        }
                                    }
                                    i19 = i18;
                                    int i332 = i17;
                                    i20 = i3 & 4096;
                                    if (i20 != 0) {
                                    }
                                    i22 = i3 & 8192;
                                    if (i22 != 0) {
                                    }
                                    i24 = i3 & 16384;
                                    if (i24 != 0) {
                                    }
                                    if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                    }
                                    i26 = i3 & 65536;
                                    if (i26 == 0) {
                                    }
                                    i25 |= i27;
                                    i28 = i25;
                                    if (!startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i28 & 599187) != 599186, i4 & 1)) {
                                    }
                                    endRestartGroup = composer2.endRestartGroup();
                                    if (endRestartGroup == null) {
                                    }
                                }
                                i14 = i13;
                                i15 = i3 & 1024;
                                if (i15 == 0) {
                                }
                                i18 = i3 & 2048;
                                if (i18 == 0) {
                                }
                                i19 = i18;
                                int i3322 = i17;
                                i20 = i3 & 4096;
                                if (i20 != 0) {
                                }
                                i22 = i3 & 8192;
                                if (i22 != 0) {
                                }
                                i24 = i3 & 16384;
                                if (i24 != 0) {
                                }
                                if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                }
                                i26 = i3 & 65536;
                                if (i26 == 0) {
                                }
                                i25 |= i27;
                                i28 = i25;
                                if (!startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i28 & 599187) != 599186, i4 & 1)) {
                                }
                                endRestartGroup = composer2.endRestartGroup();
                                if (endRestartGroup == null) {
                                }
                            }
                            i12 = i11;
                            i13 = i3 & 512;
                            if (i13 != 0) {
                            }
                            i14 = i13;
                            i15 = i3 & 1024;
                            if (i15 == 0) {
                            }
                            i18 = i3 & 2048;
                            if (i18 == 0) {
                            }
                            i19 = i18;
                            int i33222 = i17;
                            i20 = i3 & 4096;
                            if (i20 != 0) {
                            }
                            i22 = i3 & 8192;
                            if (i22 != 0) {
                            }
                            i24 = i3 & 16384;
                            if (i24 != 0) {
                            }
                            if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                            }
                            i26 = i3 & 65536;
                            if (i26 == 0) {
                            }
                            i25 |= i27;
                            i28 = i25;
                            if (!startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i28 & 599187) != 599186, i4 & 1)) {
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup == null) {
                            }
                        }
                        i4 |= i31;
                        i11 = i3 & 256;
                        if (i11 == 0) {
                        }
                        i12 = i11;
                        i13 = i3 & 512;
                        if (i13 != 0) {
                        }
                        i14 = i13;
                        i15 = i3 & 1024;
                        if (i15 == 0) {
                        }
                        i18 = i3 & 2048;
                        if (i18 == 0) {
                        }
                        i19 = i18;
                        int i332222 = i17;
                        i20 = i3 & 4096;
                        if (i20 != 0) {
                        }
                        i22 = i3 & 8192;
                        if (i22 != 0) {
                        }
                        i24 = i3 & 16384;
                        if (i24 != 0) {
                        }
                        if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                        }
                        i26 = i3 & 65536;
                        if (i26 == 0) {
                        }
                        i25 |= i27;
                        i28 = i25;
                        if (!startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i28 & 599187) != 599186, i4 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup == null) {
                        }
                    }
                    inputTransformation2 = inputTransformation;
                    i8 = i3 & 32;
                    if (i8 != 0) {
                    }
                    i9 = i3 & 64;
                    if (i9 != 0) {
                    }
                    i10 = i3 & 128;
                    if (i10 == 0) {
                    }
                    i4 |= i31;
                    i11 = i3 & 256;
                    if (i11 == 0) {
                    }
                    i12 = i11;
                    i13 = i3 & 512;
                    if (i13 != 0) {
                    }
                    i14 = i13;
                    i15 = i3 & 1024;
                    if (i15 == 0) {
                    }
                    i18 = i3 & 2048;
                    if (i18 == 0) {
                    }
                    i19 = i18;
                    int i3322222 = i17;
                    i20 = i3 & 4096;
                    if (i20 != 0) {
                    }
                    i22 = i3 & 8192;
                    if (i22 != 0) {
                    }
                    i24 = i3 & 16384;
                    if (i24 != 0) {
                    }
                    if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                    }
                    i26 = i3 & 65536;
                    if (i26 == 0) {
                    }
                    i25 |= i27;
                    i28 = i25;
                    if (!startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i28 & 599187) != 599186, i4 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup == null) {
                    }
                }
                z5 = z2;
                i7 = i3 & 16;
                if (i7 == 0) {
                }
                inputTransformation2 = inputTransformation;
                i8 = i3 & 32;
                if (i8 != 0) {
                }
                i9 = i3 & 64;
                if (i9 != 0) {
                }
                i10 = i3 & 128;
                if (i10 == 0) {
                }
                i4 |= i31;
                i11 = i3 & 256;
                if (i11 == 0) {
                }
                i12 = i11;
                i13 = i3 & 512;
                if (i13 != 0) {
                }
                i14 = i13;
                i15 = i3 & 1024;
                if (i15 == 0) {
                }
                i18 = i3 & 2048;
                if (i18 == 0) {
                }
                i19 = i18;
                int i33222222 = i17;
                i20 = i3 & 4096;
                if (i20 != 0) {
                }
                i22 = i3 & 8192;
                if (i22 != 0) {
                }
                i24 = i3 & 16384;
                if (i24 != 0) {
                }
                if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                }
                i26 = i3 & 65536;
                if (i26 == 0) {
                }
                i25 |= i27;
                i28 = i25;
                if (!startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i28 & 599187) != 599186, i4 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup == null) {
                }
            }
            z4 = z;
            i6 = i3 & 8;
            if (i6 != 0) {
            }
            z5 = z2;
            i7 = i3 & 16;
            if (i7 == 0) {
            }
            inputTransformation2 = inputTransformation;
            i8 = i3 & 32;
            if (i8 != 0) {
            }
            i9 = i3 & 64;
            if (i9 != 0) {
            }
            i10 = i3 & 128;
            if (i10 == 0) {
            }
            i4 |= i31;
            i11 = i3 & 256;
            if (i11 == 0) {
            }
            i12 = i11;
            i13 = i3 & 512;
            if (i13 != 0) {
            }
            i14 = i13;
            i15 = i3 & 1024;
            if (i15 == 0) {
            }
            i18 = i3 & 2048;
            if (i18 == 0) {
            }
            i19 = i18;
            int i332222222 = i17;
            i20 = i3 & 4096;
            if (i20 != 0) {
            }
            i22 = i3 & 8192;
            if (i22 != 0) {
            }
            i24 = i3 & 16384;
            if (i24 != 0) {
            }
            if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
            }
            i26 = i3 & 65536;
            if (i26 == 0) {
            }
            i25 |= i27;
            i28 = i25;
            if (!startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i28 & 599187) != 599186, i4 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup == null) {
            }
        }
        modifier2 = modifier;
        i5 = i3 & 4;
        if (i5 == 0) {
        }
        z4 = z;
        i6 = i3 & 8;
        if (i6 != 0) {
        }
        z5 = z2;
        i7 = i3 & 16;
        if (i7 == 0) {
        }
        inputTransformation2 = inputTransformation;
        i8 = i3 & 32;
        if (i8 != 0) {
        }
        i9 = i3 & 64;
        if (i9 != 0) {
        }
        i10 = i3 & 128;
        if (i10 == 0) {
        }
        i4 |= i31;
        i11 = i3 & 256;
        if (i11 == 0) {
        }
        i12 = i11;
        i13 = i3 & 512;
        if (i13 != 0) {
        }
        i14 = i13;
        i15 = i3 & 1024;
        if (i15 == 0) {
        }
        i18 = i3 & 2048;
        if (i18 == 0) {
        }
        i19 = i18;
        int i3322222222 = i17;
        i20 = i3 & 4096;
        if (i20 != 0) {
        }
        i22 = i3 & 8192;
        if (i22 != 0) {
        }
        i24 = i3 & 16384;
        if (i24 != 0) {
        }
        if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
        }
        i26 = i3 & 65536;
        if (i26 == 0) {
        }
        i25 |= i27;
        i28 = i25;
        if (!startRestartGroup.shouldExecute((i4 & 306783379) == 306783378 || (i28 & 599187) != 599186, i4 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup == null) {
        }
    }

    public static final void TextFieldCursorHandle(final TextFieldSelectionState textFieldSelectionState, Composer composer, final int i) {
        int i2;
        Composer startRestartGroup = composer.startRestartGroup(1991581797);
        ComposerKt.sourceInformation(startRestartGroup, "C(TextFieldCursorHandle)504@26102L128:BasicTextField.kt#423gt5");
        if ((i & 6) == 0) {
            i2 = (startRestartGroup.changedInstance(textFieldSelectionState) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if (startRestartGroup.shouldExecute((i2 & 3) != 2, i2 & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1991581797, i2, -1, "androidx.compose.foundation.text.TextFieldCursorHandle (BasicTextField.kt:501)");
            }
            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -425706716, "CC(remember):BasicTextField.kt#9igjgp");
            boolean changed = startRestartGroup.changed(textFieldSelectionState);
            Object rememberedValue = startRestartGroup.rememberedValue();
            if (changed || rememberedValue == Composer.INSTANCE.getEmpty()) {
                rememberedValue = SnapshotStateKt.derivedStateOf(new Function0<TextFieldHandleState>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$TextFieldCursorHandle$cursorHandleState$2$1
                    {
                        super(0);
                    }

                    /* JADX WARN: Can't rename method to resolve collision */
                    @Override // kotlin.jvm.functions.Function0
                    public final TextFieldHandleState invoke() {
                        return TextFieldSelectionState.this.getCursorHandleState$foundation_release(false);
                    }
                });
                startRestartGroup.updateRememberedValue(rememberedValue);
            }
            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
            if (TextFieldCursorHandle$lambda$12((State) rememberedValue).getVisible()) {
                startRestartGroup.startReplaceGroup(-311835217);
                ComposerKt.sourceInformation(startRestartGroup, "509@26319L100,513@26498L87,508@26276L383");
                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -425699800, "CC(remember):BasicTextField.kt#9igjgp");
                boolean changedInstance = startRestartGroup.changedInstance(textFieldSelectionState);
                OffsetProvider rememberedValue2 = startRestartGroup.rememberedValue();
                if (changedInstance || rememberedValue2 == Composer.INSTANCE.getEmpty()) {
                    rememberedValue2 = new OffsetProvider() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$TextFieldCursorHandle$1$1
                        @Override // androidx.compose.foundation.text.selection.OffsetProvider
                        /* renamed from: provide-F1C5BW0, reason: not valid java name */
                        public final long mo1400provideF1C5BW0() {
                            return TextFieldSelectionState.this.getCursorHandleState$foundation_release(true).m1713getPositionF1C5BW0();
                        }
                    };
                    startRestartGroup.updateRememberedValue(rememberedValue2);
                }
                OffsetProvider offsetProvider = (OffsetProvider) rememberedValue2;
                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                Modifier.Companion companion = Modifier.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -425694085, "CC(remember):BasicTextField.kt#9igjgp");
                boolean changedInstance2 = startRestartGroup.changedInstance(textFieldSelectionState);
                PointerInputEventHandler rememberedValue3 = startRestartGroup.rememberedValue();
                if (changedInstance2 || rememberedValue3 == Composer.INSTANCE.getEmpty()) {
                    rememberedValue3 = new PointerInputEventHandler() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$TextFieldCursorHandle$2$1
                        @Override // androidx.compose.p000ui.input.pointer.PointerInputEventHandler
                        public final Object invoke(PointerInputScope pointerInputScope, Continuation<? super Unit> continuation) {
                            Object cursorHandleGestures = TextFieldSelectionState.this.cursorHandleGestures(pointerInputScope, continuation);
                            return cursorHandleGestures == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? cursorHandleGestures : Unit.INSTANCE;
                        }
                    };
                    startRestartGroup.updateRememberedValue(rememberedValue3);
                }
                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                AndroidCursorHandle_androidKt.m1394CursorHandleUSBMPiE(offsetProvider, SuspendingPointerInputFilterKt.pointerInput(companion, textFieldSelectionState, (PointerInputEventHandler) rememberedValue3), MinTouchTargetSizeForHandles, startRestartGroup, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP, 0);
                startRestartGroup.endReplaceGroup();
            } else {
                startRestartGroup.startReplaceGroup(-311451778);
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
            endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$TextFieldCursorHandle$3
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
                    BasicTextFieldKt.TextFieldCursorHandle(TextFieldSelectionState.this, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1));
                }
            });
        }
    }

    public static final void TextFieldSelectionHandles(final TextFieldSelectionState textFieldSelectionState, Composer composer, final int i) {
        int i2;
        Composer startRestartGroup = composer.startRestartGroup(2025287684);
        ComposerKt.sourceInformation(startRestartGroup, "C(TextFieldSelectionHandles)525@26865L239,554@27919L240:BasicTextField.kt#423gt5");
        if ((i & 6) == 0) {
            i2 = (startRestartGroup.changedInstance(textFieldSelectionState) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if (startRestartGroup.shouldExecute((i2 & 3) != 2, i2 & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(2025287684, i2, -1, "androidx.compose.foundation.text.TextFieldSelectionHandles (BasicTextField.kt:522)");
            }
            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1983177036, "CC(remember):BasicTextField.kt#9igjgp");
            boolean changed = startRestartGroup.changed(textFieldSelectionState);
            Object rememberedValue = startRestartGroup.rememberedValue();
            if (changed || rememberedValue == Composer.INSTANCE.getEmpty()) {
                rememberedValue = SnapshotStateKt.derivedStateOf(new Function0<TextFieldHandleState>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$TextFieldSelectionHandles$startHandleState$2$1
                    {
                        super(0);
                    }

                    /* JADX WARN: Can't rename method to resolve collision */
                    @Override // kotlin.jvm.functions.Function0
                    public final TextFieldHandleState invoke() {
                        return TextFieldSelectionState.this.getSelectionHandleState$foundation_release(true, false);
                    }
                });
                startRestartGroup.updateRememberedValue(rememberedValue);
            }
            State state = (State) rememberedValue;
            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
            if (TextFieldSelectionHandles$lambda$16(state).getVisible()) {
                startRestartGroup.startReplaceGroup(-1348660553);
                ComposerKt.sourceInformation(startRestartGroup, "535@27195L167,544@27589L94,534@27149L662");
                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1983166548, "CC(remember):BasicTextField.kt#9igjgp");
                boolean changedInstance = startRestartGroup.changedInstance(textFieldSelectionState);
                OffsetProvider rememberedValue2 = startRestartGroup.rememberedValue();
                if (changedInstance || rememberedValue2 == Composer.INSTANCE.getEmpty()) {
                    rememberedValue2 = new OffsetProvider() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$TextFieldSelectionHandles$1$1
                        @Override // androidx.compose.foundation.text.selection.OffsetProvider
                        /* renamed from: provide-F1C5BW0 */
                        public final long mo1400provideF1C5BW0() {
                            return TextFieldSelectionState.this.getSelectionHandleState$foundation_release(true, true).m1713getPositionF1C5BW0();
                        }
                    };
                    startRestartGroup.updateRememberedValue(rememberedValue2);
                }
                OffsetProvider offsetProvider = (OffsetProvider) rememberedValue2;
                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                ResolvedTextDirection direction = TextFieldSelectionHandles$lambda$16(state).getDirection();
                boolean handlesCrossed = TextFieldSelectionHandles$lambda$16(state).getHandlesCrossed();
                Modifier.Companion companion = Modifier.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1983154013, "CC(remember):BasicTextField.kt#9igjgp");
                boolean changedInstance2 = startRestartGroup.changedInstance(textFieldSelectionState);
                PointerInputEventHandler rememberedValue3 = startRestartGroup.rememberedValue();
                if (changedInstance2 || rememberedValue3 == Composer.INSTANCE.getEmpty()) {
                    rememberedValue3 = new PointerInputEventHandler() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$TextFieldSelectionHandles$2$1
                        @Override // androidx.compose.p000ui.input.pointer.PointerInputEventHandler
                        public final Object invoke(PointerInputScope pointerInputScope, Continuation<? super Unit> continuation) {
                            Object selectionHandleGestures = TextFieldSelectionState.this.selectionHandleGestures(pointerInputScope, true, continuation);
                            return selectionHandleGestures == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? selectionHandleGestures : Unit.INSTANCE;
                        }
                    };
                    startRestartGroup.updateRememberedValue(rememberedValue3);
                }
                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                AndroidSelectionHandles_androidKt.m1801SelectionHandlewLIcFTc(offsetProvider, true, direction, handlesCrossed, MinTouchTargetSizeForHandles, TextFieldSelectionHandles$lambda$16(state).getLineHeight(), SuspendingPointerInputFilterKt.pointerInput(companion, textFieldSelectionState, (PointerInputEventHandler) rememberedValue3), startRestartGroup, 24624, 0);
                startRestartGroup.endReplaceGroup();
            } else {
                startRestartGroup.startReplaceGroup(-1348008995);
                startRestartGroup.endReplaceGroup();
            }
            ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1983143307, "CC(remember):BasicTextField.kt#9igjgp");
            boolean changed2 = startRestartGroup.changed(textFieldSelectionState);
            Object rememberedValue4 = startRestartGroup.rememberedValue();
            if (changed2 || rememberedValue4 == Composer.INSTANCE.getEmpty()) {
                rememberedValue4 = SnapshotStateKt.derivedStateOf(new Function0<TextFieldHandleState>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$TextFieldSelectionHandles$endHandleState$2$1
                    {
                        super(0);
                    }

                    /* JADX WARN: Can't rename method to resolve collision */
                    @Override // kotlin.jvm.functions.Function0
                    public final TextFieldHandleState invoke() {
                        return TextFieldSelectionState.this.getSelectionHandleState$foundation_release(false, false);
                    }
                });
                startRestartGroup.updateRememberedValue(rememberedValue4);
            }
            State state2 = (State) rememberedValue4;
            ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
            if (TextFieldSelectionHandles$lambda$20(state2).getVisible()) {
                startRestartGroup.startReplaceGroup(-1347616070);
                ComposerKt.sourceInformation(startRestartGroup, "564@28248L168,573@28640L95,563@28202L659");
                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1983132851, "CC(remember):BasicTextField.kt#9igjgp");
                boolean changedInstance3 = startRestartGroup.changedInstance(textFieldSelectionState);
                OffsetProvider rememberedValue5 = startRestartGroup.rememberedValue();
                if (changedInstance3 || rememberedValue5 == Composer.INSTANCE.getEmpty()) {
                    rememberedValue5 = new OffsetProvider() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$TextFieldSelectionHandles$3$1
                        @Override // androidx.compose.foundation.text.selection.OffsetProvider
                        /* renamed from: provide-F1C5BW0 */
                        public final long mo1400provideF1C5BW0() {
                            return TextFieldSelectionState.this.getSelectionHandleState$foundation_release(false, true).m1713getPositionF1C5BW0();
                        }
                    };
                    startRestartGroup.updateRememberedValue(rememberedValue5);
                }
                OffsetProvider offsetProvider2 = (OffsetProvider) rememberedValue5;
                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                ResolvedTextDirection direction2 = TextFieldSelectionHandles$lambda$20(state2).getDirection();
                boolean handlesCrossed2 = TextFieldSelectionHandles$lambda$20(state2).getHandlesCrossed();
                Modifier.Companion companion2 = Modifier.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1983120380, "CC(remember):BasicTextField.kt#9igjgp");
                boolean changedInstance4 = startRestartGroup.changedInstance(textFieldSelectionState);
                PointerInputEventHandler rememberedValue6 = startRestartGroup.rememberedValue();
                if (changedInstance4 || rememberedValue6 == Composer.INSTANCE.getEmpty()) {
                    rememberedValue6 = new PointerInputEventHandler() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$TextFieldSelectionHandles$4$1
                        @Override // androidx.compose.p000ui.input.pointer.PointerInputEventHandler
                        public final Object invoke(PointerInputScope pointerInputScope, Continuation<? super Unit> continuation) {
                            Object selectionHandleGestures = TextFieldSelectionState.this.selectionHandleGestures(pointerInputScope, false, continuation);
                            return selectionHandleGestures == IntrinsicsKt.getCOROUTINE_SUSPENDED() ? selectionHandleGestures : Unit.INSTANCE;
                        }
                    };
                    startRestartGroup.updateRememberedValue(rememberedValue6);
                }
                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                AndroidSelectionHandles_androidKt.m1801SelectionHandlewLIcFTc(offsetProvider2, false, direction2, handlesCrossed2, MinTouchTargetSizeForHandles, TextFieldSelectionHandles$lambda$20(state2).getLineHeight(), SuspendingPointerInputFilterKt.pointerInput(companion2, textFieldSelectionState, (PointerInputEventHandler) rememberedValue6), startRestartGroup, 24624, 0);
                startRestartGroup.endReplaceGroup();
            } else {
                startRestartGroup.startReplaceGroup(-1346967395);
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
            endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$TextFieldSelectionHandles$5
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
                    BasicTextFieldKt.TextFieldSelectionHandles(TextFieldSelectionState.this, composer2, RecomposeScopeImplKt.updateChangedFlags(i | 1));
                }
            });
        }
    }

    /* JADX WARN: Code restructure failed: missing block: B:83:0x0390, code lost:
    
        if (r4 == androidx.compose.runtime.Composer.INSTANCE.getEmpty()) goto L237;
     */
    /* JADX WARN: Removed duplicated region for block: B:107:0x0498  */
    /* JADX WARN: Removed duplicated region for block: B:110:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:13:0x006b  */
    /* JADX WARN: Removed duplicated region for block: B:160:0x0478  */
    /* JADX WARN: Removed duplicated region for block: B:162:0x01e1  */
    /* JADX WARN: Removed duplicated region for block: B:169:0x01c5  */
    /* JADX WARN: Removed duplicated region for block: B:175:0x01a3  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x008c  */
    /* JADX WARN: Removed duplicated region for block: B:182:0x0180  */
    /* JADX WARN: Removed duplicated region for block: B:190:0x015f  */
    /* JADX WARN: Removed duplicated region for block: B:197:0x013e  */
    /* JADX WARN: Removed duplicated region for block: B:205:0x0108  */
    /* JADX WARN: Removed duplicated region for block: B:211:0x00ec  */
    /* JADX WARN: Removed duplicated region for block: B:218:0x00ce  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x00ab  */
    /* JADX WARN: Removed duplicated region for block: B:225:0x00b0  */
    /* JADX WARN: Removed duplicated region for block: B:232:0x008f  */
    /* JADX WARN: Removed duplicated region for block: B:239:0x006e  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x00c9  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x00e7  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x0120  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x0137  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x015c  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x017d  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x01a0  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x01c0  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x01de  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x0206  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x021b  */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void BasicTextField(final String str, final Function1<? super String, Unit> function1, Modifier modifier, boolean z, boolean z2, TextStyle textStyle, KeyboardOptions keyboardOptions, KeyboardActions keyboardActions, boolean z3, int i, int i2, VisualTransformation visualTransformation, Function1<? super TextLayoutResult, Unit> function12, MutableInteractionSource mutableInteractionSource, Brush brush, Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit> function3, Composer composer, final int i3, final int i4, final int i5) {
        int i6;
        Modifier modifier2;
        int i7;
        boolean z4;
        int i8;
        boolean z5;
        int i9;
        TextStyle textStyle2;
        int i10;
        KeyboardOptions keyboardOptions2;
        int i11;
        KeyboardActions keyboardActions2;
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
        Composer composer2;
        final int i26;
        Brush brush2;
        final Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit> function32;
        final KeyboardActions keyboardActions3;
        final boolean z6;
        final KeyboardOptions keyboardOptions3;
        final boolean z7;
        final TextStyle textStyle3;
        final boolean z8;
        final int i27;
        final VisualTransformation visualTransformation2;
        final Function1<? super TextLayoutResult, Unit> function13;
        final MutableInteractionSource mutableInteractionSource2;
        ScopeUpdateScope endRestartGroup;
        int i28;
        int i29;
        boolean z9;
        SolidColor solidColor;
        Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit> function33;
        int i30;
        int i31;
        boolean z10;
        boolean z11;
        TextStyle textStyle4;
        Modifier modifier3;
        VisualTransformation visualTransformation3;
        Function1<? super TextLayoutResult, Unit> function14;
        KeyboardActions keyboardActions4;
        Brush brush3;
        KeyboardOptions keyboardOptions4;
        MutableInteractionSource mutableInteractionSource3;
        boolean z12;
        int i32;
        Modifier modifier4;
        int i33;
        int i34;
        int i35;
        Composer startRestartGroup = composer.startRestartGroup(945255183);
        ComposerKt.sourceInformation(startRestartGroup, "C(BasicTextField)P(14,10,8,2,11,13,5,4,12,6,7,15,9,3)712@36847L57,718@37200L242,718@37189L253,729@37763L41,733@37881L373,731@37810L1032:BasicTextField.kt#423gt5");
        if ((i5 & 1) != 0) {
            i6 = i3 | 6;
        } else if ((i3 & 6) == 0) {
            i6 = (startRestartGroup.changed(str) ? 4 : 2) | i3;
        } else {
            i6 = i3;
        }
        if ((i5 & 2) != 0) {
            i6 |= 48;
        } else if ((i3 & 48) == 0) {
            i6 |= startRestartGroup.changedInstance(function1) ? 32 : 16;
        }
        int i36 = i5 & 4;
        if (i36 != 0) {
            i6 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        } else if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            modifier2 = modifier;
            i6 |= startRestartGroup.changed(modifier2) ? 256 : 128;
            i7 = i5 & 8;
            if (i7 == 0) {
                i6 |= 3072;
            } else if ((i3 & 3072) == 0) {
                z4 = z;
                i6 |= startRestartGroup.changed(z4) ? 2048 : 1024;
                i8 = i5 & 16;
                if (i8 != 0) {
                    i6 |= 24576;
                } else if ((i3 & 24576) == 0) {
                    z5 = z2;
                    i6 |= startRestartGroup.changed(z5) ? 16384 : 8192;
                    i9 = i5 & 32;
                    if (i9 == 0) {
                        i6 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                        textStyle2 = textStyle;
                    } else {
                        textStyle2 = textStyle;
                        if ((i3 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                            i6 |= startRestartGroup.changed(textStyle2) ? 131072 : 65536;
                        }
                    }
                    i10 = i5 & 64;
                    if (i10 == 0) {
                        i6 |= 1572864;
                        keyboardOptions2 = keyboardOptions;
                    } else {
                        keyboardOptions2 = keyboardOptions;
                        if ((i3 & 1572864) == 0) {
                            i6 |= startRestartGroup.changed(keyboardOptions2) ? 1048576 : 524288;
                        }
                    }
                    i11 = i5 & 128;
                    if (i11 == 0) {
                        i6 |= 12582912;
                        keyboardActions2 = keyboardActions;
                    } else {
                        keyboardActions2 = keyboardActions;
                        if ((i3 & 12582912) == 0) {
                            i6 |= startRestartGroup.changed(keyboardActions2) ? 8388608 : 4194304;
                        }
                    }
                    i12 = i5 & 256;
                    if (i12 == 0) {
                        i35 = (i3 & 100663296) == 0 ? startRestartGroup.changed(z3) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432 : 100663296;
                        if ((i3 & 805306368) == 0) {
                            i6 |= ((i5 & 512) == 0 && startRestartGroup.changed(i)) ? 536870912 : 268435456;
                        }
                        i13 = i5 & 1024;
                        if (i13 != 0) {
                            i15 = i4 | 6;
                            i14 = i13;
                        } else if ((i4 & 6) == 0) {
                            i14 = i13;
                            i15 = i4 | (startRestartGroup.changed(i2) ? 4 : 2);
                        } else {
                            i14 = i13;
                            i15 = i4;
                        }
                        i16 = i5 & 2048;
                        if (i16 != 0) {
                            i15 |= 48;
                        } else if ((i4 & 48) == 0) {
                            i17 = i16;
                            i15 |= startRestartGroup.changed(visualTransformation) ? 32 : 16;
                            int i37 = i15;
                            i18 = i5 & 4096;
                            if (i18 == 0) {
                                i19 = i37 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                            } else if ((i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                i19 = i37 | (startRestartGroup.changedInstance(function12) ? 256 : 128);
                            } else {
                                i19 = i37;
                            }
                            i20 = i5 & 8192;
                            if (i20 == 0) {
                                i21 = i19 | 3072;
                            } else {
                                int i38 = i19;
                                if ((i4 & 3072) == 0) {
                                    i21 = i38 | (startRestartGroup.changed(mutableInteractionSource) ? 2048 : 1024);
                                } else {
                                    i21 = i38;
                                }
                            }
                            i22 = i5 & 16384;
                            if (i22 == 0) {
                                i23 = i21 | 24576;
                            } else {
                                i23 = i21;
                                if ((i4 & 24576) == 0) {
                                    i23 |= startRestartGroup.changed(brush) ? 16384 : 8192;
                                }
                            }
                            i24 = i5 & 32768;
                            if (i24 == 0) {
                                i23 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                            } else if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                i23 |= startRestartGroup.changedInstance(function3) ? 131072 : 65536;
                            }
                            i25 = i23;
                            if (!startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (74899 & i25) != 74898, i6 & 1)) {
                                startRestartGroup.startDefaults();
                                ComposerKt.sourceInformation(startRestartGroup, "");
                                if ((i3 & 1) == 0 || startRestartGroup.getDefaultsInvalid()) {
                                    if (i36 != 0) {
                                        modifier2 = Modifier.INSTANCE;
                                    }
                                    if (i7 != 0) {
                                        z4 = true;
                                    }
                                    if (i8 != 0) {
                                        z5 = false;
                                    }
                                    if (i9 != 0) {
                                        textStyle2 = TextStyle.INSTANCE.getDefault();
                                    }
                                    if (i10 != 0) {
                                        keyboardOptions2 = KeyboardOptions.INSTANCE.getDefault();
                                    }
                                    KeyboardActions keyboardActions5 = i11 != 0 ? KeyboardActions.INSTANCE.getDefault() : keyboardActions2;
                                    boolean z13 = i12 != 0 ? false : z3;
                                    if ((i5 & 512) != 0) {
                                        i28 = z13 ? 1 : Integer.MAX_VALUE;
                                        i6 &= -1879048193;
                                    } else {
                                        i28 = i;
                                    }
                                    int i39 = i14 != 0 ? 1 : i2;
                                    VisualTransformation none = i17 != 0 ? VisualTransformation.INSTANCE.getNone() : visualTransformation;
                                    BasicTextFieldKt$BasicTextField$6 basicTextFieldKt$BasicTextField$6 = i18 != 0 ? new Function1<TextLayoutResult, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$6
                                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                        public final void invoke2(TextLayoutResult textLayoutResult) {
                                        }

                                        @Override // kotlin.jvm.functions.Function1
                                        public /* bridge */ /* synthetic */ Unit invoke(TextLayoutResult textLayoutResult) {
                                            invoke2(textLayoutResult);
                                            return Unit.INSTANCE;
                                        }
                                    } : function12;
                                    MutableInteractionSource mutableInteractionSource4 = i20 != 0 ? null : mutableInteractionSource;
                                    if (i22 != 0) {
                                        i29 = i6;
                                        z9 = z13;
                                        solidColor = new SolidColor(Color.INSTANCE.m4818getBlack0d7_KjU(), null);
                                    } else {
                                        i29 = i6;
                                        z9 = z13;
                                        solidColor = brush;
                                    }
                                    if (i24 != 0) {
                                        function33 = ComposableSingletons$BasicTextFieldKt.INSTANCE.m1414getLambda1$foundation_release();
                                        i30 = i28;
                                        i31 = i39;
                                        z10 = z4;
                                        z11 = z5;
                                        textStyle4 = textStyle2;
                                        modifier3 = modifier2;
                                        visualTransformation3 = none;
                                        function14 = basicTextFieldKt$BasicTextField$6;
                                        i6 = i29;
                                    } else {
                                        i6 = i29;
                                        function33 = function3;
                                        i30 = i28;
                                        i31 = i39;
                                        z10 = z4;
                                        z11 = z5;
                                        textStyle4 = textStyle2;
                                        modifier3 = modifier2;
                                        visualTransformation3 = none;
                                        function14 = basicTextFieldKt$BasicTextField$6;
                                    }
                                    keyboardActions4 = keyboardActions5;
                                    brush3 = solidColor;
                                    keyboardOptions4 = keyboardOptions2;
                                    mutableInteractionSource3 = mutableInteractionSource4;
                                    z12 = z9;
                                } else {
                                    startRestartGroup.skipToGroupEnd();
                                    if ((i5 & 512) != 0) {
                                        i6 &= -1879048193;
                                    }
                                    z12 = z3;
                                    i30 = i;
                                    i31 = i2;
                                    visualTransformation3 = visualTransformation;
                                    function33 = function3;
                                    keyboardActions4 = keyboardActions2;
                                    z10 = z4;
                                    keyboardOptions4 = keyboardOptions2;
                                    z11 = z5;
                                    textStyle4 = textStyle2;
                                    modifier3 = modifier2;
                                    function14 = function12;
                                    mutableInteractionSource3 = mutableInteractionSource;
                                    brush3 = brush;
                                }
                                startRestartGroup.endDefaults();
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventStart(945255183, i6, i25, "androidx.compose.foundation.text.BasicTextField (BasicTextField.kt:709)");
                                }
                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1243050337, "CC(remember):BasicTextField.kt#9igjgp");
                                Object rememberedValue = startRestartGroup.rememberedValue();
                                if (rememberedValue == Composer.INSTANCE.getEmpty()) {
                                    i32 = i25;
                                    MutableState mutableStateOf$default = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(new TextFieldValue(str, 0L, (TextRange) null, 6, (DefaultConstructorMarker) null), null, 2, null);
                                    startRestartGroup.updateRememberedValue(mutableStateOf$default);
                                    rememberedValue = mutableStateOf$default;
                                } else {
                                    i32 = i25;
                                }
                                final MutableState mutableState = (MutableState) rememberedValue;
                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                final TextFieldValue m7087copy3r_uNRQ$default = TextFieldValue.m7087copy3r_uNRQ$default(BasicTextField$lambda$24(mutableState), str, 0L, (TextRange) null, 6, (Object) null);
                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1243038856, "CC(remember):BasicTextField.kt#9igjgp");
                                boolean changed = startRestartGroup.changed(m7087copy3r_uNRQ$default);
                                Object rememberedValue2 = startRestartGroup.rememberedValue();
                                if (changed) {
                                    modifier4 = modifier3;
                                } else {
                                    modifier4 = modifier3;
                                }
                                rememberedValue2 = (Function0) new Function0<Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$7$1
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
                                        TextFieldValue BasicTextField$lambda$24;
                                        TextFieldValue BasicTextField$lambda$242;
                                        long selection = TextFieldValue.this.getSelection();
                                        BasicTextField$lambda$24 = BasicTextFieldKt.BasicTextField$lambda$24(mutableState);
                                        if (TextRange.m6836equalsimpl0(selection, BasicTextField$lambda$24.getSelection())) {
                                            TextRange composition = TextFieldValue.this.getComposition();
                                            BasicTextField$lambda$242 = BasicTextFieldKt.BasicTextField$lambda$24(mutableState);
                                            if (Intrinsics.areEqual(composition, BasicTextField$lambda$242.getComposition())) {
                                                return;
                                            }
                                        }
                                        mutableState.setValue(TextFieldValue.this);
                                    }
                                };
                                startRestartGroup.updateRememberedValue(rememberedValue2);
                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                EffectsKt.SideEffect((Function0) rememberedValue2, startRestartGroup, 0);
                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1243021041, "CC(remember):BasicTextField.kt#9igjgp");
                                boolean z14 = (i6 & 14) == 4;
                                Object rememberedValue3 = startRestartGroup.rememberedValue();
                                if (z14 || rememberedValue3 == Composer.INSTANCE.getEmpty()) {
                                    rememberedValue3 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(str, null, 2, null);
                                    startRestartGroup.updateRememberedValue(rememberedValue3);
                                }
                                final MutableState mutableState2 = (MutableState) rememberedValue3;
                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                ImeOptions imeOptions$foundation_release = keyboardOptions4.toImeOptions$foundation_release(z12);
                                boolean z15 = !z12;
                                int i40 = i32;
                                if (z12) {
                                    i34 = 1;
                                    i33 = 1;
                                } else {
                                    i33 = i30;
                                    i34 = i31;
                                }
                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1243016933, "CC(remember):BasicTextField.kt#9igjgp");
                                boolean changed2 = startRestartGroup.changed(mutableState2) | ((i6 & 112) == 32);
                                Object rememberedValue4 = startRestartGroup.rememberedValue();
                                if (changed2 || rememberedValue4 == Composer.INSTANCE.getEmpty()) {
                                    rememberedValue4 = (Function1) new Function1<TextFieldValue, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$8$1
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        /* JADX WARN: Multi-variable type inference failed */
                                        {
                                            super(1);
                                        }

                                        @Override // kotlin.jvm.functions.Function1
                                        public /* bridge */ /* synthetic */ Unit invoke(TextFieldValue textFieldValue) {
                                            invoke2(textFieldValue);
                                            return Unit.INSTANCE;
                                        }

                                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                        public final void invoke2(TextFieldValue textFieldValue) {
                                            String BasicTextField$lambda$28;
                                            mutableState.setValue(textFieldValue);
                                            BasicTextField$lambda$28 = BasicTextFieldKt.BasicTextField$lambda$28(mutableState2);
                                            boolean areEqual = Intrinsics.areEqual(BasicTextField$lambda$28, textFieldValue.getText());
                                            mutableState2.setValue(textFieldValue.getText());
                                            if (areEqual) {
                                                return;
                                            }
                                            function1.invoke(textFieldValue.getText());
                                        }
                                    };
                                    startRestartGroup.updateRememberedValue(rememberedValue4);
                                }
                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                int i41 = i40 << 9;
                                int i42 = (i6 & 896) | ((i6 >> 6) & V4Signature.MAX_SIGNING_INFOS_SIZE) | (57344 & i41) | (458752 & i41) | (3670016 & i41) | (i41 & 29360128);
                                int i43 = ((i6 >> 15) & 896) | (i6 & V4Signature.MAX_SIGNING_INFOS_SIZE) | (i6 & 57344) | (i40 & 458752);
                                Modifier modifier5 = modifier4;
                                composer2 = startRestartGroup;
                                CoreTextFieldKt.CoreTextField(m7087copy3r_uNRQ$default, (Function1) rememberedValue4, modifier5, textStyle4, visualTransformation3, function14, mutableInteractionSource3, brush3, z15, i33, i34, imeOptions$foundation_release, keyboardActions4, z10, z11, function33, null, composer2, i42, i43, 65536);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                                keyboardOptions3 = keyboardOptions4;
                                modifier2 = modifier5;
                                textStyle3 = textStyle4;
                                mutableInteractionSource2 = mutableInteractionSource3;
                                brush2 = brush3;
                                keyboardActions3 = keyboardActions4;
                                z6 = z10;
                                function32 = function33;
                                z8 = z12;
                                visualTransformation2 = visualTransformation3;
                                function13 = function14;
                                z7 = z11;
                                i26 = i30;
                                i27 = i31;
                            } else {
                                composer2 = startRestartGroup;
                                composer2.skipToGroupEnd();
                                i26 = i;
                                brush2 = brush;
                                function32 = function3;
                                keyboardActions3 = keyboardActions2;
                                z6 = z4;
                                keyboardOptions3 = keyboardOptions2;
                                z7 = z5;
                                textStyle3 = textStyle2;
                                z8 = z3;
                                i27 = i2;
                                visualTransformation2 = visualTransformation;
                                function13 = function12;
                                mutableInteractionSource2 = mutableInteractionSource;
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup == null) {
                                final Modifier modifier6 = modifier2;
                                final Brush brush4 = brush2;
                                endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$9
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

                                    public final void invoke(Composer composer3, int i44) {
                                        BasicTextFieldKt.BasicTextField(str, function1, modifier6, z6, z7, textStyle3, keyboardOptions3, keyboardActions3, z8, i26, i27, visualTransformation2, function13, mutableInteractionSource2, brush4, function32, composer3, RecomposeScopeImplKt.updateChangedFlags(i3 | 1), RecomposeScopeImplKt.updateChangedFlags(i4), i5);
                                    }
                                });
                                return;
                            }
                            return;
                        }
                        i17 = i16;
                        int i372 = i15;
                        i18 = i5 & 4096;
                        if (i18 == 0) {
                        }
                        i20 = i5 & 8192;
                        if (i20 == 0) {
                        }
                        i22 = i5 & 16384;
                        if (i22 == 0) {
                        }
                        i24 = i5 & 32768;
                        if (i24 == 0) {
                        }
                        i25 = i23;
                        if (!startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (74899 & i25) != 74898, i6 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup == null) {
                        }
                    }
                    i6 |= i35;
                    if ((i3 & 805306368) == 0) {
                    }
                    i13 = i5 & 1024;
                    if (i13 != 0) {
                    }
                    i16 = i5 & 2048;
                    if (i16 != 0) {
                    }
                    i17 = i16;
                    int i3722 = i15;
                    i18 = i5 & 4096;
                    if (i18 == 0) {
                    }
                    i20 = i5 & 8192;
                    if (i20 == 0) {
                    }
                    i22 = i5 & 16384;
                    if (i22 == 0) {
                    }
                    i24 = i5 & 32768;
                    if (i24 == 0) {
                    }
                    i25 = i23;
                    if (!startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (74899 & i25) != 74898, i6 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup == null) {
                    }
                }
                z5 = z2;
                i9 = i5 & 32;
                if (i9 == 0) {
                }
                i10 = i5 & 64;
                if (i10 == 0) {
                }
                i11 = i5 & 128;
                if (i11 == 0) {
                }
                i12 = i5 & 256;
                if (i12 == 0) {
                }
                i6 |= i35;
                if ((i3 & 805306368) == 0) {
                }
                i13 = i5 & 1024;
                if (i13 != 0) {
                }
                i16 = i5 & 2048;
                if (i16 != 0) {
                }
                i17 = i16;
                int i37222 = i15;
                i18 = i5 & 4096;
                if (i18 == 0) {
                }
                i20 = i5 & 8192;
                if (i20 == 0) {
                }
                i22 = i5 & 16384;
                if (i22 == 0) {
                }
                i24 = i5 & 32768;
                if (i24 == 0) {
                }
                i25 = i23;
                if (!startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (74899 & i25) != 74898, i6 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup == null) {
                }
            }
            z4 = z;
            i8 = i5 & 16;
            if (i8 != 0) {
            }
            z5 = z2;
            i9 = i5 & 32;
            if (i9 == 0) {
            }
            i10 = i5 & 64;
            if (i10 == 0) {
            }
            i11 = i5 & 128;
            if (i11 == 0) {
            }
            i12 = i5 & 256;
            if (i12 == 0) {
            }
            i6 |= i35;
            if ((i3 & 805306368) == 0) {
            }
            i13 = i5 & 1024;
            if (i13 != 0) {
            }
            i16 = i5 & 2048;
            if (i16 != 0) {
            }
            i17 = i16;
            int i372222 = i15;
            i18 = i5 & 4096;
            if (i18 == 0) {
            }
            i20 = i5 & 8192;
            if (i20 == 0) {
            }
            i22 = i5 & 16384;
            if (i22 == 0) {
            }
            i24 = i5 & 32768;
            if (i24 == 0) {
            }
            i25 = i23;
            if (!startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (74899 & i25) != 74898, i6 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup == null) {
            }
        }
        modifier2 = modifier;
        i7 = i5 & 8;
        if (i7 == 0) {
        }
        z4 = z;
        i8 = i5 & 16;
        if (i8 != 0) {
        }
        z5 = z2;
        i9 = i5 & 32;
        if (i9 == 0) {
        }
        i10 = i5 & 64;
        if (i10 == 0) {
        }
        i11 = i5 & 128;
        if (i11 == 0) {
        }
        i12 = i5 & 256;
        if (i12 == 0) {
        }
        i6 |= i35;
        if ((i3 & 805306368) == 0) {
        }
        i13 = i5 & 1024;
        if (i13 != 0) {
        }
        i16 = i5 & 2048;
        if (i16 != 0) {
        }
        i17 = i16;
        int i3722222 = i15;
        i18 = i5 & 4096;
        if (i18 == 0) {
        }
        i20 = i5 & 8192;
        if (i20 == 0) {
        }
        i22 = i5 & 16384;
        if (i22 == 0) {
        }
        i24 = i5 & 32768;
        if (i24 == 0) {
        }
        i25 = i23;
        if (!startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (74899 & i25) != 74898, i6 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup == null) {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final TextFieldValue BasicTextField$lambda$24(MutableState<TextFieldValue> mutableState) {
        return mutableState.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String BasicTextField$lambda$28(MutableState<String> mutableState) {
        return mutableState.getValue();
    }

    /* JADX WARN: Removed duplicated region for block: B:13:0x006b  */
    /* JADX WARN: Removed duplicated region for block: B:147:0x03e4  */
    /* JADX WARN: Removed duplicated region for block: B:149:0x01e5  */
    /* JADX WARN: Removed duplicated region for block: B:155:0x01c9  */
    /* JADX WARN: Removed duplicated region for block: B:161:0x01a7  */
    /* JADX WARN: Removed duplicated region for block: B:168:0x0184  */
    /* JADX WARN: Removed duplicated region for block: B:176:0x0161  */
    /* JADX WARN: Removed duplicated region for block: B:17:0x008c  */
    /* JADX WARN: Removed duplicated region for block: B:183:0x0140  */
    /* JADX WARN: Removed duplicated region for block: B:191:0x010a  */
    /* JADX WARN: Removed duplicated region for block: B:197:0x00ee  */
    /* JADX WARN: Removed duplicated region for block: B:204:0x00d0  */
    /* JADX WARN: Removed duplicated region for block: B:211:0x00b2  */
    /* JADX WARN: Removed duplicated region for block: B:218:0x008f  */
    /* JADX WARN: Removed duplicated region for block: B:21:0x00ad  */
    /* JADX WARN: Removed duplicated region for block: B:225:0x006e  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x00cb  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x00e9  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x0122  */
    /* JADX WARN: Removed duplicated region for block: B:42:0x0139  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x015e  */
    /* JADX WARN: Removed duplicated region for block: B:49:0x0181  */
    /* JADX WARN: Removed duplicated region for block: B:52:0x01a4  */
    /* JADX WARN: Removed duplicated region for block: B:55:0x01c4  */
    /* JADX WARN: Removed duplicated region for block: B:58:0x01e2  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x0207  */
    /* JADX WARN: Removed duplicated region for block: B:66:0x021d  */
    /* JADX WARN: Removed duplicated region for block: B:96:0x0405  */
    /* JADX WARN: Removed duplicated region for block: B:99:? A[RETURN, SYNTHETIC] */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final void BasicTextField(final TextFieldValue textFieldValue, final Function1<? super TextFieldValue, Unit> function1, Modifier modifier, boolean z, boolean z2, TextStyle textStyle, KeyboardOptions keyboardOptions, KeyboardActions keyboardActions, boolean z3, int i, int i2, VisualTransformation visualTransformation, Function1<? super TextLayoutResult, Unit> function12, MutableInteractionSource mutableInteractionSource, Brush brush, Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit> function3, Composer composer, final int i3, final int i4, final int i5) {
        int i6;
        Modifier modifier2;
        int i7;
        boolean z4;
        int i8;
        boolean z5;
        int i9;
        TextStyle textStyle2;
        int i10;
        KeyboardOptions keyboardOptions2;
        int i11;
        KeyboardActions keyboardActions2;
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
        Composer composer2;
        final int i26;
        final VisualTransformation visualTransformation2;
        final Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit> function32;
        final boolean z6;
        final KeyboardActions keyboardActions3;
        final boolean z7;
        final TextStyle textStyle3;
        final KeyboardOptions keyboardOptions3;
        final Modifier modifier3;
        final boolean z8;
        final int i27;
        final Function1<? super TextLayoutResult, Unit> function13;
        final MutableInteractionSource mutableInteractionSource2;
        final Brush brush2;
        ScopeUpdateScope endRestartGroup;
        int i28;
        BasicTextFieldKt$BasicTextField$10 basicTextFieldKt$BasicTextField$10;
        MutableInteractionSource mutableInteractionSource3;
        boolean z9;
        int i29;
        SolidColor solidColor;
        Brush brush3;
        TextStyle textStyle4;
        boolean z10;
        boolean z11;
        int i30;
        int i31;
        VisualTransformation visualTransformation3;
        KeyboardOptions keyboardOptions4;
        KeyboardActions keyboardActions4;
        int i32;
        Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit> function33;
        boolean z12;
        TextStyle textStyle5;
        int i33;
        Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit> function34;
        int i34;
        int i35;
        Composer startRestartGroup = composer.startRestartGroup(1804514146);
        ComposerKt.sourceInformation(startRestartGroup, "C(BasicTextField)P(14,10,8,2,11,13,5,4,12,6,7,15,9,3)869@45734L90,867@45672L740:BasicTextField.kt#423gt5");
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
        int i36 = i5 & 4;
        if (i36 != 0) {
            i6 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        } else if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            modifier2 = modifier;
            i6 |= startRestartGroup.changed(modifier2) ? 256 : 128;
            i7 = i5 & 8;
            if (i7 == 0) {
                i6 |= 3072;
            } else if ((i3 & 3072) == 0) {
                z4 = z;
                i6 |= startRestartGroup.changed(z4) ? 2048 : 1024;
                i8 = i5 & 16;
                if (i8 != 0) {
                    i6 |= 24576;
                } else if ((i3 & 24576) == 0) {
                    z5 = z2;
                    i6 |= startRestartGroup.changed(z5) ? 16384 : 8192;
                    i9 = i5 & 32;
                    if (i9 == 0) {
                        i6 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                        textStyle2 = textStyle;
                    } else {
                        textStyle2 = textStyle;
                        if ((i3 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                            i6 |= startRestartGroup.changed(textStyle2) ? 131072 : 65536;
                        }
                    }
                    i10 = i5 & 64;
                    if (i10 == 0) {
                        i6 |= 1572864;
                        keyboardOptions2 = keyboardOptions;
                    } else {
                        keyboardOptions2 = keyboardOptions;
                        if ((i3 & 1572864) == 0) {
                            i6 |= startRestartGroup.changed(keyboardOptions2) ? 1048576 : 524288;
                        }
                    }
                    i11 = i5 & 128;
                    if (i11 == 0) {
                        i6 |= 12582912;
                        keyboardActions2 = keyboardActions;
                    } else {
                        keyboardActions2 = keyboardActions;
                        if ((i3 & 12582912) == 0) {
                            i6 |= startRestartGroup.changed(keyboardActions2) ? 8388608 : 4194304;
                        }
                    }
                    i12 = i5 & 256;
                    if (i12 == 0) {
                        i35 = (i3 & 100663296) == 0 ? startRestartGroup.changed(z3) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432 : 100663296;
                        if ((i3 & 805306368) == 0) {
                            i6 |= ((i5 & 512) == 0 && startRestartGroup.changed(i)) ? 536870912 : 268435456;
                        }
                        i13 = i5 & 1024;
                        if (i13 != 0) {
                            i15 = i4 | 6;
                            i14 = i13;
                        } else if ((i4 & 6) == 0) {
                            i14 = i13;
                            i15 = i4 | (startRestartGroup.changed(i2) ? 4 : 2);
                        } else {
                            i14 = i13;
                            i15 = i4;
                        }
                        i16 = i5 & 2048;
                        if (i16 != 0) {
                            i15 |= 48;
                        } else if ((i4 & 48) == 0) {
                            i17 = i16;
                            i15 |= startRestartGroup.changed(visualTransformation) ? 32 : 16;
                            int i37 = i15;
                            i18 = i5 & 4096;
                            if (i18 == 0) {
                                i19 = i37 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                            } else if ((i4 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                i19 = i37 | (startRestartGroup.changedInstance(function12) ? 256 : 128);
                            } else {
                                i19 = i37;
                            }
                            i20 = i5 & 8192;
                            if (i20 == 0) {
                                i21 = i19 | 3072;
                            } else {
                                int i38 = i19;
                                if ((i4 & 3072) == 0) {
                                    i21 = i38 | (startRestartGroup.changed(mutableInteractionSource) ? 2048 : 1024);
                                } else {
                                    i21 = i38;
                                }
                            }
                            i22 = i5 & 16384;
                            if (i22 == 0) {
                                i23 = i21 | 24576;
                            } else {
                                i23 = i21;
                                if ((i4 & 24576) == 0) {
                                    i23 |= startRestartGroup.changed(brush) ? 16384 : 8192;
                                }
                            }
                            i24 = i5 & 32768;
                            if (i24 == 0) {
                                i23 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                            } else if ((i4 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                                i23 |= startRestartGroup.changedInstance(function3) ? 131072 : 65536;
                            }
                            i25 = i23;
                            if (!startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (74899 & i25) != 74898, i6 & 1)) {
                                startRestartGroup.startDefaults();
                                ComposerKt.sourceInformation(startRestartGroup, "");
                                if ((i3 & 1) == 0 || startRestartGroup.getDefaultsInvalid()) {
                                    if (i36 != 0) {
                                        modifier2 = Modifier.INSTANCE;
                                    }
                                    if (i7 != 0) {
                                        z4 = true;
                                    }
                                    if (i8 != 0) {
                                        z5 = false;
                                    }
                                    if (i9 != 0) {
                                        textStyle2 = TextStyle.INSTANCE.getDefault();
                                    }
                                    if (i10 != 0) {
                                        keyboardOptions2 = KeyboardOptions.INSTANCE.getDefault();
                                    }
                                    KeyboardActions keyboardActions5 = i11 != 0 ? KeyboardActions.INSTANCE.getDefault() : keyboardActions2;
                                    boolean z13 = i12 != 0 ? false : z3;
                                    if ((i5 & 512) != 0) {
                                        i28 = z13 ? 1 : Integer.MAX_VALUE;
                                        i6 &= -1879048193;
                                    } else {
                                        i28 = i;
                                    }
                                    int i39 = i14 != 0 ? 1 : i2;
                                    VisualTransformation none = i17 != 0 ? VisualTransformation.INSTANCE.getNone() : visualTransformation;
                                    basicTextFieldKt$BasicTextField$10 = i18 != 0 ? new Function1<TextLayoutResult, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$10
                                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                        public final void invoke2(TextLayoutResult textLayoutResult) {
                                        }

                                        @Override // kotlin.jvm.functions.Function1
                                        public /* bridge */ /* synthetic */ Unit invoke(TextLayoutResult textLayoutResult) {
                                            invoke2(textLayoutResult);
                                            return Unit.INSTANCE;
                                        }
                                    } : function12;
                                    mutableInteractionSource3 = i20 != 0 ? null : mutableInteractionSource;
                                    KeyboardActions keyboardActions6 = keyboardActions5;
                                    if (i22 != 0) {
                                        z9 = z13;
                                        i29 = i6;
                                        solidColor = new SolidColor(Color.INSTANCE.m4818getBlack0d7_KjU(), null);
                                    } else {
                                        z9 = z13;
                                        i29 = i6;
                                        solidColor = brush;
                                    }
                                    if (i24 != 0) {
                                        boolean z14 = z4;
                                        brush3 = solidColor;
                                        textStyle4 = textStyle2;
                                        z10 = z14;
                                        z11 = z9;
                                        i30 = i28;
                                        i31 = i39;
                                        visualTransformation3 = none;
                                        keyboardActions4 = keyboardActions6;
                                        i32 = i29;
                                        function33 = ComposableSingletons$BasicTextFieldKt.INSTANCE.m1415getLambda2$foundation_release();
                                        keyboardOptions4 = keyboardOptions2;
                                    } else {
                                        boolean z15 = z4;
                                        brush3 = solidColor;
                                        textStyle4 = textStyle2;
                                        z10 = z15;
                                        z11 = z9;
                                        i30 = i28;
                                        i31 = i39;
                                        visualTransformation3 = none;
                                        keyboardOptions4 = keyboardOptions2;
                                        keyboardActions4 = keyboardActions6;
                                        i32 = i29;
                                        function33 = function3;
                                    }
                                    z12 = z5;
                                } else {
                                    startRestartGroup.skipToGroupEnd();
                                    if ((i5 & 512) != 0) {
                                        i6 &= -1879048193;
                                    }
                                    z11 = z3;
                                    i30 = i;
                                    i31 = i2;
                                    basicTextFieldKt$BasicTextField$10 = function12;
                                    mutableInteractionSource3 = mutableInteractionSource;
                                    i32 = i6;
                                    keyboardActions4 = keyboardActions2;
                                    textStyle4 = textStyle2;
                                    keyboardOptions4 = keyboardOptions2;
                                    visualTransformation3 = visualTransformation;
                                    function33 = function3;
                                    z10 = z4;
                                    z12 = z5;
                                    brush3 = brush;
                                }
                                startRestartGroup.endDefaults();
                                if (ComposerKt.isTraceInProgress()) {
                                    textStyle5 = textStyle4;
                                    ComposerKt.traceEventStart(1804514146, i32, i25, "androidx.compose.foundation.text.BasicTextField (BasicTextField.kt:866)");
                                } else {
                                    textStyle5 = textStyle4;
                                }
                                ImeOptions imeOptions$foundation_release = keyboardOptions4.toImeOptions$foundation_release(z11);
                                KeyboardOptions keyboardOptions5 = keyboardOptions4;
                                VisualTransformation visualTransformation4 = visualTransformation3;
                                Brush brush4 = brush3;
                                boolean z16 = !z11;
                                Modifier modifier4 = modifier2;
                                if (z11) {
                                    i33 = 1;
                                    function34 = function33;
                                    i34 = 1;
                                } else {
                                    i33 = i31;
                                    function34 = function33;
                                    i34 = i30;
                                }
                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1242765920, "CC(remember):BasicTextField.kt#9igjgp");
                                boolean z17 = ((i32 & 14) == 4) | ((i32 & 112) == 32);
                                Object rememberedValue = startRestartGroup.rememberedValue();
                                if (z17 || rememberedValue == Composer.INSTANCE.getEmpty()) {
                                    rememberedValue = (Function1) new Function1<TextFieldValue, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$11$1
                                        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
                                        /* JADX WARN: Multi-variable type inference failed */
                                        {
                                            super(1);
                                        }

                                        @Override // kotlin.jvm.functions.Function1
                                        public /* bridge */ /* synthetic */ Unit invoke(TextFieldValue textFieldValue2) {
                                            invoke2(textFieldValue2);
                                            return Unit.INSTANCE;
                                        }

                                        /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                        public final void invoke2(TextFieldValue textFieldValue2) {
                                            if (Intrinsics.areEqual(TextFieldValue.this, textFieldValue2)) {
                                                return;
                                            }
                                            function1.invoke(textFieldValue2);
                                        }
                                    };
                                    startRestartGroup.updateRememberedValue(rememberedValue);
                                }
                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                int i40 = i25 << 9;
                                int i41 = (i32 & 910) | ((i32 >> 6) & V4Signature.MAX_SIGNING_INFOS_SIZE) | (i40 & 57344) | (i40 & 458752) | (i40 & 3670016) | (i40 & 29360128);
                                int i42 = ((i32 >> 15) & 896) | (i32 & V4Signature.MAX_SIGNING_INFOS_SIZE) | (i32 & 57344) | (i25 & 458752);
                                boolean z18 = z11;
                                Function1<? super TextLayoutResult, Unit> function14 = basicTextFieldKt$BasicTextField$10;
                                MutableInteractionSource mutableInteractionSource4 = mutableInteractionSource3;
                                composer2 = startRestartGroup;
                                TextStyle textStyle6 = textStyle5;
                                CoreTextFieldKt.CoreTextField(textFieldValue, (Function1) rememberedValue, modifier4, textStyle6, visualTransformation4, function14, mutableInteractionSource4, brush4, z16, i34, i33, imeOptions$foundation_release, keyboardActions4, z10, z12, function34, null, composer2, i41, i42, 65536);
                                if (ComposerKt.isTraceInProgress()) {
                                    ComposerKt.traceEventEnd();
                                }
                                keyboardActions3 = keyboardActions4;
                                function32 = function34;
                                i26 = i30;
                                i27 = i31;
                                z8 = z18;
                                visualTransformation2 = visualTransformation4;
                                brush2 = brush4;
                                z6 = z10;
                                keyboardOptions3 = keyboardOptions5;
                                function13 = function14;
                                z7 = z12;
                                mutableInteractionSource2 = mutableInteractionSource4;
                                textStyle3 = textStyle6;
                                modifier3 = modifier4;
                            } else {
                                composer2 = startRestartGroup;
                                composer2.skipToGroupEnd();
                                i26 = i;
                                visualTransformation2 = visualTransformation;
                                function32 = function3;
                                z6 = z4;
                                keyboardActions3 = keyboardActions2;
                                z7 = z5;
                                textStyle3 = textStyle2;
                                keyboardOptions3 = keyboardOptions2;
                                modifier3 = modifier2;
                                z8 = z3;
                                i27 = i2;
                                function13 = function12;
                                mutableInteractionSource2 = mutableInteractionSource;
                                brush2 = brush;
                            }
                            endRestartGroup = composer2.endRestartGroup();
                            if (endRestartGroup == null) {
                                endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$12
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

                                    public final void invoke(Composer composer3, int i43) {
                                        BasicTextFieldKt.BasicTextField(TextFieldValue.this, function1, modifier3, z6, z7, textStyle3, keyboardOptions3, keyboardActions3, z8, i26, i27, visualTransformation2, function13, mutableInteractionSource2, brush2, function32, composer3, RecomposeScopeImplKt.updateChangedFlags(i3 | 1), RecomposeScopeImplKt.updateChangedFlags(i4), i5);
                                    }
                                });
                                return;
                            }
                            return;
                        }
                        i17 = i16;
                        int i372 = i15;
                        i18 = i5 & 4096;
                        if (i18 == 0) {
                        }
                        i20 = i5 & 8192;
                        if (i20 == 0) {
                        }
                        i22 = i5 & 16384;
                        if (i22 == 0) {
                        }
                        i24 = i5 & 32768;
                        if (i24 == 0) {
                        }
                        i25 = i23;
                        if (!startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (74899 & i25) != 74898, i6 & 1)) {
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup == null) {
                        }
                    }
                    i6 |= i35;
                    if ((i3 & 805306368) == 0) {
                    }
                    i13 = i5 & 1024;
                    if (i13 != 0) {
                    }
                    i16 = i5 & 2048;
                    if (i16 != 0) {
                    }
                    i17 = i16;
                    int i3722 = i15;
                    i18 = i5 & 4096;
                    if (i18 == 0) {
                    }
                    i20 = i5 & 8192;
                    if (i20 == 0) {
                    }
                    i22 = i5 & 16384;
                    if (i22 == 0) {
                    }
                    i24 = i5 & 32768;
                    if (i24 == 0) {
                    }
                    i25 = i23;
                    if (!startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (74899 & i25) != 74898, i6 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup == null) {
                    }
                }
                z5 = z2;
                i9 = i5 & 32;
                if (i9 == 0) {
                }
                i10 = i5 & 64;
                if (i10 == 0) {
                }
                i11 = i5 & 128;
                if (i11 == 0) {
                }
                i12 = i5 & 256;
                if (i12 == 0) {
                }
                i6 |= i35;
                if ((i3 & 805306368) == 0) {
                }
                i13 = i5 & 1024;
                if (i13 != 0) {
                }
                i16 = i5 & 2048;
                if (i16 != 0) {
                }
                i17 = i16;
                int i37222 = i15;
                i18 = i5 & 4096;
                if (i18 == 0) {
                }
                i20 = i5 & 8192;
                if (i20 == 0) {
                }
                i22 = i5 & 16384;
                if (i22 == 0) {
                }
                i24 = i5 & 32768;
                if (i24 == 0) {
                }
                i25 = i23;
                if (!startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (74899 & i25) != 74898, i6 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup == null) {
                }
            }
            z4 = z;
            i8 = i5 & 16;
            if (i8 != 0) {
            }
            z5 = z2;
            i9 = i5 & 32;
            if (i9 == 0) {
            }
            i10 = i5 & 64;
            if (i10 == 0) {
            }
            i11 = i5 & 128;
            if (i11 == 0) {
            }
            i12 = i5 & 256;
            if (i12 == 0) {
            }
            i6 |= i35;
            if ((i3 & 805306368) == 0) {
            }
            i13 = i5 & 1024;
            if (i13 != 0) {
            }
            i16 = i5 & 2048;
            if (i16 != 0) {
            }
            i17 = i16;
            int i372222 = i15;
            i18 = i5 & 4096;
            if (i18 == 0) {
            }
            i20 = i5 & 8192;
            if (i20 == 0) {
            }
            i22 = i5 & 16384;
            if (i22 == 0) {
            }
            i24 = i5 & 32768;
            if (i24 == 0) {
            }
            i25 = i23;
            if (!startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (74899 & i25) != 74898, i6 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup == null) {
            }
        }
        modifier2 = modifier;
        i7 = i5 & 8;
        if (i7 == 0) {
        }
        z4 = z;
        i8 = i5 & 16;
        if (i8 != 0) {
        }
        z5 = z2;
        i9 = i5 & 32;
        if (i9 == 0) {
        }
        i10 = i5 & 64;
        if (i10 == 0) {
        }
        i11 = i5 & 128;
        if (i11 == 0) {
        }
        i12 = i5 & 256;
        if (i12 == 0) {
        }
        i6 |= i35;
        if ((i3 & 805306368) == 0) {
        }
        i13 = i5 & 1024;
        if (i13 != 0) {
        }
        i16 = i5 & 2048;
        if (i16 != 0) {
        }
        i17 = i16;
        int i3722222 = i15;
        i18 = i5 & 4096;
        if (i18 == 0) {
        }
        i20 = i5 & 8192;
        if (i20 == 0) {
        }
        i22 = i5 & 16384;
        if (i22 == 0) {
        }
        i24 = i5 & 32768;
        if (i24 == 0) {
        }
        i25 = i23;
        if (!startRestartGroup.shouldExecute((i6 & 306783379) == 306783378 || (74899 & i25) != 74898, i6 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup == null) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:102:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:116:0x0301  */
    /* JADX WARN: Removed duplicated region for block: B:118:0x01c5  */
    /* JADX WARN: Removed duplicated region for block: B:125:0x01a5  */
    /* JADX WARN: Removed duplicated region for block: B:132:0x0185  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x0070  */
    /* JADX WARN: Removed duplicated region for block: B:140:0x0162  */
    /* JADX WARN: Removed duplicated region for block: B:147:0x0141  */
    /* JADX WARN: Removed duplicated region for block: B:155:0x0120  */
    /* JADX WARN: Removed duplicated region for block: B:163:0x00eb  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x008e  */
    /* JADX WARN: Removed duplicated region for block: B:170:0x00cd  */
    /* JADX WARN: Removed duplicated region for block: B:177:0x00af  */
    /* JADX WARN: Removed duplicated region for block: B:184:0x0091  */
    /* JADX WARN: Removed duplicated region for block: B:191:0x0073  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x00aa  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x00c8  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x00e6  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0104  */
    /* JADX WARN: Removed duplicated region for block: B:36:0x011d  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x013c  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x015f  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x0182  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x01a2  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x01c2  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x01e7  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x01fa  */
    /* JADX WARN: Removed duplicated region for block: B:99:0x0322  */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Maintained for binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ void BasicTextField(final String str, final Function1 function1, Modifier modifier, boolean z, boolean z2, TextStyle textStyle, KeyboardOptions keyboardOptions, KeyboardActions keyboardActions, boolean z3, int i, VisualTransformation visualTransformation, Function1 function12, MutableInteractionSource mutableInteractionSource, Brush brush, Function3 function3, Composer composer, final int i2, final int i3, final int i4) {
        String str2;
        int i5;
        Modifier modifier2;
        int i6;
        int i7;
        int i8;
        TextStyle textStyle2;
        int i9;
        KeyboardOptions keyboardOptions2;
        int i10;
        KeyboardActions keyboardActions2;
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
        Composer composer2;
        final boolean z4;
        final boolean z5;
        final boolean z6;
        final Function1 function13;
        final MutableInteractionSource mutableInteractionSource2;
        final TextStyle textStyle3;
        final KeyboardOptions keyboardOptions3;
        final KeyboardActions keyboardActions3;
        final Modifier modifier3;
        final int i26;
        final VisualTransformation visualTransformation2;
        final Brush brush2;
        final Function3 function32;
        ScopeUpdateScope endRestartGroup;
        int i27;
        MutableInteractionSource mutableInteractionSource3;
        Brush brush3;
        int i28;
        Composer startRestartGroup = composer.startRestartGroup(-454732590);
        ComposerKt.sourceInformation(startRestartGroup, "C(BasicTextField)P(13,9,7,2,10,12,5,4,11,6,14,8,3)906@47102L39,911@47342L579:BasicTextField.kt#423gt5");
        if ((i4 & 1) != 0) {
            i5 = i2 | 6;
            str2 = str;
        } else if ((i2 & 6) == 0) {
            str2 = str;
            i5 = (startRestartGroup.changed(str2) ? 4 : 2) | i2;
        } else {
            str2 = str;
            i5 = i2;
        }
        if ((i4 & 2) != 0) {
            i5 |= 48;
        } else if ((i2 & 48) == 0) {
            i5 |= startRestartGroup.changedInstance(function1) ? 32 : 16;
        }
        int i29 = i4 & 4;
        if (i29 != 0) {
            i5 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        } else if ((i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            modifier2 = modifier;
            i5 |= startRestartGroup.changed(modifier2) ? 256 : 128;
            i6 = i4 & 8;
            if (i6 == 0) {
                i5 |= 3072;
            } else if ((i2 & 3072) == 0) {
                i5 |= startRestartGroup.changed(z) ? 2048 : 1024;
            }
            i7 = i4 & 16;
            if (i7 == 0) {
                i5 |= 24576;
            } else if ((i2 & 24576) == 0) {
                i5 |= startRestartGroup.changed(z2) ? 16384 : 8192;
            }
            i8 = i4 & 32;
            if (i8 == 0) {
                i5 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                textStyle2 = textStyle;
            } else {
                textStyle2 = textStyle;
                if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                    i5 |= startRestartGroup.changed(textStyle2) ? 131072 : 65536;
                }
            }
            i9 = i4 & 64;
            if (i9 == 0) {
                i5 |= 1572864;
                keyboardOptions2 = keyboardOptions;
            } else {
                keyboardOptions2 = keyboardOptions;
                if ((i2 & 1572864) == 0) {
                    i5 |= startRestartGroup.changed(keyboardOptions2) ? 1048576 : 524288;
                }
            }
            i10 = i4 & 128;
            if (i10 == 0) {
                i5 |= 12582912;
                keyboardActions2 = keyboardActions;
            } else {
                keyboardActions2 = keyboardActions;
                if ((i2 & 12582912) == 0) {
                    i5 |= startRestartGroup.changed(keyboardActions2) ? 8388608 : 4194304;
                }
            }
            i11 = i4 & 256;
            if (i11 == 0) {
                i12 = (i2 & 100663296) == 0 ? startRestartGroup.changed(z3) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432 : 100663296;
                i13 = i4 & 512;
                if (i13 != 0) {
                    i5 |= 805306368;
                } else if ((i2 & 805306368) == 0) {
                    i14 = i13;
                    i5 |= startRestartGroup.changed(i) ? 536870912 : 268435456;
                    i15 = i4 & 1024;
                    if (i15 == 0) {
                        i17 = i3 | 6;
                        i16 = i15;
                    } else if ((i3 & 6) == 0) {
                        i16 = i15;
                        i17 = i3 | (startRestartGroup.changed(visualTransformation) ? 4 : 2);
                    } else {
                        i16 = i15;
                        i17 = i3;
                    }
                    i18 = i4 & 2048;
                    if (i18 == 0) {
                        i17 |= 48;
                    } else if ((i3 & 48) == 0) {
                        i19 = i18;
                        i17 |= startRestartGroup.changedInstance(function12) ? 32 : 16;
                        int i30 = i17;
                        i20 = i4 & 4096;
                        if (i20 != 0) {
                            i21 = i30 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                        } else {
                            int i31 = i30;
                            if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                i31 |= startRestartGroup.changed(mutableInteractionSource) ? 256 : 128;
                            }
                            i21 = i31;
                        }
                        i22 = i4 & 8192;
                        if (i22 != 0) {
                            i23 = i21 | 3072;
                        } else {
                            int i32 = i21;
                            if ((i3 & 3072) == 0) {
                                i23 = i32 | (startRestartGroup.changed(brush) ? 2048 : 1024);
                            } else {
                                i23 = i32;
                            }
                        }
                        i24 = i4 & 16384;
                        if (i24 != 0) {
                            i25 = i23 | 24576;
                        } else {
                            int i33 = i23;
                            if ((i3 & 24576) == 0) {
                                i33 |= startRestartGroup.changedInstance(function3) ? 16384 : 8192;
                            }
                            i25 = i33;
                        }
                        if (startRestartGroup.shouldExecute((i5 & 306783379) == 306783378 || (i25 & 9363) != 9362, i5 & 1)) {
                            Modifier modifier4 = i29 != 0 ? Modifier.INSTANCE : modifier2;
                            boolean z7 = i6 != 0 ? true : z;
                            boolean z8 = i7 != 0 ? false : z2;
                            TextStyle textStyle4 = i8 != 0 ? TextStyle.INSTANCE.getDefault() : textStyle2;
                            KeyboardOptions keyboardOptions4 = i9 != 0 ? KeyboardOptions.INSTANCE.getDefault() : keyboardOptions2;
                            KeyboardActions keyboardActions4 = i10 != 0 ? KeyboardActions.INSTANCE.getDefault() : keyboardActions2;
                            boolean z9 = i11 != 0 ? false : z3;
                            int i34 = i14 != 0 ? Integer.MAX_VALUE : i;
                            VisualTransformation none = i16 != 0 ? VisualTransformation.INSTANCE.getNone() : visualTransformation;
                            Function1 function14 = i19 != 0 ? new Function1<TextLayoutResult, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$13
                                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                public final void invoke2(TextLayoutResult textLayoutResult) {
                                }

                                @Override // kotlin.jvm.functions.Function1
                                public /* bridge */ /* synthetic */ Unit invoke(TextLayoutResult textLayoutResult) {
                                    invoke2(textLayoutResult);
                                    return Unit.INSTANCE;
                                }
                            } : function12;
                            if (i20 != 0) {
                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1242722195, "CC(remember):BasicTextField.kt#9igjgp");
                                Object rememberedValue = startRestartGroup.rememberedValue();
                                if (rememberedValue == Composer.INSTANCE.getEmpty()) {
                                    rememberedValue = InteractionSourceKt.MutableInteractionSource();
                                    startRestartGroup.updateRememberedValue(rememberedValue);
                                }
                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                mutableInteractionSource3 = (MutableInteractionSource) rememberedValue;
                                i27 = i22;
                            } else {
                                i27 = i22;
                                mutableInteractionSource3 = mutableInteractionSource;
                            }
                            if (i27 != 0) {
                                composer2 = startRestartGroup;
                                brush3 = new SolidColor(Color.INSTANCE.m4818getBlack0d7_KjU(), null);
                                i28 = i24;
                            } else {
                                composer2 = startRestartGroup;
                                brush3 = brush;
                                i28 = i24;
                            }
                            Function3 m1416getLambda3$foundation_release = i28 != 0 ? ComposableSingletons$BasicTextFieldKt.INSTANCE.m1416getLambda3$foundation_release() : function3;
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-454732590, i5, i25, "androidx.compose.foundation.text.BasicTextField (BasicTextField.kt:910)");
                            }
                            int i35 = i25 << 3;
                            boolean z10 = z8;
                            BasicTextField(str2, (Function1<? super String, Unit>) function1, modifier4, z7, z10, textStyle4, keyboardOptions4, keyboardActions4, z9, i34, 1, none, (Function1<? super TextLayoutResult, Unit>) function14, mutableInteractionSource3, brush3, (Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit>) m1416getLambda3$foundation_release, composer2, i5 & 2147483646, (i35 & 112) | 6 | (i35 & 896) | (i35 & V4Signature.MAX_SIGNING_INFOS_SIZE) | (57344 & i35) | (i35 & 458752), 0);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                            modifier3 = modifier4;
                            z4 = z7;
                            z5 = z10;
                            textStyle3 = textStyle4;
                            keyboardOptions3 = keyboardOptions4;
                            keyboardActions3 = keyboardActions4;
                            z6 = z9;
                            i26 = i34;
                            visualTransformation2 = none;
                            function13 = function14;
                            mutableInteractionSource2 = mutableInteractionSource3;
                            brush2 = brush3;
                            function32 = m1416getLambda3$foundation_release;
                        } else {
                            composer2 = startRestartGroup;
                            composer2.skipToGroupEnd();
                            z4 = z;
                            z5 = z2;
                            z6 = z3;
                            function13 = function12;
                            mutableInteractionSource2 = mutableInteractionSource;
                            textStyle3 = textStyle2;
                            keyboardOptions3 = keyboardOptions2;
                            keyboardActions3 = keyboardActions2;
                            modifier3 = modifier2;
                            i26 = i;
                            visualTransformation2 = visualTransformation;
                            brush2 = brush;
                            function32 = function3;
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup != null) {
                            endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$15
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

                                public final void invoke(Composer composer3, int i36) {
                                    BasicTextFieldKt.BasicTextField(str, function1, modifier3, z4, z5, textStyle3, keyboardOptions3, keyboardActions3, z6, i26, visualTransformation2, function13, mutableInteractionSource2, brush2, function32, composer3, RecomposeScopeImplKt.updateChangedFlags(i2 | 1), RecomposeScopeImplKt.updateChangedFlags(i3), i4);
                                }
                            });
                            return;
                        }
                        return;
                    }
                    i19 = i18;
                    int i302 = i17;
                    i20 = i4 & 4096;
                    if (i20 != 0) {
                    }
                    i22 = i4 & 8192;
                    if (i22 != 0) {
                    }
                    i24 = i4 & 16384;
                    if (i24 != 0) {
                    }
                    if (startRestartGroup.shouldExecute((i5 & 306783379) == 306783378 || (i25 & 9363) != 9362, i5 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup != null) {
                    }
                }
                i14 = i13;
                i15 = i4 & 1024;
                if (i15 == 0) {
                }
                i18 = i4 & 2048;
                if (i18 == 0) {
                }
                i19 = i18;
                int i3022 = i17;
                i20 = i4 & 4096;
                if (i20 != 0) {
                }
                i22 = i4 & 8192;
                if (i22 != 0) {
                }
                i24 = i4 & 16384;
                if (i24 != 0) {
                }
                if (startRestartGroup.shouldExecute((i5 & 306783379) == 306783378 || (i25 & 9363) != 9362, i5 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup != null) {
                }
            }
            i5 |= i12;
            i13 = i4 & 512;
            if (i13 != 0) {
            }
            i14 = i13;
            i15 = i4 & 1024;
            if (i15 == 0) {
            }
            i18 = i4 & 2048;
            if (i18 == 0) {
            }
            i19 = i18;
            int i30222 = i17;
            i20 = i4 & 4096;
            if (i20 != 0) {
            }
            i22 = i4 & 8192;
            if (i22 != 0) {
            }
            i24 = i4 & 16384;
            if (i24 != 0) {
            }
            if (startRestartGroup.shouldExecute((i5 & 306783379) == 306783378 || (i25 & 9363) != 9362, i5 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup != null) {
            }
        }
        modifier2 = modifier;
        i6 = i4 & 8;
        if (i6 == 0) {
        }
        i7 = i4 & 16;
        if (i7 == 0) {
        }
        i8 = i4 & 32;
        if (i8 == 0) {
        }
        i9 = i4 & 64;
        if (i9 == 0) {
        }
        i10 = i4 & 128;
        if (i10 == 0) {
        }
        i11 = i4 & 256;
        if (i11 == 0) {
        }
        i5 |= i12;
        i13 = i4 & 512;
        if (i13 != 0) {
        }
        i14 = i13;
        i15 = i4 & 1024;
        if (i15 == 0) {
        }
        i18 = i4 & 2048;
        if (i18 == 0) {
        }
        i19 = i18;
        int i302222 = i17;
        i20 = i4 & 4096;
        if (i20 != 0) {
        }
        i22 = i4 & 8192;
        if (i22 != 0) {
        }
        i24 = i4 & 16384;
        if (i24 != 0) {
        }
        if (startRestartGroup.shouldExecute((i5 & 306783379) == 306783378 || (i25 & 9363) != 9362, i5 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup != null) {
        }
    }

    /* JADX WARN: Removed duplicated region for block: B:102:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Removed duplicated region for block: B:116:0x0301  */
    /* JADX WARN: Removed duplicated region for block: B:118:0x01c5  */
    /* JADX WARN: Removed duplicated region for block: B:125:0x01a5  */
    /* JADX WARN: Removed duplicated region for block: B:132:0x0185  */
    /* JADX WARN: Removed duplicated region for block: B:13:0x0070  */
    /* JADX WARN: Removed duplicated region for block: B:140:0x0162  */
    /* JADX WARN: Removed duplicated region for block: B:147:0x0141  */
    /* JADX WARN: Removed duplicated region for block: B:155:0x0120  */
    /* JADX WARN: Removed duplicated region for block: B:163:0x00eb  */
    /* JADX WARN: Removed duplicated region for block: B:16:0x008e  */
    /* JADX WARN: Removed duplicated region for block: B:170:0x00cd  */
    /* JADX WARN: Removed duplicated region for block: B:177:0x00af  */
    /* JADX WARN: Removed duplicated region for block: B:184:0x0091  */
    /* JADX WARN: Removed duplicated region for block: B:191:0x0073  */
    /* JADX WARN: Removed duplicated region for block: B:19:0x00aa  */
    /* JADX WARN: Removed duplicated region for block: B:22:0x00c8  */
    /* JADX WARN: Removed duplicated region for block: B:25:0x00e6  */
    /* JADX WARN: Removed duplicated region for block: B:28:0x0104  */
    /* JADX WARN: Removed duplicated region for block: B:36:0x011d  */
    /* JADX WARN: Removed duplicated region for block: B:40:0x013c  */
    /* JADX WARN: Removed duplicated region for block: B:43:0x015f  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x0182  */
    /* JADX WARN: Removed duplicated region for block: B:50:0x01a2  */
    /* JADX WARN: Removed duplicated region for block: B:53:0x01c2  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x01e7  */
    /* JADX WARN: Removed duplicated region for block: B:61:0x01fa  */
    /* JADX WARN: Removed duplicated region for block: B:99:0x0322  */
    @Deprecated(level = DeprecationLevel.HIDDEN, message = "Maintained for binary compatibility")
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public static final /* synthetic */ void BasicTextField(final TextFieldValue textFieldValue, final Function1 function1, Modifier modifier, boolean z, boolean z2, TextStyle textStyle, KeyboardOptions keyboardOptions, KeyboardActions keyboardActions, boolean z3, int i, VisualTransformation visualTransformation, Function1 function12, MutableInteractionSource mutableInteractionSource, Brush brush, Function3 function3, Composer composer, final int i2, final int i3, final int i4) {
        TextFieldValue textFieldValue2;
        int i5;
        Modifier modifier2;
        int i6;
        int i7;
        int i8;
        TextStyle textStyle2;
        int i9;
        KeyboardOptions keyboardOptions2;
        int i10;
        KeyboardActions keyboardActions2;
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
        Composer composer2;
        final boolean z4;
        final boolean z5;
        final boolean z6;
        final Function1 function13;
        final MutableInteractionSource mutableInteractionSource2;
        final TextStyle textStyle3;
        final KeyboardOptions keyboardOptions3;
        final KeyboardActions keyboardActions3;
        final Modifier modifier3;
        final int i26;
        final VisualTransformation visualTransformation2;
        final Brush brush2;
        final Function3 function32;
        ScopeUpdateScope endRestartGroup;
        int i27;
        MutableInteractionSource mutableInteractionSource3;
        Brush brush3;
        int i28;
        Composer startRestartGroup = composer.startRestartGroup(-560482651);
        ComposerKt.sourceInformation(startRestartGroup, "C(BasicTextField)P(13,9,7,2,10,12,5,4,11,6,14,8,3)946@48627L39,951@48867L579:BasicTextField.kt#423gt5");
        if ((i4 & 1) != 0) {
            i5 = i2 | 6;
            textFieldValue2 = textFieldValue;
        } else if ((i2 & 6) == 0) {
            textFieldValue2 = textFieldValue;
            i5 = (startRestartGroup.changed(textFieldValue2) ? 4 : 2) | i2;
        } else {
            textFieldValue2 = textFieldValue;
            i5 = i2;
        }
        if ((i4 & 2) != 0) {
            i5 |= 48;
        } else if ((i2 & 48) == 0) {
            i5 |= startRestartGroup.changedInstance(function1) ? 32 : 16;
        }
        int i29 = i4 & 4;
        if (i29 != 0) {
            i5 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        } else if ((i2 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            modifier2 = modifier;
            i5 |= startRestartGroup.changed(modifier2) ? 256 : 128;
            i6 = i4 & 8;
            if (i6 == 0) {
                i5 |= 3072;
            } else if ((i2 & 3072) == 0) {
                i5 |= startRestartGroup.changed(z) ? 2048 : 1024;
            }
            i7 = i4 & 16;
            if (i7 == 0) {
                i5 |= 24576;
            } else if ((i2 & 24576) == 0) {
                i5 |= startRestartGroup.changed(z2) ? 16384 : 8192;
            }
            i8 = i4 & 32;
            if (i8 == 0) {
                i5 |= ProfileVerifier.CompilationStatus.f197xf2722a21;
                textStyle2 = textStyle;
            } else {
                textStyle2 = textStyle;
                if ((i2 & ProfileVerifier.CompilationStatus.f197xf2722a21) == 0) {
                    i5 |= startRestartGroup.changed(textStyle2) ? 131072 : 65536;
                }
            }
            i9 = i4 & 64;
            if (i9 == 0) {
                i5 |= 1572864;
                keyboardOptions2 = keyboardOptions;
            } else {
                keyboardOptions2 = keyboardOptions;
                if ((i2 & 1572864) == 0) {
                    i5 |= startRestartGroup.changed(keyboardOptions2) ? 1048576 : 524288;
                }
            }
            i10 = i4 & 128;
            if (i10 == 0) {
                i5 |= 12582912;
                keyboardActions2 = keyboardActions;
            } else {
                keyboardActions2 = keyboardActions;
                if ((i2 & 12582912) == 0) {
                    i5 |= startRestartGroup.changed(keyboardActions2) ? 8388608 : 4194304;
                }
            }
            i11 = i4 & 256;
            if (i11 == 0) {
                i12 = (i2 & 100663296) == 0 ? startRestartGroup.changed(z3) ? AccessibilityEventCompat.TYPE_VIEW_TARGETED_BY_SCROLL : 33554432 : 100663296;
                i13 = i4 & 512;
                if (i13 != 0) {
                    i5 |= 805306368;
                } else if ((i2 & 805306368) == 0) {
                    i14 = i13;
                    i5 |= startRestartGroup.changed(i) ? 536870912 : 268435456;
                    i15 = i4 & 1024;
                    if (i15 == 0) {
                        i17 = i3 | 6;
                        i16 = i15;
                    } else if ((i3 & 6) == 0) {
                        i16 = i15;
                        i17 = i3 | (startRestartGroup.changed(visualTransformation) ? 4 : 2);
                    } else {
                        i16 = i15;
                        i17 = i3;
                    }
                    i18 = i4 & 2048;
                    if (i18 == 0) {
                        i17 |= 48;
                    } else if ((i3 & 48) == 0) {
                        i19 = i18;
                        i17 |= startRestartGroup.changedInstance(function12) ? 32 : 16;
                        int i30 = i17;
                        i20 = i4 & 4096;
                        if (i20 != 0) {
                            i21 = i30 | AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
                        } else {
                            int i31 = i30;
                            if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                                i31 |= startRestartGroup.changed(mutableInteractionSource) ? 256 : 128;
                            }
                            i21 = i31;
                        }
                        i22 = i4 & 8192;
                        if (i22 != 0) {
                            i23 = i21 | 3072;
                        } else {
                            int i32 = i21;
                            if ((i3 & 3072) == 0) {
                                i23 = i32 | (startRestartGroup.changed(brush) ? 2048 : 1024);
                            } else {
                                i23 = i32;
                            }
                        }
                        i24 = i4 & 16384;
                        if (i24 != 0) {
                            i25 = i23 | 24576;
                        } else {
                            int i33 = i23;
                            if ((i3 & 24576) == 0) {
                                i33 |= startRestartGroup.changedInstance(function3) ? 16384 : 8192;
                            }
                            i25 = i33;
                        }
                        if (startRestartGroup.shouldExecute((i5 & 306783379) == 306783378 || (i25 & 9363) != 9362, i5 & 1)) {
                            Modifier modifier4 = i29 != 0 ? Modifier.INSTANCE : modifier2;
                            boolean z7 = i6 != 0 ? true : z;
                            boolean z8 = i7 != 0 ? false : z2;
                            TextStyle textStyle4 = i8 != 0 ? TextStyle.INSTANCE.getDefault() : textStyle2;
                            KeyboardOptions keyboardOptions4 = i9 != 0 ? KeyboardOptions.INSTANCE.getDefault() : keyboardOptions2;
                            KeyboardActions keyboardActions4 = i10 != 0 ? KeyboardActions.INSTANCE.getDefault() : keyboardActions2;
                            boolean z9 = i11 != 0 ? false : z3;
                            int i34 = i14 != 0 ? Integer.MAX_VALUE : i;
                            VisualTransformation none = i16 != 0 ? VisualTransformation.INSTANCE.getNone() : visualTransformation;
                            Function1 function14 = i19 != 0 ? new Function1<TextLayoutResult, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$16
                                /* renamed from: invoke, reason: avoid collision after fix types in other method */
                                public final void invoke2(TextLayoutResult textLayoutResult) {
                                }

                                @Override // kotlin.jvm.functions.Function1
                                public /* bridge */ /* synthetic */ Unit invoke(TextLayoutResult textLayoutResult) {
                                    invoke2(textLayoutResult);
                                    return Unit.INSTANCE;
                                }
                            } : function12;
                            if (i20 != 0) {
                                ComposerKt.sourceInformationMarkerStart(startRestartGroup, -1242673395, "CC(remember):BasicTextField.kt#9igjgp");
                                Object rememberedValue = startRestartGroup.rememberedValue();
                                if (rememberedValue == Composer.INSTANCE.getEmpty()) {
                                    rememberedValue = InteractionSourceKt.MutableInteractionSource();
                                    startRestartGroup.updateRememberedValue(rememberedValue);
                                }
                                ComposerKt.sourceInformationMarkerEnd(startRestartGroup);
                                mutableInteractionSource3 = (MutableInteractionSource) rememberedValue;
                                i27 = i22;
                            } else {
                                i27 = i22;
                                mutableInteractionSource3 = mutableInteractionSource;
                            }
                            if (i27 != 0) {
                                composer2 = startRestartGroup;
                                brush3 = new SolidColor(Color.INSTANCE.m4818getBlack0d7_KjU(), null);
                                i28 = i24;
                            } else {
                                composer2 = startRestartGroup;
                                brush3 = brush;
                                i28 = i24;
                            }
                            Function3 m1417getLambda4$foundation_release = i28 != 0 ? ComposableSingletons$BasicTextFieldKt.INSTANCE.m1417getLambda4$foundation_release() : function3;
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventStart(-560482651, i5, i25, "androidx.compose.foundation.text.BasicTextField (BasicTextField.kt:950)");
                            }
                            int i35 = i25 << 3;
                            boolean z10 = z8;
                            BasicTextField(textFieldValue2, (Function1<? super TextFieldValue, Unit>) function1, modifier4, z7, z10, textStyle4, keyboardOptions4, keyboardActions4, z9, i34, 1, none, (Function1<? super TextLayoutResult, Unit>) function14, mutableInteractionSource3, brush3, (Function3<? super Function2<? super Composer, ? super Integer, Unit>, ? super Composer, ? super Integer, Unit>) m1417getLambda4$foundation_release, composer2, i5 & 2147483646, (i35 & 112) | 6 | (i35 & 896) | (i35 & V4Signature.MAX_SIGNING_INFOS_SIZE) | (57344 & i35) | (i35 & 458752), 0);
                            if (ComposerKt.isTraceInProgress()) {
                                ComposerKt.traceEventEnd();
                            }
                            modifier3 = modifier4;
                            z4 = z7;
                            z5 = z10;
                            textStyle3 = textStyle4;
                            keyboardOptions3 = keyboardOptions4;
                            keyboardActions3 = keyboardActions4;
                            z6 = z9;
                            i26 = i34;
                            visualTransformation2 = none;
                            function13 = function14;
                            mutableInteractionSource2 = mutableInteractionSource3;
                            brush2 = brush3;
                            function32 = m1417getLambda4$foundation_release;
                        } else {
                            composer2 = startRestartGroup;
                            composer2.skipToGroupEnd();
                            z4 = z;
                            z5 = z2;
                            z6 = z3;
                            function13 = function12;
                            mutableInteractionSource2 = mutableInteractionSource;
                            textStyle3 = textStyle2;
                            keyboardOptions3 = keyboardOptions2;
                            keyboardActions3 = keyboardActions2;
                            modifier3 = modifier2;
                            i26 = i;
                            visualTransformation2 = visualTransformation;
                            brush2 = brush;
                            function32 = function3;
                        }
                        endRestartGroup = composer2.endRestartGroup();
                        if (endRestartGroup != null) {
                            endRestartGroup.updateScope(new Function2<Composer, Integer, Unit>() { // from class: androidx.compose.foundation.text.BasicTextFieldKt$BasicTextField$18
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

                                public final void invoke(Composer composer3, int i36) {
                                    BasicTextFieldKt.BasicTextField(TextFieldValue.this, function1, modifier3, z4, z5, textStyle3, keyboardOptions3, keyboardActions3, z6, i26, visualTransformation2, function13, mutableInteractionSource2, brush2, function32, composer3, RecomposeScopeImplKt.updateChangedFlags(i2 | 1), RecomposeScopeImplKt.updateChangedFlags(i3), i4);
                                }
                            });
                            return;
                        }
                        return;
                    }
                    i19 = i18;
                    int i302 = i17;
                    i20 = i4 & 4096;
                    if (i20 != 0) {
                    }
                    i22 = i4 & 8192;
                    if (i22 != 0) {
                    }
                    i24 = i4 & 16384;
                    if (i24 != 0) {
                    }
                    if (startRestartGroup.shouldExecute((i5 & 306783379) == 306783378 || (i25 & 9363) != 9362, i5 & 1)) {
                    }
                    endRestartGroup = composer2.endRestartGroup();
                    if (endRestartGroup != null) {
                    }
                }
                i14 = i13;
                i15 = i4 & 1024;
                if (i15 == 0) {
                }
                i18 = i4 & 2048;
                if (i18 == 0) {
                }
                i19 = i18;
                int i3022 = i17;
                i20 = i4 & 4096;
                if (i20 != 0) {
                }
                i22 = i4 & 8192;
                if (i22 != 0) {
                }
                i24 = i4 & 16384;
                if (i24 != 0) {
                }
                if (startRestartGroup.shouldExecute((i5 & 306783379) == 306783378 || (i25 & 9363) != 9362, i5 & 1)) {
                }
                endRestartGroup = composer2.endRestartGroup();
                if (endRestartGroup != null) {
                }
            }
            i5 |= i12;
            i13 = i4 & 512;
            if (i13 != 0) {
            }
            i14 = i13;
            i15 = i4 & 1024;
            if (i15 == 0) {
            }
            i18 = i4 & 2048;
            if (i18 == 0) {
            }
            i19 = i18;
            int i30222 = i17;
            i20 = i4 & 4096;
            if (i20 != 0) {
            }
            i22 = i4 & 8192;
            if (i22 != 0) {
            }
            i24 = i4 & 16384;
            if (i24 != 0) {
            }
            if (startRestartGroup.shouldExecute((i5 & 306783379) == 306783378 || (i25 & 9363) != 9362, i5 & 1)) {
            }
            endRestartGroup = composer2.endRestartGroup();
            if (endRestartGroup != null) {
            }
        }
        modifier2 = modifier;
        i6 = i4 & 8;
        if (i6 == 0) {
        }
        i7 = i4 & 16;
        if (i7 == 0) {
        }
        i8 = i4 & 32;
        if (i8 == 0) {
        }
        i9 = i4 & 64;
        if (i9 == 0) {
        }
        i10 = i4 & 128;
        if (i10 == 0) {
        }
        i11 = i4 & 256;
        if (i11 == 0) {
        }
        i5 |= i12;
        i13 = i4 & 512;
        if (i13 != 0) {
        }
        i14 = i13;
        i15 = i4 & 1024;
        if (i15 == 0) {
        }
        i18 = i4 & 2048;
        if (i18 == 0) {
        }
        i19 = i18;
        int i302222 = i17;
        i20 = i4 & 4096;
        if (i20 != 0) {
        }
        i22 = i4 & 8192;
        if (i22 != 0) {
        }
        i24 = i4 & 16384;
        if (i24 != 0) {
        }
        if (startRestartGroup.shouldExecute((i5 & 306783379) == 306783378 || (i25 & 9363) != 9362, i5 & 1)) {
        }
        endRestartGroup = composer2.endRestartGroup();
        if (endRestartGroup != null) {
        }
    }

    private static final TextFieldHandleState TextFieldCursorHandle$lambda$12(State<TextFieldHandleState> state) {
        return state.getValue();
    }

    private static final TextFieldHandleState TextFieldSelectionHandles$lambda$16(State<TextFieldHandleState> state) {
        return state.getValue();
    }

    private static final TextFieldHandleState TextFieldSelectionHandles$lambda$20(State<TextFieldHandleState> state) {
        return state.getValue();
    }
}
