Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB8BB606A31A
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 20:59:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4pWpi54z;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Jc4oSQVZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mrZ7/NixTUfBhjzqEB0icwz22KULM5XI2rClH0C+HbE=; b=4pWpi54zGJw4r2Wj0RD/j7j9e0
	R0XRmI3JJPAKf3Jaj2dfOmTnjzZ6Hp8xFiI9mug1Ix+XTHl82cpBKSXkd2wBq06mjPDtfaI3wiCTa
	/ktQoAUsW9ohClHtib++b58qqyk3l7Bl6WvVtzPiVzMOlzaqQe7lvkB/B5EDdSbClVRWxdHVka5F7
	IAvC9ycpjnhyZZnP5dES9V8sr8IQfS8LotKbc/VypDcKbGMLKJqeb2dFPIWA2PaAY7LnFD7Etse+A
	58tOTu2kOgHF7Taf8i817Yjrxzk8QBfnuFWMDRhh4C7WpFIh31YimQksBO+vnsjyU5T/1vJZ6X/zz
	ZzDTJjAA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUwa-00000009Rld-14XE;
	Tue, 01 Dec 2026 20:59:20 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUwP-00000009RkA-1vhd;
	Tue, 01 Dec 2026 20:59:09 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id CF3FD60D1A;
	Tue,  1 Dec 2026 20:59:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3FDEB1F00893;
	Tue,  1 Dec 2026 20:59:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796158747;
	bh=Jgzxbi1kw7f83DuTDF1nrhJj9fmBufPsgwm2D/wLiCg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Jc4oSQVZ2gczFFaSZWBTNqpXudmy7OOeYN2A31S+2E3wyH/lE9OlxlfTN13O+q/lZ
	 Eo7Qk7O2XmaVAKwwMUd9Z/5rnyj3Up7HXAVfCSbP/Tav+iRWTVCm+WIpW3bXrjm8eM
	 RUkfcrgaYMkmBd97NtES4/jMt3mqwswXISm8IEmrkfoOfG+iOIKasq+LY0NVmfhm/H
	 UfZ0E+svehSx/NYKFHiH7LgegsZWlpBfVYCzG/luJkp7rj9RRW11X3Wgcr2KTsoezA
	 hDQFTiY+2hhJ49E81HVPF0yzP5IRdh7Chs/vF/bz5+V3x/dQk8JIPE1LzD+KODCa7R
	 pNUD1KpfG0KQQ==
Date: Tue, 1 Dec 2026 14:59:04 -0600
From: Rob Herring <robh@kernel.org>
To: Benjamin Robin <benjamin.robin@bootlin.com>
Cc: Krzysztof Kozlowski <krzk@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Yuti Amonkar <yamonkar@cadence.com>,
	Philipp Zabel <p.zabel@pengutronix.de>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Robert Foss <rfoss@kernel.org>,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>,
	Tero Kristo <kristo@kernel.org>, Andrew Davis <afd@ti.com>,
	Vinod Koul <vkoul@kernel.org>, Chintan Vankar <c-vankar@ti.com>,
	Abhash Kumar Jha <a-kumar2@ti.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Thomas Richard <thomas.richard@bootlin.com>,
	Swapnil Jakhade <sjakhade@cadence.com>,
	Siddharth Vadapalli <s-vadapalli@ti.com>,
	Gregory CLEMENT <gregory.clement@bootlin.com>,
	=?iso-8859-1?Q?Th=E9o?= Lebrun <theo.lebrun@bootlin.com>,
	Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
	Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH 2/4] dt-bindings: phy: cadence-torrent: drop
 cdns,num-lanes default value
Message-ID: <20261201205904.GA3870511-robh@kernel.org>
References: <20261120-phy-cadence-torrent-ng-v1-0-da2db7125cd7@bootlin.com>
 <20261120-phy-cadence-torrent-ng-v1-2-da2db7125cd7@bootlin.com>
 <20261121-favorite-turtle-of-penetration-c3157f@quoll>
 <UlYYmHSPRwOwyW5SQXMI_w@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <UlYYmHSPRwOwyW5SQXMI_w@bootlin.com>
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCBOb3YgMjQsIDIwMjYgYXQgMDU6MTE6MjVQTSArMDEwMCwgQmVuamFtaW4gUm9iaW4g
d3JvdGU6Cj4gT24gU2F0dXJkYXksIE5vdmVtYmVyIDIxLCAyMDI2IGF0IDU6MTnigK9QTSwgS3J6
eXN6dG9mIEtvemxvd3NraSB3cm90ZToKPiA+IE9uIEZyaSwgTm92IDIwLCAyMDI2IGF0IDAxOjU1
OjUwUE0gKzAxMDAsIEJlbmphbWluIFJvYmluIHdyb3RlOgo+ID4gPiBUaGUgZHJpdmVyIHRyZWF0
cyBjZG5zLG51bS1sYW5lcyBhcyBtYW5kYXRvcnkgYW5kIHJlZnVzZXMgdG8gcHJvYmUgYSBQSFkK
PiA+ID4gc3ViLW5vZGUgdGhhdCBkb2VzIG5vdCBwcm92aWRlIGl0LCBsb2dnaW5nOgo+ID4gPiAK
PiA+ID4gICBObyAiY2RucyxudW0tbGFuZXMiLXByb3BlcnR5Lgo+ID4gPiAKPiA+ID4gQSBkZWZh
dWx0IHZhbHVlIGluIHRoZSBzY2hlbWEgd3JvbmdseSBzdWdnZXN0cyB0aGF0IHRoZSBwcm9wZXJ0
eSBpcwo+ID4gPiBvcHRpb25hbCwgd2hpY2ggaXQgaXMgbm90IHNpbmNlIGl0IGlzIGxpc3RlZCBh
cyByZXF1aXJlZC4gUmVtb3ZlIHRoZQo+ID4gPiAiZGVmYXVsdDogNCIgc28gdGhlIGJpbmRpbmcg
cmVmbGVjdHMgdGhlIGFjdHVhbCBkcml2ZXIgYmVoYXZpb3IgYW5kIHRoZQo+ID4gPiBtYW5kYXRv
cnkgbmF0dXJlIG9mIHRoZSBwcm9wZXJ0eS4KPiA+IAo+ID4gTm8sIHRoYXQncyBhIGJ1ZyBpbiB0
aGUgZHJpdmVyIGludHJvZHVjZWQgaW4gMjAyMC4gWW91IGlnbm9yZWQgdGhlCj4gPiBiYWNrZ3Jv
dW5kIGFuZCBoaXN0b3J5IG9mIHRoaXMgZHJpdmVyIGFuZCBEVCBiaW5kaW5ncy4KPiAKPiBIZWxs
byBLcnp5c3p0b2YsCj4gCj4gSSB3YXMgbm90IGF3YXJlIHRoYXQgdGhpcyB3YXMgYSBkcml2ZXIg
YnVnIGludHJvZHVjZWQgaW4gMjAyMC4gU2VyaWVzIFsxXQo+IG1hZGUgdGhlICJjZG5zLG51bS1s
YW5lcyIgcHJvcGVydHkgcmVxdWlyZWQgaW4gdGhlIERUIGJpbmRpbmcgYmFjayB0aGVuCj4gKHNl
ZSBbMl0pLCBzbyB0aGUgbWlzbWF0Y2ggaGFzIGJlZW4gdGhlcmUgZm9yIHNpeCB5ZWFycyB3aXRo
IG5vIG9uZQo+IGNvbXBsYWluaW5nIHNvIGZhci4KPiAKPiBUd28gb3B0aW9ucyAoSSBoYXZlIGEg
c2xpZ2h0IHByZWZlcmVuY2UgZm9yIHRoZSAybmQgcHJvcG9zYWwpOgo+IAo+IDEuIEtlZXAgbXkg
Y3VycmVudCBjaGFuZ2U6IGxlYXZlIHRoZSBwcm9wZXJ0eSByZXF1aXJlZCBhbmQgZHJvcCB0aGUK
PiAgICBtaXNsZWFkaW5nICJkZWZhdWx0OiA0IiBmcm9tIHRoZSBzY2hlbWEsIHNvIHRoZSBiaW5k
aW5nIG1hdGNoZXMgdGhlCj4gICAgZHJpdmVyJ3MgYmVoYXZpb3IuCj4gCj4gMi4gUmVzdG9yZSB0
aGUgcHJldmlvdXMgYmVoYXZpb3I6IG1ha2UgImNkbnMsbnVtLWxhbmVzIiBvcHRpb25hbCBhbmQK
PiAgICBkZWZhdWx0IHRvIDQgbGFuZXMgYWdhaW4sIGZpeGluZyB0aGUgZHJpdmVyIHJlZ3Jlc3Np
b24gaW50cm9kdWNlZAo+ICAgIGluIDIwMjAuCj4gCj4gV2hpY2ggb25lIGRvIHlvdSBwcmVmZXI/
IElmIHlvdSBjb25zaWRlciB0aGUgMjAyMCBjaGFuZ2UgYSByZWdyZXNzaW9uLAo+IEkgY2FuIGZp
eCB0aGUgZHJpdmVyIGluc3RlYWQgYW5kIG1ha2UgdGhlIHByb3BlcnR5IG9wdGlvbmFsIHdpdGgg
YQo+IGRlZmF1bHQgb2YgNC4KCmtyemsgYWxyZWFkeSBzYWlkICdidWcgaW4gdGhlIGRyaXZlcics
IHNvIDIuCgpSb2IKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LXBoeQo=
