Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21EA6606A32F
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 16:52:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=mrm9VgUv;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Jq8T4zzP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=m7H8n/f+oemtlepLnV8i4p9N5L3OtbYiZf7R7BhQ+3Y=; b=mrm9VgUviMeNKSghLdfAyXEJvl
	+X8ZzzjIvzBlr54v7UmcEdgDPvt5O7JdeRQaZERaEx6pwtUJkV5nYoFHSnD+oG17t57d57k6pEbXR
	8SWuru7dlR68xCdOlUEp3oSEPRAkCMvvHyVpcohsLITXvjHlZv+j4+wgbHNaMtuPwnNqCVZ/zR/QY
	SZgu97e0G94MxW1qE6poGNJxs/oMZsuyWsieXM2oMrYNgSgWQzHUnEv/KnpUNLVRbhK2zJqB67R1y
	GpPWWTeTrabB2U2iznH46Jk7lkptgmjIZUgqEQz27pnhgvc33W0cd2JKwXv8DT2GcEKi4N9S6VGtl
	sUirJz7g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhNc-0000000G37M-35fX;
	Thu, 10 Dec 2026 16:52:28 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbhNZ-0000000G36I-2uMp
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 16:52:27 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id BE98E4E41946;
	Thu, 10 Dec 2026 16:52:23 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7402A60887;
	Thu, 10 Dec 2026 16:52:23 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CBD6611ED12B8;
	Thu, 10 Dec 2026 17:52:07 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796921536; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=wk1ZMaf3CaFytzkamOFa9qYC+i1DuccMRkwEqD6LDE0=;
	b=Jq8T4zzPcJywWMDhGRXfy9to6bpQs2Qkvg0Znj38V0m5vfzfUXUKOtSUHjZxbElyOVfMww
	2jkgODO1a+RA7kRwMgxTRvVkTLtq6tHmWdbLnEN70g6EsKvl1FO8r5IQx5i9JhNxMtudJ/
	FeAAiPkV0v6xvnM0XQbE106APSFsphB534rzwPnSmlNooazlRJxaIJLgxZo+VAhEHPZl4q
	9Q3uTac20jcHKdnAucT+Et8xJM86UkEevuGvwmmQoFJ/pE5NvAG8TX/Bq3XlDq2vCDUkcE
	EcOvlrxaSmvDea1rdVteOa5HYqGmMYEbjd+M1VXGu8oDe8OGgnMM5qy0GrHnAw==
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
Date: Thu, 10 Dec 2026 17:52:07 +0100
Message-ID: <mHH3d8w6RLqjinVSps0NNg@bootlin.com>
In-Reply-To: <a8949d00f80fbd3ecce46d83f8b4542b6b497bb6.camel@pengutronix.de>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <_ao7WgY_SiibppvX0AKGQg@bootlin.com>
 <a8949d00f80fbd3ecce46d83f8b4542b6b497bb6.camel@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_085226_006028_0892E149 
X-CRM114-Status: GOOD (  22.22  )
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

T24gVGh1cnNkYXksIERlY2VtYmVyIDEwLCAyMDI2IGF0IDU6MznigK9QTSwgUGhpbGlwcCBaYWJl
bCB3cm90ZToKPiBPbiBEbywgMjAyNi0xMi0xMCBhdCAxNjozMyArMDEwMCwgQmVuamFtaW4gUm9i
aW4gd3JvdGU6Cj4gPiBPbiBUaHVyc2RheSwgRGVjZW1iZXIgMTAsIDIwMjYgYXQgNDoyMOKAr1BN
LCBQaGlsaXBwIFphYmVsIHdyb3RlOgo+ID4gPiBPbiBEbywgMjAyNi0xMi0xMCBhdCAxNTo1NyAr
MDEwMCwgQmVuamFtaW4gUm9iaW4gd3JvdGU6Cj4gPiA+ID4gUmV0cmlldmUgY2xvY2sgYW5kIHJl
c2V0IGhhbmRsZXMgaW50byBsb2NhbCB2YXJpYWJsZXMgaW4gdHBfb2ZfZ2V0X2NsaygpCj4gPiA+
ID4gYW5kIHRwX29mX2dldF9yZXNldCgpLCBhbmQgc3RvcmUgdGhlbSBpbiB0cF9kYXRhIG9ubHkg
YWZ0ZXIgYSBzdWNjZXNzZnVsCj4gPiA+ID4gbG9va3VwLiBBIGZhaWxlZCBsb29rdXAgdGhlbiBs
ZWF2ZXMgdGhlIGNvcnJlc3BvbmRpbmcgemVyby1pbml0aWFsaXplZAo+ID4gPiA+IGZpZWxkIE5V
TEwgaW5zdGVhZCBvZiBzdG9yaW5nIGFuIGVycm9yIHBvaW50ZXIsIHNpbXBsaWZ5aW5nIHN1YnNl
cXVlbnQKPiA+ID4gPiBlcnJvciBoYW5kbGluZy4KPiA+ID4gPiAKPiA+ID4gPiBObyBmdW5jdGlv
bmFsIGNoYW5nZSBpbnRlbmRlZC4KPiA+ID4gPiAKPiA+ID4gPiBTaWduZWQtb2ZmLWJ5OiBCZW5q
YW1pbiBSb2JpbiA8YmVuamFtaW4ucm9iaW5AYm9vdGxpbi5jb20+Cj4gPiA+ID4gLS0tCj4gPiA+
ID4gIGRyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jIHwgNDIgKysrKysr
KysrKysrKysrKystLS0tLS0tLS0tLS0tLQo+ID4gPiA+ICAxIGZpbGUgY2hhbmdlZCwgMjMgaW5z
ZXJ0aW9ucygrKSwgMTkgZGVsZXRpb25zKC0pCj4gPiA+ID4gCj4gPiA+ID4gZGlmZiAtLWdpdCBh
L2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jIGIvZHJpdmVycy9waHkv
Y2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMKPiA+ID4gPiBpbmRleCAwNWViZWQ4NmM1ZGIu
LjYyZmM0N2UxNWRlNyAxMDA2NDQKPiA+ID4gPiAtLS0gYS9kcml2ZXJzL3BoeS9jYWRlbmNlL3Bo
eS1jYWRlbmNlLXRvcnJlbnQuYwo+ID4gPiA+ICsrKyBiL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5
LWNhZGVuY2UtdG9ycmVudC5jCj4gPiA+ID4gQEAgLTI0MjIsMzggKzI0MjIsNDIgQEAgc3RhdGlj
IGludCB0cF9jbGtfcmVnaXN0ZXIoc3RydWN0IHRwX2RhdGEgKnRwX2RhdGEpCj4gPiA+ID4gIHN0
YXRpYyBpbnQgdHBfb2ZfZ2V0X3Jlc2V0KHN0cnVjdCB0cF9kYXRhICp0cF9kYXRhKQo+ID4gPiA+
ICB7Cj4gPiA+ID4gIAlzdHJ1Y3QgZGV2aWNlICpkZXYgPSB0cF9kYXRhLT5kZXY7Cj4gPiA+ID4g
KwlzdHJ1Y3QgcmVzZXRfY29udHJvbCAqcnN0Owo+ID4gPiA+ICAKPiA+ID4gPiAtCXRwX2RhdGEt
PnBoeV9yc3QgPSBkZXZtX3Jlc2V0X2NvbnRyb2xfZ2V0X2V4Y2x1c2l2ZV9ieV9pbmRleChkZXYs
IDApOwo+ID4gPiA+IC0JaWYgKElTX0VSUih0cF9kYXRhLT5waHlfcnN0KSkgewo+ID4gPiA+IC0J
CWRldl9lcnIoZGV2LCAiJXM6IGZhaWxlZCB0byBnZXQgcmVzZXRcbiIsCj4gPiA+ID4gLQkJCWRl
di0+b2Zfbm9kZS0+ZnVsbF9uYW1lKTsKPiA+ID4gPiAtCQlyZXR1cm4gUFRSX0VSUih0cF9kYXRh
LT5waHlfcnN0KTsKPiA+ID4gPiArCXJzdCA9IGRldm1fcmVzZXRfY29udHJvbF9nZXRfZXhjbHVz
aXZlX2J5X2luZGV4KGRldiwgMCk7Cj4gPiA+IAo+ID4gPiBJcyB0aGVyZSBhIHJlYXNvbiB0aGlz
IHJlc2V0IGNvbnRyb2wgaXMgbm90IHJlcXVlc3RlZCBieSBpdHMgbmFtZQo+ID4gPiAidG9ycmVu
dF9yZXNldCI/Cj4gPiAKPiA+IEhlbGxvLCB5ZXMsIGl0IGlzIHNpbXBseSBmb3IgY29tcGF0aWJp
bGl0eSByZWFzb25zLiBJbiBtb3N0IGRldmljZQo+ID4gdHJlZXMsIHRoZSByZXNldCBoYXMgbm8g
bmFtZSBzaW5jZSBpdCBpcyB0aGUgb25seSByZXNldC4gT25seSB0aGUgZGV2aWNlCj4gPiB0cmVl
cyB3aXRoICJ0b3JyZW50X3Jlc2V0IiBhbmQgInRvcnJlbnRfYXBiIiByZXNldHMgaGF2ZSBuYW1l
cyBzcGVjaWZpZWQuCj4gCj4gTWFrZXMgc2Vuc2UsIHRoYW5rcy4gQ291bGQgeW91IHJlcGxhY2Ug
dGhpcyB3aXRoOgo+IAo+IAlyc3QgPSBkZXZtX3Jlc2V0X2NvbnRyb2xfZ2V0X2V4Y2x1c2l2ZShk
ZXYsIE5VTEwpOwo+IAo+ID8gSXQgbWFwcyB0byB0aGUgc2FtZSBjYWxsOgo+IAo+IAlfX2Rldm1f
cmVzZXRfY29udHJvbF9nZXQoZGV2LCBOVUxMLCAwLCBSRVNFVF9DT05UUk9MX0VYQ0xVU0lWRSk7
Cj4gCj4gSSdkIGxpa2UgdG8gcmVtb3ZlIHRoZSBfYnlfaW5kZXgoKSBBUEkgb25jZSBhbGwgdXNl
cnMgYXJlIG1vdmVkIGF3YXkKPiBmcm9tIGl0LgoKWWVzLCBubyBwcm9ibGVtLCBhbHJlYWR5IGRv
bmUgaW4gbXkgd29ya2luZyB0cmVlLgoKLS0gCkJlbmphbWluIFJvYmluLCBCb290bGluCkVtYmVk
ZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcKaHR0cHM6Ly9ib290bGluLmNvbQoKCgoK
LS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcK
aHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
