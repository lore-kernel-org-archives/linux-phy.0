Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B76FA606A338
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 15:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4rIPs5Pc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1UBp1ra0
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YRZapVexnFwnL30g/gabhEW3osn4RAhRUHBOwi8DFeU=; b=4rIPs5PcGfLnNqtixqNYA8f8Be
	kRevCipRZ4XHkizTR7DE3VUKxULHF6bFZecwFCuSe1W9hHPNWAqs4ju0IKppMAhCOiLJlSItwCPLy
	ZYZ+bYx3edehUdELMccx/o4SS+2eIz/2nH0PVIXnaDlzBgb2NnC7zv5v3yuIWCrOc2MxQ09d0EsIQ
	9/bwuONRFMxBhi5nQGU3u2jV/MI34R3uP3j2RoMrTrVgU/yJzGK+0qsKgbJoJdSmPwdVoSAA14Hb/
	Kf7Mgxeq4p8LHbq5wkVkW1ePCz/GaTG/PYVFL0ZWyy/VjKN62sAZvGk36GwnDAo68KT2eRCbIpS3i
	KhlojPwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgDe-0000000FmhF-1XOL;
	Thu, 10 Dec 2026 15:38:06 +0000
Received: from smtpout-02.galae.net ([185.246.84.56])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbgDb-0000000Fmg6-2G6u
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 15:38:04 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id B3B461A1A19;
	Thu, 10 Dec 2026 15:38:01 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 797E7604ED;
	Thu, 10 Dec 2026 15:38:01 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0748E11ED09CB;
	Thu, 10 Dec 2026 16:37:44 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796917074; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ZPeze2ZypZNPcMGUshlWmqRefR4W0SCQeJDcQkw5BFI=;
	b=1UBp1ra0lkzCfYyFrj1cCfxy/35F/priXYSbSM1cpGhRXD1aM7tmABgo4TbeYq3fBLBRWd
	nQFTpj6fZd43ps3GOU14nl1y/JUunEvzRVdwUQlq4/R/ffvJihJG3UDED/09vXeSvui6FC
	cmnIyCUHyekPansMtteG733ESRlV+Jcw9iyfUVtNbcgccEW2NcES430qW7rPf0APDGMego
	UfO+CovP/+WVG/b/kOpToJ5lmEQu34Xf0yD8/lspTVg5U1yLqSbzR1VTYg6ublnd40QHh0
	qdELJM0Fy/9+VMu4Ac20CtPc6Ti9WF3on6XcBnxO3kkS0gZ4pBNgbRpQ6O/ujw==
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
Subject: Re: [PATCH v3 05/21] phy: cadence-torrent: rename symbols to prepare for
 rewrite
Date: Thu, 10 Dec 2026 16:37:43 +0100
Message-ID: <0420OYevTHmsT14GFwnEtg@bootlin.com>
In-Reply-To: <a18488183e9999a060568a07a8e87ba178319716.camel@pengutronix.de>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
 <20261210-phy-cadence-torrent-ng-v3-5-2ccdd4be45dd@bootlin.com>
 <a18488183e9999a060568a07a8e87ba178319716.camel@pengutronix.de>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_073803_720092_80D8BB15 
X-CRM114-Status: GOOD (  19.24  )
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
aW4gd3JvdGU6Cj4gPiBQcmVwYXJlIGZvciB0aGUgVG9ycmVudCBQSFkgZHJpdmVyIHJld3JpdGUg
Ynkgc2hvcnRlbmluZyBhbmQKPiA+IHN0YW5kYXJkaXppbmcgbmFtZXMgYW5kIGdyb3VwaW5nIHJl
bGF0ZWQgaGVscGVycy4gSW4gcGFydGljdWxhciwgc2hvcnRlbgo+ID4gdGhlIGBjZG5zX3RvcnJl
bnRfYCBwcmVmaXggdG8gYHRwX2AgKGZvciAiVG9ycmVudCBQSFkiKSwgcmVuYW1lIHRoZQo+ID4g
UEhZIHN0YXRlIHBvaW50ZXIgZnJvbSBgY2Ruc19waHlgIHRvIGB0cF9kYXRhYCwgYW5kIHJlbmFt
ZSB0aGUgcGVyLWxpbmsKPiA+IGluc3RhbmNlIHBvaW50ZXIgZnJvbSBgaW5zdGAgdG8gYGxpbmtg
Lgo+ID4gCj4gPiBNb3ZlIGNsb2NrLXByb3ZpZGVyLCByZXNldCwgcG93ZXIgbWFuYWdlbWVudCwg
cG9ydCBjb25maWd1cmF0aW9uIGFuZAo+ID4gRGlzcGxheVBvcnQgaGVscGVycyBpbnRvIGZ1bmN0
aW9uYWwgZ3JvdXBzIHRvIG1ha2Ugc3Vic2VxdWVudCBjaGFuZ2VzCj4gPiBlYXNpZXIgdG8gZm9s
bG93Lgo+ID4gCj4gPiBObyBmdW5jdGlvbmFsIGNoYW5nZSBpbnRlbmRlZC4KPiA+IAo+ID4gU2ln
bmVkLW9mZi1ieTogQmVuamFtaW4gUm9iaW4gPGJlbmphbWluLnJvYmluQGJvb3RsaW4uY29tPgo+
ID4gLS0tCj4gPiAgZHJpdmVycy9waHkvY2FkZW5jZS9waHktY2FkZW5jZS10b3JyZW50LmMgfCAx
MTMxICsrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0tCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDU2
NSBpbnNlcnRpb25zKCspLCA1NjYgZGVsZXRpb25zKC0pCj4gPiAKPiA+IGRpZmYgLS1naXQgYS9k
cml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJlbnQuYyBiL2RyaXZlcnMvcGh5L2Nh
ZGVuY2UvcGh5LWNhZGVuY2UtdG9ycmVudC5jCj4gPiBpbmRleCA0MmQ2MDEwMmMwZjguLjZmNGEz
NTc5YjA1NiAxMDA2NDQKPiA+IC0tLSBhL2RyaXZlcnMvcGh5L2NhZGVuY2UvcGh5LWNhZGVuY2Ut
dG9ycmVudC5jCj4gPiArKysgYi9kcml2ZXJzL3BoeS9jYWRlbmNlL3BoeS1jYWRlbmNlLXRvcnJl
bnQuYwo+IFsuLi5dCj4gPiBAQCAtMzQ0LDE3ICszNzIsMTcgQEAgZW51bSBjZG5zX3RvcnJlbnRf
c3NjX21vZGUgewo+ID4gIAkJCUNETlNfVE9SUkVOVF9LRVkoQ0xLX0FOWSwgQ0xLX0FOWSwgXAo+
ID4gIAkJCQkJIChsaW5rMCksIChsaW5rMSksIEFOWV9TU0MpCj4gPiAgCj4gPiAtc3RydWN0IGNk
bnNfdG9ycmVudF9pbnN0IHsKPiA+ICtzdHJ1Y3QgdHBfbGluayB7Cj4gPiAgCXN0cnVjdCBwaHkg
KnBoeTsKPiA+IC0JdTMyIG1sYW5lOwo+ID4gKwlzdHJ1Y3QgcmVzZXRfY29udHJvbCAqbG5rX3Jz
dDsKPiA+ICAJZW51bSBjZG5zX3RvcnJlbnRfcGh5X3R5cGUgcGh5X3R5cGU7Cj4gPiArCXUzMiBt
bGFuZTsKPiA+ICAJdTMyIG51bV9sYW5lczsKPiA+IC0Jc3RydWN0IHJlc2V0X2NvbnRyb2wgKmxu
a19yc3Q7Cj4gPiAgCWVudW0gY2Ruc190b3JyZW50X3NzY19tb2RlIHNzY19tb2RlOwo+ID4gIH07
Cj4gPiAgCj4gCj4gV2hhdCBpcyB0aGlzIHJlb3JkZXJpbmcgZm9yPyBUaGUgY29tbWl0IG1lc3Nh
Z2UgZG9lc24ndCBzYXkuCgpUaGUgcmVvcmRlcmluZyBpcyB0byBwcmVwYXJlIGZvciB0aGUgVG9y
cmVudCBQSFkgZHJpdmVyIHJld3JpdGUsIHRvCnN0YXkgYSBiaXQgY2xvc2VyIHRvIHRoZSBmaW5h
bCB2ZXJzaW9uLCBhbmQgdG8gcmVkdWNlIHRoZSBkaWZmIGluIHRoZQpsYXJnZSBjb21taXQgdGhh
dCByZXdyaXRlcyBtb3N0IG9mIHRoZSBkcml2ZXIuCkl0IGFsc28gcmVtb3ZlcyBhdCBsZWFzdCBv
bmUgaG9sZSBpbiB0aGUgc3RydWN0dXJlOiBvbiA2NC1iaXQgQ1BVcywKYSA0LWJ5dGUgaG9sZSB3
b3VsZCBhcHBlYXIgYWZ0ZXIgYG1sYW5lYC4KCkluIHRoZSBuZXh0IHZlcnNpb24sIEkgd2lsbCB0
cnkgdG8gaW1wcm92ZSB0aGUgY29tbWl0IG1lc3NhZ2UgdG8KZXhwbGFpbiB0aGF0LgoKLS0gCkJl
bmphbWluIFJvYmluLCBCb290bGluCkVtYmVkZGVkIExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJp
bmcKaHR0cHM6Ly9ib290bGluLmNvbQoKCgoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGlu
dXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21h
aWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
