package com.bo.injector;

import android.content.ClipData;
import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.content.Intent;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.provider.Settings;
import androidx.activity.compose.ActivityResultRegistryKt;
import androidx.activity.compose.ManagedActivityResultLauncher;
import androidx.activity.result.contract.ActivityResultContracts;
import androidx.compose.foundation.BackgroundKt;
import androidx.compose.foundation.BorderKt;
import androidx.compose.foundation.ClickableKt;
import androidx.compose.foundation.ImageKt;
import androidx.compose.foundation.ScrollKt;
import androidx.compose.foundation.layout.Arrangement;
import androidx.compose.foundation.layout.BoxKt;
import androidx.compose.foundation.layout.BoxScopeInstance;
import androidx.compose.foundation.layout.ColumnKt;
import androidx.compose.foundation.layout.ColumnScope;
import androidx.compose.foundation.layout.ColumnScopeInstance;
import androidx.compose.foundation.layout.OffsetKt;
import androidx.compose.foundation.layout.PaddingKt;
import androidx.compose.foundation.layout.RowKt;
import androidx.compose.foundation.layout.RowScope;
import androidx.compose.foundation.layout.RowScopeInstance;
import androidx.compose.foundation.layout.SizeKt;
import androidx.compose.foundation.layout.SpacerKt;
import androidx.compose.foundation.shape.RoundedCornerShape;
import androidx.compose.foundation.shape.RoundedCornerShapeKt;
import androidx.compose.material3.ButtonColors;
import androidx.compose.material3.ButtonDefaults;
import androidx.compose.material3.ButtonKt;
import androidx.compose.material3.CheckboxKt;
import androidx.compose.material3.ColorScheme;
import androidx.compose.material3.ColorSchemeKt;
import androidx.compose.material3.DividerKt;
import androidx.compose.material3.OutlinedTextFieldDefaults;
import androidx.compose.material3.ProgressIndicatorKt;
import androidx.compose.material3.SurfaceKt;
import androidx.compose.material3.TextFieldColors;
import androidx.compose.material3.TextKt;
import androidx.compose.runtime.Applier;
import androidx.compose.runtime.ComposablesKt;
import androidx.compose.runtime.Composer;
import androidx.compose.runtime.ComposerKt;
import androidx.compose.runtime.CompositionLocalMap;
import androidx.compose.runtime.EffectsKt;
import androidx.compose.runtime.MutableState;
import androidx.compose.runtime.ProvidableCompositionLocal;
import androidx.compose.runtime.RecomposeScopeImplKt;
import androidx.compose.runtime.ScopeUpdateScope;
import androidx.compose.runtime.SnapshotStateKt__SnapshotStateKt;
import androidx.compose.runtime.Updater;
import androidx.compose.runtime.internal.ComposableLambdaKt;
import androidx.compose.ui.Alignment;
import androidx.compose.ui.ComposedModifierKt;
import androidx.compose.ui.Modifier;
import androidx.compose.ui.draw.AlphaKt;
import androidx.compose.ui.draw.ClipKt;
import androidx.compose.ui.geometry.Offset;
import androidx.compose.ui.graphics.AndroidImageBitmap_androidKt;
import androidx.compose.ui.graphics.Brush;
import androidx.compose.ui.graphics.Color;
import androidx.compose.ui.graphics.ColorKt;
import androidx.compose.ui.graphics.ImageBitmap;
import androidx.compose.ui.input.pointer.PointerInputEventHandler;
import androidx.compose.ui.input.pointer.SuspendingPointerInputFilterKt;
import androidx.compose.ui.layout.ContentScale;
import androidx.compose.ui.layout.MeasurePolicy;
import androidx.compose.ui.node.ComposeUiNode;
import androidx.compose.ui.platform.AndroidCompositionLocals_androidKt;
import androidx.compose.ui.platform.CompositionLocalsKt;
import androidx.compose.ui.platform.UriHandler;
import androidx.compose.ui.text.font.FontWeight;
import androidx.compose.ui.unit.Density;
import androidx.compose.ui.unit.Dp;
import androidx.compose.ui.unit.IntOffset;
import androidx.compose.ui.unit.TextUnitKt;
import androidx.core.app.NotificationCompat;
import com.android.apksig.internal.apk.AndroidBinXmlParser;
import com.bo.injector.core.Injector;
import com.reandroid.apkeditor.Options;
import com.reandroid.arsc.value.ResTableEntry;
import java.io.ByteArrayInputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.security.KeyFactory;
import java.security.PrivateKey;
import java.security.cert.Certificate;
import java.security.cert.CertificateException;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.security.spec.InvalidKeySpecException;
import java.security.spec.PKCS8EncodedKeySpec;
import java.util.Arrays;
import java.util.List;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.TuplesKt;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.coroutines.EmptyCoroutineContext;
import kotlin.io.ByteStreamsKt;
import kotlin.io.CloseableKt;
import kotlin.io.FilesKt;
import kotlin.jvm.functions.Function0;
import kotlin.jvm.functions.Function1;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.functions.Function3;
import kotlin.jvm.internal.Intrinsics;
import kotlinx.coroutines.BuildersKt__Builders_commonKt;
import kotlinx.coroutines.CoroutineScope;
import org.antlr.stringtemplate.language.ASTExpr;

/* compiled from: MainActivity.kt */
@Metadata(d1 = {"\u0000¬\u0001\n\u0000\n\u0002\u0018\u0002\n\u0002\b\n\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010 \n\u0002\u0018\u0002\n\u0002\u0010\u000e\n\u0000\n\u0002\u0010\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0012\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0004\n\u0002\u0010\b\n\u0002\b\u0005\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0011\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u000b\n\u0002\u0018\u0002\n\u0002\b\u000e\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0018\u0002\u001a\u001f\u0010\u0011\u001a\u00020\u0012H\u0003b\u0002\b\u0014b\f\b\u0015\u0012\b\b\u0016\u0012\u0004\b\b(\u0017¢\u0006\u0002\u0010\u0013\u001a\u001a\u0010\u0018\u001a\u0004\u0018\u00010\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u0010H\u0002\u001a\u0014\u0010\u001d\u001a\u0004\u0018\u00010\u001e2\b\u0010\u001f\u001a\u0004\u0018\u00010\u0019H\u0002\u001a\u001a\u0010 \u001a\u0004\u0018\u00010\u001e2\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u0010H\u0002\u001aw\u0010!\u001a\u00020\u00122\u0006\u0010\"\u001a\u00020#2\u0006\u0010$\u001a\u00020#2\b\u0010%\u001a\u0004\u0018\u00010\u001e2\b\u0010&\u001a\u0004\u0018\u00010\u001e2\u000e\u0010'\u001a\n\u0012\u0006\u0012\u0004\u0018\u00010\u001e0\u000e2\u0006\u0010(\u001a\u00020)2\f\u0010*\u001a\b\u0012\u0004\u0012\u00020\u00120+2\f\u0010,\u001a\b\u0012\u0004\u0012\u00020\u00120+H\u0003b\u0002\b\u0014b\f\b\u0015\u0012\b\b\u0016\u0012\u0004\b\b(\u0017¢\u0006\u0002\u0010-\u001a-\u0010.\u001a\u00020\u00122\f\u0010,\u001a\b\u0012\u0004\u0012\u00020\u00120+H\u0003b\u0002\b\u0014b\f\b\u0015\u0012\b\b\u0016\u0012\u0004\b\b(\u0017¢\u0006\u0002\u0010/\u001a'\u00100\u001a\u00020\u00122\u0006\u00101\u001a\u00020\u0010H\u0003b\u0002\b\u0014b\f\b\u0015\u0012\b\b\u0016\u0012\u0004\b\b(\u0017¢\u0006\u0002\u00102\u001a'\u00103\u001a\u00020\u00122\u0006\u00104\u001a\u00020\u0010H\u0003b\u0002\b\u0014b\f\b\u0015\u0012\b\b\u0016\u0012\u0004\b\b(\u0017¢\u0006\u0002\u00102\u001a=\u00105\u001a\u00020\u00122\u001c\u00106\u001a\u0018\u0012\u0004\u0012\u000208\u0012\u0004\u0012\u00020\u001207¢\u0006\u0002\b\u0014¢\u0006\u0002\b9H\u0003b\u0002\b\u0014b\f\b;\u0012\b\b\u000b\u0012\u0004\b\b(<¢\u0006\u0002\u0010:\u001a;\u0010=\u001a\u00020\u00122\u0006\u0010>\u001a\u00020\u00102\u0006\u0010?\u001a\u00020\u00102\b\b\u0002\u0010@\u001a\u00020\u0001H\u0003b\u0002\b\u0014b\f\b\u0015\u0012\b\b\u0016\u0012\u0004\b\b(\u0017¢\u0006\u0004\bA\u0010B\u001a=\u0010C\u001a\u00020\u00122\u0006\u0010D\u001a\u00020\u00102\u0006\u0010E\u001a\u00020)2\f\u0010F\u001a\b\u0012\u0004\u0012\u00020\u00120+H\u0003b\u0002\b\u0014b\f\b\u0015\u0012\b\b\u0016\u0012\u0004\b\b(\u0017¢\u0006\u0002\u0010G\u001a?\u0010H\u001a\u00020\u00122\u0006\u0010I\u001a\u00020\u00012\u0006\u0010E\u001a\u00020)2\f\u0010F\u001a\b\u0012\u0004\u0012\u00020\u00120+H\u0003b\u0002\b\u0014b\f\b\u0015\u0012\b\b\u0016\u0012\u0004\b\b(\u0017¢\u0006\u0004\bJ\u0010K\u001a\u0011\u0010L\u001a\u00020MH\u0003b\u0002\b\u0014¢\u0006\u0002\u0010N\u001a\"\u0010O\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010P\u001a\u00020Q2\u0006\u0010\u001c\u001a\u00020\u0010H\u0002\u001a\u0018\u0010R\u001a\u00020Q2\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010S\u001a\u00020TH\u0002\u001a\u001a\u0010U\u001a\u0004\u0018\u00010\u00102\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010S\u001a\u00020TH\u0002\u001a\u0018\u0010V\u001a\u00020\u00192\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\u001c\u001a\u00020\u0010H\u0002\u001a\u0010\u0010W\u001a\u00020X2\u0006\u0010\u001a\u001a\u00020\u001bH\u0002\u001a\u0010\u0010Y\u001a\u00020Z2\u0006\u0010\u001a\u001a\u00020\u001bH\u0002\u001a\u0018\u0010[\u001a\u00020\u00122\u0006\u0010\u001a\u001a\u00020\u001b2\u0006\u0010\\\u001a\u00020QH\u0002\u001a\u001a\u0010]\u001a\u00020\u00122\u0006\u0010\u001a\u001a\u00020\u001b2\b\u0010^\u001a\u0004\u0018\u00010\u0010H\u0002\u001a\u001a\u0010_\u001a\u00020\u00122\u0006\u0010\u001a\u001a\u00020\u001b2\b\u0010^\u001a\u0004\u0018\u00010\u0010H\u0002\"\u0010\u0010\u0000\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\u0003\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\u0004\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\u0005\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\u0006\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\u0007\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\b\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\t\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u0010\u0010\n\u001a\u00020\u0001X\u0082\u0004¢\u0006\u0004\n\u0002\u0010\u0002\"\u000e\u0010\u000b\u001a\u00020\fX\u0082\u0004¢\u0006\u0002\n\u0000\" \u0010\r\u001a\u0014\u0012\u0010\u0012\u000e\u0012\u0004\u0012\u00020\u0010\u0012\u0004\u0012\u00020\u00010\u000f0\u000eX\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006`²\u0006\n\u0010a\u001a\u00020)X\u008a\u008e\u0002²\u0006\n\u0010b\u001a\u00020\u0010X\u008a\u008e\u0002²\u0006\f\u0010c\u001a\u0004\u0018\u00010QX\u008a\u008e\u0002²\u0006\f\u0010d\u001a\u0004\u0018\u00010\u0010X\u008a\u008e\u0002²\u0006\f\u0010e\u001a\u0004\u0018\u00010fX\u008a\u008e\u0002²\u0006\f\u0010g\u001a\u0004\u0018\u00010QX\u008a\u008e\u0002²\u0006\f\u0010h\u001a\u0004\u0018\u00010\u0010X\u008a\u008e\u0002²\u0006\f\u0010i\u001a\u0004\u0018\u00010\u0010X\u008a\u008e\u0002²\u0006\n\u0010j\u001a\u00020#X\u008a\u008e\u0002²\u0006\n\u0010k\u001a\u00020#X\u008a\u008e\u0002²\u0006\n\u0010l\u001a\u00020)X\u008a\u008e\u0002²\u0006\n\u0010m\u001a\u00020#X\u008a\u008e\u0002²\u0006\f\u0010n\u001a\u0004\u0018\u00010\u0019X\u008a\u008e\u0002²\u0006\n\u0010o\u001a\u00020#X\u008a\u008e\u0002²\u0006\f\u0010p\u001a\u0004\u0018\u00010\u0019X\u008a\u008e\u0002²\u0006\n\u0010q\u001a\u00020)X\u008a\u008e\u0002²\u0006\n\u0010r\u001a\u00020)X\u008a\u008e\u0002²\u0006\n\u0010s\u001a\u00020)X\u008a\u008e\u0002²\u0006\f\u0010t\u001a\u0004\u0018\u00010uX\u008a\u008e\u0002²\u0006\n\u0010v\u001a\u00020)X\u008a\u008e\u0002²\u0006\n\u0010w\u001a\u00020xX\u008a\u008e\u0002"}, d2 = {"Bg", "Landroidx/compose/ui/graphics/Color;", "J", "Card", "CardSoft", "Accent", "TextMain", "TextDim", "Stroke", "Danger", "Ok", "scheme", "Landroidx/compose/material3/ColorScheme;", "presets", "", "Lkotlin/Pair;", "", "Screen", "", "(Landroidx/compose/runtime/Composer;I)V", "Landroidx/compose/runtime/Composable;", "Landroidx/compose/runtime/ComposableTarget;", "applier", "androidx.compose.ui.UiComposable", "assetBytes", "", "ctx", "Landroid/content/Context;", "name", "bytesBitmap", "Landroidx/compose/ui/graphics/ImageBitmap;", "bytes", "assetBitmap", "PreviewLayer", "sizeDp", "", "alphaPct", "ball", "bg", "icons", "light", "", "onToggleLight", "Lkotlin/Function0;", "onClose", "(IILandroidx/compose/ui/graphics/ImageBitmap;Landroidx/compose/ui/graphics/ImageBitmap;Ljava/util/List;ZLkotlin/jvm/functions/Function0;Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "HelpSheet", "(Lkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "HelpSection", "title", "(Ljava/lang/String;Landroidx/compose/runtime/Composer;I)V", "HelpLine", Options.TYPE_TEXT, "CardBox", "content", "Lkotlin/Function1;", "Landroidx/compose/foundation/layout/ColumnScope;", "Lkotlin/ExtensionFunctionType;", "(Lkotlin/jvm/functions/Function3;Landroidx/compose/runtime/Composer;I)V", "Landroidx/compose/runtime/ComposableInferredTarget;", "[androidx.compose.ui.UiComposable[androidx.compose.ui.UiComposable]]", "MetaRow", ASTExpr.DEFAULT_MAP_KEY_NAME, ResTableEntry.NAME_value, "valueColor", "MetaRow-FNF3uiM", "(Ljava/lang/String;Ljava/lang/String;JLandroidx/compose/runtime/Composer;II)V", "ModeChip", "label", "selected", "onClick", "(Ljava/lang/String;ZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "ColorDot", "color", "ColorDot-3J-VO9M", "(JZLkotlin/jvm/functions/Function0;Landroidx/compose/runtime/Composer;I)V", "fieldColors", "Landroidx/compose/material3/TextFieldColors;", "(Landroidx/compose/runtime/Composer;I)Landroidx/compose/material3/TextFieldColors;", "exportToDownloads", "src", "Ljava/io/File;", "copyToCache", "uri", "Landroid/net/Uri;", "queryName", "readAsset", "loadKey", "Ljava/security/PrivateKey;", "loadCert", "Ljava/security/cert/X509Certificate;", "installApk", "f", "openOverlaySettings", "pkg", "launchApp", "app", "busy", NotificationCompat.CATEGORY_STATUS, "picked", "pickedName", "info", "Lcom/bo/injector/core/Injector$Info;", "outApk", "savedName", "error", "colorIdx", "mode", "hookNet", "ballIdx", "customBall", "bgIdx", "customBg", "previewing", "showHelp", "previewLight", "overlay", "Lcom/bo/injector/PreviewOverlay;", "menuOpen", "pos", "Landroidx/compose/ui/geometry/Offset;"}, k = 2, mv = {2, 4, 0}, xi = 48)
/* loaded from: classes2.dex */
public final class MainActivityKt {
    private static final long Accent;
    private static final long Bg;
    private static final long Card;
    private static final long CardSoft;
    private static final long Danger;
    private static final long Ok;
    private static final long Stroke;
    private static final long TextDim;
    private static final long TextMain;
    private static final List<Pair<String, Color>> presets;
    private static final ColorScheme scheme;

    static final Unit CardBox$lambda$1(Function3 function3, int i, Composer composer, int i2) {
        CardBox(function3, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    static final Unit ColorDot_3J_VO9M$lambda$1(long j, boolean z, Function0 function0, int i, Composer composer, int i2) {
        m7441ColorDot3JVO9M(j, z, function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    static final Unit HelpLine$lambda$0(String str, int i, Composer composer, int i2) {
        HelpLine(str, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    static final Unit HelpSection$lambda$0(String str, int i, Composer composer, int i2) {
        HelpSection(str, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    static final Unit HelpSheet$lambda$1(Function0 function0, int i, Composer composer, int i2) {
        HelpSheet(function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    static final Unit MetaRow_FNF3uiM$lambda$1(String str, String str2, long j, int i, int i2, Composer composer, int i3) {
        m7442MetaRowFNF3uiM(str, str2, j, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1), i2);
        return Unit.INSTANCE;
    }

    static final Unit ModeChip$lambda$2(String str, boolean z, Function0 function0, int i, Composer composer, int i2) {
        ModeChip(str, z, function0, composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    static final Unit PreviewLayer$lambda$7(int i, int i2, ImageBitmap imageBitmap, ImageBitmap imageBitmap2, List list, boolean z, Function0 function0, Function0 function02, int i3, Composer composer, int i4) {
        PreviewLayer(i, i2, imageBitmap, imageBitmap2, list, z, function0, function02, composer, RecomposeScopeImplKt.updateChangedFlags(i3 | 1));
        return Unit.INSTANCE;
    }

    static final Unit Screen$lambda$61(int i, Composer composer, int i2) {
        Screen(composer, RecomposeScopeImplKt.updateChangedFlags(i | 1));
        return Unit.INSTANCE;
    }

    static {
        long jColor = ColorKt.Color(4294441471L);
        Bg = jColor;
        long jColor2 = ColorKt.Color(4294967295L);
        Card = jColor2;
        CardSoft = ColorKt.Color(4293850111L);
        long jColor3 = ColorKt.Color(4285304063L);
        Accent = jColor3;
        long jColor4 = ColorKt.Color(4281020485L);
        TextMain = jColor4;
        TextDim = ColorKt.Color(4286218649L);
        Stroke = ColorKt.Color(0x1F6C8CFF);
        Danger = ColorKt.Color(4294929259L);
        Ok = ColorKt.Color(4283096704L);
        scheme = ColorSchemeKt.m1745lightColorScheme_VG5OTI$default(jColor3, Color.INSTANCE.m4456getWhite0d7_KjU(), 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, jColor, jColor4, jColor2, jColor4, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, -122884, 65535, null);
        presets = CollectionsKt.listOf((Object[]) new Pair[]{TuplesKt.to("#6C8CFF", Color.m4409boximpl(ColorKt.Color(4285304063L))), TuplesKt.to("#10B981", Color.m4409boximpl(ColorKt.Color(4279286145L))), TuplesKt.to("#F59E0B", Color.m4409boximpl(ColorKt.Color(4294286859L))), TuplesKt.to("#EC4899", Color.m4409boximpl(ColorKt.Color(4293675161L)))});
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Screen(Composer composer, final int i) {
        final MutableState mutableState;
        final MutableState mutableState2;
        final MutableState mutableState3;
        Context context;
        MutableState mutableState4;
        MutableState mutableState5;
        MutableState mutableState6;
        MutableState mutableState7;
        MutableState mutableState8;
        MutableState mutableState9;
        MutableState mutableState10;
        MutableState mutableState11;
        MutableState mutableState12;
        final Context context2;
        byte[] bArr;
        final Context context3;
        Context context4;
        char c;
        byte[] bArrAssetBytes;
        MutableState mutableState13;
        MutableState mutableState14;
        byte[] bArr2;
        long jColor;
        Object obj;
        boolean z;
        final MutableState mutableState15;
        final MutableState mutableState16;
        final MutableState mutableState17;
        Composer composerStartRestartGroup = composer.startRestartGroup(-1653762090);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(Screen)135@5178L7,136@5202L24,138@5244L34,139@5297L42,140@5358L40,141@5421L42,142@5480L49,143@5548L40,144@5610L42,145@5670L42,147@5734L30,148@5781L30,149@5848L34,150@5902L30,151@5979L45,152@6042L30,153@6115L45,154@6183L34,155@6238L34,156@6297L34,157@6351L50,251@10368L567,249@10282L653,273@11066L564,271@10980L650,295@11763L40,293@11675L128,297@11809L12617:MainActivity.kt#hkj0so");
        if (composerStartRestartGroup.shouldExecute(i != 0, i & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1653762090, i, -1, "com.bo.injector.Screen (MainActivity.kt:134)");
            }
            ProvidableCompositionLocal<Context> localContext = AndroidCompositionLocals_androidKt.getLocalContext();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = composerStartRestartGroup.consume(localContext);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            final Context context5 = (Context) objConsume;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 773894976, "CC(rememberCoroutineScope)N(getContext)608@27648L68:Effects.kt#9igjgp");
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 683737348, "CC(remember):Effects.kt#9igjgp");
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = EffectsKt.createCompositionCoroutineScope(EmptyCoroutineContext.INSTANCE, composerStartRestartGroup);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            final CoroutineScope coroutineScope = (CoroutineScope) objRememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127465480, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue2 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(false, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue2);
            }
            MutableState mutableState18 = (MutableState) objRememberedValue2;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127463776, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue3 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue3 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue3 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default("选择一个 APK 开始", null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue3);
            }
            final MutableState mutableState19 = (MutableState) objRememberedValue3;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127461826, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue4 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue4 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue4 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(null, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue4);
            }
            final MutableState mutableState20 = (MutableState) objRememberedValue4;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127459808, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue5 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue5 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue5 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(null, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue5);
            }
            final MutableState mutableState21 = (MutableState) objRememberedValue5;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127457913, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue6 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue6 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue6 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(null, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue6);
            }
            final MutableState mutableState22 = (MutableState) objRememberedValue6;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127455746, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue7 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue7 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue7 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(null, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue7);
            }
            final MutableState mutableState23 = (MutableState) objRememberedValue7;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127453760, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue8 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue8 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue8 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(null, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue8);
            }
            MutableState mutableState24 = (MutableState) objRememberedValue8;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127451840, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue9 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue9 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue9 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(null, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue9);
            }
            final MutableState mutableState25 = (MutableState) objRememberedValue9;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127449804, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue10 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue10 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue10 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(0, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue10);
            }
            final MutableState mutableState26 = (MutableState) objRememberedValue10;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127448300, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue11 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue11 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue11 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(0, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue11);
            }
            final MutableState mutableState27 = (MutableState) objRememberedValue11;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127446152, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue12 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue12 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue12 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(false, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue12);
            }
            final MutableState mutableState28 = (MutableState) objRememberedValue12;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127444428, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue13 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue13 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue13 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(0, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue13);
            }
            final MutableState mutableState29 = (MutableState) objRememberedValue13;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127441949, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue14 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue14 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue14 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(null, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue14);
            }
            final MutableState mutableState30 = (MutableState) objRememberedValue14;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127439948, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue15 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue15 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue15 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(0, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue15);
            }
            final MutableState mutableState31 = (MutableState) objRememberedValue15;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127437597, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue16 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue16 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue16 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(null, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue16);
            }
            final MutableState mutableState32 = (MutableState) objRememberedValue16;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127435432, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue17 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue17 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue17 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(false, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue17);
            }
            final MutableState mutableState33 = (MutableState) objRememberedValue17;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127433672, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue18 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue18 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue18 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(false, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue18);
            }
            final MutableState mutableState34 = (MutableState) objRememberedValue18;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127431784, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue19 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue19 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue19 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(false, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue19);
            }
            final MutableState mutableState35 = (MutableState) objRememberedValue19;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127430040, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue20 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue20 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue20 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(null, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue20);
            }
            final MutableState mutableState36 = (MutableState) objRememberedValue20;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ActivityResultContracts.GetContent getContent = new ActivityResultContracts.GetContent();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127300979, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChangedInstance = composerStartRestartGroup.changedInstance(coroutineScope) | composerStartRestartGroup.changedInstance(context5);
            Object objRememberedValue21 = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance || objRememberedValue21 == Composer.INSTANCE.getEmpty()) {
                Function1 function1 = new Function1() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda14
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj2) {
                        return MainActivityKt.Screen$lambda$57$0(coroutineScope, context5, mutableState30, mutableState29, mutableState25, (Uri) obj2);
                    }
                };
                mutableState = mutableState30;
                mutableState2 = mutableState29;
                composerStartRestartGroup.updateRememberedValue(function1);
                objRememberedValue21 = function1;
            } else {
                mutableState = mutableState30;
                mutableState2 = mutableState29;
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            final ManagedActivityResultLauncher managedActivityResultLauncherRememberLauncherForActivityResult = ActivityResultRegistryKt.rememberLauncherForActivityResult(getContent, (Function1) objRememberedValue21, composerStartRestartGroup, 0);
            ActivityResultContracts.GetContent getContent2 = new ActivityResultContracts.GetContent();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127278646, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChangedInstance2 = composerStartRestartGroup.changedInstance(coroutineScope) | composerStartRestartGroup.changedInstance(context5);
            Object objRememberedValue22 = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance2 || objRememberedValue22 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue22 = new Function1() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda20
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj2) {
                        return MainActivityKt.Screen$lambda$58$0(coroutineScope, context5, mutableState32, mutableState31, mutableState25, (Uri) obj2);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue22);
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            final ManagedActivityResultLauncher managedActivityResultLauncherRememberLauncherForActivityResult2 = ActivityResultRegistryKt.rememberLauncherForActivityResult(getContent2, (Function1) objRememberedValue22, composerStartRestartGroup, 0);
            ActivityResultContracts.OpenDocument openDocument = new ActivityResultContracts.OpenDocument();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -127256866, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChangedInstance3 = composerStartRestartGroup.changedInstance(coroutineScope) | composerStartRestartGroup.changedInstance(context5);
            Object objRememberedValue23 = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance3 || objRememberedValue23 == Composer.INSTANCE.getEmpty()) {
                mutableState3 = mutableState18;
                objRememberedValue23 = new Function1() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda21
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj2) {
                        return MainActivityKt.Screen$lambda$59$0(coroutineScope, context5, mutableState3, mutableState25, mutableState23, mutableState22, mutableState19, mutableState20, mutableState21, (Uri) obj2);
                    }
                };
                context = context5;
                mutableState4 = mutableState25;
                mutableState5 = mutableState23;
                mutableState6 = mutableState22;
                mutableState7 = mutableState19;
                mutableState8 = mutableState20;
                composerStartRestartGroup.updateRememberedValue(objRememberedValue23);
            } else {
                mutableState3 = mutableState18;
                mutableState5 = mutableState23;
                context = context5;
                mutableState4 = mutableState25;
                mutableState6 = mutableState22;
                mutableState7 = mutableState19;
                mutableState8 = mutableState20;
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            final ManagedActivityResultLauncher managedActivityResultLauncherRememberLauncherForActivityResult3 = ActivityResultRegistryKt.rememberLauncherForActivityResult(openDocument, (Function1) objRememberedValue23, composerStartRestartGroup, 0);
            Modifier modifierFillMaxSize$default = SizeKt.fillMaxSize$default(Modifier.INSTANCE, 0.0f, 1, null);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), false);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierFillMaxSize$default);
            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
            final MutableState mutableState37 = mutableState3;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor);
            } else {
                composerStartRestartGroup.useNode();
            }
            Composer composerM3857constructorimpl = Updater.m3857constructorimpl(composerStartRestartGroup);
            Updater.m3864setimpl(composerM3857constructorimpl, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composerM3857constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composerM3857constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.m3864setimpl(composerM3857constructorimpl, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            BoxScopeInstance boxScopeInstance = BoxScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -2035752986, "C301@11935L21,298@11843L11662:MainActivity.kt#hkj0so");
            Modifier modifierM726paddingVpY3zN4 = PaddingKt.m726paddingVpY3zN4(ScrollKt.verticalScroll$default(SizeKt.fillMaxWidth$default(Modifier.INSTANCE, 0.0f, 1, null), ScrollKt.rememberScrollState(0, composerStartRestartGroup, 0, 1), false, null, false, 14, null), Dp.m7004constructorimpl(18.0f), Dp.m7004constructorimpl(20.0f));
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.INSTANCE.getStart(), composerStartRestartGroup, 0);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap2 = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierM726paddingVpY3zN4);
            Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor2);
            } else {
                composerStartRestartGroup.useNode();
            }
            Composer composerM3857constructorimpl2 = Updater.m3857constructorimpl(composerStartRestartGroup);
            Updater.m3864setimpl(composerM3857constructorimpl2, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl2, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl2.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                composerM3857constructorimpl2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                composerM3857constructorimpl2.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
            }
            Updater.m3864setimpl(composerM3857constructorimpl2, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScopeInstance columnScopeInstance = ColumnScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 77347367, "C304@12033L616,319@12658L29,320@12696L103,324@12808L30,326@12856L840,326@12848L848,492@20727L30,493@20766L350,546@23221L30,547@23260L33,548@23302L30,549@23341L119,553@23469L30:MainActivity.kt#hkj0so");
            Alignment.Vertical centerVertically = Alignment.INSTANCE.getCenterVertically();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Modifier.Companion companion = Modifier.INSTANCE;
            MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically, composerStartRestartGroup, 48);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash3 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap3 = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier3 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, companion);
            Function0<ComposeUiNode> constructor3 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor3);
            } else {
                composerStartRestartGroup.useNode();
            }
            Composer composerM3857constructorimpl3 = Updater.m3857constructorimpl(composerStartRestartGroup);
            Updater.m3864setimpl(composerM3857constructorimpl3, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl3, currentCompositionLocalMap3, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash3 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl3.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash3))) {
                composerM3857constructorimpl3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash3));
                composerM3857constructorimpl3.apply(Integer.valueOf(currentCompositeKeyHash3), setCompositeKeyHash3);
            }
            Updater.m3864setimpl(composerM3857constructorimpl3, modifierMaterializeModifier3, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScopeInstance rowScopeInstance = RowScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 405263537, "C305@12099L126,315@12539L19,307@12238L401:MainActivity.kt#hkj0so");
            long j = TextMain;
            long sp = TextUnitKt.getSp(22);
            FontWeight bold = FontWeight.INSTANCE.getBold();
            Modifier modifierWeight$default = RowScope.weight$default(rowScopeInstance, Modifier.INSTANCE, 1.0f, false, 2, null);
            final Context context6 = context;
            TextKt.m2549TextNvy7gAk("梁文博免root注入", modifierWeight$default, j, null, sp, null, bold, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composerStartRestartGroup, 1597830, 0, 262056);
            long j2 = Accent;
            long sp2 = TextUnitKt.getSp(20);
            FontWeight bold2 = FontWeight.INSTANCE.getBold();
            Modifier modifierClip = ClipKt.clip(Modifier.INSTANCE, RoundedCornerShapeKt.m1018RoundedCornerShape0680j_4(Dp.m7004constructorimpl(20.0f)));
            long j3 = CardSoft;
            Modifier modifierM234backgroundbw27NRU$default = BackgroundKt.m234backgroundbw27NRU$default(modifierClip, j3, null, 2, null);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 844370569, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue24 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue24 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue24 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda23
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$0$0$0(mutableState34);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue24);
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            TextKt.m2549TextNvy7gAk("?", PaddingKt.m726paddingVpY3zN4(ClickableKt.m268clickableXHw0xAI$default(modifierM234backgroundbw27NRU$default, false, null, null, (Function0) objRememberedValue24, 7, null), Dp.m7004constructorimpl(14.0f), Dp.m7004constructorimpl(6.0f)), j2, null, sp2, null, bold2, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composerStartRestartGroup, 1597830, 0, 262056);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            composerStartRestartGroup.endNode();
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(4.0f)), composerStartRestartGroup, 6);
            long j4 = TextDim;
            TextKt.m2549TextNvy7gAk("(=^･ω･^=)  简约二次元 · 免 Root 注入", null, j4, null, TextUnitKt.getSp(13), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composerStartRestartGroup, 24966, 0, 262122);
            Composer composer2 = composerStartRestartGroup;
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(18.0f)), composer2, 6);
            CardBox(ComposableLambdaKt.rememberComposableLambda(1064605618, true, new Function3() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda24
                @Override // kotlin.jvm.functions.Function3
                public final Object invoke(Object obj2, Object obj3, Object obj4) {
                    return MainActivityKt.Screen$lambda$60$0$1(managedActivityResultLauncherRememberLauncherForActivityResult3, mutableState37, mutableState21, (ColumnScope) obj2, (Composer) obj3, ((Integer) obj4).intValue());
                }
            }, composer2, 54), composer2, 6);
            if (Screen$lambda$13(mutableState6) != null) {
                composer2.startReplaceGroup(78886175);
                ComposerKt.sourceInformation(composer2, "345@13738L30,347@13816L974,347@13808L982,370@14804L30,371@14855L3826,371@14847L3834,449@18695L30,477@20095L39,451@18772L1131,450@18738L1467,480@20219L30,486@20502L70,482@20296L14,487@20588L119,481@20262L445");
                SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(14.0f)), composer2, 6);
                final Injector.Info infoScreen$lambda$13 = Screen$lambda$13(mutableState6);
                Intrinsics.checkNotNull(infoScreen$lambda$13);
                CardBox(ComposableLambdaKt.rememberComposableLambda(1864942541, true, new Function3() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda25
                    @Override // kotlin.jvm.functions.Function3
                    public final Object invoke(Object obj2, Object obj3, Object obj4) {
                        return MainActivityKt.Screen$lambda$60$0$2(infoScreen$lambda$13, (ColumnScope) obj2, (Composer) obj3, ((Integer) obj4).intValue());
                    }
                }, composer2, 54), composer2, 6);
                SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(14.0f)), composer2, 6);
                CardBox(ComposableLambdaKt.rememberComposableLambda(297617924, true, new Function3() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda26
                    @Override // kotlin.jvm.functions.Function3
                    public final Object invoke(Object obj2, Object obj3, Object obj4) {
                        return MainActivityKt.Screen$lambda$60$0$3(mutableState26, mutableState27, managedActivityResultLauncherRememberLauncherForActivityResult, mutableState2, mutableState, managedActivityResultLauncherRememberLauncherForActivityResult2, mutableState31, mutableState32, mutableState28, (ColumnScope) obj2, (Composer) obj3, ((Integer) obj4).intValue());
                    }
                }, composer2, 54), composer2, 6);
                SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(10.0f)), composer2, 6);
                boolean z2 = !Screen$lambda$1(mutableState37);
                Modifier modifierM758height3ABfNKs = SizeKt.m758height3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.INSTANCE, 0.0f, 1, null), Dp.m7004constructorimpl(44.0f));
                RoundedCornerShape roundedCornerShapeM1018RoundedCornerShape0680j_4 = RoundedCornerShapeKt.m1018RoundedCornerShape0680j_4(Dp.m7004constructorimpl(12.0f));
                ButtonColors buttonColorsM1600buttonColorsro_MJ88 = ButtonDefaults.INSTANCE.m1600buttonColorsro_MJ88(j3, 0L, 0L, 0L, composer2, 24582, 14);
                ComposerKt.sourceInformationMarkerStart(composer2, -274394275, "CC(remember):MainActivity.kt#9igjgp");
                boolean zChangedInstance4 = composer2.changedInstance(context6);
                Object objRememberedValue25 = composer2.rememberedValue();
                if (zChangedInstance4 || objRememberedValue25 == Composer.INSTANCE.getEmpty()) {
                    mutableState13 = mutableState37;
                    final MutableState mutableState38 = mutableState2;
                    final MutableState mutableState39 = mutableState;
                    final MutableState mutableState40 = mutableState4;
                    Function0 function0 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda27
                        @Override // kotlin.jvm.functions.Function0
                        public final Object invoke() {
                            return MainActivityKt.Screen$lambda$60$0$4$0(context6, mutableState36, mutableState40, mutableState38, mutableState39, mutableState32);
                        }
                    };
                    context2 = context6;
                    mutableState14 = mutableState40;
                    composer2.updateRememberedValue(function0);
                    objRememberedValue25 = function0;
                } else {
                    mutableState13 = mutableState37;
                    mutableState14 = mutableState4;
                    context2 = context6;
                }
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ButtonKt.Button((Function0) objRememberedValue25, modifierM758height3ABfNKs, z2, roundedCornerShapeM1018RoundedCornerShape0680j_4, buttonColorsM1600buttonColorsro_MJ88, null, null, null, null, ComposableSingletons$MainActivityKt.INSTANCE.m7425getLambda$1493986339$app(), composer2, 805306416, 480);
                SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(16.0f)), composer2, 6);
                boolean z3 = !Screen$lambda$1(mutableState13);
                Modifier modifierM758height3ABfNKs2 = SizeKt.m758height3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.INSTANCE, 0.0f, 1, null), Dp.m7004constructorimpl(52.0f));
                RoundedCornerShape roundedCornerShapeM1018RoundedCornerShape0680j_42 = RoundedCornerShapeKt.m1018RoundedCornerShape0680j_4(Dp.m7004constructorimpl(14.0f));
                ButtonDefaults buttonDefaults = ButtonDefaults.INSTANCE;
                if (Screen$lambda$1(mutableState13)) {
                    bArr2 = null;
                    jColor = ColorKt.Color(4280957522L);
                } else {
                    bArr2 = null;
                    jColor = j2;
                }
                bArr = bArr2;
                ButtonColors buttonColorsM1600buttonColorsro_MJ882 = buttonDefaults.m1600buttonColorsro_MJ88(jColor, 0L, 0L, 0L, composer2, 24576, 14);
                ComposerKt.sourceInformationMarkerStart(composer2, -274346624, "CC(remember):MainActivity.kt#9igjgp");
                boolean zChangedInstance5 = composer2.changedInstance(coroutineScope) | composer2.changedInstance(context2);
                Object objRememberedValue26 = composer2.rememberedValue();
                if (zChangedInstance5 || objRememberedValue26 == Composer.INSTANCE.getEmpty()) {
                    z = true;
                    final MutableState mutableState41 = mutableState14;
                    mutableState15 = mutableState24;
                    final MutableState mutableState42 = mutableState2;
                    final MutableState mutableState43 = mutableState;
                    final MutableState mutableState44 = mutableState7;
                    final MutableState mutableState45 = mutableState8;
                    mutableState16 = mutableState6;
                    final MutableState mutableState46 = mutableState5;
                    final MutableState mutableState47 = mutableState13;
                    obj = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda28
                        @Override // kotlin.jvm.functions.Function0
                        public final Object invoke() {
                            return MainActivityKt.Screen$lambda$60$0$5$0(coroutineScope, mutableState45, mutableState16, context2, mutableState47, mutableState41, mutableState46, mutableState44, mutableState42, mutableState43, mutableState31, mutableState32, mutableState26, mutableState27, mutableState28, mutableState15);
                        }
                    };
                    mutableState17 = mutableState47;
                    mutableState4 = mutableState41;
                    mutableState11 = mutableState44;
                    composer2.updateRememberedValue(obj);
                } else {
                    obj = objRememberedValue26;
                    z = true;
                    mutableState4 = mutableState14;
                    mutableState15 = mutableState24;
                    mutableState11 = mutableState7;
                    mutableState16 = mutableState6;
                    mutableState17 = mutableState13;
                }
                ComposerKt.sourceInformationMarkerEnd(composer2);
                mutableState9 = mutableState17;
                mutableState12 = mutableState16;
                mutableState10 = mutableState15;
                ButtonKt.Button((Function0) obj, modifierM758height3ABfNKs2, z3, roundedCornerShapeM1018RoundedCornerShape0680j_42, buttonColorsM1600buttonColorsro_MJ882, null, null, null, null, ComposableLambdaKt.rememberComposableLambda(-2112596460, z, new Function3() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda29
                    @Override // kotlin.jvm.functions.Function3
                    public final Object invoke(Object obj2, Object obj3, Object obj4) {
                        return MainActivityKt.Screen$lambda$60$0$6(mutableState17, (RowScope) obj2, (Composer) obj3, ((Integer) obj4).intValue());
                    }
                }, composer2, 54), composer2, 805306416, 480);
                composer2 = composer2;
                composer2.endReplaceGroup();
            } else {
                mutableState9 = mutableState37;
                mutableState10 = mutableState24;
                mutableState11 = mutableState7;
                mutableState12 = mutableState6;
                context2 = context6;
                bArr = null;
                composer2.startReplaceGroup(85606448);
                composer2.endReplaceGroup();
            }
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(14.0f)), composer2, 6);
            Alignment.Vertical centerVertically2 = Alignment.INSTANCE.getCenterVertically();
            ComposerKt.sourceInformationMarkerStart(composer2, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Modifier.Companion companion2 = Modifier.INSTANCE;
            MeasurePolicy measurePolicyRowMeasurePolicy2 = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically2, composer2, 48);
            ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash4 = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
            CompositionLocalMap currentCompositionLocalMap4 = composer2.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier4 = ComposedModifierKt.materializeModifier(composer2, companion2);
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
            Composer composerM3857constructorimpl4 = Updater.m3857constructorimpl(composer2);
            Updater.m3864setimpl(composerM3857constructorimpl4, measurePolicyRowMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl4, currentCompositionLocalMap4, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash4 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl4.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash4))) {
                composerM3857constructorimpl4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash4));
                composerM3857constructorimpl4.apply(Integer.valueOf(currentCompositeKeyHash4), setCompositeKeyHash4);
            }
            Updater.m3864setimpl(composerM3857constructorimpl4, modifierMaterializeModifier4, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composer2, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScopeInstance rowScopeInstance2 = RowScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composer2, -301129948, "C498@21028L78:MainActivity.kt#hkj0so");
            if (Screen$lambda$1(mutableState9)) {
                composer2.startReplaceGroup(-301123160);
                ComposerKt.sourceInformation(composer2, "495@20860L96,496@20973L28");
                ProgressIndicatorKt.m2204CircularProgressIndicator4lLiAd8(SizeKt.m772size3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(14.0f)), j2, Dp.m7004constructorimpl(1.5f), 0L, 0, 0.0f, composer2, 438, 56);
                SpacerKt.Spacer(SizeKt.m777width3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(8.0f)), composer2, 6);
                composer2.endReplaceGroup();
            } else {
                composer2.startReplaceGroup(-300956907);
                composer2.endReplaceGroup();
            }
            Composer composer3 = composer2;
            Context context7 = context2;
            TextKt.m2549TextNvy7gAk(Screen$lambda$4(mutableState11), null, Screen$lambda$22(mutableState4) != null ? Danger : j4, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer3, 24576, 0, 262122);
            Composer composer4 = composer3;
            ComposerKt.sourceInformationMarkerEnd(composer4);
            ComposerKt.sourceInformationMarkerEnd(composer4);
            composer4.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer4);
            ComposerKt.sourceInformationMarkerEnd(composer4);
            ComposerKt.sourceInformationMarkerEnd(composer4);
            if (Screen$lambda$22(mutableState4) != null) {
                composer4.startReplaceGroup(86033659);
                ComposerKt.sourceInformation(composer4, "501@21158L29,502@21200L51");
                SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(6.0f)), composer4, 6);
                String strScreen$lambda$22 = Screen$lambda$22(mutableState4);
                if (strScreen$lambda$22 == null) {
                    strScreen$lambda$22 = "";
                }
                TextKt.m2549TextNvy7gAk(strScreen$lambda$22, null, Danger, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer4, 24960, 0, 262122);
                composer4 = composer4;
                composer4.endReplaceGroup();
            } else {
                composer4.startReplaceGroup(86146096);
                composer4.endReplaceGroup();
            }
            if (Screen$lambda$16(mutableState5) != null) {
                composer4.startReplaceGroup(86235407);
                ComposerKt.sourceInformation(composer4, "506@21305L30,508@21385L1817,508@21377L1825");
                SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(14.0f)), composer4, 6);
                final File fileScreen$lambda$16 = Screen$lambda$16(mutableState5);
                Intrinsics.checkNotNull(fileScreen$lambda$16);
                final MutableState mutableState48 = mutableState12;
                final MutableState mutableState49 = mutableState10;
                context3 = context7;
                CardBox(ComposableLambdaKt.rememberComposableLambda(1041927301, true, new Function3() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda15
                    @Override // kotlin.jvm.functions.Function3
                    public final Object invoke(Object obj2, Object obj3, Object obj4) {
                        return MainActivityKt.Screen$lambda$60$0$8(fileScreen$lambda$16, context3, mutableState49, mutableState48, (ColumnScope) obj2, (Composer) obj3, ((Integer) obj4).intValue());
                    }
                }, composer4, 54), composer4, 6);
                composer4.endReplaceGroup();
            } else {
                context3 = context7;
                composer4.startReplaceGroup(88081488);
                composer4.endReplaceGroup();
            }
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(24.0f)), composer4, 6);
            DividerKt.m1876HorizontalDivider9IZ8Weo(null, 0.0f, Stroke, composer4, AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP, 3);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(10.0f)), composer4, 6);
            Context context8 = context3;
            Composer composer5 = composer4;
            TextKt.m2549TextNvy7gAk("仅用于你拥有或已获授权修改的应用；重签名会改变签名，含校验的 App 可能无法运行。", null, j4, null, TextUnitKt.getSp(11), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer5, 24966, 0, 262122);
            composerStartRestartGroup = composer5;
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(24.0f)), composerStartRestartGroup, 6);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            composerStartRestartGroup.endNode();
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            if (Screen$lambda$49(mutableState34)) {
                composerStartRestartGroup.startReplaceGroup(-2024552563);
                ComposerKt.sourceInformation(composerStartRestartGroup, "557@23555L20,557@23535L41");
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 211787440, "CC(remember):MainActivity.kt#9igjgp");
                Object objRememberedValue27 = composerStartRestartGroup.rememberedValue();
                if (objRememberedValue27 == Composer.INSTANCE.getEmpty()) {
                    objRememberedValue27 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda16
                        @Override // kotlin.jvm.functions.Function0
                        public final Object invoke() {
                            return MainActivityKt.Screen$lambda$60$1$0(mutableState34);
                        }
                    };
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue27);
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                HelpSheet((Function0) objRememberedValue27, composerStartRestartGroup, 6);
                composerStartRestartGroup.endReplaceGroup();
            } else {
                composerStartRestartGroup.startReplaceGroup(-2024497786);
                composerStartRestartGroup.endReplaceGroup();
            }
            if (Screen$lambda$46(mutableState33)) {
                composerStartRestartGroup.startReplaceGroup(-2024450666);
                ComposerKt.sourceInformation(composerStartRestartGroup, "580@24325L32,581@24381L22,568@23869L545");
                int iScreen$lambda$34 = Screen$lambda$34(mutableState2);
                if (iScreen$lambda$34 != 1) {
                    c = 2;
                    if (iScreen$lambda$34 == 2) {
                        context4 = context8;
                        bArrAssetBytes = assetBytes(context4, "ball_green.png");
                    } else if (iScreen$lambda$34 != 3) {
                        bArrAssetBytes = iScreen$lambda$34 != 4 ? bArr : Screen$lambda$37(mutableState);
                        context4 = context8;
                    } else {
                        context4 = context8;
                        bArrAssetBytes = assetBytes(context4, "ball_pink.png");
                    }
                } else {
                    context4 = context8;
                    c = 2;
                    bArrAssetBytes = assetBytes(context4, "ball_blue.png");
                }
                ImageBitmap imageBitmapBytesBitmap = bytesBitmap(bArrAssetBytes);
                ImageBitmap imageBitmapBytesBitmap2 = bytesBitmap(Screen$lambda$43(mutableState32));
                ImageBitmap[] imageBitmapArr = new ImageBitmap[4];
                imageBitmapArr[0] = assetBitmap(context4, "icon_mem.png");
                imageBitmapArr[1] = assetBitmap(context4, "icon_img.png");
                imageBitmapArr[c] = assetBitmap(context4, "icon_file.png");
                imageBitmapArr[3] = assetBitmap(context4, "icon_net.png");
                List listListOf = CollectionsKt.listOf((Object[]) imageBitmapArr);
                boolean zScreen$lambda$52 = Screen$lambda$52(mutableState35);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 211812092, "CC(remember):MainActivity.kt#9igjgp");
                Object objRememberedValue28 = composerStartRestartGroup.rememberedValue();
                if (objRememberedValue28 == Composer.INSTANCE.getEmpty()) {
                    objRememberedValue28 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda17
                        @Override // kotlin.jvm.functions.Function0
                        public final Object invoke() {
                            return MainActivityKt.Screen$lambda$60$2$0(mutableState35);
                        }
                    };
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue28);
                }
                Function0 function02 = (Function0) objRememberedValue28;
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 211813874, "CC(remember):MainActivity.kt#9igjgp");
                Object objRememberedValue29 = composerStartRestartGroup.rememberedValue();
                if (objRememberedValue29 == Composer.INSTANCE.getEmpty()) {
                    objRememberedValue29 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda18
                        @Override // kotlin.jvm.functions.Function0
                        public final Object invoke() {
                            return MainActivityKt.Screen$lambda$60$3$0(mutableState33);
                        }
                    };
                    composerStartRestartGroup.updateRememberedValue(objRememberedValue29);
                }
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                PreviewLayer(56, 100, imageBitmapBytesBitmap, imageBitmapBytesBitmap2, listListOf, zScreen$lambda$52, function02, (Function0) objRememberedValue29, composerStartRestartGroup, 14155830);
                composerStartRestartGroup.endReplaceGroup();
            } else {
                composerStartRestartGroup.startReplaceGroup(-2023666490);
                composerStartRestartGroup.endReplaceGroup();
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            composerStartRestartGroup.endNode();
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composerStartRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda19
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj2, Object obj3) {
                    return MainActivityKt.Screen$lambda$61(i, (Composer) obj2, ((Integer) obj3).intValue());
                }
            });
        }
    }

    private static final boolean Screen$lambda$1(MutableState<Boolean> mutableState) {
        return mutableState.getValue().booleanValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Screen$lambda$2(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    private static final String Screen$lambda$4(MutableState<String> mutableState) {
        return mutableState.getValue();
    }

    private static final File Screen$lambda$7(MutableState<File> mutableState) {
        return mutableState.getValue();
    }

    private static final String Screen$lambda$10(MutableState<String> mutableState) {
        return mutableState.getValue();
    }

    private static final Injector.Info Screen$lambda$13(MutableState<Injector.Info> mutableState) {
        return mutableState.getValue();
    }

    private static final File Screen$lambda$16(MutableState<File> mutableState) {
        return mutableState.getValue();
    }

    private static final String Screen$lambda$19(MutableState<String> mutableState) {
        return mutableState.getValue();
    }

    private static final String Screen$lambda$22(MutableState<String> mutableState) {
        return mutableState.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int Screen$lambda$25(MutableState<Integer> mutableState) {
        return mutableState.getValue().intValue();
    }

    private static final void Screen$lambda$26(MutableState<Integer> mutableState, int i) {
        mutableState.setValue(Integer.valueOf(i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int Screen$lambda$28(MutableState<Integer> mutableState) {
        return mutableState.getValue().intValue();
    }

    private static final void Screen$lambda$29(MutableState<Integer> mutableState, int i) {
        mutableState.setValue(Integer.valueOf(i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final boolean Screen$lambda$31(MutableState<Boolean> mutableState) {
        return mutableState.getValue().booleanValue();
    }

    private static final void Screen$lambda$32(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int Screen$lambda$34(MutableState<Integer> mutableState) {
        return mutableState.getValue().intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Screen$lambda$35(MutableState<Integer> mutableState, int i) {
        mutableState.setValue(Integer.valueOf(i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final byte[] Screen$lambda$37(MutableState<byte[]> mutableState) {
        return mutableState.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final int Screen$lambda$40(MutableState<Integer> mutableState) {
        return mutableState.getValue().intValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void Screen$lambda$41(MutableState<Integer> mutableState, int i) {
        mutableState.setValue(Integer.valueOf(i));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final byte[] Screen$lambda$43(MutableState<byte[]> mutableState) {
        return mutableState.getValue();
    }

    private static final boolean Screen$lambda$46(MutableState<Boolean> mutableState) {
        return mutableState.getValue().booleanValue();
    }

    private static final void Screen$lambda$47(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    private static final boolean Screen$lambda$49(MutableState<Boolean> mutableState) {
        return mutableState.getValue().booleanValue();
    }

    private static final void Screen$lambda$50(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    private static final boolean Screen$lambda$52(MutableState<Boolean> mutableState) {
        return mutableState.getValue().booleanValue();
    }

    private static final void Screen$lambda$53(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    private static final PreviewOverlay Screen$lambda$55(MutableState<PreviewOverlay> mutableState) {
        return mutableState.getValue();
    }

    private static final void Screen$analyze(CoroutineScope coroutineScope, Context context, MutableState<Boolean> mutableState, MutableState<String> mutableState2, MutableState<File> mutableState3, MutableState<Injector.Info> mutableState4, MutableState<String> mutableState5, MutableState<File> mutableState6, MutableState<String> mutableState7, Uri uri) {
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new MainActivityKt$Screen$analyze$1(context, uri, mutableState, mutableState2, mutableState3, mutableState4, mutableState5, mutableState6, mutableState7, null), 3, null);
    }

    private static final void Screen$generate(CoroutineScope coroutineScope, MutableState<File> mutableState, MutableState<Injector.Info> mutableState2, Context context, MutableState<Boolean> mutableState3, MutableState<String> mutableState4, MutableState<File> mutableState5, MutableState<String> mutableState6, MutableState<Integer> mutableState7, MutableState<byte[]> mutableState8, MutableState<Integer> mutableState9, MutableState<byte[]> mutableState10, MutableState<Integer> mutableState11, MutableState<Integer> mutableState12, MutableState<Boolean> mutableState13, MutableState<String> mutableState14) {
        Injector.Info infoScreen$lambda$13;
        File fileScreen$lambda$7 = Screen$lambda$7(mutableState);
        if (fileScreen$lambda$7 == null || (infoScreen$lambda$13 = Screen$lambda$13(mutableState2)) == null) {
            return;
        }
        BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new MainActivityKt$Screen$generate$1(context, infoScreen$lambda$13, mutableState3, mutableState4, mutableState5, mutableState6, mutableState7, mutableState8, mutableState9, mutableState10, mutableState11, mutableState12, mutableState13, fileScreen$lambda$7, mutableState14, null), 3, null);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$57$0(CoroutineScope coroutineScope, Context context, MutableState mutableState, MutableState mutableState2, MutableState mutableState3, Uri uri) {
        if (uri != null) {
            BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new MainActivityKt$Screen$ballPick$1$1$1(context, uri, mutableState, mutableState2, mutableState3, null), 3, null);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$58$0(CoroutineScope coroutineScope, Context context, MutableState mutableState, MutableState mutableState2, MutableState mutableState3, Uri uri) {
        if (uri != null) {
            BuildersKt__Builders_commonKt.launch$default(coroutineScope, null, null, new MainActivityKt$Screen$bgPick$1$1$1(context, uri, mutableState, mutableState2, mutableState3, null), 3, null);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$59$0(CoroutineScope coroutineScope, Context context, MutableState mutableState, MutableState mutableState2, MutableState mutableState3, MutableState mutableState4, MutableState mutableState5, MutableState mutableState6, MutableState mutableState7, Uri uri) {
        if (uri != null) {
            Screen$analyze(coroutineScope, context, mutableState, mutableState2, mutableState3, mutableState4, mutableState5, mutableState6, mutableState7, uri);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$0$0$0(MutableState mutableState) {
        Screen$lambda$50(mutableState, true);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$1(final ManagedActivityResultLauncher managedActivityResultLauncher, MutableState mutableState, final MutableState mutableState2, ColumnScope CardBox, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(CardBox, "$this$CardBox");
        ComposerKt.sourceInformation(composer, "C327@12870L90,328@12973L30,334@13358L37,330@13050L116,335@13411L103,329@13016L498:MainActivity.kt#hkj0so");
        if (!composer.shouldExecute((i & 17) != 16, i & 1)) {
            composer.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1064605618, i, -1, "com.bo.injector.Screen.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:327)");
            }
            TextKt.m2549TextNvy7gAk("1 · 选择目标 APK", null, TextMain, null, TextUnitKt.getSp(15), null, FontWeight.INSTANCE.getSemiBold(), null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 1597830, 0, 262058);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(10.0f)), composer, 6);
            boolean z = !Screen$lambda$1(mutableState);
            Modifier modifierM758height3ABfNKs = SizeKt.m758height3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.INSTANCE, 0.0f, 1, null), Dp.m7004constructorimpl(48.0f));
            RoundedCornerShape roundedCornerShapeM1018RoundedCornerShape0680j_4 = RoundedCornerShapeKt.m1018RoundedCornerShape0680j_4(Dp.m7004constructorimpl(12.0f));
            ButtonColors buttonColorsM1600buttonColorsro_MJ88 = ButtonDefaults.INSTANCE.m1600buttonColorsro_MJ88(Accent, 0L, 0L, 0L, composer, 24582, 14);
            ComposerKt.sourceInformationMarkerStart(composer, 883788774, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChangedInstance = composer.changedInstance(managedActivityResultLauncher);
            Object objRememberedValue = composer.rememberedValue();
            if (zChangedInstance || objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda35
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$1$0$0(managedActivityResultLauncher);
                    }
                };
                composer.updateRememberedValue(objRememberedValue);
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            ButtonKt.Button((Function0) objRememberedValue, modifierM758height3ABfNKs, z, roundedCornerShapeM1018RoundedCornerShape0680j_4, buttonColorsM1600buttonColorsro_MJ88, null, null, null, null, ComposableLambdaKt.rememberComposableLambda(2112971202, true, new Function3() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda36
                @Override // kotlin.jvm.functions.Function3
                public final Object invoke(Object obj, Object obj2, Object obj3) {
                    return MainActivityKt.Screen$lambda$60$0$1$1(mutableState2, (RowScope) obj, (Composer) obj2, ((Integer) obj3).intValue());
                }
            }, composer, 54), composer, 805306416, 480);
            if (Screen$lambda$10(mutableState2) != null) {
                composer.startReplaceGroup(1628145801);
                ComposerKt.sourceInformation(composer, "339@13569L29,340@13615L57");
                SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(8.0f)), composer, 6);
                String strScreen$lambda$10 = Screen$lambda$10(mutableState2);
                if (strScreen$lambda$10 == null) {
                    strScreen$lambda$10 = "";
                }
                TextKt.m2549TextNvy7gAk(strScreen$lambda$10, null, TextDim, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24960, 0, 262122);
                composer.endReplaceGroup();
            } else {
                composer.startReplaceGroup(1628275536);
                composer.endReplaceGroup();
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$1$0$0(ManagedActivityResultLauncher managedActivityResultLauncher) {
        managedActivityResultLauncher.launch(new String[]{"application/vnd.android.package-archive", "application/octet-stream", "application/zip"});
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$1$1(MutableState mutableState, RowScope Button, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(Button, "$this$Button");
        ComposerKt.sourceInformation(composer, "C336@13429L71:MainActivity.kt#hkj0so");
        if (!composer.shouldExecute((i & 17) != 16, i & 1)) {
            composer.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(2112971202, i, -1, "com.bo.injector.Screen.<anonymous>.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:336)");
            }
            TextKt.m2549TextNvy7gAk(Screen$lambda$10(mutableState) == null ? "选择 APK 文件" : "重新选择", null, 0L, null, TextUnitKt.getSp(15), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24576, 0, 262126);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$2(Injector.Info info, ColumnScope CardBox, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(CardBox, "$this$CardBox");
        ComposerKt.sourceInformation(composer, "C348@13834L86,349@13937L30,350@13984L27,351@14028L66,352@14111L38,353@14166L39,354@14222L28,355@14267L51,356@14335L172:MainActivity.kt#hkj0so");
        if (!composer.shouldExecute((i & 17) != 16, i & 1)) {
            composer.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1864942541, i, -1, "com.bo.injector.Screen.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:348)");
            }
            TextKt.m2549TextNvy7gAk("2 · 目标信息", null, TextMain, null, TextUnitKt.getSp(15), null, FontWeight.INSTANCE.getSemiBold(), null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 1597830, 0, 262058);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(10.0f)), composer, 6);
            String str = info.pkg;
            m7442MetaRowFNF3uiM("包名", str == null ? "?" : str, 0L, composer, 6, 4);
            String str2 = info.versionName;
            if (str2 == null) {
                str2 = "?";
            }
            Object obj = info.versionCode;
            if (obj == null) {
                obj = "?";
            }
            m7442MetaRowFNF3uiM("版本", str2 + " (" + obj + ")", 0L, composer, 6, 4);
            m7442MetaRowFNF3uiM("minSdk", String.valueOf(info.minSdk), 0L, composer, 6, 4);
            m7442MetaRowFNF3uiM("dex 数", String.valueOf(info.dexCount), 0L, composer, 6, 4);
            String str3 = info.abi;
            m7442MetaRowFNF3uiM("ABI", str3 == null ? "?" : str3, 0L, composer, 6, 4);
            String str4 = String.format("%.1f MB", Arrays.copyOf(new Object[]{Double.valueOf(info.size / 1048576.0d)}, 1));
            Intrinsics.checkNotNullExpressionValue(str4, "format(...)");
            m7442MetaRowFNF3uiM("体积", str4, 0L, composer, 6, 4);
            m7442MetaRowFNF3uiM("悬浮窗权限", info.hasOverlay ? "已声明，跳过" : "未声明，将添加", info.hasOverlay ? TextDim : Ok, composer, 6, 0);
            if (info.packer != null) {
                composer.startReplaceGroup(-1192970833);
                ComposerKt.sourceInformation(composer, "362@14568L29,363@14618L140");
                SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(6.0f)), composer, 6);
                TextKt.m2549TextNvy7gAk("⚠ 疑似加固/壳：" + info.packer + "，注入后可能闪退", null, Danger, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24960, 0, 262122);
                composer.endReplaceGroup();
            } else {
                composer.startReplaceGroup(-1192749803);
                composer.endReplaceGroup();
            }
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$3(final MutableState mutableState, final MutableState mutableState2, final ManagedActivityResultLauncher managedActivityResultLauncher, MutableState mutableState3, MutableState mutableState4, final ManagedActivityResultLauncher managedActivityResultLauncher2, MutableState mutableState5, MutableState mutableState6, final MutableState mutableState7, ColumnScope CardBox, Composer composer, int i) {
        final MutableState mutableState8;
        final MutableState mutableState9;
        final MutableState mutableState10;
        final MutableState mutableState11;
        Intrinsics.checkNotNullParameter(CardBox, "$this$CardBox");
        ComposerKt.sourceInformation(composer, "C372@14873L87,373@14977L30,374@15024L400,382@15441L30,383@15488L360,390@15865L29,391@15911L183,396@16111L30,397@16158L48,398@16223L29,402@16396L21,399@16269L865,415@17151L235,421@17403L30,422@17450L396,429@17863L201,434@18081L30,435@18128L324,442@18469L198:MainActivity.kt#hkj0so");
        if (composer.shouldExecute((i & 17) != 16, i & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(297617924, i, -1, "com.bo.injector.Screen.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:372)");
            }
            TextKt.m2549TextNvy7gAk("3 · 悬浮窗外观", null, TextMain, null, TextUnitKt.getSp(15), null, FontWeight.INSTANCE.getSemiBold(), null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 1597830, 0, 262058);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(10.0f)), composer, 6);
            Alignment.Vertical centerVertically = Alignment.INSTANCE.getCenterVertically();
            ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Modifier.Companion companion = Modifier.INSTANCE;
            MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically, composer, 48);
            ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
            CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, companion);
            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composer.startReusableNode();
            if (composer.getInserting()) {
                composer.createNode(constructor);
            } else {
                composer.useNode();
            }
            Composer composerM3857constructorimpl = Updater.m3857constructorimpl(composer);
            Updater.m3864setimpl(composerM3857constructorimpl, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composerM3857constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composerM3857constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.m3864setimpl(composerM3857constructorimpl, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScopeInstance rowScopeInstance = RowScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composer, -1590579345, "C375@15098L48,376@15167L29:MainActivity.kt#hkj0so");
            TextKt.m2549TextNvy7gAk("悬浮球颜色", null, TextDim, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24966, 0, 262122);
            Composer composer2 = composer;
            SpacerKt.Spacer(SizeKt.m777width3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(12.0f)), composer2, 6);
            composer2.startReplaceGroup(-882589067);
            ComposerKt.sourceInformation(composer2, "*378@15312L18,378@15276L54,379@15355L29");
            final int i2 = 0;
            for (Object obj : presets) {
                int i3 = i2 + 1;
                if (i2 < 0) {
                    CollectionsKt.throwIndexOverflow();
                }
                long jM4429unboximpl = ((Color) ((Pair) obj).getSecond()).m4429unboximpl();
                boolean z = i2 == Screen$lambda$25(mutableState);
                ComposerKt.sourceInformationMarkerStart(composer2, -680581035, "CC(remember):MainActivity.kt#9igjgp");
                boolean zChanged = composer2.changed(i2);
                Object objRememberedValue = composer2.rememberedValue();
                if (zChanged || objRememberedValue == Composer.INSTANCE.getEmpty()) {
                    objRememberedValue = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda2
                        @Override // kotlin.jvm.functions.Function0
                        public final Object invoke() {
                            return MainActivityKt.Screen$lambda$60$0$3$0$0$0$0(i2, mutableState);
                        }
                    };
                    composer2.updateRememberedValue(objRememberedValue);
                }
                ComposerKt.sourceInformationMarkerEnd(composer2);
                Composer composer3 = composer2;
                m7441ColorDot3JVO9M(jM4429unboximpl, z, (Function0) objRememberedValue, composer3, 0);
                composer2 = composer3;
                SpacerKt.Spacer(SizeKt.m777width3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(10.0f)), composer2, 6);
                i2 = i3;
            }
            composer2.endReplaceGroup();
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(12.0f)), composer2, 6);
            Alignment.Vertical centerVertically2 = Alignment.INSTANCE.getCenterVertically();
            ComposerKt.sourceInformationMarkerStart(composer2, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Modifier.Companion companion2 = Modifier.INSTANCE;
            MeasurePolicy measurePolicyRowMeasurePolicy2 = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically2, composer2, 48);
            ComposerKt.sourceInformationMarkerStart(composer2, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composer2, 0);
            CompositionLocalMap currentCompositionLocalMap2 = composer2.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composer2, companion2);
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
            Composer composerM3857constructorimpl2 = Updater.m3857constructorimpl(composer2);
            Updater.m3864setimpl(composerM3857constructorimpl2, measurePolicyRowMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl2, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl2.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                composerM3857constructorimpl2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                composerM3857constructorimpl2.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
            }
            Updater.m3864setimpl(composerM3857constructorimpl2, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composer2, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScopeInstance rowScopeInstance2 = RowScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composer2, -139830002, "C384@15562L47,385@15630L29,386@15708L12,386@15680L40,387@15741L28,388@15818L12,388@15790L40:MainActivity.kt#hkj0so");
            long j = TextDim;
            TextKt.m2549TextNvy7gAk("显示范围", null, j, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24966, 0, 262122);
            SpacerKt.Spacer(SizeKt.m777width3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(12.0f)), composer, 6);
            boolean z2 = Screen$lambda$28(mutableState2) == 0;
            ComposerKt.sourceInformationMarkerStart(composer, -1805621547, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue2 = composer.rememberedValue();
            if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue2 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda4
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$3$1$0$0(mutableState2);
                    }
                };
                composer.updateRememberedValue(objRememberedValue2);
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            ModeChip("系统悬浮", z2, (Function0) objRememberedValue2, composer, 390);
            SpacerKt.Spacer(SizeKt.m777width3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(8.0f)), composer, 6);
            boolean z3 = Screen$lambda$28(mutableState2) == 1;
            ComposerKt.sourceInformationMarkerStart(composer, -1805618027, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue3 = composer.rememberedValue();
            if (objRememberedValue3 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue3 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda5
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$3$1$1$0(mutableState2);
                    }
                };
                composer.updateRememberedValue(objRememberedValue3);
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            ModeChip("仅应用内", z3, (Function0) objRememberedValue3, composer, 390);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            composer.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(6.0f)), composer, 6);
            TextKt.m2549TextNvy7gAk(Screen$lambda$28(mutableState2) == 0 ? "一直显示在桌面和其他应用之上" : "只在目标应用前台时显示，切到桌面/其他应用自动隐藏", null, j, null, TextUnitKt.getSp(11), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24960, 0, 262122);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(10.0f)), composer, 6);
            TextKt.m2549TextNvy7gAk("悬浮球图标", null, j, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24966, 0, 262122);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(6.0f)), composer, 6);
            Modifier modifierHorizontalScroll$default = ScrollKt.horizontalScroll$default(SizeKt.fillMaxWidth$default(Modifier.INSTANCE, 0.0f, 1, null), ScrollKt.rememberScrollState(0, composer, 0, 1), false, null, false, 14, null);
            Alignment.Vertical centerVertically3 = Alignment.INSTANCE.getCenterVertically();
            ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            MeasurePolicy measurePolicyRowMeasurePolicy3 = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically3, composer, 48);
            ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash3 = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
            CompositionLocalMap currentCompositionLocalMap3 = composer.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier3 = ComposedModifierKt.materializeModifier(composer, modifierHorizontalScroll$default);
            Function0<ComposeUiNode> constructor3 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composer.startReusableNode();
            if (composer.getInserting()) {
                composer.createNode(constructor3);
            } else {
                composer.useNode();
            }
            Composer composerM3857constructorimpl3 = Updater.m3857constructorimpl(composer);
            Updater.m3864setimpl(composerM3857constructorimpl3, measurePolicyRowMeasurePolicy3, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl3, currentCompositionLocalMap3, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash3 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl3.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash3))) {
                composerM3857constructorimpl3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash3));
                composerM3857constructorimpl3.apply(Integer.valueOf(currentCompositeKeyHash3), setCompositeKeyHash3);
            }
            Updater.m3864setimpl(composerM3857constructorimpl3, modifierMaterializeModifier3, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScopeInstance rowScopeInstance3 = RowScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composer, 1675667407, "C405@16557L34,405@16528L63,406@16612L28,407@16689L34,407@16661L62,408@16744L28,409@16821L34,409@16793L62,410@16876L28,411@16953L34,411@16925L62,412@17008L28,413@17086L30,413@17057L59:MainActivity.kt#hkj0so");
            boolean z4 = Screen$lambda$34(mutableState3) == 0;
            ComposerKt.sourceInformationMarkerStart(composer, 885338154, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue4 = composer.rememberedValue();
            if (objRememberedValue4 == Composer.INSTANCE.getEmpty()) {
                mutableState8 = mutableState3;
                mutableState9 = mutableState4;
                objRememberedValue4 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda6
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$3$2$0$0(mutableState8, mutableState9);
                    }
                };
                composer.updateRememberedValue(objRememberedValue4);
            } else {
                mutableState8 = mutableState3;
                mutableState9 = mutableState4;
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            ModeChip("默认", z4, (Function0) objRememberedValue4, composer, 390);
            SpacerKt.Spacer(SizeKt.m777width3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(8.0f)), composer, 6);
            boolean z5 = Screen$lambda$34(mutableState8) == 1;
            ComposerKt.sourceInformationMarkerStart(composer, 885342378, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue5 = composer.rememberedValue();
            if (objRememberedValue5 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue5 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda7
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$3$2$1$0(mutableState8, mutableState9);
                    }
                };
                composer.updateRememberedValue(objRememberedValue5);
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            ModeChip("蓝", z5, (Function0) objRememberedValue5, composer, 390);
            SpacerKt.Spacer(SizeKt.m777width3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(8.0f)), composer, 6);
            boolean z6 = Screen$lambda$34(mutableState8) == 2;
            ComposerKt.sourceInformationMarkerStart(composer, 885346602, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue6 = composer.rememberedValue();
            if (objRememberedValue6 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue6 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda8
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$3$2$2$0(mutableState8, mutableState9);
                    }
                };
                composer.updateRememberedValue(objRememberedValue6);
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            ModeChip("绿", z6, (Function0) objRememberedValue6, composer, 390);
            SpacerKt.Spacer(SizeKt.m777width3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(8.0f)), composer, 6);
            boolean z7 = Screen$lambda$34(mutableState8) == 3;
            ComposerKt.sourceInformationMarkerStart(composer, 885350826, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue7 = composer.rememberedValue();
            if (objRememberedValue7 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue7 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda9
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$3$2$3$0(mutableState8, mutableState9);
                    }
                };
                composer.updateRememberedValue(objRememberedValue7);
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            ModeChip("粉", z7, (Function0) objRememberedValue7, composer, 390);
            SpacerKt.Spacer(SizeKt.m777width3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(8.0f)), composer, 6);
            boolean z8 = Screen$lambda$34(mutableState8) == 4;
            ComposerKt.sourceInformationMarkerStart(composer, 885355078, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChangedInstance = composer.changedInstance(managedActivityResultLauncher);
            Object objRememberedValue8 = composer.rememberedValue();
            if (zChangedInstance || objRememberedValue8 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue8 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda10
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$3$2$4$0(managedActivityResultLauncher);
                    }
                };
                composer.updateRememberedValue(objRememberedValue8);
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            ModeChip("选图", z8, (Function0) objRememberedValue8, composer, 6);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            composer.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            TextKt.m2549TextNvy7gAk(Screen$lambda$34(mutableState8) == 0 ? "不选就用默认的（代码画的渐变球）" : Screen$lambda$34(mutableState8) == 4 ? "使用你选的图片（建议正方形 PNG）" : "使用内置预设图标", null, j, null, TextUnitKt.getSp(11), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24960, 0, 262122);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(10.0f)), composer, 6);
            Alignment.Vertical centerVertically4 = Alignment.INSTANCE.getCenterVertically();
            ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Modifier.Companion companion3 = Modifier.INSTANCE;
            MeasurePolicy measurePolicyRowMeasurePolicy4 = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically4, composer, 48);
            ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash4 = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
            CompositionLocalMap currentCompositionLocalMap4 = composer.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier4 = ComposedModifierKt.materializeModifier(composer, companion3);
            Function0<ComposeUiNode> constructor4 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composer.startReusableNode();
            if (composer.getInserting()) {
                composer.createNode(constructor4);
            } else {
                composer.useNode();
            }
            Composer composerM3857constructorimpl4 = Updater.m3857constructorimpl(composer);
            Updater.m3864setimpl(composerM3857constructorimpl4, measurePolicyRowMeasurePolicy4, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl4, currentCompositionLocalMap4, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash4 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl4.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash4))) {
                composerM3857constructorimpl4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash4));
                composerM3857constructorimpl4.apply(Integer.valueOf(currentCompositeKeyHash4), setCompositeKeyHash4);
            }
            Updater.m3864setimpl(composerM3857constructorimpl4, modifierMaterializeModifier4, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScopeInstance rowScopeInstance4 = RowScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composer, -803821204, "C423@17524L49,424@17594L29,425@17673L30,425@17644L59,426@17724L28,427@17800L28,427@17773L55:MainActivity.kt#hkj0so");
            TextKt.m2549TextNvy7gAk("悬浮窗背景图", null, j, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24966, 0, 262122);
            SpacerKt.Spacer(SizeKt.m777width3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(10.0f)), composer, 6);
            boolean z9 = Screen$lambda$40(mutableState5) == 0;
            ComposerKt.sourceInformationMarkerStart(composer, -718661883, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue9 = composer.rememberedValue();
            if (objRememberedValue9 == Composer.INSTANCE.getEmpty()) {
                mutableState10 = mutableState5;
                mutableState11 = mutableState6;
                objRememberedValue9 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda12
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$3$3$0$0(mutableState10, mutableState11);
                    }
                };
                composer.updateRememberedValue(objRememberedValue9);
            } else {
                mutableState10 = mutableState5;
                mutableState11 = mutableState6;
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            ModeChip("默认纯色", z9, (Function0) objRememberedValue9, composer, 390);
            SpacerKt.Spacer(SizeKt.m777width3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(8.0f)), composer, 6);
            boolean z10 = Screen$lambda$40(mutableState10) == 1;
            ComposerKt.sourceInformationMarkerStart(composer, -718657821, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChangedInstance2 = composer.changedInstance(managedActivityResultLauncher2);
            Object objRememberedValue10 = composer.rememberedValue();
            if (zChangedInstance2 || objRememberedValue10 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue10 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda13
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$3$3$1$0(managedActivityResultLauncher2);
                    }
                };
                composer.updateRememberedValue(objRememberedValue10);
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            ModeChip("选图", z10, (Function0) objRememberedValue10, composer, 6);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            composer.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            TextKt.m2549TextNvy7gAk((Screen$lambda$40(mutableState10) != 1 || Screen$lambda$43(mutableState11) == null) ? "不选就用纯色背景" : "所有悬浮窗都会用这张图（居中裁剪 + 半透明 + 圆角）", null, j, null, TextUnitKt.getSp(11), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24960, 0, 262122);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(10.0f)), composer, 6);
            Alignment.Vertical centerVertically5 = Alignment.INSTANCE.getCenterVertically();
            ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Modifier.Companion companion4 = Modifier.INSTANCE;
            MeasurePolicy measurePolicyRowMeasurePolicy5 = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically5, composer, 48);
            ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash5 = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
            CompositionLocalMap currentCompositionLocalMap5 = composer.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier5 = ComposedModifierKt.materializeModifier(composer, companion4);
            Function0<ComposeUiNode> constructor5 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composer.startReusableNode();
            if (composer.getInserting()) {
                composer.createNode(constructor5);
            } else {
                composer.useNode();
            }
            Composer composerM3857constructorimpl5 = Updater.m3857constructorimpl(composer);
            Updater.m3864setimpl(composerM3857constructorimpl5, measurePolicyRowMeasurePolicy5, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl5, currentCompositionLocalMap5, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash5 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl5.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl5.rememberedValue(), Integer.valueOf(currentCompositeKeyHash5))) {
                composerM3857constructorimpl5.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash5));
                composerM3857constructorimpl5.apply(Integer.valueOf(currentCompositeKeyHash5), setCompositeKeyHash5);
            }
            Updater.m3864setimpl(composerM3857constructorimpl5, modifierMaterializeModifier5, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScopeInstance rowScopeInstance5 = RowScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composer, 1011664053, "C438@18324L16,436@18229L134,440@18384L50:MainActivity.kt#hkj0so");
            boolean zScreen$lambda$31 = Screen$lambda$31(mutableState7);
            ComposerKt.sourceInformationMarkerStart(composer, 1972300662, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue11 = composer.rememberedValue();
            if (objRememberedValue11 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue11 = new Function1() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda3
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj2) {
                        return MainActivityKt.Screen$lambda$60$0$3$4$0$0(mutableState7, ((Boolean) obj2).booleanValue());
                    }
                };
                composer.updateRememberedValue(objRememberedValue11);
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            CheckboxKt.Checkbox(zScreen$lambda$31, (Function1) objRememberedValue11, null, false, null, null, composer, 48, 60);
            TextKt.m2549TextNvy7gAk("注入网络监听", null, TextMain, null, TextUnitKt.getSp(13), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24966, 0, 262122);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            composer.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            TextKt.m2549TextNvy7gAk(Screen$lambda$31(mutableState7) ? "会改写目标 dex（钩 OkHttp），有完整性校验的包可能因此闪退" : "关闭：不改 dex，最稳；需要抓请求时再打开", null, j, null, TextUnitKt.getSp(11), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24960, 0, 262122);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composer.skipToGroupEnd();
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$3$0$0$0$0(int i, MutableState mutableState) {
        Screen$lambda$26(mutableState, i);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$3$1$0$0(MutableState mutableState) {
        Screen$lambda$29(mutableState, 0);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$3$1$1$0(MutableState mutableState) {
        Screen$lambda$29(mutableState, 1);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$3$2$0$0(MutableState mutableState, MutableState mutableState2) {
        Screen$lambda$35(mutableState, 0);
        mutableState2.setValue(null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$3$2$1$0(MutableState mutableState, MutableState mutableState2) {
        Screen$lambda$35(mutableState, 1);
        mutableState2.setValue(null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$3$2$2$0(MutableState mutableState, MutableState mutableState2) {
        Screen$lambda$35(mutableState, 2);
        mutableState2.setValue(null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$3$2$3$0(MutableState mutableState, MutableState mutableState2) {
        Screen$lambda$35(mutableState, 3);
        mutableState2.setValue(null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$3$2$4$0(ManagedActivityResultLauncher managedActivityResultLauncher) {
        managedActivityResultLauncher.launch("image/*");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$3$3$0$0(MutableState mutableState, MutableState mutableState2) {
        Screen$lambda$41(mutableState, 0);
        mutableState2.setValue(null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$3$3$1$0(ManagedActivityResultLauncher managedActivityResultLauncher) {
        managedActivityResultLauncher.launch("image/*");
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$3$4$0$0(MutableState mutableState, boolean z) {
        Screen$lambda$32(mutableState, z);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$4$0(Context context, MutableState mutableState, MutableState mutableState2, MutableState mutableState3, MutableState mutableState4, MutableState mutableState5) {
        PreviewOverlay previewOverlayScreen$lambda$55 = Screen$lambda$55(mutableState);
        if (previewOverlayScreen$lambda$55 != null) {
            previewOverlayScreen$lambda$55.hide();
        }
        if (!Settings.canDrawOverlays(context)) {
            try {
                context.startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + context.getPackageName())).addFlags(268435456));
            } catch (Throwable unused) {
            }
            mutableState2.setValue("先给「梁文博免root注入」开启「显示在其他应用上层」，再点一次预览");
        } else {
            byte[] bArrAssetBytes = null;
            mutableState2.setValue(null);
            int iScreen$lambda$34 = Screen$lambda$34(mutableState3);
            if (iScreen$lambda$34 == 1) {
                bArrAssetBytes = assetBytes(context, "ball_blue.png");
            } else if (iScreen$lambda$34 == 2) {
                bArrAssetBytes = assetBytes(context, "ball_green.png");
            } else if (iScreen$lambda$34 == 3) {
                bArrAssetBytes = assetBytes(context, "ball_pink.png");
            } else if (iScreen$lambda$34 == 4) {
                bArrAssetBytes = Screen$lambda$37(mutableState4);
            }
            PreviewOverlay previewOverlay = new PreviewOverlay(context, bArrAssetBytes, Screen$lambda$43(mutableState5), 56, 100);
            previewOverlay.show();
            mutableState.setValue(previewOverlay);
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$5$0(CoroutineScope coroutineScope, MutableState mutableState, MutableState mutableState2, Context context, MutableState mutableState3, MutableState mutableState4, MutableState mutableState5, MutableState mutableState6, MutableState mutableState7, MutableState mutableState8, MutableState mutableState9, MutableState mutableState10, MutableState mutableState11, MutableState mutableState12, MutableState mutableState13, MutableState mutableState14) {
        Screen$generate(coroutineScope, mutableState, mutableState2, context, mutableState3, mutableState4, mutableState5, mutableState6, mutableState7, mutableState8, mutableState9, mutableState10, mutableState11, mutableState12, mutableState13, mutableState14);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$6(MutableState mutableState, RowScope Button, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(Button, "$this$Button");
        ComposerKt.sourceInformation(composer, "C488@20606L87:MainActivity.kt#hkj0so");
        if (!composer.shouldExecute((i & 17) != 16, i & 1)) {
            composer.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-2112596460, i, -1, "com.bo.injector.Screen.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:488)");
            }
            TextKt.m2549TextNvy7gAk(Screen$lambda$1(mutableState) ? "处理中…" : "注入并签名", null, 0L, null, TextUnitKt.getSp(16), null, FontWeight.INSTANCE.getSemiBold(), null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 1597440, 0, 262062);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$8(final File file, final Context context, MutableState mutableState, final MutableState mutableState2, ColumnScope CardBox, Composer composer, int i) {
        Intrinsics.checkNotNullParameter(CardBox, "$this$CardBox");
        ComposerKt.sourceInformation(composer, "C509@21403L84,510@21504L29,511@21550L151,519@21903L29,520@21949L62,521@22028L30,523@22113L22,526@22306L37,522@22075L305,528@22397L29,529@22443L544,539@23004L29,540@23050L138:MainActivity.kt#hkj0so");
        if (!composer.shouldExecute((i & 17) != 16, i & 1)) {
            composer.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1041927301, i, -1, "com.bo.injector.Screen.<anonymous>.<anonymous>.<anonymous> (MainActivity.kt:509)");
            }
            TextKt.m2549TextNvy7gAk("4 · 完成", null, TextMain, null, TextUnitKt.getSp(15), null, FontWeight.INSTANCE.getSemiBold(), null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 1597830, 0, 262058);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(6.0f)), composer, 6);
            String str = String.format(file.getName() + " · %.1f MB", Arrays.copyOf(new Object[]{Double.valueOf(file.length() / 1048576.0d)}, 1));
            Intrinsics.checkNotNullExpressionValue(str, "format(...)");
            long j = TextDim;
            TextKt.m2549TextNvy7gAk(str, null, j, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24960, 0, 262122);
            Composer composer2 = composer;
            if (Screen$lambda$19(mutableState) != null) {
                composer2.startReplaceGroup(327933548);
                ComposerKt.sourceInformation(composer2, "516@21763L29,517@21813L55");
                SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(4.0f)), composer2, 6);
                TextKt.m2549TextNvy7gAk("已保存到 " + Screen$lambda$19(mutableState), null, Ok, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24960, 0, 262122);
                composer2 = composer;
                composer2.endReplaceGroup();
            } else {
                composer2.startReplaceGroup(328072893);
                composer2.endReplaceGroup();
            }
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(4.0f)), composer2, 6);
            String lastHookInfo = Injector.lastHookInfo;
            Intrinsics.checkNotNullExpressionValue(lastHookInfo, "lastHookInfo");
            TextKt.m2549TextNvy7gAk(lastHookInfo, null, j, null, TextUnitKt.getSp(11), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24960, 0, 262122);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(12.0f)), composer, 6);
            ComposerKt.sourceInformationMarkerStart(composer, 564779611, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChangedInstance = composer.changedInstance(context) | composer.changedInstance(file);
            Object objRememberedValue = composer.rememberedValue();
            if (zChangedInstance || objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda31
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$8$0$0(context, file);
                    }
                };
                composer.updateRememberedValue(objRememberedValue);
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            ButtonKt.Button((Function0) objRememberedValue, SizeKt.m758height3ABfNKs(SizeKt.fillMaxWidth$default(Modifier.INSTANCE, 0.0f, 1, null), Dp.m7004constructorimpl(46.0f)), false, RoundedCornerShapeKt.m1018RoundedCornerShape0680j_4(Dp.m7004constructorimpl(12.0f)), ButtonDefaults.INSTANCE.m1600buttonColorsro_MJ88(Accent, 0L, 0L, 0L, composer, 24582, 14), null, null, null, null, ComposableSingletons$MainActivityKt.INSTANCE.m7428getLambda$303513963$app(), composer, 805306416, 484);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(8.0f)), composer, 6);
            Arrangement.HorizontalOrVertical horizontalOrVerticalM606spacedBy0680j_4 = Arrangement.INSTANCE.m606spacedBy0680j_4(Dp.m7004constructorimpl(8.0f));
            ComposerKt.sourceInformationMarkerStart(composer, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Modifier.Companion companion = Modifier.INSTANCE;
            MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontalOrVerticalM606spacedBy0680j_4, Alignment.INSTANCE.getTop(), composer, 6);
            ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
            CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, companion);
            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composer.startReusableNode();
            if (composer.getInserting()) {
                composer.createNode(constructor);
            } else {
                composer.useNode();
            }
            Composer composerM3857constructorimpl = Updater.m3857constructorimpl(composer);
            Updater.m3864setimpl(composerM3857constructorimpl, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composerM3857constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composerM3857constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.m3864setimpl(composerM3857constructorimpl, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composer, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScopeInstance rowScopeInstance = RowScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composer, 1508893250, "C531@22567L39,530@22521L219,535@22807L29,534@22761L208:MainActivity.kt#hkj0so");
            ComposerKt.sourceInformationMarkerStart(composer, 1434148360, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChangedInstance2 = composer.changedInstance(context);
            Object objRememberedValue2 = composer.rememberedValue();
            if (zChangedInstance2 || objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue2 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda32
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$8$1$0$0(context, mutableState2);
                    }
                };
                composer.updateRememberedValue(objRememberedValue2);
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            ButtonKt.TextButton((Function0) objRememberedValue2, RowScope.weight$default(rowScopeInstance, Modifier.INSTANCE, 1.0f, false, 2, null), false, null, null, null, null, null, null, ComposableSingletons$MainActivityKt.INSTANCE.m7426getLambda$1641707388$app(), composer, 805306368, 508);
            ComposerKt.sourceInformationMarkerStart(composer, 1434156030, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChangedInstance3 = composer.changedInstance(context);
            Object objRememberedValue3 = composer.rememberedValue();
            if (zChangedInstance3 || objRememberedValue3 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue3 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda34
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.Screen$lambda$60$0$8$1$1$0(context, mutableState2);
                    }
                };
                composer.updateRememberedValue(objRememberedValue3);
            }
            ComposerKt.sourceInformationMarkerEnd(composer);
            ButtonKt.TextButton((Function0) objRememberedValue3, RowScope.weight$default(rowScopeInstance, Modifier.INSTANCE, 1.0f, false, 2, null), false, null, null, null, null, null, null, ComposableSingletons$MainActivityKt.INSTANCE.getLambda$1771371501$app(), composer, 805306368, 508);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            composer.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(4.0f)), composer, 6);
            TextKt.m2549TextNvy7gAk("装好后请在系统中允许「显示在其他应用上层」，再打开目标应用即可看到悬浮球。", null, j, null, TextUnitKt.getSp(11), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer, 24966, 0, 262122);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$8$0$0(Context context, File file) {
        installApk(context, file);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$8$1$0$0(Context context, MutableState mutableState) {
        Injector.Info infoScreen$lambda$13 = Screen$lambda$13(mutableState);
        openOverlaySettings(context, infoScreen$lambda$13 != null ? infoScreen$lambda$13.pkg : null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$0$8$1$1$0(Context context, MutableState mutableState) {
        Injector.Info infoScreen$lambda$13 = Screen$lambda$13(mutableState);
        launchApp(context, infoScreen$lambda$13 != null ? infoScreen$lambda$13.pkg : null);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$1$0(MutableState mutableState) {
        Screen$lambda$50(mutableState, false);
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$2$0(MutableState mutableState) {
        Screen$lambda$53(mutableState, !Screen$lambda$52(mutableState));
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit Screen$lambda$60$3$0(MutableState mutableState) {
        Screen$lambda$47(mutableState, false);
        return Unit.INSTANCE;
    }

    private static final byte[] assetBytes(Context context, String str) {
        try {
            InputStream inputStreamOpen = context.getAssets().open(str);
            try {
                InputStream inputStream = inputStreamOpen;
                Intrinsics.checkNotNull(inputStream);
                byte[] bytes = ByteStreamsKt.readBytes(inputStream);
                CloseableKt.closeFinally(inputStreamOpen, null);
                return bytes;
            } finally {
            }
        } catch (Throwable unused) {
            return null;
        }
    }

    private static final ImageBitmap bytesBitmap(byte[] bArr) {
        if (bArr == null) {
            return null;
        }
        try {
            Bitmap bitmapDecodeByteArray = BitmapFactory.decodeByteArray(bArr, 0, bArr.length);
            if (bitmapDecodeByteArray != null) {
                return AndroidImageBitmap_androidKt.asImageBitmap(bitmapDecodeByteArray);
            }
        } catch (Throwable unused) {
        }
        return null;
    }

    private static final ImageBitmap assetBitmap(Context context, String str) {
        try {
            InputStream inputStreamOpen = context.getAssets().open(str);
            try {
                Bitmap bitmapDecodeStream = BitmapFactory.decodeStream(inputStreamOpen);
                ImageBitmap imageBitmapAsImageBitmap = bitmapDecodeStream != null ? AndroidImageBitmap_androidKt.asImageBitmap(bitmapDecodeStream) : null;
                CloseableKt.closeFinally(inputStreamOpen, null);
                return imageBitmapAsImageBitmap;
            } finally {
            }
        } catch (Throwable unused) {
            return null;
        }
    }

    private static final void PreviewLayer(final int i, final int i2, final ImageBitmap imageBitmap, final ImageBitmap imageBitmap2, final List<? extends ImageBitmap> list, final boolean z, Function0<Unit> function0, Function0<Unit> function02, Composer composer, final int i3) {
        Function0<Unit> function03;
        final Function0<Unit> function04;
        int i4;
        long jColor;
        long jColor2;
        long j;
        BoxScopeInstance boxScopeInstance;
        String str;
        String str2;
        MutableState mutableState;
        int i5;
        char c;
        String str3;
        int i6;
        String str4;
        BoxScopeInstance boxScopeInstance2;
        String str5;
        int i7;
        String str6;
        String str7;
        int i8;
        Composer composerStartRestartGroup = composer.startRestartGroup(-1550856151);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(PreviewLayer)N(sizeDp,alphaPct,ball,bg,icons,light,onToggleLight,onClose)623@25360L34,624@25410L46,629@25663L3971:MainActivity.kt#hkj0so");
        int i9 = (i3 & 6) == 0 ? (composerStartRestartGroup.changed(i) ? 4 : 2) | i3 : i3;
        if ((i3 & 48) == 0) {
            i9 |= composerStartRestartGroup.changed(i2) ? 32 : 16;
        }
        if ((i3 & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            i9 |= (i3 & 512) == 0 ? composerStartRestartGroup.changed(imageBitmap) : composerStartRestartGroup.changedInstance(imageBitmap) ? 256 : 128;
        }
        if ((i3 & 3072) == 0) {
            i9 |= (i3 & 4096) == 0 ? composerStartRestartGroup.changed(imageBitmap2) : composerStartRestartGroup.changedInstance(imageBitmap2) ? 2048 : 1024;
        }
        if ((i3 & 24576) == 0) {
            i9 |= (32768 & i3) == 0 ? composerStartRestartGroup.changed(list) : composerStartRestartGroup.changedInstance(list) ? 16384 : 8192;
        }
        if ((196608 & i3) == 0) {
            i9 |= composerStartRestartGroup.changed(z) ? 131072 : 65536;
        }
        if ((1572864 & i3) == 0) {
            i9 |= composerStartRestartGroup.changedInstance(function0) ? 1048576 : 524288;
        }
        if ((12582912 & i3) == 0) {
            i9 |= composerStartRestartGroup.changedInstance(function02) ? 8388608 : 4194304;
        }
        if (composerStartRestartGroup.shouldExecute((4793491 & i9) != 4793490, i9 & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1550856151, i9, -1, "com.bo.injector.PreviewLayer (MainActivity.kt:622)");
            }
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -19101973, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(false, null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            final MutableState mutableState2 = (MutableState) objRememberedValue;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -19100361, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                i4 = i9;
                objRememberedValue2 = SnapshotStateKt__SnapshotStateKt.mutableStateOf$default(Offset.m4167boximpl(Offset.m4170constructorimpl((Float.floatToRawIntBits(24.0f) << 32) | (Float.floatToRawIntBits(200.0f) & 4294967295L))), null, 2, null);
                composerStartRestartGroup.updateRememberedValue(objRememberedValue2);
            } else {
                i4 = i9;
            }
            final MutableState mutableState3 = (MutableState) objRememberedValue2;
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            if (z) {
                jColor = ColorKt.Color(4294309882L);
                jColor2 = ColorKt.Color(4279640107L);
                j = 4284181371L;
            } else {
                jColor = ColorKt.Color(4294967295L);
                jColor2 = ColorKt.Color(4281020485L);
                j = 4286218649L;
            }
            long jColor3 = ColorKt.Color(j);
            long j2 = jColor;
            long j3 = jColor2;
            Modifier modifierM234backgroundbw27NRU$default = BackgroundKt.m234backgroundbw27NRU$default(SizeKt.fillMaxSize$default(Modifier.INSTANCE, 0.0f, 1, null), ColorKt.Color(z ? 855638016 : 1711276032), null, 2, null);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), false);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierM234backgroundbw27NRU$default);
            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor);
            } else {
                composerStartRestartGroup.useNode();
            }
            Composer composerM3857constructorimpl = Updater.m3857constructorimpl(composerStartRestartGroup);
            Updater.m3864setimpl(composerM3857constructorimpl, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composerM3857constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composerM3857constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.m3864setimpl(composerM3857constructorimpl, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            BoxScopeInstance boxScopeInstance3 = BoxScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1667510141, "C632@25826L43,643@26331L208,649@26567L24,630@25765L1380,708@29315L313:MainActivity.kt#hkj0so");
            Modifier.Companion companion = Modifier.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 469430778, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue3 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue3 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue3 = new Function1() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda40
                    @Override // kotlin.jvm.functions.Function1
                    public final Object invoke(Object obj) {
                        return MainActivityKt.PreviewLayer$lambda$6$0$0(mutableState3, (Density) obj);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue3);
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            Modifier modifierThen = ClipKt.clip(AlphaKt.alpha(SizeKt.m772size3ABfNKs(OffsetKt.offset(companion, (Function1) objRememberedValue3), Dp.m7004constructorimpl(i)), i2 / 100.0f), RoundedCornerShapeKt.getCircleShape()).then(imageBitmap == null ? BackgroundKt.background$default(Modifier.INSTANCE, Brush.Companion.m4370linearGradientmHitzGk$default(Brush.INSTANCE, CollectionsKt.listOf((Object[]) new Color[]{Color.m4409boximpl(ColorKt.Color(4285304063L)), Color.m4409boximpl(ColorKt.Color(4286340351L))}), 0L, 0L, 0, 14, (Object) null), null, 0.0f, 6, null) : Modifier.INSTANCE);
            Unit unit = Unit.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 469447103, "CC(remember):MainActivity.kt#9igjgp");
            MainActivityKt$PreviewLayer$1$2$1 mainActivityKt$PreviewLayer$1$2$1RememberedValue = composerStartRestartGroup.rememberedValue();
            if (mainActivityKt$PreviewLayer$1$2$1RememberedValue == Composer.INSTANCE.getEmpty()) {
                mainActivityKt$PreviewLayer$1$2$1RememberedValue = new MainActivityKt$PreviewLayer$1$2$1(mutableState3);
                composerStartRestartGroup.updateRememberedValue(mainActivityKt$PreviewLayer$1$2$1RememberedValue);
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            Modifier modifierPointerInput = SuspendingPointerInputFilterKt.pointerInput(modifierThen, unit, (PointerInputEventHandler) mainActivityKt$PreviewLayer$1$2$1RememberedValue);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 469454471, "CC(remember):MainActivity.kt#9igjgp");
            Object objRememberedValue4 = composerStartRestartGroup.rememberedValue();
            if (objRememberedValue4 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue4 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda41
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.PreviewLayer$lambda$6$2$0(mutableState2);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue4);
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            Modifier modifierM268clickableXHw0xAI$default = ClickableKt.m268clickableXHw0xAI$default(modifierPointerInput, false, null, null, (Function0) objRememberedValue4, 7, null);
            Alignment center = Alignment.INSTANCE.getCenter();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy2 = BoxKt.maybeCachedBoxMeasurePolicy(center, false);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap2 = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierM268clickableXHw0xAI$default);
            Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor2);
            } else {
                composerStartRestartGroup.useNode();
            }
            Composer composerM3857constructorimpl2 = Updater.m3857constructorimpl(composerStartRestartGroup);
            Updater.m3864setimpl(composerM3857constructorimpl2, measurePolicyMaybeCachedBoxMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl2, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl2.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                composerM3857constructorimpl2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                composerM3857constructorimpl2.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
            }
            Updater.m3864setimpl(composerM3857constructorimpl2, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            BoxScopeInstance boxScopeInstance4 = BoxScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2140278841, "C:MainActivity.kt#hkj0so");
            if (imageBitmap != null) {
                composerStartRestartGroup.startReplaceGroup(2140303950);
                ComposerKt.sourceInformation(composerStartRestartGroup, "653@26702L127");
                mutableState = mutableState2;
                str2 = "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo";
                i5 = i4;
                boxScopeInstance = boxScopeInstance3;
                str = "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo";
                c = 2;
                ImageKt.m291Image5hnEew(imageBitmap, null, SizeKt.fillMaxSize$default(Modifier.INSTANCE, 0.0f, 1, null), null, ContentScale.INSTANCE.getCrop(), 0.0f, null, 0, composerStartRestartGroup, ((i4 >> 6) & 14) | 25008, 232);
                composerStartRestartGroup.endReplaceGroup();
                str3 = "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh";
                i6 = -1323940314;
            } else {
                boxScopeInstance = boxScopeInstance3;
                str = "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo";
                str2 = "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo";
                mutableState = mutableState2;
                i5 = i4;
                c = 2;
                composerStartRestartGroup.startReplaceGroup(2140454703);
                ComposerKt.sourceInformation(composerStartRestartGroup, "656@26867L254");
                Arrangement.HorizontalOrVertical horizontalOrVerticalM606spacedBy0680j_4 = Arrangement.INSTANCE.m606spacedBy0680j_4(Dp.m7004constructorimpl(8.0f));
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, str);
                Modifier.Companion companion2 = Modifier.INSTANCE;
                MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(horizontalOrVerticalM606spacedBy0680j_4, Alignment.INSTANCE.getTop(), composerStartRestartGroup, 6);
                str3 = "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh";
                i6 = -1323940314;
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, str3);
                int currentCompositeKeyHash3 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                CompositionLocalMap currentCompositionLocalMap3 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier3 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, companion2);
                Function0<ComposeUiNode> constructor3 = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composerStartRestartGroup.startReusableNode();
                if (composerStartRestartGroup.getInserting()) {
                    composerStartRestartGroup.createNode(constructor3);
                } else {
                    composerStartRestartGroup.useNode();
                }
                Composer composerM3857constructorimpl3 = Updater.m3857constructorimpl(composerStartRestartGroup);
                Updater.m3864setimpl(composerM3857constructorimpl3, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.m3864setimpl(composerM3857constructorimpl3, currentCompositionLocalMap3, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash3 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (composerM3857constructorimpl3.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash3))) {
                    composerM3857constructorimpl3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash3));
                    composerM3857constructorimpl3.apply(Integer.valueOf(currentCompositeKeyHash3), setCompositeKeyHash3);
                }
                Updater.m3864setimpl(composerM3857constructorimpl3, modifierMaterializeModifier3, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407735110, "C101@5232L9:Row.kt#2w3rfo");
                RowScopeInstance rowScopeInstance = RowScopeInstance.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1301919624, "C:MainActivity.kt#hkj0so");
                composerStartRestartGroup.startReplaceGroup(-96549925);
                ComposerKt.sourceInformation(composerStartRestartGroup, "*658@26981L100");
                for (int i10 = 0; i10 < 3; i10++) {
                    BoxKt.Box(BackgroundKt.m234backgroundbw27NRU$default(ClipKt.clip(SizeKt.m772size3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(4.0f)), RoundedCornerShapeKt.getCircleShape()), Color.INSTANCE.m4456getWhite0d7_KjU(), null, 2, null), composerStartRestartGroup, 0);
                }
                composerStartRestartGroup.endReplaceGroup();
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                composerStartRestartGroup.endNode();
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                composerStartRestartGroup.endReplaceGroup();
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            composerStartRestartGroup.endNode();
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            if (PreviewLayer$lambda$1(mutableState)) {
                composerStartRestartGroup.startReplaceGroup(1668849371);
                ComposerKt.sourceInformation(composerStartRestartGroup, "665@27183L2112");
                BoxScopeInstance boxScopeInstance5 = boxScopeInstance;
                Modifier modifierClip = ClipKt.clip(SizeKt.m777width3ABfNKs(boxScopeInstance5.align(Modifier.INSTANCE, Alignment.INSTANCE.getCenter()), Dp.m7004constructorimpl(300.0f)), RoundedCornerShapeKt.m1018RoundedCornerShape0680j_4(Dp.m7004constructorimpl(18.0f)));
                String str8 = str2;
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 733328855, str8);
                MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy3 = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), false);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, i6, str3);
                int currentCompositeKeyHash4 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                CompositionLocalMap currentCompositionLocalMap4 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier4 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierClip);
                Function0<ComposeUiNode> constructor4 = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composerStartRestartGroup.startReusableNode();
                if (composerStartRestartGroup.getInserting()) {
                    composerStartRestartGroup.createNode(constructor4);
                } else {
                    composerStartRestartGroup.useNode();
                }
                Composer composerM3857constructorimpl4 = Updater.m3857constructorimpl(composerStartRestartGroup);
                Updater.m3864setimpl(composerM3857constructorimpl4, measurePolicyMaybeCachedBoxMeasurePolicy3, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.m3864setimpl(composerM3857constructorimpl4, currentCompositionLocalMap4, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash4 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (composerM3857constructorimpl4.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl4.rememberedValue(), Integer.valueOf(currentCompositeKeyHash4))) {
                    composerM3857constructorimpl4.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash4));
                    composerM3857constructorimpl4.apply(Integer.valueOf(currentCompositeKeyHash4), setCompositeKeyHash4);
                }
                Updater.m3864setimpl(composerM3857constructorimpl4, modifierMaterializeModifier4, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
                BoxScopeInstance boxScopeInstance6 = BoxScopeInstance.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1644492708, "C678@27771L1510:MainActivity.kt#hkj0so");
                if (imageBitmap2 != null) {
                    composerStartRestartGroup.startReplaceGroup(1644457770);
                    ComposerKt.sourceInformation(composerStartRestartGroup, "672@27416L142,674@27579L61");
                    str5 = "C:MainActivity.kt#hkj0so";
                    i8 = 1;
                    str7 = "C72@3468L9:Box.kt#2w3rfo";
                    str6 = str8;
                    boxScopeInstance2 = boxScopeInstance5;
                    i7 = i6;
                    str4 = str3;
                    ImageKt.m291Image5hnEew(imageBitmap2, null, AlphaKt.alpha(SizeKt.fillMaxSize$default(Modifier.INSTANCE, 0.0f, 1, null), 0.82f), null, ContentScale.INSTANCE.getCrop(), 0.0f, null, 0, composerStartRestartGroup, ((i5 >> 9) & 14) | 25008, 232);
                    BoxKt.Box(BackgroundKt.m234backgroundbw27NRU$default(boxScopeInstance6.matchParentSize(Modifier.INSTANCE), ColorKt.Color(1711276032), null, 2, null), composerStartRestartGroup, 0);
                    composerStartRestartGroup.endReplaceGroup();
                } else {
                    str5 = "C:MainActivity.kt#hkj0so";
                    i7 = i6;
                    str6 = str8;
                    boxScopeInstance2 = boxScopeInstance5;
                    str7 = "C72@3468L9:Box.kt#2w3rfo";
                    i8 = 1;
                    str4 = str3;
                    composerStartRestartGroup.startReplaceGroup(1644720216);
                    ComposerKt.sourceInformation(composerStartRestartGroup, "676@27686L50");
                    BoxKt.Box(BackgroundKt.m234backgroundbw27NRU$default(boxScopeInstance6.matchParentSize(Modifier.INSTANCE), j2, null, 2, null), composerStartRestartGroup, 0);
                    composerStartRestartGroup.endReplaceGroup();
                }
                Modifier modifierM725padding3ABfNKs = PaddingKt.m725padding3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(14.0f));
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
                MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.INSTANCE.getStart(), composerStartRestartGroup, 0);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, i7, str4);
                int currentCompositeKeyHash5 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                CompositionLocalMap currentCompositionLocalMap5 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier5 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierM725padding3ABfNKs);
                Function0<ComposeUiNode> constructor5 = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composerStartRestartGroup.startReusableNode();
                if (composerStartRestartGroup.getInserting()) {
                    composerStartRestartGroup.createNode(constructor5);
                } else {
                    composerStartRestartGroup.useNode();
                }
                Composer composerM3857constructorimpl5 = Updater.m3857constructorimpl(composerStartRestartGroup);
                Updater.m3864setimpl(composerM3857constructorimpl5, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.m3864setimpl(composerM3857constructorimpl5, currentCompositionLocalMap5, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash5 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (composerM3857constructorimpl5.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl5.rememberedValue(), Integer.valueOf(currentCompositeKeyHash5))) {
                    composerM3857constructorimpl5.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash5));
                    composerM3857constructorimpl5.apply(Integer.valueOf(currentCompositeKeyHash5), setCompositeKeyHash5);
                }
                Updater.m3864setimpl(composerM3857constructorimpl5, modifierMaterializeModifier5, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384672921, "C89@4556L9:Column.kt#2w3rfo");
                ColumnScopeInstance columnScopeInstance = ColumnScopeInstance.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1818872479, "C679@27825L41,680@27887L29:MainActivity.kt#hkj0so");
                TextKt.m2549TextNvy7gAk("工具", null, jColor3, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composerStartRestartGroup, 24582, 0, 262122);
                long j4 = jColor3;
                SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(6.0f)), composerStartRestartGroup, 6);
                String[] strArr = new String[4];
                strArr[0] = "内存工具";
                strArr[i8] = "图片查看器";
                strArr[c] = "文件";
                strArr[3] = "网络监听";
                List listListOf = CollectionsKt.listOf((Object[]) strArr);
                String[] strArr2 = new String[4];
                strArr2[0] = "搜索 / 修改 / 冻结进程内存";
                strArr2[i8] = "内存 + 界面上的图片";
                strArr2[c] = "打开的文件 / 内存映射 / 应用目录";
                strArr2[3] = "查看请求网址、请求体与响应";
                List listListOf2 = CollectionsKt.listOf((Object[]) strArr2);
                composerStartRestartGroup.startReplaceGroup(-1742432092);
                ComposerKt.sourceInformation(composerStartRestartGroup, "*685@28196L1045");
                int size = listListOf.size();
                int i11 = 0;
                while (i11 < size) {
                    int i12 = i8;
                    Modifier modifierM727paddingVpY3zN4$default = PaddingKt.m727paddingVpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.INSTANCE, 0.0f, i12, null), 0.0f, Dp.m7004constructorimpl(8.0f), i12, null);
                    Alignment.Vertical centerVertically = Alignment.INSTANCE.getCenterVertically();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, str);
                    MeasurePolicy measurePolicyRowMeasurePolicy2 = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically, composerStartRestartGroup, 48);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, i7, str4);
                    int currentCompositeKeyHash6 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                    CompositionLocalMap currentCompositionLocalMap6 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                    Modifier modifierMaterializeModifier6 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierM727paddingVpY3zN4$default);
                    Function0<ComposeUiNode> constructor6 = ComposeUiNode.INSTANCE.getConstructor();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                    if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                        ComposablesKt.invalidApplier();
                    }
                    composerStartRestartGroup.startReusableNode();
                    if (composerStartRestartGroup.getInserting()) {
                        composerStartRestartGroup.createNode(constructor6);
                    } else {
                        composerStartRestartGroup.useNode();
                    }
                    Composer composerM3857constructorimpl6 = Updater.m3857constructorimpl(composerStartRestartGroup);
                    Updater.m3864setimpl(composerM3857constructorimpl6, measurePolicyRowMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                    Updater.m3864setimpl(composerM3857constructorimpl6, currentCompositionLocalMap6, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                    Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash6 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                    if (composerM3857constructorimpl6.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl6.rememberedValue(), Integer.valueOf(currentCompositeKeyHash6))) {
                        composerM3857constructorimpl6.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash6));
                        composerM3857constructorimpl6.apply(Integer.valueOf(currentCompositeKeyHash6), setCompositeKeyHash6);
                    }
                    Updater.m3864setimpl(composerM3857constructorimpl6, modifierMaterializeModifier6, ComposeUiNode.INSTANCE.getSetModifier());
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407735110, "C101@5232L9:Row.kt#2w3rfo");
                    RowScopeInstance rowScopeInstance2 = RowScopeInstance.INSTANCE;
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1089656493, "C689@28411L489,697@28929L29,698@28987L228:MainActivity.kt#hkj0so");
                    Modifier modifierClip2 = ClipKt.clip(SizeKt.m772size3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(36.0f)), RoundedCornerShapeKt.m1018RoundedCornerShape0680j_4(Dp.m7004constructorimpl(10.0f)));
                    String str9 = str6;
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 733328855, str9);
                    MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy4 = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), false);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, str4);
                    int currentCompositeKeyHash7 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                    CompositionLocalMap currentCompositionLocalMap7 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                    Modifier modifierMaterializeModifier7 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierClip2);
                    Function0<ComposeUiNode> constructor7 = ComposeUiNode.INSTANCE.getConstructor();
                    long j5 = j4;
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                    if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                        ComposablesKt.invalidApplier();
                    }
                    composerStartRestartGroup.startReusableNode();
                    if (composerStartRestartGroup.getInserting()) {
                        composerStartRestartGroup.createNode(constructor7);
                    } else {
                        composerStartRestartGroup.useNode();
                    }
                    Composer composerM3857constructorimpl7 = Updater.m3857constructorimpl(composerStartRestartGroup);
                    Updater.m3864setimpl(composerM3857constructorimpl7, measurePolicyMaybeCachedBoxMeasurePolicy4, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                    Updater.m3864setimpl(composerM3857constructorimpl7, currentCompositionLocalMap7, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                    Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash7 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                    if (composerM3857constructorimpl7.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl7.rememberedValue(), Integer.valueOf(currentCompositeKeyHash7))) {
                        composerM3857constructorimpl7.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash7));
                        composerM3857constructorimpl7.apply(Integer.valueOf(currentCompositeKeyHash7), setCompositeKeyHash7);
                    }
                    Updater.m3864setimpl(composerM3857constructorimpl7, modifierMaterializeModifier7, ComposeUiNode.INSTANCE.getSetModifier());
                    String str10 = str7;
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -2146730711, str10);
                    BoxScopeInstance boxScopeInstance7 = BoxScopeInstance.INSTANCE;
                    String str11 = str5;
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2110700322, str11);
                    ImageBitmap imageBitmap3 = (ImageBitmap) CollectionsKt.getOrNull(list, i11);
                    if (imageBitmap3 != null) {
                        composerStartRestartGroup.startReplaceGroup(2110804636);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "692@28617L84");
                        ImageKt.m291Image5hnEew(imageBitmap3, null, SizeKt.fillMaxSize$default(Modifier.INSTANCE, 0.0f, 1, null), null, ContentScale.INSTANCE.getCrop(), 0.0f, null, 0, composerStartRestartGroup, 25008, 232);
                        composerStartRestartGroup.endReplaceGroup();
                    } else {
                        composerStartRestartGroup.startReplaceGroup(2110929039);
                        ComposerKt.sourceInformation(composerStartRestartGroup, "694@28779L57");
                        BoxKt.Box(BackgroundKt.m234backgroundbw27NRU$default(SizeKt.fillMaxSize$default(Modifier.INSTANCE, 0.0f, 1, null), ColorKt.Color(4285304063L), null, 2, null), composerStartRestartGroup, 6);
                        composerStartRestartGroup.endReplaceGroup();
                    }
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    composerStartRestartGroup.endNode();
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    SpacerKt.Spacer(SizeKt.m777width3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(12.0f)), composerStartRestartGroup, 6);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
                    Modifier.Companion companion3 = Modifier.INSTANCE;
                    MeasurePolicy measurePolicyColumnMeasurePolicy2 = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.INSTANCE.getStart(), composerStartRestartGroup, 0);
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, str4);
                    int currentCompositeKeyHash8 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                    CompositionLocalMap currentCompositionLocalMap8 = composerStartRestartGroup.getCurrentCompositionLocalMap();
                    Modifier modifierMaterializeModifier8 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, companion3);
                    str7 = str10;
                    Function0<ComposeUiNode> constructor8 = ComposeUiNode.INSTANCE.getConstructor();
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                    if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                        ComposablesKt.invalidApplier();
                    }
                    composerStartRestartGroup.startReusableNode();
                    if (composerStartRestartGroup.getInserting()) {
                        composerStartRestartGroup.createNode(constructor8);
                    } else {
                        composerStartRestartGroup.useNode();
                    }
                    Composer composerM3857constructorimpl8 = Updater.m3857constructorimpl(composerStartRestartGroup);
                    Updater.m3864setimpl(composerM3857constructorimpl8, measurePolicyColumnMeasurePolicy2, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                    Updater.m3864setimpl(composerM3857constructorimpl8, currentCompositionLocalMap8, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                    Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash8 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                    if (composerM3857constructorimpl8.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl8.rememberedValue(), Integer.valueOf(currentCompositeKeyHash8))) {
                        composerM3857constructorimpl8.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash8));
                        composerM3857constructorimpl8.apply(Integer.valueOf(currentCompositeKeyHash8), setCompositeKeyHash8);
                    }
                    Updater.m3864setimpl(composerM3857constructorimpl8, modifierMaterializeModifier8, ComposeUiNode.INSTANCE.getSetModifier());
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384672921, "C89@4556L9:Column.kt#2w3rfo");
                    ColumnScopeInstance columnScopeInstance2 = ColumnScopeInstance.INSTANCE;
                    ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 879988548, "C699@29028L79,700@29140L45:MainActivity.kt#hkj0so");
                    long j6 = j3;
                    TextKt.m2549TextNvy7gAk((String) listListOf.get(i11), null, j6, null, TextUnitKt.getSp(15), null, FontWeight.INSTANCE.getSemiBold(), null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composerStartRestartGroup, 1597440, 0, 262058);
                    TextKt.m2549TextNvy7gAk((String) listListOf2.get(i11), null, j5, null, TextUnitKt.getSp(11), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composerStartRestartGroup, 24576, 0, 262122);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    composerStartRestartGroup.endNode();
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    composerStartRestartGroup.endNode();
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                    i11++;
                    j3 = j6;
                    str6 = str9;
                    str5 = str11;
                    j4 = j5;
                    i7 = -1323940314;
                    i8 = 1;
                }
                composerStartRestartGroup.endReplaceGroup();
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                composerStartRestartGroup.endNode();
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                composerStartRestartGroup.endNode();
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
                composerStartRestartGroup.endReplaceGroup();
            } else {
                str4 = str3;
                boxScopeInstance2 = boxScopeInstance;
                composerStartRestartGroup.startReplaceGroup(1670902067);
                composerStartRestartGroup.endReplaceGroup();
            }
            Modifier modifierM725padding3ABfNKs2 = PaddingKt.m725padding3ABfNKs(boxScopeInstance2.align(Modifier.INSTANCE, Alignment.INSTANCE.getBottomCenter()), Dp.m7004constructorimpl(12.0f));
            Alignment.Vertical centerVertically2 = Alignment.INSTANCE.getCenterVertically();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, str);
            MeasurePolicy measurePolicyRowMeasurePolicy3 = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically2, composerStartRestartGroup, 48);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, str4);
            int currentCompositeKeyHash9 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap9 = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier9 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierM725padding3ABfNKs2);
            Function0<ComposeUiNode> constructor9 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor9);
            } else {
                composerStartRestartGroup.useNode();
            }
            Composer composerM3857constructorimpl9 = Updater.m3857constructorimpl(composerStartRestartGroup);
            Updater.m3864setimpl(composerM3857constructorimpl9, measurePolicyRowMeasurePolicy3, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl9, currentCompositionLocalMap9, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash9 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl9.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl9.rememberedValue(), Integer.valueOf(currentCompositeKeyHash9))) {
                composerM3857constructorimpl9.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash9));
                composerM3857constructorimpl9.apply(Integer.valueOf(currentCompositeKeyHash9), setCompositeKeyHash9);
            }
            Updater.m3864setimpl(composerM3857constructorimpl9, modifierMaterializeModifier9, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScopeInstance rowScopeInstance3 = RowScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1393845277, "C712@29471L61,713@29545L28,714@29586L32:MainActivity.kt#hkj0so");
            function03 = function0;
            ModeChip(z ? "切回深色" : "切到亮色", false, function03, composerStartRestartGroup, ((i5 >> 12) & 896) | 48);
            SpacerKt.Spacer(SizeKt.m777width3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(8.0f)), composerStartRestartGroup, 6);
            function04 = function02;
            ModeChip("关闭预览", false, function04, composerStartRestartGroup, ((i5 >> 15) & 896) | 54);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            composerStartRestartGroup.endNode();
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            composerStartRestartGroup.endNode();
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            function03 = function0;
            function04 = function02;
            composerStartRestartGroup.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            final Function0<Unit> function05 = function03;
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda42
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return MainActivityKt.PreviewLayer$lambda$7(i, i2, imageBitmap, imageBitmap2, list, z, function05, function04, i3, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    private static final boolean PreviewLayer$lambda$1(MutableState<Boolean> mutableState) {
        return mutableState.getValue().booleanValue();
    }

    private static final void PreviewLayer$lambda$2(MutableState<Boolean> mutableState, boolean z) {
        mutableState.setValue(Boolean.valueOf(z));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final long PreviewLayer$lambda$4(MutableState<Offset> mutableState) {
        return mutableState.getValue().m4188unboximpl();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void PreviewLayer$lambda$5(MutableState<Offset> mutableState, long j) {
        mutableState.setValue(Offset.m4167boximpl(j));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final IntOffset PreviewLayer$lambda$6$0$0(MutableState mutableState, Density offset) {
        Intrinsics.checkNotNullParameter(offset, "$this$offset");
        return IntOffset.m7123boximpl(IntOffset.m7126constructorimpl((((int) Float.intBitsToFloat((int) (PreviewLayer$lambda$4(mutableState) >> 32))) << 32) | (((int) Float.intBitsToFloat((int) (PreviewLayer$lambda$4(mutableState) & 4294967295L))) & 4294967295L)));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit PreviewLayer$lambda$6$2$0(MutableState mutableState) {
        PreviewLayer$lambda$2(mutableState, !PreviewLayer$lambda$1(mutableState));
        return Unit.INSTANCE;
    }

    private static final void HelpSheet(final Function0<Unit> function0, Composer composer, final int i) {
        int i2;
        Composer composer2;
        Composer composerStartRestartGroup = composer.startRestartGroup(873221448);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(HelpSheet)N(onClose)721@29725L7,722@29737L2209:MainActivity.kt#hkj0so");
        if ((i & 6) == 0) {
            i2 = i | (composerStartRestartGroup.changedInstance(function0) ? 4 : 2);
        } else {
            i2 = i;
        }
        if (composerStartRestartGroup.shouldExecute((i2 & 3) != 2, i2 & 1)) {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(873221448, i2, -1, "com.bo.injector.HelpSheet (MainActivity.kt:720)");
            }
            ProvidableCompositionLocal<UriHandler> localUriHandler = CompositionLocalsKt.getLocalUriHandler();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2023513938, "CC(<get-current>):CompositionLocal.kt#9igjgp");
            Object objConsume = composerStartRestartGroup.consume(localUriHandler);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            final UriHandler uriHandler = (UriHandler) objConsume;
            Modifier modifierM234backgroundbw27NRU$default = BackgroundKt.m234backgroundbw27NRU$default(SizeKt.fillMaxSize$default(Modifier.INSTANCE, 0.0f, 1, null), ColorKt.Color(3422552064L), null, 2, null);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), false);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierM234backgroundbw27NRU$default);
            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor);
            } else {
                composerStartRestartGroup.useNode();
            }
            Composer composerM3857constructorimpl = Updater.m3857constructorimpl(composerStartRestartGroup);
            Updater.m3864setimpl(composerM3857constructorimpl, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composerM3857constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composerM3857constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.m3864setimpl(composerM3857constructorimpl, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            BoxScopeInstance boxScopeInstance = BoxScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -2100234946, "C731@30099L21,723@29805L2135:MainActivity.kt#hkj0so");
            Modifier modifierVerticalScroll$default = ScrollKt.verticalScroll$default(PaddingKt.m725padding3ABfNKs(BackgroundKt.m234backgroundbw27NRU$default(ClipKt.clip(SizeKt.m760heightInVpY3zN4$default(SizeKt.fillMaxWidth(boxScopeInstance.align(Modifier.INSTANCE, Alignment.INSTANCE.getCenter()), 0.92f), 0.0f, Dp.m7004constructorimpl(560.0f), 1, null), RoundedCornerShapeKt.m1018RoundedCornerShape0680j_4(Dp.m7004constructorimpl(18.0f))), Card, null, 2, null), Dp.m7004constructorimpl(16.0f)), ScrollKt.rememberScrollState(0, composerStartRestartGroup, 0, 1), false, null, false, 14, null);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.INSTANCE.getStart(), composerStartRestartGroup, 0);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash2 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap2 = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier2 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierVerticalScroll$default);
            Function0<ComposeUiNode> constructor2 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor2);
            } else {
                composerStartRestartGroup.useNode();
            }
            Composer composerM3857constructorimpl2 = Updater.m3857constructorimpl(composerStartRestartGroup);
            Updater.m3864setimpl(composerM3857constructorimpl2, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl2, currentCompositionLocalMap2, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash2 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl2.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl2.rememberedValue(), Integer.valueOf(currentCompositeKeyHash2))) {
                composerM3857constructorimpl2.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash2));
                composerM3857constructorimpl2.apply(Integer.valueOf(currentCompositeKeyHash2), setCompositeKeyHash2);
            }
            Updater.m3864setimpl(composerM3857constructorimpl2, modifierMaterializeModifier2, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            ColumnScopeInstance columnScopeInstance = ColumnScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1770845080, "C733@30147L353,739@30513L30,741@30557L18,742@30588L37,743@30638L45,744@30696L39,745@30748L44,747@30806L30,748@30849L19,749@30881L55,750@30949L54,751@31016L50,752@31079L45,753@31137L35,755@31186L30,756@31229L19,757@31261L54,758@31328L55,759@31396L75,760@31484L43,762@31541L30,763@31584L17,764@31614L17,770@31828L41,765@31644L286:MainActivity.kt#hkj0so");
            Alignment.Vertical centerVertically = Alignment.INSTANCE.getCenterVertically();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
            Modifier.Companion companion = Modifier.INSTANCE;
            MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(Arrangement.INSTANCE.getStart(), centerVertically, composerStartRestartGroup, 48);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash3 = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap3 = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier3 = ComposedModifierKt.materializeModifier(composerStartRestartGroup, companion);
            Function0<ComposeUiNode> constructor3 = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor3);
            } else {
                composerStartRestartGroup.useNode();
            }
            Composer composerM3857constructorimpl3 = Updater.m3857constructorimpl(composerStartRestartGroup);
            Updater.m3864setimpl(composerM3857constructorimpl3, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl3, currentCompositionLocalMap3, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash3 = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl3.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl3.rememberedValue(), Integer.valueOf(currentCompositeKeyHash3))) {
                composerM3857constructorimpl3.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash3));
                composerM3857constructorimpl3.apply(Integer.valueOf(currentCompositeKeyHash3), setCompositeKeyHash3);
            }
            Updater.m3864setimpl(composerM3857constructorimpl3, modifierMaterializeModifier3, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407735110, "C101@5232L9:Row.kt#2w3rfo");
            RowScopeInstance rowScopeInstance = RowScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 251056302, "C734@30217L128,737@30458L13,736@30362L124:MainActivity.kt#hkj0so");
            int i3 = i2;
            boolean z = false;
            TextKt.m2549TextNvy7gAk("说明", RowScope.weight$default(rowScopeInstance, Modifier.INSTANCE, 1.0f, false, 2, null), TextMain, null, TextUnitKt.getSp(18), null, FontWeight.INSTANCE.getBold(), null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composerStartRestartGroup, 1597830, 0, 262056);
            long j = TextDim;
            long sp = TextUnitKt.getSp(13);
            Modifier.Companion companion2 = Modifier.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1377367275, "CC(remember):MainActivity.kt#9igjgp");
            if ((i3 & 14) == 4) {
                z = true;
            }
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (z || objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda37
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.HelpSheet$lambda$0$0$0$0$0(function0);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            TextKt.m2549TextNvy7gAk("关闭", PaddingKt.m725padding3ABfNKs(ClickableKt.m268clickableXHw0xAI$default(companion2, false, null, null, (Function0) objRememberedValue, 7, null), Dp.m7004constructorimpl(8.0f)), j, null, sp, null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composerStartRestartGroup, 24966, 0, 262120);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            composerStartRestartGroup.endNode();
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(10.0f)), composerStartRestartGroup, 6);
            HelpSection("怎么用", composerStartRestartGroup, 6);
            HelpLine("1. 选一个 APK（建议你拥有或已获授权的应用）", composerStartRestartGroup, 6);
            HelpLine("2. 按需配置：显示范围 / 悬浮球图标 / 背景图 / 网络监听", composerStartRestartGroup, 6);
            HelpLine("3. 点「注入并签名」，输出到 下载/BOInject", composerStartRestartGroup, 6);
            HelpLine("4. 安装后在系统里给目标应用开「显示在其他应用上层」，再打开它", composerStartRestartGroup, 6);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(12.0f)), composerStartRestartGroup, 6);
            HelpSection("常见问题", composerStartRestartGroup, 6);
            HelpLine("· 注入后闪退：目标可能有签名/完整性校验或加固，勾选网络监听会改 dex，更容易触发", composerStartRestartGroup, 6);
            HelpLine("· 装了没球：先确认悬浮窗权限；系统悬浮模式在桌面可见，仅应用内模式只在目标前台显示", composerStartRestartGroup, 6);
            HelpLine("· 内存工具没结果：32 位/加固/加密值会搜不到；先用「自检」确认引擎可用", composerStartRestartGroup, 6);
            HelpLine("· 网络监听为空：只对 OkHttp 生效，且注入时必须勾选该选项", composerStartRestartGroup, 6);
            HelpLine("· 安装失败：签名不同需先卸载原版（数据会丢）", composerStartRestartGroup, 6);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(12.0f)), composerStartRestartGroup, 6);
            HelpSection("实现原理", composerStartRestartGroup, 6);
            HelpLine("· 清单里加一个 ContentProvider，由系统在进程启动时创建，拉起悬浮窗", composerStartRestartGroup, 6);
            HelpLine("· 注入一个 payload dex（工具本体）+ 可选 native 库（内存读写）", composerStartRestartGroup, 6);
            HelpLine("· 可选 dex patch：给 OkHttpClient.Builder#build() 插一条 invoke，挂网络拦截器", composerStartRestartGroup, 6);
            HelpLine("· 用 apksig 重签名（v1+v2+v3），输出可安装包", composerStartRestartGroup, 6);
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(12.0f)), composerStartRestartGroup, 6);
            HelpSection("作者", composerStartRestartGroup, 6);
            HelpLine("梁文博", composerStartRestartGroup, 6);
            long j2 = Accent;
            long sp2 = TextUnitKt.getSp(13);
            Modifier.Companion companion3 = Modifier.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2021137997, "CC(remember):MainActivity.kt#9igjgp");
            boolean zChangedInstance = composerStartRestartGroup.changedInstance(uriHandler);
            Object objRememberedValue2 = composerStartRestartGroup.rememberedValue();
            if (zChangedInstance || objRememberedValue2 == Composer.INSTANCE.getEmpty()) {
                objRememberedValue2 = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda38
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.HelpSheet$lambda$0$0$1$0(uriHandler);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue2);
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            composer2 = composerStartRestartGroup;
            TextKt.m2549TextNvy7gAk("QQ号：3667581", PaddingKt.m727paddingVpY3zN4$default(ClickableKt.m268clickableXHw0xAI$default(companion3, false, null, null, (Function0) objRememberedValue2, 7, null), 0.0f, Dp.m7004constructorimpl(6.0f), 1, null), j2, null, sp2, null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer2, 24966, 0, 262120);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        } else {
            composer2 = composerStartRestartGroup;
            composer2.skipToGroupEnd();
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda39
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return MainActivityKt.HelpSheet$lambda$1(function0, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit HelpSheet$lambda$0$0$0$0$0(Function0 function0) {
        function0.invoke();
        return Unit.INSTANCE;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit HelpSheet$lambda$0$0$1$0(UriHandler uriHandler) {
        uriHandler.openUri("mqqwpa://im/chat?chat_type=wpa&uin=3667581");
        return Unit.INSTANCE;
    }

    private static final void HelpSection(final String str, Composer composer, final int i) {
        int i2;
        Composer composer2;
        Composer composerStartRestartGroup = composer.startRestartGroup(1585226987);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(HelpSection)N(title)779@32007L81,780@32093L29:MainActivity.kt#hkj0so");
        if ((i & 6) == 0) {
            i2 = i | (composerStartRestartGroup.changed(str) ? 4 : 2);
        } else {
            i2 = i;
        }
        if (!composerStartRestartGroup.shouldExecute((i2 & 3) != 2, i2 & 1)) {
            composer2 = composerStartRestartGroup;
            composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(1585226987, i2, -1, "com.bo.injector.HelpSection (MainActivity.kt:778)");
            }
            TextKt.m2549TextNvy7gAk(str, null, TextMain, null, TextUnitKt.getSp(15), null, FontWeight.INSTANCE.getSemiBold(), null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composerStartRestartGroup, (i2 & 14) | 1597824, 0, 262058);
            composer2 = composerStartRestartGroup;
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(4.0f)), composer2, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda30
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return MainActivityKt.HelpSection$lambda$0(str, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    private static final void HelpLine(final String str, Composer composer, final int i) {
        int i2;
        Composer composer2;
        Composer composerStartRestartGroup = composer.startRestartGroup(-1985581954);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(HelpLine)N(text)785@32179L65,786@32249L29:MainActivity.kt#hkj0so");
        if ((i & 6) == 0) {
            i2 = i | (composerStartRestartGroup.changed(str) ? 4 : 2);
        } else {
            i2 = i;
        }
        if (!composerStartRestartGroup.shouldExecute((i2 & 3) != 2, i2 & 1)) {
            composer2 = composerStartRestartGroup;
            composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1985581954, i2, -1, "com.bo.injector.HelpLine (MainActivity.kt:784)");
            }
            TextKt.m2549TextNvy7gAk(str, null, TextDim, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, TextUnitKt.getSp(18), 0, false, 0, 0, null, null, composerStartRestartGroup, (i2 & 14) | 24960, 48, 260074);
            composer2 = composerStartRestartGroup;
            SpacerKt.Spacer(SizeKt.m758height3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(2.0f)), composer2, 6);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda43
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return MainActivityKt.HelpLine$lambda$0(str, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    private static final void CardBox(final Function3<? super ColumnScope, ? super Composer, ? super Integer, Unit> function3, Composer composer, final int i) {
        int i2;
        Composer composerStartRestartGroup = composer.startRestartGroup(76153081);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(CardBox)N(content)795@32537L77,791@32365L249:MainActivity.kt#hkj0so");
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changedInstance(function3) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if (!composerStartRestartGroup.shouldExecute((i2 & 3) != 2, i2 & 1)) {
            composerStartRestartGroup.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(76153081, i2, -1, "com.bo.injector.CardBox (MainActivity.kt:790)");
            }
            SurfaceKt.m2406SurfaceT9BRK9s(BorderKt.m245borderxT4_qwU(SizeKt.fillMaxWidth$default(Modifier.INSTANCE, 0.0f, 1, null), Dp.m7004constructorimpl(1.0f), Stroke, RoundedCornerShapeKt.m1018RoundedCornerShape0680j_4(Dp.m7004constructorimpl(18.0f))), RoundedCornerShapeKt.m1018RoundedCornerShape0680j_4(Dp.m7004constructorimpl(18.0f)), Card, 0L, 0.0f, 0.0f, null, ComposableLambdaKt.rememberComposableLambda(-1995810156, true, new Function2() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda0
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return MainActivityKt.CardBox$lambda$0(function3, (Composer) obj, ((Integer) obj2).intValue());
                }
            }, composerStartRestartGroup, 54), composerStartRestartGroup, 12583296, 120);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda11
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return MainActivityKt.CardBox$lambda$1(function3, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    static final Unit CardBox$lambda$0(Function3 function3, Composer composer, int i) {
        ComposerKt.sourceInformation(composer, "C796@32547L61:MainActivity.kt#hkj0so");
        if (!composer.shouldExecute((i & 3) != 2, i & 1)) {
            composer.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1995810156, i, -1, "com.bo.injector.CardBox.<anonymous> (MainActivity.kt:796)");
            }
            Modifier modifierM725padding3ABfNKs = PaddingKt.m725padding3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(16.0f));
            ComposerKt.sourceInformationMarkerStart(composer, -483455358, "CC(Column)P(2,3,1)87@4442L61,88@4508L133:Column.kt#2w3rfo");
            MeasurePolicy measurePolicyColumnMeasurePolicy = ColumnKt.columnMeasurePolicy(Arrangement.INSTANCE.getTop(), Alignment.INSTANCE.getStart(), composer, 0);
            ComposerKt.sourceInformationMarkerStart(composer, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composer, 0);
            CompositionLocalMap currentCompositionLocalMap = composer.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composer, modifierM725padding3ABfNKs);
            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composer, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composer.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composer.startReusableNode();
            if (composer.getInserting()) {
                composer.createNode(constructor);
            } else {
                composer.useNode();
            }
            Composer composerM3857constructorimpl = Updater.m3857constructorimpl(composer);
            Updater.m3864setimpl(composerM3857constructorimpl, measurePolicyColumnMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composerM3857constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composerM3857constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.m3864setimpl(composerM3857constructorimpl, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composer, -384672921, "C89@4556L9:Column.kt#2w3rfo");
            function3.invoke(ColumnScopeInstance.INSTANCE, composer, 6);
            ComposerKt.sourceInformationMarkerEnd(composer);
            composer.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            ComposerKt.sourceInformationMarkerEnd(composer);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        return Unit.INSTANCE;
    }

    /* JADX WARN: Removed duplicated region for block: B:31:0x005b  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x005d  */
    /* JADX WARN: Removed duplicated region for block: B:35:0x0066  */
    /* JADX WARN: Removed duplicated region for block: B:56:0x01ac  */
    /* JADX WARN: Removed duplicated region for block: B:59:0x01b8  */
    /* JADX WARN: Removed duplicated region for block: B:61:? A[RETURN, SYNTHETIC] */
    /* renamed from: MetaRow-FNF3uiM, reason: not valid java name */
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    private static final void m7442MetaRowFNF3uiM(final String str, final String str2, long j, Composer composer, final int i, final int i2) {
        int i3;
        String str3;
        long j2;
        Composer composer2;
        final long j3;
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup;
        Composer composerStartRestartGroup = composer.startRestartGroup(-1198246358);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(MetaRow)N(key,value,valueColor:c#ui.graphics.Color)802@32714L288:MainActivity.kt#hkj0so");
        if ((i & 6) == 0) {
            i3 = (composerStartRestartGroup.changed(str) ? 4 : 2) | i;
        } else {
            i3 = i;
        }
        if ((i & 48) == 0) {
            str3 = str2;
            i3 |= composerStartRestartGroup.changed(str3) ? 32 : 16;
        } else {
            str3 = str2;
        }
        int i4 = i2 & 4;
        if (i4 == 0) {
            if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
                j2 = j;
                i3 |= composerStartRestartGroup.changed(j2) ? 256 : 128;
            }
            if (composerStartRestartGroup.shouldExecute((i3 & 147) == 146, i3 & 1)) {
                composer2 = composerStartRestartGroup;
                composer2.skipToGroupEnd();
                j3 = j2;
            } else {
                if (i4 != 0) {
                    j2 = TextMain;
                }
                long j4 = j2;
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventStart(-1198246358, i3, -1, "com.bo.injector.MetaRow (MainActivity.kt:801)");
                }
                Modifier modifierM727paddingVpY3zN4$default = PaddingKt.m727paddingVpY3zN4$default(SizeKt.fillMaxWidth$default(Modifier.INSTANCE, 0.0f, 1, null), 0.0f, Dp.m7004constructorimpl(3.0f), 1, null);
                Arrangement.HorizontalOrVertical spaceBetween = Arrangement.INSTANCE.getSpaceBetween();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 693286680, "CC(Row)P(2,1,3)99@5124L58,100@5187L130:Row.kt#2w3rfo");
                MeasurePolicy measurePolicyRowMeasurePolicy = RowKt.rowMeasurePolicy(spaceBetween, Alignment.INSTANCE.getTop(), composerStartRestartGroup, 6);
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
                int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
                CompositionLocalMap currentCompositionLocalMap = composerStartRestartGroup.getCurrentCompositionLocalMap();
                Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierM727paddingVpY3zN4$default);
                Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
                if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                    ComposablesKt.invalidApplier();
                }
                composerStartRestartGroup.startReusableNode();
                if (composerStartRestartGroup.getInserting()) {
                    composerStartRestartGroup.createNode(constructor);
                } else {
                    composerStartRestartGroup.useNode();
                }
                Composer composerM3857constructorimpl = Updater.m3857constructorimpl(composerStartRestartGroup);
                Updater.m3864setimpl(composerM3857constructorimpl, measurePolicyRowMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
                Updater.m3864setimpl(composerM3857constructorimpl, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
                Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
                if (composerM3857constructorimpl.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                    composerM3857constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                    composerM3857constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
                }
                Updater.m3864setimpl(composerM3857constructorimpl, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -407735110, "C101@5232L9:Row.kt#2w3rfo");
                RowScopeInstance rowScopeInstance = RowScopeInstance.INSTANCE;
                ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -754479185, "C806@32862L44,807@32915L81:MainActivity.kt#hkj0so");
                composer2 = composerStartRestartGroup;
                TextKt.m2549TextNvy7gAk(str, null, TextDim, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer2, (i3 & 14) | 24960, 0, 262122);
                TextKt.m2549TextNvy7gAk(str3, null, j4, null, TextUnitKt.getSp(12), null, FontWeight.INSTANCE.getMedium(), null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer2, ((i3 >> 3) & 14) | 1597440 | (i3 & 896), 0, 262058);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                composer2.endNode();
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                ComposerKt.sourceInformationMarkerEnd(composer2);
                if (ComposerKt.isTraceInProgress()) {
                    ComposerKt.traceEventEnd();
                }
                j3 = j4;
            }
            scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
            if (scopeUpdateScopeEndRestartGroup == null) {
                scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda1
                    @Override // kotlin.jvm.functions.Function2
                    public final Object invoke(Object obj, Object obj2) {
                        return MainActivityKt.MetaRow_FNF3uiM$lambda$1(str, str2, j3, i, i2, (Composer) obj, ((Integer) obj2).intValue());
                    }
                });
                return;
            }
            return;
        }
        i3 |= AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP;
        j2 = j;
        if (composerStartRestartGroup.shouldExecute((i3 & 147) == 146, i3 & 1)) {
        }
        scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup == null) {
        }
    }

    private static final void ModeChip(final String str, final boolean z, final Function0<Unit> function0, Composer composer, final int i) {
        int i2;
        Composer composer2;
        Composer composerStartRestartGroup = composer.startRestartGroup(730649068);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(ModeChip)N(label,selected,onClick)817@33341L13,813@33100L409:MainActivity.kt#hkj0so");
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changed(str) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changed(z) ? 32 : 16;
        }
        if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function0) ? 256 : 128;
        }
        if (!composerStartRestartGroup.shouldExecute((i2 & 147) != 146, i2 & 1)) {
            composer2 = composerStartRestartGroup;
            composer2.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(730649068, i2, -1, "com.bo.injector.ModeChip (MainActivity.kt:812)");
            }
            Modifier modifierM245borderxT4_qwU = BorderKt.m245borderxT4_qwU(BackgroundKt.m233backgroundbw27NRU(Modifier.INSTANCE, z ? ColorKt.Color(859538166) : CardSoft, RoundedCornerShapeKt.m1018RoundedCornerShape0680j_4(Dp.m7004constructorimpl(20.0f))), Dp.m7004constructorimpl(1.0f), z ? Accent : Stroke, RoundedCornerShapeKt.m1018RoundedCornerShape0680j_4(Dp.m7004constructorimpl(20.0f)));
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 2074095193, "CC(remember):MainActivity.kt#9igjgp");
            boolean z2 = (i2 & 896) == 256;
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (z2 || objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda44
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.ModeChip$lambda$0$0(function0);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            Modifier modifierM726paddingVpY3zN4 = PaddingKt.m726paddingVpY3zN4(ClickableKt.m268clickableXHw0xAI$default(modifierM245borderxT4_qwU, false, null, null, (Function0) objRememberedValue, 7, null), Dp.m7004constructorimpl(14.0f), Dp.m7004constructorimpl(7.0f));
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 733328855, "CC(Box)P(2,1,3)71@3423L130:Box.kt#2w3rfo");
            MeasurePolicy measurePolicyMaybeCachedBoxMeasurePolicy = BoxKt.maybeCachedBoxMeasurePolicy(Alignment.INSTANCE.getTopStart(), false);
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1323940314, "CC(Layout)P(!1,2)79@3206L23,82@3357L359:Layout.kt#80mrfh");
            int currentCompositeKeyHash = ComposablesKt.getCurrentCompositeKeyHash(composerStartRestartGroup, 0);
            CompositionLocalMap currentCompositionLocalMap = composerStartRestartGroup.getCurrentCompositionLocalMap();
            Modifier modifierMaterializeModifier = ComposedModifierKt.materializeModifier(composerStartRestartGroup, modifierM726paddingVpY3zN4);
            Function0<ComposeUiNode> constructor = ComposeUiNode.INSTANCE.getConstructor();
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -692256719, "CC(ReusableComposeNode)P(1,2)355@14017L9:Composables.kt#9igjgp");
            if (!(composerStartRestartGroup.getApplier() instanceof Applier)) {
                ComposablesKt.invalidApplier();
            }
            composerStartRestartGroup.startReusableNode();
            if (composerStartRestartGroup.getInserting()) {
                composerStartRestartGroup.createNode(constructor);
            } else {
                composerStartRestartGroup.useNode();
            }
            Composer composerM3857constructorimpl = Updater.m3857constructorimpl(composerStartRestartGroup);
            Updater.m3864setimpl(composerM3857constructorimpl, measurePolicyMaybeCachedBoxMeasurePolicy, ComposeUiNode.INSTANCE.getSetMeasurePolicy());
            Updater.m3864setimpl(composerM3857constructorimpl, currentCompositionLocalMap, ComposeUiNode.INSTANCE.getSetResolvedCompositionLocals());
            Function2<ComposeUiNode, Integer, Unit> setCompositeKeyHash = ComposeUiNode.INSTANCE.getSetCompositeKeyHash();
            if (composerM3857constructorimpl.getInserting() || !Intrinsics.areEqual(composerM3857constructorimpl.rememberedValue(), Integer.valueOf(currentCompositeKeyHash))) {
                composerM3857constructorimpl.updateRememberedValue(Integer.valueOf(currentCompositeKeyHash));
                composerM3857constructorimpl.apply(Integer.valueOf(currentCompositeKeyHash), setCompositeKeyHash);
            }
            Updater.m3864setimpl(composerM3857constructorimpl, modifierMaterializeModifier, ComposeUiNode.INSTANCE.getSetModifier());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -2146730711, "C72@3468L9:Box.kt#2w3rfo");
            BoxScopeInstance boxScopeInstance = BoxScopeInstance.INSTANCE;
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, -1004726521, "C820@33429L74:MainActivity.kt#hkj0so");
            composer2 = composerStartRestartGroup;
            TextKt.m2549TextNvy7gAk(str, null, z ? TextMain : TextDim, null, TextUnitKt.getSp(12), null, null, null, 0L, null, null, 0L, 0, false, 0, 0, null, null, composer2, (i2 & 14) | 24576, 0, 262122);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            composer2.endNode();
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            ComposerKt.sourceInformationMarkerEnd(composer2);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composer2.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda45
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return MainActivityKt.ModeChip$lambda$2(str, z, function0, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ModeChip$lambda$0$0(Function0 function0) {
        function0.invoke();
        return Unit.INSTANCE;
    }

    /* renamed from: ColorDot-3J-VO9M, reason: not valid java name */
    private static final void m7441ColorDot3JVO9M(final long j, final boolean z, final Function0<Unit> function0, Composer composer, final int i) {
        int i2;
        Composer composerStartRestartGroup = composer.startRestartGroup(-1384178657);
        ComposerKt.sourceInformation(composerStartRestartGroup, "C(ColorDot)N(color:c#ui.graphics.Color,selected,onClick)831@33807L13,826@33606L220:MainActivity.kt#hkj0so");
        if ((i & 6) == 0) {
            i2 = (composerStartRestartGroup.changed(j) ? 4 : 2) | i;
        } else {
            i2 = i;
        }
        if ((i & 48) == 0) {
            i2 |= composerStartRestartGroup.changed(z) ? 32 : 16;
        }
        if ((i & AndroidBinXmlParser.Chunk.RES_XML_TYPE_RESOURCE_MAP) == 0) {
            i2 |= composerStartRestartGroup.changedInstance(function0) ? 256 : 128;
        }
        if (!composerStartRestartGroup.shouldExecute((i2 & 147) != 146, i2 & 1)) {
            composerStartRestartGroup.skipToGroupEnd();
        } else {
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventStart(-1384178657, i2, -1, "com.bo.injector.ColorDot (MainActivity.kt:825)");
            }
            Modifier modifierM245borderxT4_qwU = BorderKt.m245borderxT4_qwU(BackgroundKt.m233backgroundbw27NRU(SizeKt.m772size3ABfNKs(Modifier.INSTANCE, Dp.m7004constructorimpl(22.0f)), j, RoundedCornerShapeKt.getCircleShape()), Dp.m7004constructorimpl(z ? 2.0f : 0.0f), Color.INSTANCE.m4456getWhite0d7_KjU(), RoundedCornerShapeKt.getCircleShape());
            ComposerKt.sourceInformationMarkerStart(composerStartRestartGroup, 1244181164, "CC(remember):MainActivity.kt#9igjgp");
            boolean z2 = (i2 & 896) == 256;
            Object objRememberedValue = composerStartRestartGroup.rememberedValue();
            if (z2 || objRememberedValue == Composer.INSTANCE.getEmpty()) {
                objRememberedValue = new Function0() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda22
                    @Override // kotlin.jvm.functions.Function0
                    public final Object invoke() {
                        return MainActivityKt.ColorDot_3J_VO9M$lambda$0$0(function0);
                    }
                };
                composerStartRestartGroup.updateRememberedValue(objRememberedValue);
            }
            ComposerKt.sourceInformationMarkerEnd(composerStartRestartGroup);
            BoxKt.Box(ClickableKt.m268clickableXHw0xAI$default(modifierM245borderxT4_qwU, false, null, null, (Function0) objRememberedValue, 7, null), composerStartRestartGroup, 0);
            if (ComposerKt.isTraceInProgress()) {
                ComposerKt.traceEventEnd();
            }
        }
        ScopeUpdateScope scopeUpdateScopeEndRestartGroup = composerStartRestartGroup.endRestartGroup();
        if (scopeUpdateScopeEndRestartGroup != null) {
            scopeUpdateScopeEndRestartGroup.updateScope(new Function2() { // from class: com.bo.injector.MainActivityKt$$ExternalSyntheticLambda33
                @Override // kotlin.jvm.functions.Function2
                public final Object invoke(Object obj, Object obj2) {
                    return MainActivityKt.ColorDot_3J_VO9M$lambda$1(j, z, function0, i, (Composer) obj, ((Integer) obj2).intValue());
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final Unit ColorDot_3J_VO9M$lambda$0$0(Function0 function0) {
        function0.invoke();
        return Unit.INSTANCE;
    }

    private static final TextFieldColors fieldColors(Composer composer, int i) {
        ComposerKt.sourceInformationMarkerStart(composer, -967563243, "C(fieldColors)836@33896L317:MainActivity.kt#hkj0so");
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventStart(-967563243, i, -1, "com.bo.injector.fieldColors (MainActivity.kt:836)");
        }
        OutlinedTextFieldDefaults outlinedTextFieldDefaults = OutlinedTextFieldDefaults.INSTANCE;
        long j = Accent;
        long j2 = Stroke;
        long j3 = TextMain;
        long j4 = TextDim;
        long j5 = CardSoft;
        TextFieldColors textFieldColorsM2185colors0hiis_0 = outlinedTextFieldDefaults.m2185colors0hiis_0(j3, j3, 0L, 0L, j5, j5, 0L, 0L, j, 0L, null, j, j2, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, j4, j4, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, 0L, composer, 100884534, 432, 27648, 0, 3072, 2122311372, 4095);
        if (ComposerKt.isTraceInProgress()) {
            ComposerKt.traceEventEnd();
        }
        ComposerKt.sourceInformationMarkerEnd(composer);
        return textFieldColorsM2185colors0hiis_0;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String exportToDownloads(Context context, File file, String str) {
        try {
            if (Build.VERSION.SDK_INT >= 29) {
                ContentValues contentValues = new ContentValues();
                contentValues.put("_display_name", str);
                contentValues.put("mime_type", "application/vnd.android.package-archive");
                contentValues.put("relative_path", Environment.DIRECTORY_DOWNLOADS);
                contentValues.put("is_pending", (Integer) 1);
                Uri contentUri = MediaStore.Downloads.getContentUri("external_primary");
                Intrinsics.checkNotNullExpressionValue(contentUri, "getContentUri(...)");
                Uri uriInsert = context.getContentResolver().insert(contentUri, contentValues);
                if (uriInsert == null) {
                    return null;
                }
                OutputStream outputStreamOpenOutputStream = context.getContentResolver().openOutputStream(uriInsert);
                if (outputStreamOpenOutputStream != null) {
                    FileInputStream fileInputStream = outputStreamOpenOutputStream;
                    try {
                        OutputStream outputStream = fileInputStream;
                        fileInputStream = new FileInputStream(file);
                        try {
                            ByteStreamsKt.copyTo$default(fileInputStream, outputStream, 0, 2, null);
                            CloseableKt.closeFinally(fileInputStream, null);
                            CloseableKt.closeFinally(fileInputStream, null);
                        } finally {
                        }
                    } finally {
                    }
                }
                ContentResolver contentResolver = context.getContentResolver();
                ContentValues contentValues2 = new ContentValues();
                contentValues2.put("is_pending", (Integer) 0);
                Unit unit = Unit.INSTANCE;
                contentResolver.update(uriInsert, contentValues2, null, null);
                return "下载/" + str;
            }
            File externalStoragePublicDirectory = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS);
            if (!externalStoragePublicDirectory.exists()) {
                externalStoragePublicDirectory.mkdirs();
            }
            FilesKt.copyTo$default(file, new File(externalStoragePublicDirectory, str), true, 0, 4, null);
            return "下载/" + str;
        } catch (Throwable unused) {
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final File copyToCache(Context context, Uri uri) throws IOException {
        File file = new File(context.getCacheDir(), "target-selected.apk");
        InputStream inputStreamOpenInputStream = context.getContentResolver().openInputStream(uri);
        if (inputStreamOpenInputStream != null) {
            FileOutputStream fileOutputStream = inputStreamOpenInputStream;
            try {
                InputStream inputStream = fileOutputStream;
                fileOutputStream = new FileOutputStream(file);
                try {
                    ByteStreamsKt.copyTo$default(inputStream, fileOutputStream, 0, 2, null);
                    CloseableKt.closeFinally(fileOutputStream, null);
                    CloseableKt.closeFinally(fileOutputStream, null);
                    return file;
                } finally {
                }
            } finally {
            }
        } else {
            throw new IllegalStateException("无法读取所选文件");
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final String queryName(Context context, Uri uri) {
        try {
            Cursor cursorQuery = context.getContentResolver().query(uri, new String[]{"_display_name"}, null, null, null);
            if (cursorQuery != null) {
                Cursor cursor = cursorQuery;
                try {
                    Cursor cursor2 = cursor;
                    if (cursor2.moveToFirst()) {
                        String string = cursor2.getString(0);
                        CloseableKt.closeFinally(cursor, null);
                        return string;
                    }
                    Unit unit = Unit.INSTANCE;
                    CloseableKt.closeFinally(cursor, null);
                } finally {
                }
            }
        } catch (Throwable unused) {
        }
        return null;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final byte[] readAsset(Context context, String str) throws IOException {
        InputStream inputStreamOpen = context.getAssets().open(str);
        try {
            InputStream inputStream = inputStreamOpen;
            Intrinsics.checkNotNull(inputStream);
            byte[] bytes = ByteStreamsKt.readBytes(inputStream);
            CloseableKt.closeFinally(inputStreamOpen, null);
            return bytes;
        } finally {
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final PrivateKey loadKey(Context context) throws InvalidKeySpecException, IOException {
        PrivateKey privateKeyGeneratePrivate = KeyFactory.getInstance("RSA").generatePrivate(new PKCS8EncodedKeySpec(readAsset(context, "signer.pk8")));
        Intrinsics.checkNotNullExpressionValue(privateKeyGeneratePrivate, "generatePrivate(...)");
        return privateKeyGeneratePrivate;
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final X509Certificate loadCert(Context context) throws IOException, CertificateException {
        Certificate certificateGenerateCertificate = CertificateFactory.getInstance("X.509").generateCertificate(new ByteArrayInputStream(readAsset(context, "signer.crt.der")));
        Intrinsics.checkNotNull(certificateGenerateCertificate, "null cannot be cast to non-null type java.security.cert.X509Certificate");
        return (X509Certificate) certificateGenerateCertificate;
    }

    private static final void installApk(Context context, File file) {
        Uri uriUriFor = ApkFileProvider.uriFor(file);
        Intent intent = new Intent("android.intent.action.VIEW");
        intent.setDataAndType(uriUriFor, "application/vnd.android.package-archive");
        intent.addFlags(268435457);
        intent.setClipData(ClipData.newRawUri("", uriUriFor));
        context.startActivity(intent);
    }

    private static final void openOverlaySettings(Context context, String str) {
        Intent intent;
        String str2 = str;
        if (str2 == null || str2.length() == 0) {
            intent = new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION");
        } else {
            intent = new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION", Uri.parse("package:" + str));
        }
        intent.addFlags(268435456);
        try {
            context.startActivity(intent);
        } catch (Throwable unused) {
            context.startActivity(new Intent("android.settings.action.MANAGE_OVERLAY_PERMISSION").addFlags(268435456));
        }
    }

    private static final void launchApp(Context context, String str) {
        Intent launchIntentForPackage;
        String str2 = str;
        if (str2 == null || str2.length() == 0 || (launchIntentForPackage = context.getPackageManager().getLaunchIntentForPackage(str)) == null) {
            return;
        }
        launchIntentForPackage.addFlags(268435456);
        context.startActivity(launchIntentForPackage);
    }
}
