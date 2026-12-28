Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D8F0606A31F
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 14:31:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=msBA46IW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KjqxPTDa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jxNsq4+1UhA2533YCcU1e5ZxPj/3e1JuDR7Oj5EPCK8=; b=msBA46IWFVHfQ1Wz9S/04OB+la
	y2BFMMCTZL+2VxYpZSV1cgUfQcXWx81US2DYND05IqDVB4kzWlkjjKeZULDdYpRzRsHI3XPpjJOgU
	QdLLE4u5M9XuQWGybyCeUNKiAhHSnbA4U1ND163o4Jk8eF2PvbnymT3hYTC6wcl1T1/h82eugJhFk
	ue3mTFhhyjGKu2ESlkfp6CMgn+FHm9m4RdNux/ec5kYIF/IVCY8N5kEKpY/1FK52nNwkJjJPdON7J
	0I1mng+8hykypDwnrjCzlmRXaSu/AY2+LkJEC5vnnNhEr+dxi1k3YQBRnDlLhDMR4XigEsJvcesaA
	PghMLpMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBlC-00000002SJ5-0N1R;
	Mon, 28 Dec 2026 14:31:38 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiBlA-00000002SIz-2uKa
	for linux-phy@lists.infradead.org;
	Mon, 28 Dec 2026 14:31:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 2135B41FFA;
	Mon, 28 Dec 2026 14:31:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AAE441F000DA;
	Mon, 28 Dec 2026 14:31:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798468296;
	bh=IQRwMmoUClPIavl+gryV17qdXVMD7LorIIX2B3DGR+Q=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KjqxPTDaCPC9JJGxiUvwi+LreAu1ztVr8hctn20Rpixe0lvbHWXZ7JL3J+qaKnykO
	 FeQeUNyhMdbtGHfGpseoi8k9TgAnEgiJypr3xp4Fg2IIOaawvrYAx3jlFPt1/9SJWV
	 xF7Yfnwp3bQbj0uUx71Tenn+QkyYPBy6J1vONoD9kHI1vhOBq200w6gPOy3RITvJoa
	 qJveQf2s4NDYyEPDXewbcXFAzCNy7ViE6LcN8Li2x0u4PsWXM3QYZC8+R1URhDScKU
	 4K0z2SwrZDx/hlvoVyoV5/J+cmPSXIjvJNvNYcycnO9tZfLc5ujOnDgkfg3m2gdI1P
	 lZH7tu7oxm32g==
Message-ID: <sashiko-outbox-290532@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/5] dt-bindings: phy: add spacemit,k3-usb3-phy binding
To: "Iker Pedrosa" <ipedrosa@redhat.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
References: <20261228-usb3-phy-driver-v1-0-afedf9d632da@redhat.com>
 <20261228-usb3-phy-driver-v1-1-afedf9d632da@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 14:31:35 +0000
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MyBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGR0LWJpbmRpbmdzOiBw
aHk6IGludmFsaWQgbWF4SXRlbXMgb24gcG9ydHMgbm9kZSBhbmQKICBpbmNvbXBsZXRlIGdyYXBo
IHNjaGVtYQotIFtMb3ddIGR0LWJpbmRpbmdzOiBwaHk6IHJlZHVuZGFudCB3b3JkIGJpbmRpbmcg
aW4gY29tbWl0IHN1YmplY3QKLSBbTG93XSBkdC1iaW5kaW5nczogcGh5OiByZWR1bmRhbnQgdW5j
b25zdHJhaW5lZCBwaW5jdHJsLTAgYW5kCiAgcGluY3RybC1uYW1lcyBlbnRyaWVzCi0tCgpjb21t
aXQgZjc0ZTY3NWJjMDFkMjdkODc3ZjViY2IxMGQ1N2JkNGE4NGRjZWM2MgpBdXRob3I6IElrZXIg
UGVkcm9zYSA8aXBlZHJvc2FAcmVkaGF0LmNvbT4KCmR0LWJpbmRpbmdzOiBwaHk6IGFkZCBzcGFj
ZW1pdCxrMy11c2IzLXBoeSBiaW5kaW5nCgpUaGlzIGNvbW1pdCBhZGRzIHRoZSBkZXZpY2V0cmVl
IGJpbmRpbmcgc2NoZW1hIGZvciB0aGUgU3BhY2VtaVQgSzMgVVNCIDMuMApQb3J0IEEgUEhZLCBk
b2N1bWVudGluZyBpdHMgZHVhbCByZWdpc3RlciByZWdpb25zLCBBUEIgU1BBUkUgYW5kIEFQTVUg
c3lzY29uCnBoYW5kbGVzLCBhbmQgb3B0aW9uYWwgVHlwZS1DIG9yaWVudGF0aW9uIHN3aXRjaCBn
cmFwaC4KCj4gZHQtYmluZGluZ3M6IHBoeTogYWRkIHNwYWNlbWl0LGszLXVzYjMtcGh5IGJpbmRp
bmcKCltTZXZlcml0eTogTG93XQpUaGUgZHQtYmluZGluZ3M6IHByZWZpeCBhbHJlYWR5IGluZGlj
YXRlcyB0aGF0IHRoaXMgcGF0Y2ggYWRkcyBhIGJpbmRpbmcsIHNvCnRoZSB0cmFpbGluZyB3b3Jk
ICJiaW5kaW5nIiBpbiB0aGUgc3ViamVjdCBpcyByZWR1bmRhbnQgYW5kIGNhbiBiZSBkcm9wcGVk
LgoKPiBkaWZmIC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9z
cGFjZW1pdCxrMy11c2IzLXBoeS55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRp
bmdzL3BoeS9zcGFjZW1pdCxrMy11c2IzLXBoeS55YW1sCj4gbmV3IGZpbGUgbW9kZSAxMDA2NDQK
PiBpbmRleCAwMDAwMDAwMDAwMDAwLi4xM2ZlN2M5NWJmNzBlCj4gLS0tIC9kZXYvbnVsbAo+ICsr
KyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvc3BhY2VtaXQsazMtdXNi
My1waHkueWFtbAoKWyAuLi4gXQoKPiArICBwb3J0czoKPiArICAgICRyZWY6IC9zY2hlbWFzL2dy
YXBoLnlhbWwjL3Byb3BlcnRpZXMvcG9ydHMKPiArICAgIG1heEl0ZW1zOiAxCj4gKyAgICBwcm9w
ZXJ0aWVzOgo+ICsgICAgICBwb3J0QDA6Cj4gKyAgICAgICAgJHJlZjogL3NjaGVtYXMvZ3JhcGgu
eWFtbCMvcHJvcGVydGllcy9wb3J0Cj4gKyAgICAgICAgZGVzY3JpcHRpb246IE91dHB1dCBlbmRw
b2ludCB0byB0aGUgVVNCIFR5cGUtQyBjb25uZWN0b3IKCltTZXZlcml0eTogTWVkaXVtXQpEb2Vz
IG1heEl0ZW1zOiAxIG9uIHBvcnRzIGZhaWwgZHRfYmluZGluZ19jaGVjaz8KCnBvcnRzIHJlZmVy
ZW5jZXMgL3NjaGVtYXMvZ3JhcGgueWFtbCMvcHJvcGVydGllcy9wb3J0cywgd2hpY2ggaXMgYW4g
b2JqZWN0CnNjaGVtYSByYXRoZXIgdGhhbiBhbiBhcnJheS4gIGR0c2NoZW1hIG1ldGEtc2NoZW1h
IHZhbGlkYXRpb24gcmVqZWN0cwptYXhJdGVtcyBvbiBub2RlIHNjaGVtYXMsIGFuZCBpdCBkb2Vz
IG5vdCBsaW1pdCB0aGUgbnVtYmVyIG9mIGNoaWxkIHBvcnQKbm9kZXMuCgpwb3J0cyBhbHNvIG9t
aXRzIHJlcXVpcmVkOiBbcG9ydEAwXSBhbmQgYWRkaXRpb25hbFByb3BlcnRpZXMgb3IKdW5ldmFs
dWF0ZWRQcm9wZXJ0aWVzLCBzbyBhbiBlbXB0eSBwb3J0cyBub2RlIG9yIGV4dHJhIHBvcnRATiBj
aGlsZHJlbiBzdGlsbApwYXNzIHZhbGlkYXRpb24gd2hlbiBvcmllbnRhdGlvbi1zd2l0Y2ggaXMg
c2V0LgoKU2luY2UgdGhpcyBQSFkgb25seSBoYXMgYSBzaW5nbGUgb3V0cHV0IGVuZHBvaW50IHRv
IHRoZSBUeXBlLUMgY29ubmVjdG9yLApyZXBsYWNpbmcgcG9ydHMgd2l0aCBhIGRpcmVjdCBwb3J0
IHByb3BlcnR5IChhbmQgdXBkYXRpbmcgYWxsT2YgYW5kIHRoZQpzZWNvbmQgZXhhbXBsZSkgYXZv
aWRzIHRoZSB3cmFwcGVyOyBvdGhlcndpc2UsIGRyb3AgbWF4SXRlbXMgYW5kIGNvbnN0cmFpbgpy
ZXF1aXJlZCBhbmQgY2hpbGQgcHJvcGVydGllcy4KCj4gKwo+ICsgIHBpbmN0cmwtMDogdHJ1ZQo+
ICsKPiArICBwaW5jdHJsLW5hbWVzOiB0cnVlCgpbU2V2ZXJpdHk6IExvd10KQXJlIHBpbmN0cmwt
MDogdHJ1ZSBhbmQgcGluY3RybC1uYW1lczogdHJ1ZSBuZWVkZWQgaGVyZT8KCmR0LXNjaGVtYSBh
dXRvbWF0aWNhbGx5IGFsbG93cyBjb21tb24gcGluY3RybC0qIGNvbnN1bWVyIHByb3BlcnRpZXMg
ZXZlbiB3aGVuCmFkZGl0aW9uYWxQcm9wZXJ0aWVzOiBmYWxzZSBpcyBzZXQsIHNvIHRoZXkgb25s
eSBuZWVkIHRvIGJlIGxpc3RlZCB3aGVuIHRoZQpiaW5kaW5nIGFkZHMgc3BlY2lmaWMgY29uc3Ry
YWludHMgc3VjaCBhcyByZXF1aXJlZCBwaW5jdHJsIHN0YXRlIG5hbWVzLgoKLS0gClNhc2hpa28g
QUkgcmV2aWV3IMK3IGh0dHBzOi8vc2FzaGlrby5kZXYvIy9wYXRjaHNldC8yMDI2MTIyOC11c2Iz
LXBoeS1kcml2ZXItdjEtMC1hZmVkZjlkNjMyZGFAcmVkaGF0LmNvbT9wYXJ0PTEKCi0tIApsaW51
eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8v
bGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
