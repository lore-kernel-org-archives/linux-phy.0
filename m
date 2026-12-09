Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6B9606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 08:38:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=jfx3VvEM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=OgCm5THG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gGM7NTbGbmcBjZxWmZkmq/oLabLT9UhFRpmq0t5Wn4Y=; b=jfx3VvEMWQIswspJVp5ZZlfF0b
	h4XrNjeUCC6ddeYqw//ZR/bK+tQyzQ28ITFMGZkKOpKQ3mCUNkjIIMO0wZ9jPulkcHd+NcYYJUpz5
	l0CJWsyZu9yjWadSLmPT1npukhqFpkncrB0Pf2amrSCNpUeGuuSaqzJSEMJlBg5tpnJohrKzzEot9
	P/PX7wxrourSsL5/fzUzpirzvHpiyPgG38MWTbdXEu0R94WZIQERQUv/EvXXpep3VRsFzdjN4fV1I
	3JS5x121HWXM7cXgq7HLt12slFwp+F4GgAxYPN7mGT4j8a/FqVPGi+HC4owozLdtU5KpxKfey6x/b
	PPgStBSA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDCA-0000000BGQH-29Xy;
	Wed, 09 Dec 2026 08:38:43 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDBs-0000000BGKW-2aGL
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 08:38:27 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id EFBFD4E4184E;
	Wed,  9 Dec 2026 08:38:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B5892601DE;
	Wed,  9 Dec 2026 08:38:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B2DB911ED065C;
	Wed, 09 Dec 2026 09:37:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796805486; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=fmZnETiT83F3SLxybP33JVY+t4St0MdXDGlDVPLWKhQ=;
	b=OgCm5THGQiwMFALrHn6fsV1Uz+z+2Qh7iQ+flTR9+l65b9Ej/cRWblxOFOalFBjNHy5Alv
	iysC57HIZFq0vr1S230jMv9MQ7adULmy/HQdSnW9aZldPk3xoFM2qxT0IAZvui1au1m+Gq
	nDINftGCXzTb7hHpIUhxz+eIF6R6Di0OP5Jhb6xRY2NTVyoj9g6ors2XaaAkN1s5CKuApT
	fiE4EG00hXtzsTwmKqdiM6Ja0XO5LYtm+YE92vSwA27XspA2N5eVHLQbr4oa/n33uzSPN6
	AwBWYzFlFkU5OkiyNGLKZkP+rD4GxTMAj5rjaQ+vtogn+8hkOWy+bgK3XU/jSQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Rob Herring <robh@kernel.org>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
 Tero Kristo <kristo@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Siddharth Vadapalli <s-vadapalli@ti.com>,
 Andrew Davis <afd@ti.com>, Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>,
 Philipp Zabel <p.zabel@pengutronix.de>, thomas.petazzoni@bootlin.com,
 Chintan Vankar <c-vankar@ti.com>, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-phy@lists.infradead.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 03/22] dt-bindings: phy: cadence-torrent: make cdns,num-lanes
 optional again
Date: Wed, 09 Dec 2026 09:37:55 +0100
Message-ID: <vu8NViMlRySeCKjr0_25CQ@bootlin.com>
In-Reply-To: <20261208171801.GA972052-robh@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-3-0b493387347b@bootlin.com>
 <20261208171801.GA972052-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_003820_969297_E8D7D03D 
X-CRM114-Status: GOOD (  17.61  )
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

T24gVHVlc2RheSwgRGVjZW1iZXIgOCwgMjAyNiBhdCA2OjE44oCvUE0sIFJvYiBIZXJyaW5nIHdy
b3RlOgo+IE9uIFdlZCwgRGVjIDAyLCAyMDI2IGF0IDA0OjA4OjQ4UE0gKzAxMDAsIEJlbmphbWlu
IFJvYmluIHdyb3RlOgo+ID4gTWFrZSB0aGUgY2RucyxudW0tbGFuZXMgcHJvcGVydHkgb3B0aW9u
YWwgYWdhaW4gYnkgZGVmYXVsdGluZyB0byA0IGxhbmVzCj4gPiB3aGVuIGl0IGlzIGFic2VudCBm
cm9tIHRoZSBQSFkgbm9kZSwgcmVzdG9yaW5nIHRoZSBiZWhhdmlvciBiZWZvcmUgaXQKPiA+IHdh
cyBtYWRlIG1hbmRhdG9yeSBpbiBhIHByZXZpb3VzIGNvbW1pdC4KPiAKPiBXaHk/CgpJIGFtIGNv
bmZ1c2VkLiBCZWNhdXNlIHlvdSBjbGVhcmx5IGNvbmZpcm1lZCB0byBnbyB0aGF0IHdheToKaHR0
cHM6Ly9sb3JlLmtlcm5lbC5vcmcvYWxsLzIwMjYxMjAxMjA1OTA0LkdBMzg3MDUxMS1yb2JoQGtl
cm5lbC5vcmcvCgpPciBkbyB5b3UgbWVhbiB0aGF0IHRoZSBjb21taXQgbWVzc2FnZSBzaG91bGQg
YmUgaW1wcm92ZWQ/CiAKPiA+IEZpeGVzOiAwNzRlOTkxNTM1OTQgKCJkdC1iaW5kaW5nczogcGh5
OiBjYWRlbmNlLXRvcnJlbnQ6IFVwZGF0ZSBUb3JyZW50IFBIWSBiaW5kaW5ncyBmb3IgZ2VuZXJp
YyB1c2UiKQo+ID4gQ2M6IHN0YWJsZUB2Z2VyLmtlcm5lbC5vcmcKPiA+IFNpZ25lZC1vZmYtYnk6
IEJlbmphbWluIFJvYmluIDxiZW5qYW1pbi5yb2JpbkBib290bGluLmNvbT4KPiA+IC0tLQo+ID4g
IERvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvcGh5LWNhZGVuY2UtdG9ycmVu
dC55YW1sIHwgMSAtCj4gPiAgMSBmaWxlIGNoYW5nZWQsIDEgZGVsZXRpb24oLSkKPiA+IAo+ID4g
ZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvcGh5LWNh
ZGVuY2UtdG9ycmVudC55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3Bo
eS9waHktY2FkZW5jZS10b3JyZW50LnlhbWwKPiA+IGluZGV4IDlhZjM5YjMzNjQ2YS4uODI3Zjc2
ZTVlZGJhIDEwMDY0NAo+ID4gLS0tIGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdz
L3BoeS9waHktY2FkZW5jZS10b3JyZW50LnlhbWwKPiA+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2
aWNldHJlZS9iaW5kaW5ncy9waHkvcGh5LWNhZGVuY2UtdG9ycmVudC55YW1sCj4gPiBAQCAtMTI5
LDcgKzEyOSw2IEBAIHBhdHRlcm5Qcm9wZXJ0aWVzOgo+ID4gICAgICAgIC0gcmVzZXRzCj4gPiAg
ICAgICAgLSAiI3BoeS1jZWxscyIKPiA+ICAgICAgICAtIGNkbnMscGh5LXR5cGUKPiA+IC0gICAg
ICAtIGNkbnMsbnVtLWxhbmVzCj4gPiAgCj4gPiAgICAgIGFkZGl0aW9uYWxQcm9wZXJ0aWVzOiBm
YWxzZQo+ID4gIAo+ID4gCj4gCgoKLS0gCkJlbmphbWluIFJvYmluLCBCb290bGluCkVtYmVkZGVk
IExpbnV4IGFuZCBLZXJuZWwgZW5naW5lZXJpbmcKaHR0cHM6Ly9ib290bGluLmNvbQoKCgoKLS0g
CmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0
cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
