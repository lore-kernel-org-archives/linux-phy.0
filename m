Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C706606A32F
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:28:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KOHPD463;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=NrTPjowc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=iocgeRqSoFCmpPdJxViuezWRFg6765aGnUsBc3+Q0gI=; b=KOHPD4635gpGrKJCBqxLQv/2Lc
	rFNZVknUTwPjYVZ7yirtRSk21rYgUOG5LckwZkIFRHUmrlXZ0VmqMhZVHwCtc082W4oIy/YIJKjbt
	J5E41syLz4kwuUDQWvthfzgnR3l/LXplTyTvUY4qLuyg4ILRb8GlVsRVb4A43TYgQSTnDvEN7O1qC
	1La/Bw5R0uXrhKJi6DfR5+RWTYv9VBmDb8kLMHRzPOMLAMlAgGPzXjkJvRRvVDEZYI5EK5mde3c3x
	+LD43l0PMpoe80D8VrjhYt5ECR41vXAGrjS0dWrbvtp7/PXNiOXAAVLItDvQ92dcWL48+agAG6jLd
	W99SXLeQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFqG-0000000BokW-0Aiv;
	Wed, 09 Dec 2026 11:28:12 +0000
Received: from mail-ed1-x52d.google.com ([2a00:1450:4864:20::52d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFq7-0000000BobX-1XVC
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:28:07 +0000
Received: by mail-ed1-x52d.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so1003899a12.2
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:28:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796815679; x=1797420479; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
        b=NrTPjowcXm7A72NqFxUMh7t2Id+BbMosOgZNJ8ilsqy1wA2cneeXkhI7ZBZjm8rEQE
         sP+mE4aIf8LEWwdZ4iUl4+O/1NxSnFv5snmdo4FtO5Lk95fSjhebW8zD6w0fBSXLFLMW
         A67ux4WP3BVZkzTlPsxmqwYNniy7EX6WtkJk9jW+EQKcHA5F2Z/w2NFZLn4Rta+IK4ux
         AXoMbkc5DeyhKJG9AUHtxAfcNxpoxKG+8QzoD04nhpEDViDualLlB6tLsKxRo2aitj7t
         YIcCzfFutPg5Xkibxcg6XMXh8dgRaoxcRRi/g1NkqD7x6SgHcPxtp72acy2L8GrY7Pcr
         iHVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815679; x=1797420479;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/RkEwAmYmFAKQeHXhh3TyJLA8qc7Rt7ARODpshcg+F4=;
        b=0fVewrohokzNWOb6Q1SCCDEWAJg5gSCj7Bb/JVLHDTs9o8ZXe/OZGO/xvva9cw1b/y
         cwVNn+PsKiux6oH6V1UrNhG/l7qulLzx2UecYOsGiuYMWLwGpqFMRpR2JFftmszaCaDJ
         33XH4nw9k8cVlzW4FCL6gyRd0qP/OObowenOjNs3dDKLCLMn0C9OMyuNihUceoj+HMPh
         na/FhjXYBXa6jIS9pw0npjjJXf4ipHoqVL2hIT+zr+io8pecSLIdPvNWUIrJ1Ed5Ktvz
         8PU6i8MCGhh8caQJ1CxaIIMUGY6CUkm7IYQ6jkuIGSU5WBsiW5GsvXs1CAWnjDfR4VD9
         KFow==
X-Forwarded-Encrypted: i=1; AL+hErFcufIh0TR9c7JZ71cKtoJbb6ZU8pZX8BlOeQHo5uhFjL8C4bF/JL2HJhHGLutBY5t8LkJmWGiAABs=@lists.infradead.org
X-Gm-Message-State: AB4q+uGioLUMfwznelmOLy8SR8Zvt7BI62a0zCKj0vGU7z2NGkaoBtLk
	CHTKEwGsuqs/mFi/Vus6t8Ympc0bIvZzYpGvjsv7Au4bl735V30XL9xSKtlb8GDMPtU=
X-Gm-Gg: AZFdTZeqPNRnLxxB7UTZv0KhC1YKtPd0jcHotORv1zV8yE7Hat1P4ZWirrF+/7vZnTq
	W/f2THX04wkrJckeZwwljFgEYXrMhIUwU/WnonUGiSPIMFbjjsmjnaMSRZRzx7whmTPAeCGcICy
	qh46UpaOZ4ffMw8Be0v9Inw5IFYonD+veDMa2FXwY3BoKPmlHdVfizWvh55LK8VwVVoC6G/TfqB
	A01gUKWHh0WtLfo35H678hle8LFD7lvO5ww40HHghGGBlAYWfr7w/STe88zr60Z9R3sZU4uXTSB
	+CshTRDf00+eHGX4JhLtBZLnq8uhnwAK5BMpKc3+lJVC7Q8TR5kuTLfPlvJPrXDQ53FwweXJoNB
	cqh6yxSk/r5O2r5vKZ31rOCBNOuUsRtlckjXXTMCJEWmKE+XbNF9lKQUrrEQ6lFTfosHvyYTO+m
	Yrcf9gY135VzrL0XuojEpptzOcD3phWuvkYWoY6+zO79pZ0X54c9WNTQRag75KElYQtMdTwn+gb
	vv9cI3NuA5okBNFzkhCs6oBKe1qeVh8hzboHf/yjZJ8wRzlKrql4bry3gx8iZBY/5/P9K3VYtjB
	xSuixEKW4kp0IUTNTrK2Fjnt2aQlFgQ9njdOcrczEIJS+Iy1lwjOpc9E2LfL0RBo647yVT7gekt
	x50rrpeTvVOl+PYO/ug==
X-Received: by 2002:a05:6402:5188:b0:6bc:a422:faa8 with SMTP id 4fb4d7f45d1cf-6be6660cd7amr1767760a12.43.1796815678718;
        Wed, 09 Dec 2026 03:27:58 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6be69ce4d38sm609876a12.36.2026.12.09.03.27.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:27:58 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 09 Dec 2026 11:27:52 +0000
Subject: [PATCH v2 1/3] phy: samsung: gs101-ufs: terminate pre_pwr_hs
 config
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-gs101-ufs-phy-oob-v2-1-ae799b9ac9a5@linaro.org>
References: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
In-Reply-To: <20261209-gs101-ufs-phy-oob-v2-0-ae799b9ac9a5@linaro.org>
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
X-Mailer: b4 0.14.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032804_259785_6D6A7C79 
X-CRM114-Status: UNSURE (   8.44  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
b3IgSFMgbW9kZSBzZXJpZXMgQS9CICovCgotLSAKMi41Ni4xLjk4Ny5nMmVjMGFiNDI2MC1nb29n
CgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5v
cmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5
Cg==
