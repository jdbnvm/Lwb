package com.p007bo.injector;

import android.content.Context;
import androidx.compose.runtime.MutableState;
import com.p007bo.injector.core.Injector;
import com.p007bo.injector.core.Signer;
import java.io.File;
import java.security.PrivateKey;
import java.security.cert.X509Certificate;
import java.util.List;
import java.util.Map;
import kotlin.Metadata;
import kotlin.Pair;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlin.jvm.internal.Intrinsics;
import kotlin.jvm.internal.Ref;
import kotlin.text.Charsets;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineDispatcher;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;
import org.json.JSONObject;

/* compiled from: MainActivity.kt */
@Metadata(m216d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, m217d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, m218k = 3, m219mv = {2, 4, 0}, m221xi = 1328)
@DebugMetadata(m227c = "com.bo.injector.MainActivityKt$Screen$generate$1", m228f = "MainActivity.kt", m229i = {0, 0, 0, 0, 1, 1, 1, 1, 1, 2, 2, 2, 2, 2, 2, 3, 3, 3, 3, 3, 3, 3, 4, 4, 4, 4, 4, 4, 4, 4, 4, 4}, m230l = {197, 198, 199, 200, 230}, m231m = "invokeSuspend", m232n = {"outDir", "unsigned", "baseName", "signed", "outDir", "unsigned", "baseName", "signed", "payload", "outDir", "unsigned", "baseName", "signed", "payload", "nativeLib", "outDir", "unsigned", "baseName", "signed", "payload", "nativeLib", "nativeLib32", "outDir", "unsigned", "baseName", "signed", "payload", "nativeLib", "nativeLib32", "icons", "cfg", "saved"}, m233nl = {198, 199, 200, 220, 238}, m234s = {"L$0", "L$1", "L$2", "L$3", "L$0", "L$1", "L$2", "L$3", "L$4", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$0", "L$1", "L$2", "L$3", "L$4", "L$5", "L$6", "L$7", "L$8", "L$9"}, m235v = 2)
/* loaded from: classes2.dex */
final class MainActivityKt$Screen$generate$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Integer> $ballIdx$delegate;
    final /* synthetic */ MutableState<Integer> $bgIdx$delegate;
    final /* synthetic */ MutableState<Boolean> $busy$delegate;
    final /* synthetic */ MutableState<Integer> $colorIdx$delegate;
    final /* synthetic */ Context $ctx;
    final /* synthetic */ MutableState<byte[]> $customBall$delegate;
    final /* synthetic */ MutableState<byte[]> $customBg$delegate;
    final /* synthetic */ MutableState<String> $error$delegate;
    final /* synthetic */ MutableState<Boolean> $hookNet$delegate;

    /* renamed from: $i */
    final /* synthetic */ Injector.Info f252$i;
    final /* synthetic */ MutableState<Integer> $mode$delegate;
    final /* synthetic */ MutableState<File> $outApk$delegate;
    final /* synthetic */ MutableState<String> $savedName$delegate;
    final /* synthetic */ File $src;
    final /* synthetic */ MutableState<String> $status$delegate;
    Object L$0;
    Object L$1;
    Object L$2;
    Object L$3;
    Object L$4;
    Object L$5;
    Object L$6;
    Object L$7;
    Object L$8;
    Object L$9;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityKt$Screen$generate$1(Context context, Injector.Info info, MutableState<Boolean> mutableState, MutableState<String> mutableState2, MutableState<File> mutableState3, MutableState<String> mutableState4, MutableState<Integer> mutableState5, MutableState<byte[]> mutableState6, MutableState<Integer> mutableState7, MutableState<byte[]> mutableState8, MutableState<Integer> mutableState9, MutableState<Integer> mutableState10, MutableState<Boolean> mutableState11, File file, MutableState<String> mutableState12, Continuation<? super MainActivityKt$Screen$generate$1> continuation) {
        super(2, continuation);
        this.$ctx = context;
        this.f252$i = info;
        this.$busy$delegate = mutableState;
        this.$error$delegate = mutableState2;
        this.$outApk$delegate = mutableState3;
        this.$status$delegate = mutableState4;
        this.$ballIdx$delegate = mutableState5;
        this.$customBall$delegate = mutableState6;
        this.$bgIdx$delegate = mutableState7;
        this.$customBg$delegate = mutableState8;
        this.$colorIdx$delegate = mutableState9;
        this.$mode$delegate = mutableState10;
        this.$hookNet$delegate = mutableState11;
        this.$src = file;
        this.$savedName$delegate = mutableState12;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MainActivityKt$Screen$generate$1(this.$ctx, this.f252$i, this.$busy$delegate, this.$error$delegate, this.$outApk$delegate, this.$status$delegate, this.$ballIdx$delegate, this.$customBall$delegate, this.$bgIdx$delegate, this.$customBg$delegate, this.$colorIdx$delegate, this.$mode$delegate, this.$hookNet$delegate, this.$src, this.$savedName$delegate, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((MainActivityKt$Screen$generate$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Removed duplicated region for block: B:24:0x0222  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x0232  */
    /* JADX WARN: Removed duplicated region for block: B:31:0x02d0  */
    /* JADX WARN: Removed duplicated region for block: B:32:0x0235  */
    /* JADX WARN: Removed duplicated region for block: B:33:0x0225  */
    /* JADX WARN: Removed duplicated region for block: B:39:0x01ea  */
    /* JADX WARN: Removed duplicated region for block: B:45:0x01a1  */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object invokeSuspend(Object obj) {
        File file;
        Object withContext;
        String str;
        File file2;
        File file3;
        Object withContext2;
        File file4;
        byte[] bArr;
        Object withContext3;
        byte[] bArr2;
        byte[] bArr3;
        File file5;
        File file6;
        Object withContext4;
        byte[] bArr4;
        byte[] bArr5;
        byte[] bArr6;
        File file7;
        List list;
        int Screen$lambda$25;
        int Screen$lambda$28;
        boolean Screen$lambda$31;
        CoroutineDispatcher io;
        C08871 c08871;
        Ref.ObjectRef objectRef;
        File file8;
        Object coroutine_suspended = IntrinsicsKt.getCOROUTINE_SUSPENDED();
        int i = this.label;
        try {
        } finally {
            try {
                MainActivityKt.Screen$lambda$2(this.$busy$delegate, false);
                return Unit.INSTANCE;
            } catch (Throwable th) {
            }
        }
        if (i == 0) {
            ResultKt.throwOnFailure(obj);
            MainActivityKt.Screen$lambda$2(this.$busy$delegate, true);
            this.$error$delegate.setValue(null);
            this.$outApk$delegate.setValue(null);
            this.$status$delegate.setValue("注入清单与 payload…");
            File file9 = new File(this.$ctx.getCacheDir(), "build");
            file9.mkdirs();
            file = new File(file9, "unsigned.apk");
            String str2 = this.f252$i.pkg + "-injected.apk";
            File file10 = new File(file9, str2);
            this.L$0 = SpillingKt.nullOutSpilledVariable(file9);
            this.L$1 = file;
            this.L$2 = str2;
            this.L$3 = file10;
            this.label = 1;
            withContext = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$generate$1$payload$1(this.$ctx, null), this);
            if (withContext != coroutine_suspended) {
                str = str2;
                file2 = file9;
                file3 = file10;
            }
            return coroutine_suspended;
        }
        if (i != 1) {
            if (i == 2) {
                bArr = (byte[]) this.L$4;
                File file11 = (File) this.L$3;
                str = (String) this.L$2;
                file = (File) this.L$1;
                file2 = (File) this.L$0;
                ResultKt.throwOnFailure(obj);
                file4 = file11;
                withContext2 = obj;
                byte[] bArr7 = (byte[]) withContext2;
                this.L$0 = SpillingKt.nullOutSpilledVariable(file2);
                this.L$1 = file;
                this.L$2 = str;
                this.L$3 = file4;
                this.L$4 = bArr;
                this.L$5 = bArr7;
                this.label = 3;
                withContext3 = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$generate$1$nativeLib32$1(this.$ctx, null), this);
                if (withContext3 != coroutine_suspended) {
                    bArr2 = bArr;
                    bArr3 = bArr7;
                    file5 = file;
                    file6 = file2;
                    byte[] bArr8 = (byte[]) withContext3;
                    this.L$0 = SpillingKt.nullOutSpilledVariable(file6);
                    this.L$1 = file5;
                    this.L$2 = str;
                    this.L$3 = file4;
                    this.L$4 = bArr2;
                    this.L$5 = bArr3;
                    this.L$6 = bArr8;
                    this.label = 4;
                    withContext4 = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$generate$1$icons$1(this.$ctx, this.$ballIdx$delegate, this.$customBall$delegate, this.$bgIdx$delegate, this.$customBg$delegate, null), this);
                    if (withContext4 != coroutine_suspended) {
                    }
                }
                return coroutine_suspended;
            }
            if (i == 3) {
                bArr3 = (byte[]) this.L$5;
                byte[] bArr9 = (byte[]) this.L$4;
                File file12 = (File) this.L$3;
                str = (String) this.L$2;
                file5 = (File) this.L$1;
                file6 = (File) this.L$0;
                ResultKt.throwOnFailure(obj);
                file4 = file12;
                bArr2 = bArr9;
                withContext3 = obj;
                byte[] bArr82 = (byte[]) withContext3;
                this.L$0 = SpillingKt.nullOutSpilledVariable(file6);
                this.L$1 = file5;
                this.L$2 = str;
                this.L$3 = file4;
                this.L$4 = bArr2;
                this.L$5 = bArr3;
                this.L$6 = bArr82;
                this.label = 4;
                withContext4 = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$generate$1$icons$1(this.$ctx, this.$ballIdx$delegate, this.$customBall$delegate, this.$bgIdx$delegate, this.$customBg$delegate, null), this);
                if (withContext4 != coroutine_suspended) {
                    bArr4 = bArr3;
                    bArr5 = bArr82;
                    bArr6 = bArr2;
                    file7 = file4;
                    String str3 = str;
                    File file13 = file5;
                    Map map = (Map) withContext4;
                    JSONObject jSONObject = new JSONObject();
                    MutableState<Integer> mutableState = this.$colorIdx$delegate;
                    MutableState<Integer> mutableState2 = this.$mode$delegate;
                    MutableState<Boolean> mutableState3 = this.$hookNet$delegate;
                    list = MainActivityKt.presets;
                    Screen$lambda$25 = MainActivityKt.Screen$lambda$25(mutableState);
                    jSONObject.put("color", ((Pair) list.get(Screen$lambda$25)).getFirst());
                    Screen$lambda$28 = MainActivityKt.Screen$lambda$28(mutableState2);
                    jSONObject.put("mode", Screen$lambda$28 != 0 ? "system" : "app");
                    Screen$lambda$31 = MainActivityKt.Screen$lambda$31(mutableState3);
                    jSONObject.put("net", !Screen$lambda$31 ? "1" : "0");
                    jSONObject.put("size", 56);
                    jSONObject.put("x", 16);
                    jSONObject.put("y", 220);
                    String jSONObject2 = jSONObject.toString();
                    Intrinsics.checkNotNullExpressionValue(jSONObject2, "toString(...)");
                    byte[] bytes = jSONObject2.getBytes(Charsets.UTF_8);
                    Intrinsics.checkNotNullExpressionValue(bytes, "getBytes(...)");
                    Ref.ObjectRef objectRef2 = new Ref.ObjectRef();
                    io = Dispatchers.getIO();
                    c08871 = new C08871(this.$src, file13, this.f252$i, bArr6, bytes, bArr4, bArr5, map, this.$ctx, file7, objectRef2, str3, this.$hookNet$delegate, null);
                    File file14 = file7;
                    this.L$0 = SpillingKt.nullOutSpilledVariable(file6);
                    this.L$1 = SpillingKt.nullOutSpilledVariable(file13);
                    this.L$2 = SpillingKt.nullOutSpilledVariable(str3);
                    this.L$3 = file14;
                    this.L$4 = SpillingKt.nullOutSpilledVariable(bArr6);
                    this.L$5 = SpillingKt.nullOutSpilledVariable(bArr4);
                    this.L$6 = SpillingKt.nullOutSpilledVariable(bArr5);
                    this.L$7 = SpillingKt.nullOutSpilledVariable(map);
                    this.L$8 = SpillingKt.nullOutSpilledVariable(bytes);
                    this.L$9 = objectRef2;
                    this.label = 5;
                    if (BuildersKt.withContext(io, c08871, this) != coroutine_suspended) {
                    }
                }
                return coroutine_suspended;
            }
            if (i != 4) {
                if (i != 5) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                objectRef = (Ref.ObjectRef) this.L$9;
                file8 = (File) this.L$3;
                ResultKt.throwOnFailure(obj);
                this.$savedName$delegate.setValue((String) objectRef.element);
                this.$outApk$delegate.setValue(file8);
                this.$status$delegate.setValue("已生成并签名（v1/v2/v3）");
                MainActivityKt.Screen$lambda$2(this.$busy$delegate, false);
                return Unit.INSTANCE;
            }
            byte[] bArr10 = (byte[]) this.L$6;
            byte[] bArr11 = (byte[]) this.L$5;
            byte[] bArr12 = (byte[]) this.L$4;
            File file15 = (File) this.L$3;
            str = (String) this.L$2;
            file5 = (File) this.L$1;
            file6 = (File) this.L$0;
            ResultKt.throwOnFailure(obj);
            withContext4 = obj;
            bArr5 = bArr10;
            bArr4 = bArr11;
            bArr6 = bArr12;
            file7 = file15;
            String str32 = str;
            File file132 = file5;
            Map map2 = (Map) withContext4;
            JSONObject jSONObject3 = new JSONObject();
            MutableState<Integer> mutableState4 = this.$colorIdx$delegate;
            MutableState<Integer> mutableState22 = this.$mode$delegate;
            MutableState<Boolean> mutableState32 = this.$hookNet$delegate;
            list = MainActivityKt.presets;
            Screen$lambda$25 = MainActivityKt.Screen$lambda$25(mutableState4);
            jSONObject3.put("color", ((Pair) list.get(Screen$lambda$25)).getFirst());
            Screen$lambda$28 = MainActivityKt.Screen$lambda$28(mutableState22);
            jSONObject3.put("mode", Screen$lambda$28 != 0 ? "system" : "app");
            Screen$lambda$31 = MainActivityKt.Screen$lambda$31(mutableState32);
            jSONObject3.put("net", !Screen$lambda$31 ? "1" : "0");
            jSONObject3.put("size", 56);
            jSONObject3.put("x", 16);
            jSONObject3.put("y", 220);
            String jSONObject22 = jSONObject3.toString();
            Intrinsics.checkNotNullExpressionValue(jSONObject22, "toString(...)");
            byte[] bytes2 = jSONObject22.getBytes(Charsets.UTF_8);
            Intrinsics.checkNotNullExpressionValue(bytes2, "getBytes(...)");
            Ref.ObjectRef objectRef22 = new Ref.ObjectRef();
            io = Dispatchers.getIO();
            c08871 = new C08871(this.$src, file132, this.f252$i, bArr6, bytes2, bArr4, bArr5, map2, this.$ctx, file7, objectRef22, str32, this.$hookNet$delegate, null);
            File file142 = file7;
            this.L$0 = SpillingKt.nullOutSpilledVariable(file6);
            this.L$1 = SpillingKt.nullOutSpilledVariable(file132);
            this.L$2 = SpillingKt.nullOutSpilledVariable(str32);
            this.L$3 = file142;
            this.L$4 = SpillingKt.nullOutSpilledVariable(bArr6);
            this.L$5 = SpillingKt.nullOutSpilledVariable(bArr4);
            this.L$6 = SpillingKt.nullOutSpilledVariable(bArr5);
            this.L$7 = SpillingKt.nullOutSpilledVariable(map2);
            this.L$8 = SpillingKt.nullOutSpilledVariable(bytes2);
            this.L$9 = objectRef22;
            this.label = 5;
            if (BuildersKt.withContext(io, c08871, this) != coroutine_suspended) {
                objectRef = objectRef22;
                file8 = file142;
                this.$savedName$delegate.setValue((String) objectRef.element);
                this.$outApk$delegate.setValue(file8);
                this.$status$delegate.setValue("已生成并签名（v1/v2/v3）");
                MainActivityKt.Screen$lambda$2(this.$busy$delegate, false);
                return Unit.INSTANCE;
            }
            return coroutine_suspended;
        }
        file3 = (File) this.L$3;
        str = (String) this.L$2;
        file = (File) this.L$1;
        file2 = (File) this.L$0;
        ResultKt.throwOnFailure(obj);
        withContext = obj;
        byte[] bArr13 = (byte[]) withContext;
        this.L$0 = SpillingKt.nullOutSpilledVariable(file2);
        this.L$1 = file;
        this.L$2 = str;
        this.L$3 = file3;
        this.L$4 = bArr13;
        this.label = 2;
        withContext2 = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$generate$1$nativeLib$1(this.$ctx, null), this);
        if (withContext2 != coroutine_suspended) {
            file4 = file3;
            bArr = bArr13;
            byte[] bArr72 = (byte[]) withContext2;
            this.L$0 = SpillingKt.nullOutSpilledVariable(file2);
            this.L$1 = file;
            this.L$2 = str;
            this.L$3 = file4;
            this.L$4 = bArr;
            this.L$5 = bArr72;
            this.label = 3;
            withContext3 = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$generate$1$nativeLib32$1(this.$ctx, null), this);
            if (withContext3 != coroutine_suspended) {
            }
        }
        return coroutine_suspended;
    }

    /* compiled from: MainActivity.kt */
    @Metadata(m216d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, m217d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, m218k = 3, m219mv = {2, 4, 0}, m221xi = 1328)
    @DebugMetadata(m227c = "com.bo.injector.MainActivityKt$Screen$generate$1$1", m228f = "MainActivity.kt", m229i = {}, m230l = {}, m231m = "invokeSuspend", m232n = {}, m233nl = {}, m234s = {}, m235v = 2)
    /* renamed from: com.bo.injector.MainActivityKt$Screen$generate$1$1 */
    static final class C08871 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
        final /* synthetic */ String $baseName;
        final /* synthetic */ byte[] $cfg;
        final /* synthetic */ Context $ctx;
        final /* synthetic */ MutableState<Boolean> $hookNet$delegate;

        /* renamed from: $i */
        final /* synthetic */ Injector.Info f253$i;
        final /* synthetic */ Map<String, byte[]> $icons;
        final /* synthetic */ byte[] $nativeLib;
        final /* synthetic */ byte[] $nativeLib32;
        final /* synthetic */ byte[] $payload;
        final /* synthetic */ Ref.ObjectRef<String> $saved;
        final /* synthetic */ File $signed;
        final /* synthetic */ File $src;
        final /* synthetic */ File $unsigned;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        C08871(File file, File file2, Injector.Info info, byte[] bArr, byte[] bArr2, byte[] bArr3, byte[] bArr4, Map<String, byte[]> map, Context context, File file3, Ref.ObjectRef<String> objectRef, String str, MutableState<Boolean> mutableState, Continuation<? super C08871> continuation) {
            super(2, continuation);
            this.$src = file;
            this.$unsigned = file2;
            this.f253$i = info;
            this.$payload = bArr;
            this.$cfg = bArr2;
            this.$nativeLib = bArr3;
            this.$nativeLib32 = bArr4;
            this.$icons = map;
            this.$ctx = context;
            this.$signed = file3;
            this.$saved = objectRef;
            this.$baseName = str;
            this.$hookNet$delegate = mutableState;
        }

        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
            return new C08871(this.$src, this.$unsigned, this.f253$i, this.$payload, this.$cfg, this.$nativeLib, this.$nativeLib32, this.$icons, this.$ctx, this.$signed, this.$saved, this.$baseName, this.$hookNet$delegate, continuation);
        }

        @Override // kotlin.jvm.functions.Function2
        public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
            return ((C08871) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
        }

        /* JADX WARN: Type inference failed for: r10v3, types: [T, java.lang.String] */
        @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
        public final Object invokeSuspend(Object obj) {
            boolean Screen$lambda$31;
            PrivateKey loadKey;
            X509Certificate loadCert;
            ?? exportToDownloads;
            IntrinsicsKt.getCOROUTINE_SUSPENDED();
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            ResultKt.throwOnFailure(obj);
            File file = this.$src;
            File file2 = this.$unsigned;
            String str = this.f253$i.pkg;
            if (str == null) {
                str = "app";
            }
            String newAuthority = Injector.newAuthority(str);
            byte[] bArr = this.$payload;
            byte[] bArr2 = this.$cfg;
            byte[] bArr3 = this.$nativeLib;
            byte[] bArr4 = this.$nativeLib32;
            Map<String, byte[]> map = this.$icons;
            Screen$lambda$31 = MainActivityKt.Screen$lambda$31(this.$hookNet$delegate);
            Injector.inject(file, file2, newAuthority, bArr, bArr2, bArr3, bArr4, map, Screen$lambda$31);
            loadKey = MainActivityKt.loadKey(this.$ctx);
            loadCert = MainActivityKt.loadCert(this.$ctx);
            Signer.sign(this.$unsigned, this.$signed, loadKey, loadCert, this.f253$i.minSdk);
            this.$unsigned.delete();
            Ref.ObjectRef<String> objectRef = this.$saved;
            exportToDownloads = MainActivityKt.exportToDownloads(this.$ctx, this.$signed, this.$baseName);
            objectRef.element = exportToDownloads;
            return Unit.INSTANCE;
        }
    }
}
