Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD09C606A32F
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 10:11:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yX6fPcce;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=DiI5Ukra
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Q7Tfa4cJ9Z1qLZQp82hiA7CigG4L7raJaL7M/SxbbzM=; b=yX6fPccedFj20/qc1HQVbRifTh
	9o1ddxNNcPjlY2Jlib+txsJdgxltUnMF1piQnSdPtCnAMTuxVymVlhzzR6ezN184nNsIARI9h62Ri
	wIZ96yZFSmQXCrykttmId1pCct6788F4Z4oYma3x41MSw77NvgFvIgHWqAJXfwFKM7fiY3s9pD0yv
	ssD/y7HEfldfSViJO5h5u/eh7xQvVBxh0KYP180GcKDufV8tWGyOTs3W+T7tXkUBQPfkpMIitx0Bx
	KH05OlicMYa9I27t6/MW379TEcFqbR3+h7it8n4W1SBFRNCfo3gg2xlfRwKUU6bmmpYwxGcq9zzfZ
	vwdqLvkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUwP-00000001zYp-1o20;
	Fri, 18 Dec 2026 10:11:57 +0000
Received: from mail-ed1-x535.google.com ([2a00:1450:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeUwH-00000001zTf-0dAI
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 10:11:54 +0000
Received: by mail-ed1-x535.google.com with SMTP id 4fb4d7f45d1cf-6b88d143160so1905658a12.1
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 02:11:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797588707; x=1798193507; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=;
        b=DiI5UkratxwqL7GOoFP0yrR9Bj1uPrtTstnI/LDC6J+asmKDipenTuHP3BA/78smJ6
         zMs5HtxAcOVmFLmx6AfGlsVsA0sP8TORUHj964dd87D262Xzx7IaJE/fIJYtH3Y8E46V
         AiWuvp47i0dq2tlL7pBFp5R8eUTBF08xZKNmYeliTDADmwVKAErTY5NN0JN9XgxBbEoP
         efsDYiEA0QjN6Vei3XsWRvo0CzTE9VRa8vwYpodI2vXP0l/m72XYq0bgQDR4g1ZxtCYM
         Q9D3qbQ3SFsalA284wFD4QiWVbXcvZqUaH0IcfLwvWdrheENWCQGtMeC4JAOPLqlyVQK
         lJNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797588707; x=1798193507;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NUAR21k4lkHW83ru4SbCLRJeBU9/TjJfsmaMvqPL4v8=;
        b=xepZQC0x1Sh+wYvib+wYD+7vbIT9dVuUOMn1ylx0/e6mxQxi3eYkXnnJcbJ62N5zNo
         s1LSuRjbUZQ8xC8cMsMQ3LiW31HWSfMClYn1ZwuYR6rfmutoQuFo/FxD0ihxMjo9vxtx
         Hq6hNMHHmEEtqbV33TVjRJH0m04j7hsxJzj/buKpYAslE+LE1E3lZFRcSFrWr/Yq77hX
         TmmTbiFbVd9/tzrsm/b/NOyNNYDD+yxevSsRH2o/7mUnum7Zx/HFhhkrly+iqfPNJHZk
         qAy1mNxIP4XNOI2fAkiL71pPnsIRx6ghQ0CYKX/mRwCGwe9QKA9qfOwYtVprUeSbzuAk
         aCNA==
X-Forwarded-Encrypted: i=1; AL+hErHnwjJU26OBMA/FEuJzk1OppyLL8CdOncvrTgiGvQQ0qnF1w7U1P7/QUTMuT1zG8nuGGxvzfp6Y/9E=@lists.infradead.org
X-Gm-Message-State: AB4q+uETk8vCczyMHchJSJnp0Cv2StjEbs7A+Z7zxTkaQlSwh3GKB3Mt
	kuPM2WOfq3Hnh92WKbC03O8YlYmm0hPMkxNN1xQQG7GVQ6LFFHU+mnkBTPzm48cDx9Q=
X-Gm-Gg: AZFdTZdIOOMxw0YKDjOpn1Wjy8RndJ44vgteWvoAabq9TdACAlDp4yVGl5iKDTuMidu
	qKuIr/vsFB6XMHsPkBj3XE1bVfCmCBUekqTQJHenXfU8J9iMUTYWyv0yIhH8K4gicWyMylTyhea
	/f11rwzAo8Kzm24mYENlLQ2rCoUAw8a+QoPU5odsuBmdsXqm0l1RIsExJEiZ5OrKmgcjAPgPn+v
	1jmpXsZ20eM7IJL1dGoB5BwFPC7wyURBV++4GV8CVUC65e9+oPg+nBgIdAdXNIHbxZ+4zlcMh6b
	ZUSKzLKuByk5RgKBg8rOBwr5+K5X5lrywzPsZhvCLwDcCqQgEv2EzI8NdR2oqz1qFbfHZRtUeab
	8Km+YIFwVbzLyeoJxQPultliAhbgNyRHUafoPcspsb8QKzBHqiKS2lkluRYuetje/cHAK3op4VR
	iijno76lspv9+43MCFpX6EIlJsRMwjjYqlfFhqeWN5p1ud0N21nmGc8dKGMCL86cWlC/evJotnQ
	Z6X760YlfoWQ9k2Lqgh3J2aRJd7foV+gxvIAwt6URYU0jZbEHuEezQTjVlf7dG1bj9xKmeSM1ar
	JAZePLw/62/4a5VBd1JsVkaMONEISyFUbPQfwnbbf5x6kWmwc6ccYR3ocKAUMf+OPvTN0DdncLI
	xxZfLF6ion269Ip9OYxLy91GW8ForKMq8qFIebu4=
X-Received: by 2002:a05:6402:c542:b0:6ba:6ec7:abed with SMTP id 4fb4d7f45d1cf-6cb35483337mr1909889a12.27.1797588707057;
        Fri, 18 Dec 2026 02:11:47 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805c1d950sm3882837a12.21.2026.12.18.02.11.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:11:46 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:11:38 +0000
Subject: [PATCH RESEND v2 1/3] phy: samsung: gs101-ufs: terminate
 pre_pwr_hs config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-gs101-ufs-phy-oob-v2-1-446067929919@linaro.org>
References: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
In-Reply-To: <20261218-gs101-ufs-phy-oob-v2-0-446067929919@linaro.org>
To: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Kees Cook <kees@kernel.org>, 
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>, 
 Nick Desaulniers <ndesaulniers@google.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-hardening@vger.kernel.org, 
 llvm@lists.linux.dev, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.15.2
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_021151_691192_DA779761 
X-CRM114-Status: UNSURE (   8.13  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Qm9vdGluZyBhIGdzMTAxIHBsYXRmb3JtIHdpdGggS0FTQU4gdHJpZ2dlcnMgYSBnbG9iYWwtb3V0
LW9mLWJvdW5kcwpyZWFkIGR1cmluZyBVRlMgUEhZIGNhbGlicmF0aW9uOgoKICAgIEJVRzogS0FT
QU46IGdsb2JhbC1vdXQtb2YtYm91bmRzIGluCiAgICAgc2Ftc3VuZ191ZnNfcGh5X2NhbGlicmF0
ZSsweDE0NC8weDUzMAogICAgUmVhZCBvZiBzaXplIDEgYXQgYWRkciBmZmZmODAwMDgyNWE4OTRk
IGJ5IHRhc2sgKHVkZXYtd29ya2VyKS8xNzkKICAgIENhbGwgdHJhY2U6CiAgICAga2FzYW5fcmVw
b3J0KzB4YjAvMHgxMDgKICAgICBfX2FzYW5fbG9hZDErMHg5OC8weGEwCiAgICAgc2Ftc3VuZ191
ZnNfcGh5X2NhbGlicmF0ZSsweDE0NC8weDUzMAogICAgIHBoeV9jYWxpYnJhdGUrMHg3MC8weGMw
CiAgICAgZXh5bm9zX3Vmc19wcmVfcHdyX21vZGUrMHgyODAvMHgyYjAgW3Vmc19leHlub3NdCiAg
ICAgZXh5bm9zX3Vmc19wd3JfY2hhbmdlX25vdGlmeSsweDIwOC8weDJiOCBbdWZzX2V4eW5vc10K
ICAgICB1ZnNoY2RfY2hhbmdlX3Bvd2VyX21vZGUrMHg1OC8weGQwCiAgICAgdWZzaGNkX2NvbmZp
Z19wd3JfbW9kZSsweGY0LzB4MWYwCiAgICAgdWZzaGNkX3Bvc3RfZGV2aWNlX2luaXQrMHgyZmMv
MHg0YzgKICAgICB1ZnNoY2RfaW5pdCsweDEyYmMvMHgxOGEwCiAgICAgdWZzaGNkX3BsdGZybV9p
bml0KzB4MjAwLzB4M2QwCiAgICAgZXh5bm9zX3Vmc19wcm9iZSsweDQ4LzB4YTAgW3Vmc19leHlu
b3NdCiAgICBUaGUgYnVnZ3kgYWRkcmVzcyBiZWxvbmdzIHRvIHRoZSB2YXJpYWJsZToKICAgICB0
ZW5zb3JfZ3MxMDFfcHJlX3B3cl9oc19jb25maWcrMHgyZC8weDQwCgpzYW1zdW5nX3Vmc19waHlf
Y2FsaWJyYXRlKCkgaXRlcmF0ZXMgdGhyb3VnaCBlYWNoIGNvbmZpZ3VyYXRpb24gdGFibGUKd2l0
aCBmb3JfZWFjaF9waHlfY2ZnKCksIHN0b3BwaW5nIG9ubHkgd2hlbiBjZmctPmlkIGlzIDAuCnRl
bnNvcl9nczEwMV9wcmVfcHdyX2hzX2NvbmZpZ1tdIG9taXRzIHRoZSBFTkRfVUZTX1BIWV9DRkcg
c2VudGluZWwsCnNvIHRoZSBsb29wIHJlYWRzIHBhc3QgdGhlIGVuZCBvZiB0aGUgdHdvLWVsZW1l
bnQgYXJyYXkgaW50byBhZGphY2VudAptZW1vcnkgKG9mZnNldCAweDJkIGlzIGNmZ1syXS5pZCku
CgpBZGQgdGhlIG1pc3NpbmcgRU5EX1VGU19QSFlfQ0ZHIHRlcm1pbmF0b3IgdG8KdGVuc29yX2dz
MTAxX3ByZV9wd3JfaHNfY29uZmlnW10uCgpGaXhlczogYzFjZjcyNWRiMTA2ICgicGh5OiBzYW1z
dW5nLXVmczogdWZzOiBBZGQgc3VwcG9ydCBmb3IgZ3MxMDEgVUZTIHBoeSB0dW5pbmciKQpDYzog
c3RhYmxlQHZnZXIua2VybmVsLm9yZwpSZXZpZXdlZC1ieTogUGV0ZXIgR3JpZmZpbiA8cGV0ZXIu
Z3JpZmZpbkBsaW5hcm8ub3JnPgpTaWduZWQtb2ZmLWJ5OiBBbmRyw6kgRHJhc3ppayA8YW5kcmUu
ZHJhc3ppa0BsaW5hcm8ub3JnPgotLS0KIGRyaXZlcnMvcGh5L3NhbXN1bmcvcGh5LWdzMTAxLXVm
cy5jIHwgMSArCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKykKCmRpZmYgLS1naXQgYS9k
cml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1nczEwMS11ZnMuYyBiL2RyaXZlcnMvcGh5L3NhbXN1bmcv
cGh5LWdzMTAxLXVmcy5jCmluZGV4IGExNWUxZjQ1M2Y3Zi4uZDRhZjk0ZjNmZWQ0IDEwMDY0NAot
LS0gYS9kcml2ZXJzL3BoeS9zYW1zdW5nL3BoeS1nczEwMS11ZnMuYworKysgYi9kcml2ZXJzL3Bo
eS9zYW1zdW5nL3BoeS1nczEwMS11ZnMuYwpAQCAtOTgsNiArOTgsNyBAQCBzdGF0aWMgY29uc3Qg
c3RydWN0IHNhbXN1bmdfdWZzX3BoeV9jZmcgdGVuc29yX2dzMTAxX3ByZV9pbml0X2NmZ1tdID0g
ewogc3RhdGljIGNvbnN0IHN0cnVjdCBzYW1zdW5nX3Vmc19waHlfY2ZnIHRlbnNvcl9nczEwMV9w
cmVfcHdyX2hzX2NvbmZpZ1tdID0gewogCVBIWV9UUlNWX1JFR19DRkdfR1MxMDEoMHgzNjksIDB4
MTEsIFBXUl9NT0RFX0FOWSksCiAJUEhZX1RSU1ZfUkVHX0NGR19HUzEwMSgweDI0NiwgMHgwMywg
UFdSX01PREVfQU5ZKSwKKwlFTkRfVUZTX1BIWV9DRkcsCiB9OwogCiAvKiBDYWxpYnJhdGlvbiBm
b3IgSFMgbW9kZSBzZXJpZXMgQS9CICovCgotLSAKMi45OC4wLnJjMS4yOTkuZzIzN2FjNDNjZTMt
Z29vZwoKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRl
YWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4
LXBoeQo=
