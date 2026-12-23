Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41FED606A333
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 13:11:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MffJfcOE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XGBuwoVt
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=gGNrVLfWCJG2H3xi6qEg7/hqSoPQQWAU6n9mf8qBxt4=; b=MffJfcOEMR9Ay/Q4I5TQ+dy37s
	I1s2cTSWCGYBVAJalDOUhoPOsM1XkcMBs+j1w3DsffbQWJtNRr/U/mqdSmhA/fDLlVq2Nrxry5bwj
	m7gKLfbuywezCCchdbcv3iVeeS3um/aM7kb/yQtrWblj330mDA06svISBjR8aR/aQ6k9LwJL8gI6b
	MljU9rxlzXxNdCvfBsMgyz7TF9inBA7GfWq3gsQRCa+Mhci+ZPfvnph9lXWbtwokDxFBjlI6pGt0k
	6i6WR4yt/TJNRmLsXZrKDyyWd5HiBCl8Yre6itE0PCMs77J6qZcea0AU+KOYlxbt3mBDjXnZ2DuRk
	OamG7JsA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM7Y-0000000DRYT-4AJ6;
	Wed, 23 Dec 2026 13:11:08 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgM7V-0000000DRXk-2ywh;
	Wed, 23 Dec 2026 13:11:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id B5B8F61CD6;
	Wed, 23 Dec 2026 13:11:04 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 561421F000D9;
	Wed, 23 Dec 2026 13:10:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798031464;
	bh=ViySeN8pk6G+BSMYR2lT3t295/00ItD2+HRSaA064Fk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=XGBuwoVteRYHlBu8XmKr3bbadqvZ5Q1zTL1t7EPPwa30NNvDHQYmPzZsepN2ucZMU
	 78pA7Syv6dLhIBi0TlvCswOlM1i0m89q6MaR29PsVe2QZ2MVEg0qiLoNCIalo9yIyQ
	 GxzGmQFXFv9DWixHxA2urt+URoFLOlMqy1X+AfRd27DVlvKMURVPr5W7nS4TVg7ZOw
	 +k7Z4iUT1svZhTKFMqVtCMVt3+7pJp2hizwQmMx4iyay/GYOZJ1zb8a57VCeInOulL
	 PHEYXFFCmzx97QSCobp1uPDXXK25mul5y/VUroAKCz6+W/Y78/+Ar10bewWarjKmmE
	 tbO64O/pCAQww==
Date: Wed, 23 Dec 2026 18:40:55 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Hank Liou <hank.liou@mediatek.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Chunfeng Yun <chunfeng.yun@mediatek.com>, 
	Chun-Kuang Hu <chunkuang.hu@kernel.org>, Matthias Brugger <matthias.bgg@gmail.com>, 
	AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, Markus Schneider-Pargmann <msp@baylibre.com>, 
	CK Hu <ck.hu@mediatek.com>, linux-phy@lists.infradead.org, 
	linux-mediatek@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] phy: phy-mtk-dp: Suppress sysfs bind/unbind
Message-ID: <ayvINtKHfSm1n5IM@debian>
References: <20261127-phy-mtk-dp-suppress-bind-v1-1-eb64c6e39240@mediatek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261127-phy-mtk-dp-suppress-bind-v1-1-eb64c6e39240@mediatek.com>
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

T24gRnJpLCBOb3YgMjcsIDIwMjYgYXQgMDI6MTI6NTZQTSArMDgwMCwgSGFuayBMaW91IHdyb3Rl
Ogo+IG10a19kcF9yZWdpc3Rlcl9waHkoKSByZWdpc3RlcnMgdGhlICJtZWRpYXRlay1kcC1waHki
IHBsYXRmb3JtIGRldmljZQo+IGFzIGEgY2hpbGQgb2YgbXRrX2RwIGFuZCBjYWNoZXMgdGhlIHN0
cnVjdCBwaHkgcmV0dXJuZWQgYnkKPiBkZXZtX3BoeV9nZXQoKSBpbiBtdGtfZHAtPnBoeS4gVGhl
IFBIWSBkcml2ZXIgc3RpbGwgZXhwb3NlcyB0aGUgc3lzZnMKPiB1bmJpbmQgYXR0cmlidXRlLCBz
byByb290IGNhbiB1bmJpbmQgdGhlIGNoaWxkIHdoaWxlIG1lZGlhdGVrLWRybS1kcAo+IHN0YXlz
IGJvdW5kLiBkZXZyZXMgdGhlbiBmcmVlcyB0aGUgc3RydWN0IHBoeSwgYW5kIHRoZSBuZXh0Cj4g
cGh5X2NvbmZpZ3VyZSgpLCBwaHlfcmVzZXQoKSBvciBwaHlfaW5pdCgpIGNhbGwgZnJvbSBtdGtf
ZHAgdXNlcyBmcmVlZAo+IG1lbW9yeS4KPiAKPiBUaGlzIHdhcyBvYnNlcnZlZCBvbiBhIE1UODE4
OCBDaHJvbWVib29rIHJ1bm5pbmcgYSBDaHJvbWVPUyA2LjEga2VybmVsOgo+IGFmdGVyIHVuYmlu
ZGluZyB0aGUgUEhZIGRldmljZSBmcm9tIHN5c2ZzLCBwbHVnZ2luZyBpbiBhIERQIG1vbml0b3IK
PiBwYW5pY3MgaW4gcGh5X3Jlc2V0KCkgZnJvbSB0aGUgSFBEIElSUSB0aHJlYWQuCj4gCj4gVGhl
IGxlZ2FjeSBQSFkgZGV2aWNlIGlzIG9ubHkgY3JlYXRlZCBhbmQgZGVzdHJveWVkIGJ5IGl0cyBw
YXJlbnQsIHNvCj4gc2V0IHN1cHByZXNzX2JpbmRfYXR0cnMgdG8gZHJvcCB0aGUgYmluZC91bmJp
bmQgYXR0cmlidXRlcyBhbmQgbGV0IHRoZQo+IFBIWSBnbyBhd2F5IG9ubHkgdG9nZXRoZXIgd2l0
aCBtdGtfZHAuCj4KClNpZ2ghIFNvbWVvbmUgbmVlZHMgdG8gZml4IHRoZSBtdGtfZHAgdG8gdXNl
IE9GIGJhc2VkIFBIWSBsb29rdXAuCiAKPiBGaXhlczogZjcwYWMwOTdhMmNmICgiZHJtL21lZGlh
dGVrOiBBZGQgTVQ4MTk1IEVtYmVkZGVkIERpc3BsYXlQb3J0IGRyaXZlciIpCj4gU2lnbmVkLW9m
Zi1ieTogSGFuayBMaW91IDxoYW5rLmxpb3VAbWVkaWF0ZWsuY29tPgoKUmV2aWV3ZWQtYnk6IE1h
bml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaXZhbm5hbi5zYWRoYXNpdmFtQG9zcy5xdWFsY29tbS5j
b20+CgotIE1hbmkKCi0tIArgrq7grqPgrr/grrXgrqPgr43grqPgrqngr40g4K6a4K6k4K6+4K6a
4K6/4K614K6u4K+NCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMu
aW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5m
by9saW51eC1waHkK
