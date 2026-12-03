Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53C07606A32F
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 13:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PpqhljFL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=isq5yDwL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=tYaX1BxmSoBZyuYDIY0UpVrzh5mZdQrJjfNCDBaoBBY=; b=PpqhljFLS63+p782jKBYhIbqxi
	ZRRwKlcerverKXBc+RAZgrZ/zG4b2KuP0+CRvr9+0ugzn3KVSatjBwj/MSf9OtodN4CTeW8iWynUj
	n0AIWP7IEI10zGvOfnoriccO0www4rHRT538EjVYJO3/cOGVBlo+9t5SCqnugfzchA8HtOK1MWhJV
	ngeOH8pVHUzJzDE97VJ8x37/i5hF6wesVO4iW4vs/Bpgz8FmTZAHNCBmS6ev8y1iMMiym6BrAZu4M
	kFsC6gxauXNe2gCsq/Ubr3AAkGo5W+QSL77pb+aTPvGo6OXQTM7q0YIfyOlPN4f9K1MTDzOF9pRvV
	ETA3Akaw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6U1-0000000EfPz-3Z7m;
	Thu, 03 Dec 2026 13:04:21 +0000
Received: from smtpout-04.galae.net ([185.171.202.116])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ6Ty-0000000EfNl-14ko
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 13:04:20 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id F3E8DC0133E;
	Thu,  3 Dec 2026 13:04:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 79F79604ED;
	Thu,  3 Dec 2026 13:04:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 85B6411EA1850;
	Thu, 03 Dec 2026 14:04:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796303052; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=CCzku+LKlIm1DVRVwoZbK04YfkQtoBtKt0A+bBwhnNI=;
	b=isq5yDwLcwg6AZQys2RzRRo5E3MLnjrEsl5gTVIKX/vw3Z6iiNt65TE3EI8sp0haz9DSHS
	ZCZ7Q9pTYbQBqwBGmgcQTswnYpRde3ORyTqdlf8UN4ZadnSn7iAG2as6B+DdYBQjp+jjSx
	iIUKN2tVbrZ0Y3s1+Nipja1sN7DW4oDE+eAix4Y/V4YKrtFp7CcaJrpKrEcNiGzAebCT+D
	MZXe01n3mFQSwb8UXS2kQPLsAzcPdb6q6JaWdMzKEBIGL8dXaNkKs890VLnMkW1Ge1dqFG
	5ybNhP8EA9lAOIsfuQf1rGgf6gPYPlZprKvduurR4D7fTSvgMxv5I4HD59pZWw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Yuti Amonkar <yamonkar@cadence.com>,
 Philipp Zabel <p.zabel@pengutronix.de>,
 Andrzej Hajda <andrzej.hajda@intel.com>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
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
 =?UTF-8?B?VGjDqW8=?= Lebrun <theo.lebrun@bootlin.com>,
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>,
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>,
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH 3/4] dt-bindings: phy: cadence-torrent: add phy-mode constants
Date: Thu, 03 Dec 2026 14:04:01 +0100
Message-ID: <h6yGcZFeQv2g2Fo8ZVSGMQ@bootlin.com>
In-Reply-To: <20261203-chirpy-amigurumi-anteater-c5fc45@quoll>
References: <20261120-phy-cadence-torrent-ng-v1-0-da2db7125cd7@bootlin.com>
 <8vihTUc0Sjqm4gFwtZkB5w@bootlin.com>
 <20261203-chirpy-amigurumi-anteater-c5fc45@quoll>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_050418_440379_1AC18E7E 
X-CRM114-Status: GOOD (  20.13  )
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
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1cnNkYXksIERlY2VtYmVyIDMsIDIwMjYgYXQgMTI6MTTigK9QTSwgS3J6eXN6dG9mIEtv
emxvd3NraSB3cm90ZToKPiBPbiBUdWUsIE5vdiAyNCwgMjAyNiBhdCAwNTo0MToxOVBNICswMTAw
LCBCZW5qYW1pbiBSb2JpbiB3cm90ZToKPiA+ID4gPiAKPiA+ID4gPiBUaGVzZSBjb25zdGFudHMg
YXJlIHVzZWQgYnkgdGhlIG5ldyBDYWRlbmNlIFRvcnJlbnQgUEhZIGRyaXZlciBhbmQKPiA+ID4g
PiBhcmUgcmVmZXJlbmNlZCBieSB0aGUgYGNkbnMscGh5LW1vZGVgIHByb3BlcnR5IG9mIHRoZSBD
YWRlbmNlIFRvcnJlbnQKPiA+ID4gPiBQSFkgYmluZGluZyB0byBzZWxlY3QgdGhlIFBIWSBtb2Rl
Lgo+ID4gPiAKPiA+ID4gVGhhdCdzIG9idmlvdXMsIGV4cGxhaW4gd2h5IHlvdSBhcmUgZHVwbGlj
YXRpbmcgcGh5IHR5cGUgaW5zdGVhZC4KPiA+IAo+ID4gWW91IGFyZSByaWdodCwgdGhlIGNvbW1p
dCBtZXNzYWdlIG5lZWRzIGltcHJvdmVtZW50Lgo+ID4gCj4gPiBBbnkgZ3VpZGFuY2Ugb24gaG93
IHlvdSB3b3VsZCBsaWtlIHRoZXNlIG9wdGlvbnMgcmVwcmVzZW50ZWQgaW4gdGhlCj4gPiBiaW5k
aW5nIHdvdWxkIGJlIG11Y2ggYXBwcmVjaWF0ZWQgYXMgSSBhbSBub3QgZW50aXJlbHkgc3VyZSBh
Ym91dCB0aGUKPiA+IGJlc3QgYXBwcm9hY2ggbXlzZWxmLgo+IAo+IFRoaXMgbG9va3MgbGlrZSBk
dXBsaWNhdGluZyBwaHktdHBlLiBJdCBpcyBkb2VzIG5vdCwgbmVlZHMgcmVhc29uaW5nIHdoeQo+
IGl0IGRvZXMgbm90LiBJZiBpdCBkb2VzLCBpdCBuZWVkcyB0byBzdG9wIGR1cGxpY2F0aW5nIG9y
IGV4cGxhaW4gd2h5Cj4gdXBzdHJlYW0gd291bGQgbGlrZSB0byBoYXZlIHRoaXMgZHVwbGljYXRp
b24uCgpUaGlzIGlzIG5vdCBkdXBsaWNhdGluZyB0aGUgcGh5LXR5cGUgKGF0IGxlYXN0IEkgYW0g
bm90IHRyeWluZyB0byBkbyB0aGF0KS4KVGhlIGdvYWwgaXMgdG8gYmUgYWJsZSB0byBjb25maWd1
cmUgdGhlIHNwZWVkIG9mIHRoZSBQSFkgKG9yIHNvbWUgb3RoZXIKSFcgc2V0dGluZ3MpLgoKSW4g
djIgKHdoaWNoIGhhcyBxdWl0ZSBhIGxvdCBvZiBpc3N1ZXMgdGhhdCBJIGludHJvZHVjZWQgYWNj
aWRlbnRhbGx5CmR1cmluZyB0aGUgcmVmYWN0b3JpbmcsIHNvcnJ5IGFib3V0IHRoYXQpLCB0aGUg
Y29tbWl0IG1lc3NhZ2UgdGhhdCBJCmltcHJvdmVkIGxvb2tzIGxpa2UgdGhpcyBbMV0uClRoZSBR
U0dNSUkgbW9kZSB3YXMgcmVtb3ZlZCwgc2luY2UgdGhhdCAic3BlZWQiIGNhbiBiZSByZXByZXNl
bnRlZCBieQphbiBleGlzdGluZyBwaHktdHlwZS4KCkFzIGV4cGxhaW4gaW4gdGhlIHByZXZpb3Vz
IGVtYWlsIGFib3ZlOgoKVGhlIFRvcnJlbnQgUEhZIHN1cHBvcnRzIG11bHRpcGxlIHN0YW5kYXJk
czogUENJZSwgVVNCLCBTQVRBLCBYQVVJIGFuZApTR01JSSwgLi4uIEZvciBzb21lIG9mIHRoZW0s
IGFkZGl0aW9uYWwgY29uZmlndXJhdGlvbiBvcHRpb25zIGV4aXN0OgoKLSBVU0I6CiAgV2UgbmVl
ZCB0byBrbm93IHRoZSBJL08gc3VwcGx5IHZvbHRhZ2UgKDEuMSBWIG9yIDEuMiBWKSwgc2luY2Ug
aXQKICBhZmZlY3RzIHRoZSBUWCBmdWxsLXN3aW5nIG1hZ25pdHVkZSBtdWx0aXBsaWVyIGNvbmZp
Z3VyYXRpb24gZm9yIHRoZQogIFVTQiBUWC9SWCBwYWQgc3VwcGx5LgoKICBUaGUgbGluayBjYW4g
YWxzbyBiZSBsaW1pdGVkIHRvIEdlbiAxIHNwZWVkICg1IEdiL3MgU3VwZXJTcGVlZCkKICBpbnN0
ZWFkIG9mIEdlbiAyICgxMCBHYi9zIFN1cGVyU3BlZWQrKSB0byByZWR1Y2UgcG93ZXIsIHdoaWNo
IGlzIHdoeQogIHRoZSBvcHRpb24gaXMgbmFtZWQgIkxQIiAobG93IHBvd2VyKS4KCi0gU0FUQToK
ICBUaGUgUEhZIHN1cHBvcnRzIFNBVEEgR2VuIDEgKDEuNSBHYi9zKSwgR2VuIDIgKDMuMCBHYi9z
KSBhbmQgR2VuIDMKICAoNi4wIEdiL3MpLiBUaGUgbGluayBjYW4gYWxzbyBiZSBsaW1pdGVkIHRv
IEdlbiAyIHRvIHJlZHVjZXMgcG93ZXIuCgotIFhBVUk6CiAgVGhlIGxpbmsgY2FuIGJlIGNvbmZp
Z3VyZWQgdG8gMVggb25seSAoMy4xMjUgR2IvcyBsYW5lIHJhdGUpLAogIGRyb3BwaW5nIHRoZSAy
WCByYXRlICg2LjI1IEdiL3MpLCBhZ2FpbiB0byByZWR1Y2UgcG93ZXIuCgotIFNHTUlJOgogIFRo
ZSBsaW5rIGNhbiBiZSAib3ZlcmNsb2NrZWQiIHRvIDI1MDBCQVNFLVggKGNhbGxlZCBTR01JSSsg
aW4gdGhlCiAgdXNlciBndWlkZSkgaW5zdGVhZCBvZiAxR2Jwcy4KIApbMV0gaHR0cHM6Ly9sb3Jl
Lmtlcm5lbC5vcmcvYWxsLzIwMjYxMjAyLXBoeS1jYWRlbmNlLXRvcnJlbnQtbmctdjItNC0wYjQ5
MzM4NzM0N2JAYm9vdGxpbi5jb20vCgotLSAKQmVuamFtaW4gUm9iaW4sIEJvb3RsaW4KRW1iZWRk
ZWQgTGludXggYW5kIEtlcm5lbCBlbmdpbmVlcmluZwpodHRwczovL2Jvb3RsaW4uY29tCgoKCgot
LSAKbGludXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpo
dHRwczovL2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
