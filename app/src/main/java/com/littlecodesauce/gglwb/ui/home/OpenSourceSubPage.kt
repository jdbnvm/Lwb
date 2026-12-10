package com.littlecodesauce.gglwb.ui.home

import android.content.Intent
import android.net.Uri
import androidx.compose.foundation.Image
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.aspectRatio
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.navigationBarsPadding
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.items
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.rounded.OpenInNew
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.unit.dp
import com.littlecodesauce.gglwb.R
import com.littlecodesauce.gglwb.core.Session
import com.littlecodesauce.gglwb.ui.components.GgBadge
import com.littlecodesauce.gglwb.ui.components.GgSurfaceCard
import com.littlecodesauce.gglwb.ui.components.fsp
import com.littlecodesauce.gglwb.ui.components.ggPageBackdrop
import com.littlecodesauce.gglwb.ui.components.tr
import com.littlecodesauce.gglwb.ui.theme.GgBorder
import com.littlecodesauce.gglwb.ui.theme.GgIconSize
import com.littlecodesauce.gglwb.ui.theme.GgShapes
import com.littlecodesauce.gglwb.ui.theme.GgSpacing
import com.littlecodesauce.gglwb.ui.theme.Rose

/** 开源项目条目：名称 + 仓库地址 */
internal data class OpenSourceEntry(val name: String, val link: String)

/**
 * ggLwb 用到的全部开源项目（按交付清单一字不差录入，仅去掉序号与点号）。
 */
internal val GG_OPEN_SOURCE_ENTRIES: List<OpenSourceEntry> = listOf(
    OpenSourceEntry("scanmem", "https://github.com/scanmem/scanmem"),
    OpenSourceEntry("apk-medit", "https://github.com/sterrasec/apk-medit"),
    OpenSourceEntry("android-memorytool", "https://github.com/Anonym0usWork1221/android-memorytool"),
    OpenSourceEntry("ugtrain", "https://github.com/ugtrain/ugtrain"),
    OpenSourceEntry("AndroidMemTracer", "https://github.com/boswelyu/AndroidMemTracer"),
    OpenSourceEntry("GameConqueror", "https://github.com/scanmem/scanmem"),
    OpenSourceEntry("ShadowHook", "https://github.com/bytedance/android-inline-hook"),
    OpenSourceEntry("ByteHook", "https://github.com/bytedance/bhook"),
    OpenSourceEntry("Dobby", "https://github.com/jmpews/Dobby"),
    OpenSourceEntry("Frida", "https://github.com/frida/frida"),
    OpenSourceEntry("frida-core", "https://github.com/frida/frida-core"),
    OpenSourceEntry("SandHook", "https://github.com/asLody/SandHook"),
    OpenSourceEntry("epic", "https://github.com/tiann/epic"),
    OpenSourceEntry("YAHFA", "https://github.com/rk700/YAHFA"),
    OpenSourceEntry("Whale", "https://github.com/Solodit/Whale"),
    OpenSourceEntry("And64InlineHook", "https://github.com/Rprop/And64InlineHook"),
    OpenSourceEntry("inline-hook", "https://github.com/liuyx/inline-hook"),
    OpenSourceEntry("LSPosed", "https://github.com/LSPosed/LSPosed"),
    OpenSourceEntry("Capstone", "https://github.com/capstone-engine/capstone"),
    OpenSourceEntry("Keystone", "https://github.com/keystone-engine/keystone"),
    OpenSourceEntry("Unicorn", "https://github.com/unicorn-engine/unicorn"),
    OpenSourceEntry("Zydis", "https://github.com/zyantific/zydis"),
    OpenSourceEntry("LLVM", "https://github.com/llvm/llvm-project"),
    OpenSourceEntry("LIEF", "https://github.com/lief-project/LIEF"),
    OpenSourceEntry("pyelftools", "https://github.com/eliben/pyelftools"),
    OpenSourceEntry("libelfin", "https://github.com/aclements/libelfin"),
    OpenSourceEntry("jadx", "https://github.com/skylot/jadx"),
    OpenSourceEntry("Apktool", "https://github.com/iBotPeaches/Apktool"),
    OpenSourceEntry("androguard", "https://github.com/androguard/androguard"),
    OpenSourceEntry("Android-Disassembler", "https://github.com/yhs0602/Android-Disassembler"),
    OpenSourceEntry("xDL", "https://github.com/hexhacking/xDL"),
    OpenSourceEntry("KernelPatch", "https://github.com/tiann/KernelPatch"),
    OpenSourceEntry("Magisk", "https://github.com/topjohnwu/Magisk"),
    OpenSourceEntry("libsuperuser", "https://github.com/Chainfire/libsuperuser"),
    OpenSourceEntry("Termux", "https://github.com/termux/termux-app"),
    OpenSourceEntry("Renef", "https://github.com/Ahmeth4n/renef"),
    OpenSourceEntry("LuaJIT", "https://github.com/LuaJIT/LuaJIT"),
    OpenSourceEntry("lua", "https://github.com/lua/lua"),
    OpenSourceEntry("cpython", "https://github.com/python/cpython"),
    OpenSourceEntry("Compose Multiplatform", "https://github.com/JetBrains/compose-multiplatform"),
    OpenSourceEntry("kotlinx.coroutines", "https://github.com/Kotlin/kotlinx.coroutines"),
    OpenSourceEntry("nlohmann/json", "https://github.com/nlohmann/json"),
    OpenSourceEntry("Protocol Buffers", "https://github.com/protocolbuffers/protobuf"),
    OpenSourceEntry("FlatBuffers", "https://github.com/google/flatbuffers"),
    OpenSourceEntry("zstd", "https://github.com/facebook/zstd"),
    OpenSourceEntry("zlib", "https://github.com/madler/zlib"),
    OpenSourceEntry("Brotli", "https://github.com/google/brotli"),
    OpenSourceEntry("CMake", "https://github.com/Kitware/CMake"),
    OpenSourceEntry("googletest", "https://github.com/google/googletest"),
    OpenSourceEntry("Catch2", "https://github.com/catchorg/Catch2"),
    OpenSourceEntry("梁文博", "https://37lnivuyztflhvunsbu.traesite.cn/"),
    OpenSourceEntry("9号技师", "https://github.com/openwebsite")
)

private fun openLink(context: android.content.Context, link: String) {
    val uri = runCatching { Uri.parse(link) }.getOrNull()
    if (uri == null || link.isBlank()) {
        Session.toast("链接无效")
        return
    }
    val intent = Intent(Intent.ACTION_VIEW, uri).addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
    runCatching { context.startActivity(intent) }.onFailure {
        Session.toast("没有可打开该链接的应用")
    }
}

@Composable
internal fun HomeOpenSourceSubPage(onBack: () -> Unit) {
    val context = LocalContext.current

    Column(
        modifier = Modifier
            .fillMaxSize()
            .ggPageBackdrop()
            .navigationBarsPadding()
    ) {
        HomeSubPageTopBar(
            title = "开源",
            onBack = onBack,
            trailing = {
                GgBadge(
                    text = "${GG_OPEN_SOURCE_ENTRIES.size} 项",
                    textColor = Rose.Primary,
                    shape = GgShapes.Xs,
                    fontSize = 10.5f,
                    fontWeight = FontWeight.SemiBold,
                    horizontalPadding = 7.dp,
                    verticalPadding = GgSpacing.Xxs
                )
            }
        )

        LazyColumn(
            modifier = Modifier
                .weight(1f)
                .fillMaxWidth(),
            contentPadding = PaddingValues(start = 16.dp, end = 16.dp, top = 4.dp, bottom = 28.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp)
        ) {
            item("os_intro") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    Column(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(horizontal = 18.dp, vertical = 14.dp)
                    ) {
                        Text(
                            text = tr("开源项目"),
                            color = Rose.Text,
                            fontSize = fsp(15f),
                            fontWeight = FontWeight.Medium
                        )
                        Spacer(Modifier.height(3.dp))
                        Text(
                            text = tr("以下开源项目共同拼装出 ggLwb，点击条目可打开对应仓库"),
                            color = Rose.TextSecond,
                            fontSize = fsp(12f),
                            lineHeight = fsp(16.5f)
                        )
                    }
                }
            }

            items(GG_OPEN_SOURCE_ENTRIES, key = { "${it.name}|${it.link}" }) { entry ->
                GgSurfaceCard(
                    shape = GgShapes.Lg,
                    borderWidth = GgBorder.Thin,
                    contentPadding = PaddingValues(vertical = 6.dp),
                    onClick = { openLink(context, entry.link) }
                ) {
                    Row(
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(horizontal = 16.dp, vertical = 6.dp),
                        verticalAlignment = Alignment.CenterVertically
                    ) {
                        Column(Modifier.weight(1f)) {
                            Text(
                                text = entry.name,
                                color = Rose.Text,
                                fontSize = fsp(14f),
                                fontWeight = FontWeight.Medium,
                                maxLines = 1,
                                overflow = TextOverflow.Ellipsis
                            )
                            Spacer(Modifier.height(2.dp))
                            Text(
                                text = entry.link,
                                color = Rose.TextDim,
                                fontSize = fsp(10.5f),
                                maxLines = 1,
                                overflow = TextOverflow.Ellipsis
                            )
                        }
                        Spacer(Modifier.width(10.dp))
                        Icon(
                            imageVector = Icons.Rounded.OpenInNew,
                            contentDescription = null,
                            tint = Rose.TextDim,
                            modifier = Modifier.size(GgIconSize.Md)
                        )
                    }
                }
            }

            item("os_poster") {
                GgSurfaceCard(shape = GgShapes.Xxl, borderWidth = GgBorder.Thin) {
                    Image(
                        painter = painterResource(id = R.drawable.opensource_poster),
                        contentDescription = null,
                        contentScale = ContentScale.FillWidth,
                        modifier = Modifier
                            .fillMaxWidth()
                            .padding(GgSpacing.Md)
                            .clip(GgShapes.Lg)
                            .aspectRatio(1079f / 1827f)
                    )
                }
            }
        }
    }
}
