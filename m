Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDCA1606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 10:30:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EeYhJtGI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=hl0jU4uR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=igoqlpP/kxbLSBusCYtl7LTgXoSwy9IdLV3qQUeoHPw=; b=EeYhJtGI6sneyOxNEzpnKHKYPf
	lpZp0Qnq664SAzJqkYIbUgy7DQ7YmypT3+rSVyiln1Lk/9Kqs4It4an6a3rjdTPgBSIcI6fILOYZV
	8qJb5DmTGnnqeca0xovGEaNEunB6cri/fI0+UA69AWjrg+/gf3NcuWNNxLqHKYZaeHHq4b/QwiREE
	Z6MAznC5j1xJjl776HS2Q66qyy20Ag4jvKkjvc1ve9Ww9BhQX5AfWZWSl+nwexaCrytnfQlH1GI1h
	7kIkdLPj+qMeQqOKElCkT0quoEDXKRSi37WHekvzlJS3wOZyWxpi6fLzN9upkNE4r4jrHRplSh0IB
	eacl670A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEwb-0000000BZCL-1Phv;
	Wed, 09 Dec 2026 10:30:41 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbEvZ-0000000BZ4t-0N4T
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 10:30:39 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 1D1604E41925;
	Wed,  9 Dec 2026 10:29:35 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id DF578601DE;
	Wed,  9 Dec 2026 10:29:34 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 609C711ED0617;
	Wed, 09 Dec 2026 11:29:22 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796812172; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=aIUizm6ad3fvTxl1g3kFREjnfkHjyOHFZnTZ2oy8CgI=;
	b=hl0jU4uROLzo8ndHnUqA4TmzNdO8wsLLzTgDQ0i1JAr74CC4HMN7jZ9JBhslSn5yIWAvYj
	cB2V2Rn3z7Y2Acv4GcZXpL2sTLXGxaf9mb27WTx+3LaNj2mZsbVC5iS46T3LddZejeD63x
	ZaexO9Og4zulPGDLCYvZ/0DelPqzFz1haO+o0uwc6xCmvELpxg7NcawnmyQ3Y1Vui0/BRh
	uXfyLz2XyQn1MjaCpHB7KMksZvhGzpLGEx89HvGnGbNfwkNYX79Cdeiyx02I9qfP0JrPX/
	Ip8JOE9RXbESLTLTFKgQMqh0fqH+Mxqa1Y6YB51LGJ+95pmGMaQnnwYkWesJfA==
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
 linux-phy@lists.infradead.org
Subject: Re: [PATCH v2 04/22] dt-bindings: phy: cadence-torrent: add phy-mode
 constants
Date: Wed, 09 Dec 2026 11:29:21 +0100
Message-ID: <XY2ynMXDQVKJL5c-WDXU_Q@bootlin.com>
In-Reply-To: <20261208185500.GA1019618-robh@kernel.org>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
 <20261202-phy-cadence-torrent-ng-v2-4-0b493387347b@bootlin.com>
 <20261208185500.GA1019618-robh@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_022937_278247_733F3B59 
X-CRM114-Status: GOOD (  22.65  )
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

T24gVHVlc2RheSwgRGVjZW1iZXIgOCwgMjAyNiBhdCA3OjU14oCvUE0sIFJvYiBIZXJyaW5nIHdy
b3RlOgo+IE9uIFdlZCwgRGVjIDAyLCAyMDI2IGF0IDA0OjA4OjQ5UE0gKzAxMDAsIEJlbmphbWlu
IFJvYmluIHdyb3RlOgo+ID4gQWRkIHRoZSBDRE5TX1RPUlJFTlRfTU9ERV8qIGNvbnN0YW50cyB0
bwo+ID4gYGluY2x1ZGUvZHQtYmluZGluZ3MvcGh5L3BoeS1jYWRlbmNlLmhgLiBUaGV5IGFyZSB1
c2VkIGJ5IHRoZSBDYWRlbmNlCj4gPiBUb3JyZW50IFBIWSBkcml2ZXIgYW5kIHJlZmVyZW5jZWQg
YnkgdGhlICJjZG5zLHBoeS1tb2RlIiBwcm9wZXJ0eSB0bwo+ID4gc2VsZWN0IGFuIG9wdGlvbmFs
IGNvbmZpZ3VyYXRpb24gZm9yIGEgZ2l2ZW4gUEhZIHN0YW5kYXJkLgo+ID4gCj4gPiBUaGUgVG9y
cmVudCBQSFkgc3VwcG9ydHMgbXVsdGlwbGUgc3RhbmRhcmRzIChQQ0llLCBVU0IsIFNBVEEsIFhB
VUksCj4gPiBTR01JSSwgLi4uKS4gU29tZSBvZiB0aGVtIGV4cG9zZSBhZGRpdGlvbmFsIGNvbmZp
Z3VyYXRpb24gb3B0aW9ucywKPiA+IGVhY2ggZW5jb2RlZCBhcyBhIGJpdCBpbiAiY2RucyxwaHkt
bW9kZSI6Cj4gPiAKPiA+IC0gVVNCOgo+ID4gICBDRE5TX1RPUlJFTlRfTU9ERV9VU0JfSU9fMTFW
IHNlbGVjdHMgdGhlIDEuMSBWIEkvTyBzdXBwbHkgdm9sdGFnZQo+ID4gICAoaW5zdGVhZCBvZiAx
LjIgViksIHdoaWNoIGFmZmVjdHMgdGhlIFRYIGZ1bGwtc3dpbmcgbWFnbml0dWRlCj4gPiAgIG11
bHRpcGxpZXIgY29uZmlndXJhdGlvbiBmb3IgdGhlIFVTQiBUWC9SWCBwYWQgc3VwcGx5Lgo+ID4g
Cj4gPiAgIENETlNfVE9SUkVOVF9NT0RFX1VTQl9HMSBsaW1pdHMgdGhlIGxpbmsgdG8gU3VwZXJT
cGVlZCBHZW4gMSAoNSBHYi9zKQo+ID4gICBpbnN0ZWFkIG9mIEdlbiAyICgxMCBHYi9zLCBTdXBl
clNwZWVkKykgdG8gcmVkdWNlIHBvd2VyLgo+ID4gCj4gPiAtIFNBVEE6Cj4gPiAgIENETlNfVE9S
UkVOVF9NT0RFX1NBVEFfTFAgbGltaXRzIHRoZSBsaW5rIHRvIFNBVEEgR2VuIDIgKDMgR2IvcykK
PiA+ICAgaW5zdGVhZCBvZiBhbGxvd2luZyBHZW4gMyAoNiBHYi9zKSwgdG8gcmVkdWNlIHBvd2Vy
Lgo+ID4gCj4gPiAtIFhBVUk6Cj4gPiAgIENETlNfVE9SUkVOVF9NT0RFX1hBVUlfTFAgcmVzdHJp
Y3RzIHRoZSBsaW5rIHRvIDFYIG9wZXJhdGlvbgo+ID4gICAoMy4xMjUgR2IvcyBsYW5lIHJhdGUp
LCBkcm9wcGluZyB0aGUgMlggcmF0ZSAoNi4yNSBHYi9zKSwgYWdhaW4gdG8KPiA+ICAgcmVkdWNl
IHBvd2VyLgo+IAo+IExpbWl0aW5nIHRoZSBsaW5rIHNwZWVkIGZvciBwb3dlciBpcyBwb2xpY3kg
d2hpY2ggSSBkb24ndCB0aGluayBzaG91bGQgCj4gYmUgaW4gRFQuIEJ1dCB5b3UgbWF5IG5lZWQg
dG8gbGltaXQgYmVjYXVzZSBhIGJvYXJkIGNhbid0IHN1cHBvcnQgYSAKPiBoaWdoZXIgc3BlZWQu
IFdlIGFscmVhZHkgaGF2ZSAnbWF4LWxpbmstc3BlZWQnIGZvciBQQ0llIGZvciBleGFtcGxlLiAK
PiBJdCBjb3VsZCBiZSByZXVzZWQgZm9yIG90aGVyIGNhc2VzIHBvc3NpYmx5LiBJbiBhbnkgY2Fz
ZSwgdGhlIG5lZWQgZm9yIAo+IHRoaXMgaXMgbm90IENhZGVuY2Ugc3BlY2lmaWMuCgpUaGFuayB5
b3UgZm9yIHRoZSBzdWdnZXN0aW9uLgogCj4gPiAKPiA+IC0gU0dNSUk6Cj4gPiAgIENETlNfVE9S
UkVOVF9NT0RFXzI1MDBfQkFTRVggb3ZlcmNsb2NrcyB0aGUgbGluayB0byAyNTAwQkFTRS1YCj4g
PiAgIChjYWxsZWQgIlNHTUlJKyIgaW4gdGhlIHVzZXIgZ3VpZGUpIGluc3RlYWQgb2YgMSBHYi9z
Lgo+IAo+IFdvdWxkbid0ICdwaHktY29ubmVjdGlvbi10eXBlID0gIjI1MDBiYXNlLXgiJyBjb3Zl
ciB0aGlzIGNhc2U/IFRoYXQgCj4gcHJvcGVydHkgZ29lcyBpbiB0aGUgZXRoZXJuZXQgY29udHJv
bGxlciB0aG91Z2guIEkgdGhpbmsgZ2VuZXJhbGx5IHRoZSAKPiBjb250cm9sbGVyIG5lZWRzIHRv
IGtub3cgYWJvdXQgdGhlIHNwZWVkLCBzbyBJIHRoaW5rIHRoYXQncyB0aGUgcmlnaHQgCj4gcGxh
Y2UgZm9yIHN1Y2ggYSBwcm9wZXJ0eS4gV2UganVzdCBuZWVkIGEgd2F5IHRvIGNvbW11bmljYXRl
IHRoYXQgdG8gdGhlIAo+IHBoeSwgYnV0IHRoYXQncyBhIExpbnV4IHByb2JsZW0sIG5vdCBEVC4K
CllvdSBhcmUgcmlnaHQ6IGZvciB0aGF0LCBJIG5lZWQgdG8gaW1wbGVtZW50IHRoZSBzZXRfbW9k
ZSgpIGZ1bmN0aW9uIGZvcgp0aGUgUEhZIHJlZ2lzdGVyZWQgYnkgdGhlIFRvcnJlbnQgZHJpdmVy
LiBUaGUgaW5pdGlhbCBnb2FsIHdhcyB0bwpjb25maWd1cmUgaXQgc3RhdGljYWxseSwgYW5kIHRo
ZW4gYWRkIGR5bmFtaWMgY29uZmlndXJhdGlvbiBsYXRlciAoYXMKZXhwbGFpbmVkIGluIHRoZSBj
b3ZlciBsZXR0ZXIpLiBIb3dldmVyLCBJIGFncmVlIHdpdGggeW91IHRoYXQgdGhpcyBpcwpub3Qg
dGhlIHJpZ2h0IGFwcHJvYWNoLgpTbywgZm9yIG5vdywgdG8ga2VlcCB0aGlzIHNlcmllcyBhcyBz
aW1wbGUgYXMgcG9zc2libGUsIEkgd2lsbCByZW1vdmUKdGhpcyBjaGFuZ2UgZnJvbSB0aGUgc2Vy
aWVzIGFuZCBzdWJtaXQgaXQgbGF0ZXIgaW4gYSBzZXBhcmF0ZSBzZXJpZXMuClRoZSBzYW1lIGFw
cGxpZXMgdG8gdGhlICdtYXgtbGluay1zcGVlZCcgcHJvcGVydHkuCgotLSAKQmVuamFtaW4gUm9i
aW4sIEJvb3RsaW4KRW1iZWRkZWQgTGludXggYW5kIEtlcm5lbCBlbmdpbmVlcmluZwpodHRwczov
L2Jvb3RsaW4uY29tCgoKCgotLSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlz
dHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0
aW5mby9saW51eC1waHkK
