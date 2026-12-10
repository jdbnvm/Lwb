package com.p007bo.injector;

import android.content.Context;
import android.net.Uri;
import androidx.compose.runtime.MutableState;
import com.p007bo.injector.core.Injector;
import java.io.File;
import kotlin.Metadata;
import kotlin.ResultKt;
import kotlin.Unit;
import kotlin.coroutines.Continuation;
import kotlin.coroutines.intrinsics.IntrinsicsKt;
import kotlin.coroutines.jvm.internal.DebugMetadata;
import kotlin.coroutines.jvm.internal.SpillingKt;
import kotlin.coroutines.jvm.internal.SuspendLambda;
import kotlin.jvm.functions.Function2;
import kotlinx.coroutines.BuildersKt;
import kotlinx.coroutines.CoroutineScope;
import kotlinx.coroutines.Dispatchers;

/* compiled from: MainActivity.kt */
@Metadata(m216d1 = {"\u0000\n\n\u0000\n\u0002\u0010\u0002\n\u0002\u0018\u0002\u0010\u0000\u001a\u00020\u0001*\u00020\u0002H\n"}, m217d2 = {"<anonymous>", "", "Lkotlinx/coroutines/CoroutineScope;"}, m218k = 3, m219mv = {2, 4, 0}, m221xi = 1328)
@DebugMetadata(m227c = "com.bo.injector.MainActivityKt$Screen$analyze$1", m228f = "MainActivity.kt", m229i = {1}, m230l = {168, 172}, m231m = "invokeSuspend", m232n = {"f"}, m233nl = {169, 173}, m234s = {"L$0"}, m235v = 2)
/* loaded from: classes2.dex */
final class MainActivityKt$Screen$analyze$1 extends SuspendLambda implements Function2<CoroutineScope, Continuation<? super Unit>, Object> {
    final /* synthetic */ MutableState<Boolean> $busy$delegate;
    final /* synthetic */ Context $ctx;
    final /* synthetic */ MutableState<String> $error$delegate;
    final /* synthetic */ MutableState<Injector.Info> $info$delegate;
    final /* synthetic */ MutableState<File> $outApk$delegate;
    final /* synthetic */ MutableState<File> $picked$delegate;
    final /* synthetic */ MutableState<String> $pickedName$delegate;
    final /* synthetic */ MutableState<String> $status$delegate;
    final /* synthetic */ Uri $uri;
    Object L$0;
    int label;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    MainActivityKt$Screen$analyze$1(Context context, Uri uri, MutableState<Boolean> mutableState, MutableState<String> mutableState2, MutableState<File> mutableState3, MutableState<Injector.Info> mutableState4, MutableState<String> mutableState5, MutableState<File> mutableState6, MutableState<String> mutableState7, Continuation<? super MainActivityKt$Screen$analyze$1> continuation) {
        super(2, continuation);
        this.$ctx = context;
        this.$uri = uri;
        this.$busy$delegate = mutableState;
        this.$error$delegate = mutableState2;
        this.$outApk$delegate = mutableState3;
        this.$info$delegate = mutableState4;
        this.$status$delegate = mutableState5;
        this.$picked$delegate = mutableState6;
        this.$pickedName$delegate = mutableState7;
    }

    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    public final Continuation<Unit> create(Object obj, Continuation<?> continuation) {
        return new MainActivityKt$Screen$analyze$1(this.$ctx, this.$uri, this.$busy$delegate, this.$error$delegate, this.$outApk$delegate, this.$info$delegate, this.$status$delegate, this.$picked$delegate, this.$pickedName$delegate, continuation);
    }

    @Override // kotlin.jvm.functions.Function2
    public final Object invoke(CoroutineScope coroutineScope, Continuation<? super Unit> continuation) {
        return ((MainActivityKt$Screen$analyze$1) create(coroutineScope, continuation)).invokeSuspend(Unit.INSTANCE);
    }

    /* JADX WARN: Code restructure failed: missing block: B:20:0x009c, code lost:
    
        if (r9 == r0) goto L21;
     */
    /* JADX WARN: Code restructure failed: missing block: B:21:0x009e, code lost:
    
        return r0;
     */
    /* JADX WARN: Code restructure failed: missing block: B:24:0x005d, code lost:
    
        if (r9 != r0) goto L16;
     */
    @Override // kotlin.coroutines.jvm.internal.BaseContinuationImpl
    /*
        Code decompiled incorrectly, please refer to instructions dump.
    */
    public final Object invokeSuspend(Object obj) {
        String queryName;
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
            this.$info$delegate.setValue(null);
            this.$status$delegate.setValue("读取文件…");
            this.label = 1;
            obj = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$analyze$1$f$1(this.$ctx, this.$uri, null), this);
        } else {
            if (i != 1) {
                if (i != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                ResultKt.throwOnFailure(obj);
                this.$info$delegate.setValue((Injector.Info) obj);
                this.$status$delegate.setValue("就绪，可以注入");
                MainActivityKt.Screen$lambda$2(this.$busy$delegate, false);
                return Unit.INSTANCE;
            }
            ResultKt.throwOnFailure(obj);
        }
        File file = (File) obj;
        this.$picked$delegate.setValue(file);
        MutableState<String> mutableState = this.$pickedName$delegate;
        queryName = MainActivityKt.queryName(this.$ctx, this.$uri);
        if (queryName == null) {
            queryName = file.getName();
        }
        mutableState.setValue(queryName);
        this.$status$delegate.setValue("解析清单…");
        this.L$0 = SpillingKt.nullOutSpilledVariable(file);
        this.label = 2;
        obj = BuildersKt.withContext(Dispatchers.getIO(), new MainActivityKt$Screen$analyze$1$i$1(file, null), this);
    }
}
