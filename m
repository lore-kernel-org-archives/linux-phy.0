Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39BC1606A68A
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 17:01:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gQ/0mt3W;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=dYNy/duY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CF0tiGZw
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=dXNrCaotLN+Hwmfx4HsoJwi+440LAQ/MUPScloXpftI=; b=gQ/0mt3Wx3rAUXC/ap2MESBlXl
	p7svgH/1RlJzJOSfaIR/oFxhzLwMRiaJT6h3xgC583dy5lRIZA4XhtERLx/b7bAvdZoIqzl7tQBuM
	/tfK3OkqzRSADKI3gOz7pwkWrxLZHiB9K553HTvqiRDTZuyphNyahtkwABNofsPYj9nV4ORr2M4sG
	MVJWz8phVXgRwbO+t0FNhoH2uaI/KViDyC4QB8Mv81cMXp+ZPpoXlsAaeQ4woUoQ8yueDT2TJUiFY
	GhOXWOJRFIlBjEsY104RCeTZtqd5lz61YSc7KCqMCUZ+F9wo3z0WLYNX4VHTCqoL9qw/kWWRCCplI
	vMSi7jSQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsNp-0000000EXTY-3ODk;
	Wed, 16 Dec 2026 17:01:41 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsNo-0000000EXRS-2w0O
	for linux-phy@bombadil.infradead.org;
	Wed, 16 Dec 2026 17:01:40 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Content-Transfer-Encoding
	:MIME-Version:References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:
	Sender:Reply-To:Content-ID:Content-Description;
	bh=Qy/pGK8CIk/A7d2YtnRr+44U/3KBmtOgtKtYOp+MMcY=; b=dYNy/duYRDhgUGkx0UD88qvIH0
	fsqrrgyNd5X1peadC4tisFdXvUZO/EGjEBtSE/YaM4TRWJjSsS51vosRhVpRGE5soUJlQCXaaoUGl
	ZHQ4UbQ6J1kKLnVzKExl5ydNvqGOyg+c3c1C5l5yrEm9y0NCDKXkJP43MrYu/lMCY6OtcsoeFTydj
	VAC0KTP30ea2v+iN2UKLLZA7bqzHLQlKbNtyMp5EM+PUzEggrQ6Q81RsmHspl0GqqMvi+tI2m3YCn
	T0GDLx6z99mqXZA/m3soEjjhzoWf5MyfS5PudV0nGNiJS/GqEz7Ud3/GYHWVgmMtBRMX2hL7JujMK
	olBRf7pg==;
Received: from smtpout-03.galae.net ([185.246.85.4])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdsNm-00000006mVt-0GTq
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 17:01:39 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 5AF724E419EC;
	Wed, 16 Dec 2026 17:01:36 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 21C0E60887;
	Wed, 16 Dec 2026 17:01:36 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CA925103C1F9F;
	Wed, 16 Dec 2026 18:01:20 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797440493; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Qy/pGK8CIk/A7d2YtnRr+44U/3KBmtOgtKtYOp+MMcY=;
	b=CF0tiGZwHWkUI9imjcoTJThMw/U1Asl6G/VEKLPB2s/bTIx5407HgD9oxM2P1UbWVUT/P8
	LJekl/56u8CgKhAEtkTaSeshLXFjtBGe2I8LUTQf8K4+TrThVKNPDXS6X+Yx33W3xA6GZZ
	oirsPkj+KZYkq9OyN+BDv1pk+d3bpMVvF/2gAzGCOmSryzAdQePtSoHVybQ2wFDrg6yOci
	kV2OgvtNAGm3ouJrHWuOS+eZkwgS29WA7wGp/2aPbDEqMcx7s9MwcwbMXO1tS9JPsKO63F
	agsi0LU1EcgaULHDWD3Li7V3n4OASrHMJXM1CBVF7UcCSAQe3X0a+Em9H1eJUQ==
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
Date: Wed, 16 Dec 2026 18:01:19 +0100
Message-ID: <q4AqVlWFShyPT7omRhD7xg@bootlin.com>
In-Reply-To: <a8949d00f80fbd3ecce46d83f8b4542b6b497bb6.camel@pengutronix.de>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <_ao7WgY_SiibppvX0AKGQg@bootlin.com>
 <a8949d00f80fbd3ecce46d83f8b4542b6b497bb6.camel@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_170137_992689_52C5A73D 
X-CRM114-Status: GOOD (  24.85  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-15.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
cnMgYXJlIG1vdmVkIGF3YXkKPiBmcm9tIGl0LgoKSSBtYXkgaGF2ZSBzcG9rZW4gdG9vIHNvb246
IEkgd2FzIGNvbnZpbmNlZCB0aGF0IGByZXNldC1uYW1lc2Agd2FzCm9wdGlvbmFsIGluIHRoZSBw
YXN0LgoKSW4gdjUuMTAsIGNvbW1pdCA0ZmVhYzk0MGVjMTQgKCJkdC1iaW5kaW5nczogcGh5OiBj
ZG5zLHRvcnJlbnQtcGh5OiBhZGQKcmVzZXQtbmFtZXMiKSBtYWRlIHJlc2V0LW5hbWVzIGEgcmVx
dWlyZWQgcHJvcGVydHksIGFuZCBldmVyeSBUb3JyZW50IFBIWQpub2RlIGluIHRoZSB1cHN0cmVh
bSBkZXZpY2UgdHJlZXMsIGFsbCBhZGRlZCBhZnRlciB0aGlzIGNvbW1pdCwgZGVjbGFyZXMKdGhl
ICJ0b3JyZW50X3Jlc2V0IiByZXNldC4KClNvIEkgd2lsbCBnZXQgdGhlIHJlc2V0IGJ5IG5hbWUg
aW4gdjQgc2luY2UgaXQgaXMgY2xlYW5lciBhbmQgaXQgaXMgbm90CmdvaW5nIHRvIGJyZWFrIGFu
eSB1c2VyLgoKLS0gCkJlbmphbWluIFJvYmluLCBCb290bGluCkVtYmVkZGVkIExpbnV4IGFuZCBL
ZXJuZWwgZW5naW5lZXJpbmcKaHR0cHM6Ly9ib290bGluLmNvbQoKCgoKLS0gCmxpbnV4LXBoeSBt
YWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5p
bmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
