Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82276606A33E
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 15:33:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=guFvMXhF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Qz0G+nsF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=vNZlmMjFVuUuNk7lTe5lODIfDnNpyXy3YRHXiYR2DbY=; b=guFvMXhFoHjN64MUSc7TrS2G2H
	x3UYh+7EuBW1hTiGhH/XoL0trOMcov3Cb4hQT/NvfR0+F12AGJZMksefY3CAJEswQRg/OL6jlV41i
	jDBK3WC4aanPwg32KxiYVHc7x2n+6vjp7XVUIwWxb3Pz5eQ+k3uoftV6pc/HftFzl3yQPRhZ2zQuX
	dOL9+fX0Ly7ngLoxaNU8FRYjbFCC45Vmm0OLr5oX5LqiZOvvu8OQ/hoLO8bWtTLc+NBTm2qTfRerk
	R0LKxDbxfryr3j7BjTD0CE7zYG3IBBGorOQwhspurvXkyhH/A/1Z1+EQLdsreAW8Set6WhViQwp+Y
	1/G0//Fg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg9L-0000000FlgD-11Bg;
	Thu, 10 Dec 2026 15:33:39 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbg9I-0000000Flew-0Li8
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 15:33:37 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 430804E4194C;
	Thu, 10 Dec 2026 15:33:33 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 11349604ED;
	Thu, 10 Dec 2026 15:33:33 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 21D4911ED1302;
	Thu, 10 Dec 2026 16:33:16 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796916806; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=nAVWujrxvg/0yceAz2/p9Cqvu4g5HWTz6qgaK/PJdNM=;
	b=Qz0G+nsF+1W7KccV3/WPJ3C3Do3NrrgO0m6iM3duxgHGmwOnvdT2Pi9LgVr7a63IeirxE5
	yH5IQwSYy1FfKEb2Ba8Cg4HfP9LKrU2I2J+Dva8QCau2Rix7mTwvHiXPsjXE0z5xmh7bmr
	J+UiDRbmkFmWq/KWlDS2RcYBhVhfXltzWE4Z4SUZdG6uPbCclQLec+Au5rLwzZ/WqmEGjJ
	yjN72HGo7/x+FZqhGnqK2SVRbYygfZxWCT1I9iK8hiieC2yHZ4k6szaIMu541OP4mqNyvZ
	m8mW84TTC+7bBcBKOONkkU5vsq1425HmnZE5eBkyeYwbCx8TSTwxC/42gmLELg==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>,
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org
Subject: Re: [PATCH v3 12/21] phy: cadence-torrent: store clock and reset handles only
 on success
Date: Thu, 10 Dec 2026 16:33:15 +0100
Message-ID: <_ao7WgY_SiibppvX0AKGQg@bootlin.com>
In-Reply-To: <0174bdcc48395c8365acaebda66e65ce240dcb8f.camel@pengutronix.de>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-12-2ccdd4be45dd@bootlin.com>
 <0174bdcc48395c8365acaebda66e65ce240dcb8f.camel@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_073336_343760_A8E3C11B 
X-CRM114-Status: GOOD (  17.13  )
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
X-Spam-Status: No, score=-14.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IGF0IDQ6MjDigK9QTSwgUGhpbGlwcCBaYWJl
bCB3cm90ZToKPiBPbiBEbywgMjAyNi0xMi0xMCBhdCAxNTo1NyArMDEwMCwgQmVuamFtaW4gUm9i
aW4gd3JvdGU6Cj4gPiBSZXRyaWV2ZSBjbG9jayBhbmQgcmVzZXQgaGFuZGxlcyBpbnRvIGxvY2Fs
IHZhcmlhYmxlcyBpbiB0cF9vZl9nZXRfY2xrKCkKPiA+IGFuZCB0cF9vZl9nZXRfcmVzZXQoKSwg
YW5kIHN0b3JlIHRoZW0gaW4gdHBfZGF0YSBvbmx5IGFmdGVyIGEgc3VjY2Vzc2Z1bAo+ID4gbG9v
a3VwLiBBIGZhaWxlZCBsb29rdXAgdGhlbiBsZWF2ZXMgdGhlIGNvcnJlc3BvbmRpbmcgemVyby1p
bml0aWFsaXplZAo+ID4gZmllbGQgTlVMTCBpbnN0ZWFkIG9mIHN0b3JpbmcgYW4gZXJyb3IgcG9p
bnRlciwgc2ltcGxpZnlpbmcgc3Vic2VxdWVudAo+ID4gZXJyb3IgaGFuZGxpbmcuCj4gPiAKPiA+
IE5vIGZ1bmN0aW9uYWwgY2hhbmdlIGludGVuZGVkLgo+ID4gCj4gPiBTaWduZWQtb2ZmLWJ5OiBC
ZW5qYW1pbiBSb2JpbiA8YmVuamFtaW4ucm9iaW5AYm9vdGxpbi5jb20+Cj4gPiAtLS0KPiA+ICBk
cml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyB8IDQyICsrKysrKysrKysr
KysrKysrLS0tLS0tLS0tLS0tLS0KPiA+ICAxIGZpbGUgY2hhbmdlZCwgMjMgaW5zZXJ0aW9ucygr
KSwgMTkgZGVsZXRpb25zKC0pCj4gPiAKPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9jYWRl
bmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVu
Y2UtdG9ycmVudC5jCj4gPiBpbmRleCAwNWViZWQ4NmM1ZGIuLjYyZmM0N2UxNWRlNyAxMDA2NDQK
PiA+IC0tLSBhL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gPiAr
KysgYi9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYwo+ID4gQEAgLTI0
MjIsMzggKzI0MjIsNDIgQEAgc3RhdGljIGludCB0cF9jbGtfcmVnaXN0ZXIoc3RydWN0IHRwX2Rh
dGEgKnRwX2RhdGEpCj4gPiAgc3RhdGljIGludCB0cF9vZl9nZXRfcmVzZXQoc3RydWN0IHRwX2Rh
dGEgKnRwX2RhdGEpCj4gPiAgewo+ID4gIAlzdHJ1Y3QgZGV2aWNlICpkZXYgPSB0cF9kYXRhLT5k
ZXY7Cj4gPiArCXN0cnVjdCByZXNldF9jb250cm9sICpyc3Q7Cj4gPiAgCj4gPiAtCXRwX2RhdGEt
PnBoeV9yc3QgPSBkZXZtX3Jlc2V0X2NvbnRyb2xfZ2V0X2V4Y2x1c2l2ZV9ieV9pbmRleChkZXYs
IDApOwo+ID4gLQlpZiAoSVNfRVJSKHRwX2RhdGEtPnBoeV9yc3QpKSB7Cj4gPiAtCQlkZXZfZXJy
KGRldiwgIiVzOiBmYWlsZWQgdG8gZ2V0IHJlc2V0XG4iLAo+ID4gLQkJCWRldi0+b2Zfbm9kZS0+
ZnVsbF9uYW1lKTsKPiA+IC0JCXJldHVybiBQVFJfRVJSKHRwX2RhdGEtPnBoeV9yc3QpOwo+ID4g
Kwlyc3QgPSBkZXZtX3Jlc2V0X2NvbnRyb2xfZ2V0X2V4Y2x1c2l2ZV9ieV9pbmRleChkZXYsIDAp
Owo+IAo+IElzIHRoZXJlIGEgcmVhc29uIHRoaXMgcmVzZXQgY29udHJvbCBpcyBub3QgcmVxdWVz
dGVkIGJ5IGl0cyBuYW1lCj4gInRvcnJlbnRfcmVzZXQiPwoKSGVsbG8sIHllcywgaXQgaXMgc2lt
cGx5IGZvciBjb21wYXRpYmlsaXR5IHJlYXNvbnMuIEluIG1vc3QgZGV2aWNlCnRyZWVzLCB0aGUg
cmVzZXQgaGFzIG5vIG5hbWUgc2luY2UgaXQgaXMgdGhlIG9ubHkgcmVzZXQuIE9ubHkgdGhlIGRl
dmljZQp0cmVlcyB3aXRoICJ0b3JyZW50X3Jlc2V0IiBhbmQgInRvcnJlbnRfYXBiIiByZXNldHMg
aGF2ZSBuYW1lcyBzcGVjaWZpZWQuCgotLSAKQmVuamFtaW4gUm9iaW4sIEJvb3RsaW4KRW1iZWRk
ZWQgTGludXggYW5kIEtlcm5lbCBlbmdpbmVlcmluZwpodHRwczovL2Jvb3RsaW4uY29tCgoKCgot
LSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
