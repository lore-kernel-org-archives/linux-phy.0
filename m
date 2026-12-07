Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37C46606A31F
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 09:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=icoz8SOi;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SK2I263K
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=nVtwvt/heurCcnSokZ4A/pAe/zGdfZyGoCVAGnfEkqc=; b=icoz8SOiBye+C0/zYs2r+d3u1s
	1+rkld3bEtgMX+2wgZnqtoi+Bl0eUthA7vM7I2tL2iJn550FJiiiczYE89qch7gg/PWrcehfsynyz
	yjjV18c/TOMJbaRPK//dReqmgXYBg8T/KkHXusINAigJkBJZrRMeEaVHz7mSeJsVEJq2GXFqSSQLA
	+eAJqNJfNWxriPM7HAVIGM9NH/NW2l3ACcKXV0dbUS9XMQHSnraVQQsX1z5tSGRkHt97EBx20HdFS
	b3dLPWBSXL2sZIpYqkSZEQi3sZqPJi48GzikXJ10LWbGEy+O+8h8vyCqN3OAMMk7zKiKq0flVRBIK
	9EUJPRVQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUbB-0000000526u-3Psd;
	Mon, 07 Dec 2026 09:01:29 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaUb9-0000000525P-0ivS
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 09:01:28 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id C6B53C01335;
	Mon,  7 Dec 2026 09:01:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id A7C53602E2;
	Mon,  7 Dec 2026 09:01:22 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 202C811EA1531;
	Mon, 07 Dec 2026 10:01:09 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796634080; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=Zqk9kk7GxC/6Un9vIWzYphggGUUbq0kicmBZEWX5t2o=;
	b=SK2I263KwsymMIAABInP+Aa3uVCshggTCAsKHJiVIBShvkC18M1ki4DaVSNMjZAxGTsIo8
	w+/vOrw02hefotw1hEqJhEKE/yf8FiTV62JWnmJizi5jfN3JE5gXwYGd3ytTHFtWiAHZWy
	aIBL1A+L6UdokrdEysokgYNmD1AVARc+FiX5wN7S+QKM6oTAalwU00G6VGQgFlezDZB1J4
	VNBL0PhxkRQCTIM9iYUF5F/OfEoqn5V49FVJ8CtxzBV75tMZAoextE7QWb+3Rz5Sw8I/Hm
	UsS3QIvF6hjFTylnUiMixVSKF9PYRVZUxrwuFoDKdQnSmMC2jkc2++43Q5ZN1w==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Swapnil Kashinath Jakhade <sjakhade@cadence.com>,
 Milind Parab <mparab@cadence.com>
Cc: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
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
 Philipp Zabel <p.zabel@pengutronix.de>,
 "thomas.petazzoni@bootlin.com" <thomas.petazzoni@bootlin.com>,
 Chintan Vankar <c-vankar@ti.com>, Abhash Kumar Jha <a-kumar2@ti.com>,
 Thomas Richard <thomas.richard@bootlin.com>,
 Gregory CLEMENT <gregory.clement@bootlin.com>,
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 "linux-arm-kernel@lists.infradead.org"
 <linux-arm-kernel@lists.infradead.org>,
 "devicetree@vger.kernel.org" <devicetree@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-phy@lists.infradead.org" <linux-phy@lists.infradead.org>,
 Dmitry Guzman <Dmitry.Guzman@mobileye.com>,
 "stable@vger.kernel.org" <stable@vger.kernel.org>
Subject: Re: [PATCH v2 06/22] phy: torrent: fix `RX_DIAG_NQST_CTRL` register address
Date: Mon, 07 Dec 2026 10:01:08 +0100
Message-ID: <1Gxpa8K2QaG14Y43brM5XQ@bootlin.com>
In-Reply-To: <h4JgwitLRBSdcLppi-K_Xw@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <DS0PR07MB11686704DF7F405A563D54C1FC54A2@DS0PR07MB11686.namprd07.prod.outlook.com>
 <h4JgwitLRBSdcLppi-K_Xw@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_010127_349408_2C619828 
X-CRM114-Status: GOOD (  22.55  )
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
X-Spam-Status: No, score=-4.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gRnJpZGF5LCBEZWNlbWJlciA0LCAyMDI2IGF0IDM6MDDigK9QTSwgQmVuamFtaW4gUm9iaW4g
d3JvdGU6Cj4gT24gRnJpZGF5LCBEZWNlbWJlciA0LCAyMDI2IGF0IDEyOjUw4oCvUE0sIFN3YXBu
aWwgS2FzaGluYXRoIEpha2hhZGUgd3JvdGU6Cj4gPiA+IEZyb206IERtaXRyeSBHdXptYW4gPERt
aXRyeS5HdXptYW5AbW9iaWxleWUuY29tPgo+ID4gPiAKPiA+ID4gVGhlIGFkZHJlc3Mgb2YgcmVn
aXN0ZXIgYFJYX0RJQUdfTlFTVF9DVFJMYCBpcyBkZWZpbmVkIGFzIDB4MDFFNS4KPiA+ID4gQWNj
b3JkaW5nIHRvIHRoZSBkYXRhc2hlZXQsIHRoZSBjb3JyZWN0IGFkZHJlc3MgaXMgMHgwMUU2Lgo+
ID4gPiAKPiA+ID4gRml4IHRoZSByZWdpc3RlciBhZGRyZXNzIHZhbHVlIGJ5IHJlcGxhY2luZyBg
MHgwMUU1YCB3aXRoIGAweDAxRTZgLgo+ID4gPiAKPiA+IAo+ID4gQ291bGQgeW91IHBsZWFzZSBj
bGFyaWZ5IHdoaWNoIGRhdGFzaGVldCBpcyBiZWluZyByZWZlcmVuY2VkIGhlcmU/IFRoZSBlYXJs
aWVyIHJlZ2lzdGVyCj4gPiBvZmZzZXQgaXMgY29ycmVjdCAoYXMgcGVyIGNkbl9zZDA4MDFfdDE2
ZmZjX3BtYXNwZWNfcjEzMF92MC4yNC5wZGYpIGZvciB0aGUgVG9ycmVudCAoU0QwODAxKQo+ID4g
UEhZIGltcGxlbWVudGVkIG9uIHRoZSBUMTZGRkMgcHJvY2VzcyBub2RlLgo+ID4gUmVnaXN0ZXIg
b2Zmc2V0cyBtYXkgZGlmZmVyIHNsaWdodGx5IGFjcm9zcyBpbXBsZW1lbnRhdGlvbnMgYmFzZWQg
b24gZGlmZmVyZW50IHByb2Nlc3Mgbm9kZXMsCj4gPiBzbywgdGhpcyBtYXkgbmVlZCBhIHByb3Bl
ciBoYW5kbGluZy4KPiAKPiBJIGhhdmUgdGhlIGZvbGxvd2luZyB2ZXJzaW9ucywgcHJvdmlkZWQg
YnkgTW9iaWxleWU6Cj4gIC0gY2RuX3NkMDgwMV90NWdfaW50Z3JndWlkZV9yMTMwX3YyLjkucGRm
IChJUCBSZXY6IFIxMzAgLSBEb2MgUmV2OiBWMC4xMSwKPiAgICBKdW5lIDAxLCAyMDIzKQo+ICAt
IGNkbl9zZDA4MDFfdDVnX3BtYXNwZWNfcjEzMF92MC4xNC5wZGYKPiAKPiBJIGhhdmUgbm90IGNo
ZWNrZWQsIHlldCwgd2l0aCBEbWl0cnkgR3V6bWFuIHdoeSB0aGlzIGZpeCB3YXMgbWFkZTsKPiBJ
J20gZ29pbmcgdG8gYXNrIGhpbS4KCkFmdGVyIHZlcmlmaWNhdGlvbiB3aXRoIE1vYmlsZXllLCB0
aGUgVG9ycmVudCBQSFkgaW50ZWdyYXRlZCBpbiB0aGVpciBTb0MKaXMgYW4gU0QwODAxLCBUU01D
LTUsIHJldiAxMDAgKHZlcmlmaWVkIGJ5IHJlYWRpbmcgdGhlIGlkZW50aWZpY2F0aW9uCnJlZ2lz
dGVycykuCgpJbiB0aGVpciBTb0MsIGJvdGggYGJsb2NrX29mZnNldGAgYW5kIGByZWdfb2Zmc2V0
YCBhcmUgZXF1YWwgdG8gMS4KClRoZSB2YWx1ZSAweDBiOTggaXMgcmVhZCBhdCBvZmZzZXQgMHgx
MDNjYyB3aXRoIHRoaXMgdmVyc2lvbiBvZiB0aGUKVG9ycmVudCBQSFksIHdoaWNoIG1lYW5zIHRo
YXQgdGhlIGNvcnJlY3QgYWRkcmVzcyBmb3IgYFJYX0RJQUdfTlFTVF9DVFJMYAppcyAweDAxRTYg
Zm9yIHRoZWlyIFNvQy4KCkRvIHlvdSBrbm93IHdoZW4gdGhlIHJlZ2lzdGVyIGxheW91dCBjaGFu
Z2VkIGZvciBhdCBsZWFzdCB0aGVzZQpyZWdpc3RlcnM6IGBSWF9ESUFHX0RGRV9BTVBfVFVORV80
YCwgYFJYX0RJQUdfUkVFX0RBQ19DVFJMYCwgYW5kCmBSWF9ESUFHX05RU1RfQ1RSTGA/CgpJbiBv
dGhlciB3b3Jkcywgd2hhdCBpcyB0aGUgY29ycmVjdCBsb2dpYyB0byBmb2xsb3cgZm9yIHRoZXNl
CnRocmVlIHJlZ2lzdGVyIGFkZHJlc3Nlcz8KCkNvdWxkIHlvdSBhbHNvIGNvbmZpcm0gdGhhdCB0
aGUgcmVnaXN0ZXIgYWRkcmVzcyBvZgpgUlhfRElBR19TSUdERVRfVFVORWAgaGFzIG5vdCBjaGFu
Z2VkPwoKPiBSaWdodCBhZnRlciByZWNlaXZpbmcgeW91ciBlbWFpbCwgSSBjaGVja2VkIG9uIHRo
ZSBKNzg0UzRYRVZNCj4gKFRTTUMtMTYsIHJldiAxMzApLiBUaGUgYWRkcmVzcyAweDA1MDc4M0NB
IChyZWdpc3RlciBvZmZzZXQgMHgwMUU1KQo+IHJldHVybnMgMHgwQjk4LCB3aGljaCBpcyB0aGUg
ZGVmYXVsdCB2YWx1ZSBvZiBSWF9ESUFHX05RU1RfQ1RSTC4KPiAKPiBTbyBpdCBsb29rcyBsaWtl
IHRoZSBwcmV2aW91cyBhZGRyZXNzIGZvciBSWF9ESUFHX05RU1RfQ1RSTCB3YXMgcmlnaHQKPiBJ
IHdpbGwgZHJvcCB0aGF0IHBhdGNoIChhdCBsZWFzdCBpbiBpdHMgY3VycmVudCBmb3JtKSBpbiB2
My4KPiAKPiBJIHRyaWVkIHRvIGNoZWNrIHRoZSBkZWZhdWx0IHZhbHVlcyBvZiB0aGUgc3Vycm91
bmRpbmcgcmVnaXN0ZXJzLAo+IGJ1dCBtb3N0IG9mIHRoZSBleHBlY3RlZCB2YWx1ZXMgZG8gbm90
IG1hdGNoLiBXYXMgdGhlCj4gUlhfRElBR19ERkVfQU1QX1RVTkVfNCByZWdpc3RlciBkcm9wcGVk
Pwo+IAo+IERvIHlvdSBrbm93IHdoZXRoZXIgYSBtb3JlIHJlY2VudCB2ZXJzaW9uIG9mIHRoZSB1
c2VyIGd1aWRlIGNhbiBiZSBzaGFyZWQ/Cj4gSSB3aWxsIGFzayBNb2JpbGV5ZSAoYWdhaW4pLCBi
dXQgdGhleSBwcmV2aW91c2x5IHNhaWQgdGhhdCBpdCBpcyB0aGUgbGF0ZXN0Cj4gdmVyc2lvbiB0
aGV5IGhhdmUgZm9yIGludGVncmF0aW5nIHRoZSBUb3JyZW50IFBIWSBpbiB0aGVpciBTb0MuCgot
LSAKQmVuamFtaW4gUm9iaW4sIEJvb3RsaW4KRW1iZWRkZWQgTGludXggYW5kIEtlcm5lbCBlbmdp
bmVlcmluZwpodHRwczovL2Jvb3RsaW4uY29tCgoKCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlz
dApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5v
cmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
