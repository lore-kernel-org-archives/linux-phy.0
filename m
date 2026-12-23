Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E7B3606A336
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 14:13:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dlnFOptd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YZri3GVC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EolcFVKlUnU9dBUqWLEa/F4m3LFA/x1/xMTcqjOQOhY=; b=dlnFOptdKYSq5sbJiO3IYjOVV7
	pvOtL0iHX7bmme1DeakwejZf33cKjW3Jp7f07BBPmLuy0FEy8tb19Fowzumdtkpj+8ZPyTjvPp099
	QbNj1zP8pQRa0k9C90qacaSEZxVOX0C8WmHsqMwNDsAxpayDn+nIPM9Ciuaik4rteWxygBPYU8zZK
	2LgYwLIJGPfXLl55NLTEpPEWM4dRafgtMTfapwQlzRW2cFAOFBh9/u4V20Gla/CkkLUuWZ4x79nio
	4DjSmQSeSDSVZJKQWK+U3e+LsVpxx+BDofQ8J83vAVRCwCojXSnO4nGhvkpMEmtfLN2QJaK7OThHc
	r5vXYvbA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN5b-0000000DbGk-0RDl;
	Wed, 23 Dec 2026 14:13:11 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgN5Z-0000000DbGW-11qI;
	Wed, 23 Dec 2026 14:13:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id AF85261D1D;
	Wed, 23 Dec 2026 14:13:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CB5D1F000D9;
	Wed, 23 Dec 2026 14:13:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798035187;
	bh=40rdGzP7J89o+GNyB0OLXqB6nASGNNq1higDlOj8bwo=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=YZri3GVCoosw2h1rgBQG/MoLPK/CNKnluYd1ByCyVOHAD/6G4xx+Pn89O61JA33CK
	 ZH8JXOaq4MoLEnHVm62gwuO54mY7XdADN6/oOO1QypRk+14qwgv7xI8dGBLpideOhN
	 gZV4nClOenlplzeYjW1LmwQmVQ8bZi3l/6+LZmUJmbZ5Z9GlaonOFQMij8O9nYWS8A
	 riap2KhKbteO27GDPUk7LxqBTq3cwCu7lYnLuaIzPd3bhciTsZvc4zd4Zu6WarYcxh
	 f+5QY39TLtjrbe9hcmnqMAdsVVIeQzi1vwDLGHxuYM3ET0mnHQNkdXZk+JRpxsNgzM
	 RPp3b71U6FLSQ==
Date: Wed, 23 Dec 2026 19:42:59 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Pengpeng Hou <hppiscas@163.com>
Cc: vkoul@kernel.org, neil.armstrong@linaro.org, Frank.Li@nxp.com, 
	s.hauer@pengutronix.de, kernel@pengutronix.de, festevam@gmail.com, 
	linux-phy@lists.infradead.org, imx@lists.linux.dev, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: freescale: imx8qm-hsio: select REGMAP_MMIO
Message-ID: <ayvWpZ0CXhK59nij@debian>
References: <20261130131057.80313-1-hppiscas@163.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261130131057.80313-1-hppiscas@163.com>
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

T24gTW9uLCBOb3YgMzAsIDIwMjYgYXQgMDk6MTA6NTdQTSArMDgwMCwgUGVuZ3BlbmcgSG91IHdy
b3RlOgo+IHBoeS1mc2wtaW14OHFtLWhzaW8uYyBpbml0aWFsaXplcyBhbiBNTUlPIHJlZ21hcCB1
c2luZwo+IGRldm1fcmVnbWFwX2luaXRfbW1pbygpLCBidXQgUEhZX0ZTTF9JTVg4UU1fSFNJTyBk
b2VzIG5vdCBzZWxlY3QKPiBSRUdNQVBfTU1JTy4gVGhlIGRyaXZlciBjYW4gdGhlcmVmb3JlIGJl
IGVuYWJsZWQgd2l0aG91dCB0aGUKPiByZXF1aXJlZCByZWdpc3Rlci10cmFuc3BvcnQgaW1wbGVt
ZW50YXRpb24gYW5kIGZhaWwgdG8gYnVpbGQuCj4gCj4gU2VsZWN0IFJFR01BUF9NTUlPIHNvIHRo
ZSBiYWNrZW5kIGlzIGVuYWJsZWQgYXQgdGhlIGxpbmthZ2UgbGV2ZWwKPiByZXF1aXJlZCBieSB0
aGlzIGNvbnN1bWVyLCByYXRoZXIgdGhhbiByZWx5aW5nIG9uIGFub3RoZXIgZHJpdmVyIHRvCj4g
cHVsbCBpdCBpbi4KPiAKPiBUaGUgaXNzdWUgd2FzIGZvdW5kIGJ5IG91ciBzdGF0aWMtYW5hbHlz
aXMgdG9vbCBhbmQgbWFudWFsbHkgcmV2aWV3ZWQuCj4gCj4gRml4ZXM6IDgyYzU2YjZkZDI0ZiAo
InBoeTogZnJlZXNjYWxlOiBpbXg4cW0taHNpbzogQWRkIGkuTVg4UU0gSFNJTyBQSFkgZHJpdmVy
IHN1cHBvcnQiKQo+IFNpZ25lZC1vZmYtYnk6IFBlbmdwZW5nIEhvdSA8aHBwaXNjYXNAMTYzLmNv
bT4KClJldmlld2VkLWJ5OiBNYW5pdmFubmFuIFNhZGhhc2l2YW0gPG1hbml2YW5uYW4uc2FkaGFz
aXZhbUBvc3MucXVhbGNvbW0uY29tPgoKLSBNYW5pCgotLSAK4K6u4K6j4K6/4K614K6j4K+N4K6j
4K6p4K+NIOCumuCupOCuvuCumuCuv+CuteCuruCvjQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxp
c3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQu
b3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
