Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8137606A685
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 14:14:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kaYe8rxA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oBqUsUgO
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zZHWvAJztH6UYHzBeqljY2c5VenJLxf6omMEj3Cc1i8=; b=kaYe8rxAXKqitXkAOW3N/QbPvG
	zpSLkcTgf2LhZfWGgLj7CRCaJAUR+mmsfZ6z04LKtQbAx/NBPYTvfjEUwU81Wfz48qyuqir4NDTIF
	LxHrjb8JecjBKC/jfuF3EDljpiDEwut/i7Ff0vqZKs1PVhEX1OZg0Tey/z+MioZTivm9D76FKhowN
	xwpsn1pkSeQsvOxLVP5wxmwkaNTwsTCw8QvEza2ONy0TWjTQhqNrbR0X8VVDfWTCmSeR2SG1afGYN
	rSfcFYAj9h/xdxx8vYTJz3CrKnObzK7xM05ssUMp6rEbZMxfUrLTDjALn+ENg032vW7aQjJGQ6dMI
	mV3Vc2TA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN7E-0000000DbWf-2mXD;
	Wed, 23 Dec 2026 14:14:52 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN7C-0000000DbVb-3XSH;
	Wed, 23 Dec 2026 14:14:50 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 34C1F61F6C;
	Wed, 23 Dec 2026 14:14:50 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0A9AA1F000DA;
	Wed, 23 Dec 2026 14:14:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035289;
	bh=LXm2xswHonivIQuR7VJE32CZUoABP/vsueApD5dtJnw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oBqUsUgOtBd+6Np+L/ypDAtGpgjTU68mryPnyXMRu1/3Hpkt7HZAY1onEdQyOVYaG
	 majxVZHiM+TqLEELuS4B1NkFYAHYXWFFcel9J2HzD0VML5TsIh2UyIXeiRett9vTL7
	 6AsqYxSOF6W2GFO7GiMCNXt+jNrL8t4pdjKlOlSxDjcOnPZ7HUULESIg81VSl3FVEO
	 Ac+pEztM7d74vY6AyXvwTCA870YYzACLp+WfjUtnV66CgSBv4TuUsB0tUmkiESSjvl
	 HdnjRDZ8jHlTyyi1f+ufiRQRXoOlAxHgYTumJMl/KYyS79BanyehZ1WGQA+0ithxT8
	 z+p7aPUKnqJvg==
Date: Wed, 23 Dec 2026 19:44:40 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: chunfeng.yun@mediatek.com, vkoul@kernel.org, neil.armstrong@linaro.org, 
	chunkuang.hu@kernel.org, p.zabel@pengutronix.de, matthias.bgg@gmail.com, 
	angelogioacchino.delregno@collabora.com, linux-arm-kernel@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-phy@lists.infradead.org, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: mediatek: dp: select REGMAP_MMIO
Message-ID: <ayvXAk3qpo7eAMG0@debian>
References: <20261130133459.85739-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130133459.85739-1-hppiscas@163.com>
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
X-Spam-Status: No, score=-10.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMDk6MzQ6NTlQTSArMDgwMCwgUGVuZ3BlbmcgSG91IHdy
b3RlOgo+IFRoZSBkZXZpY2UtdHJlZSBwcm9iZSBwYXRoIGNyZWF0ZXMgaXRzIG93biByZWdpc3Rl
ciBtYXAgd2l0aAo+IGRldm1fcmVnbWFwX2luaXRfbW1pbygpLCBidXQgUEhZX01US19EUCBkb2Vz
IG5vdCBzZWxlY3QgUkVHTUFQX01NSU8uCj4gVGhlIGxlZ2FjeSBwbGF0Zm9ybS1kYXRhIHBhdGgg
cmVjZWl2ZXMgYSByZWdtYXAgZnJvbSBpdHMgcGFyZW50LCBidXQKPiB0aGF0IHJ1bnRpbWUgYWx0
ZXJuYXRpdmUgZG9lcyBub3QgcmVtb3ZlIHRoZSBNTUlPIGluaXRpYWxpemF0aW9uCj4gcmVmZXJl
bmNlIGZyb20gdGhlIGRyaXZlciBvYmplY3QuCj4gCj4gU2VsZWN0IFJFR01BUF9NTUlPIHNvIHRo
ZSBQSFkgZHJpdmVyIGhhcyB0aGUgYmFja2VuZCByZXF1aXJlZCBieSBpdHMKPiBkZXZpY2UtdHJl
ZSBwcm9iZSBwYXRoIHdpdGhvdXQgcmVseWluZyBvbiBhbm90aGVyIGRyaXZlciB0byBlbmFibGUK
PiBpdC4KPiAKPiBUaGUgaXNzdWUgd2FzIGZvdW5kIGJ5IG91ciBzdGF0aWMtYW5hbHlzaXMgdG9v
bCBhbmQgbWFudWFsbHkgcmV2aWV3ZWQuCj4gCj4gRml4ZXM6IDVjYmEyZTgxNzdmYSAoInBoeTog
cGh5LW10ay1kcDogQWxsb3cgcHJvYmluZyB3aXRoIGRldmljZXRyZWUgbWF0Y2giKQo+IFNpZ25l
ZC1vZmYtYnk6IFBlbmdwZW5nIEhvdSA8aHBwaXNjYXNAMTYzLmNvbT4KClJldmlld2VkLWJ5OiBN
YW5pdmFubmFuIFNhZGhhc2l2YW0gPG1hbml2YW5uYW4uc2FkaGFzaXZhbUBvc3MucXVhbGNvbW0u
Y29tPgoKLSBNYW5pCgotLSAK4K6u4K6j4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCu
muCuv+CuteCuruCvjQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3Rz
LmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGlu
Zm8vbGludXgtcGh5Cg==
