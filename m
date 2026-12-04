Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11859606A333
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 11:55:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D3wgFks6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AWIqdIWk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=KXOK0a9sGOJY18hts/2WTE9jLq21mclgt6Ml43aEWS8=; b=D3wgFks6sSyuxpBe46hMf9WCs4
	KdbACvO7ekZFyZwh/K0kiI4gpohPumQ9Jb2OhsigAOkWAXdUdCLET4k2hi8r0jdKM1xlGGMiqr2rD
	s0r/7YQcZ0nI3NnReUeXURMcZHrHQL2Unb+OL8ATo2HVdPnOAhGPQnV7gpcCTjFBbPSpmF0+MvA1T
	TMQBq3sxtgTinqBV8ir8/B5r5Cz9oaisWUqzCHzrpejKxZl+tOZuGiFZvUR7jzx2uLENx1hxBm+3C
	k0vFMm5+aceff8K+uysb2PCWyUIvTLo1Hracbi8payI8tS0mncw5JrM/gqodZCR5Uz+AgmT7rbwNU
	aVZ6Ku1Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRsS-00000000C8a-2rIW;
	Fri, 04 Dec 2026 11:55:00 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZRsQ-00000000C7C-3TlL
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 11:54:59 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 46CE7630D7;
	Fri,  4 Dec 2026 11:54:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A7F661F000CE;
	Fri,  4 Dec 2026 11:54:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796385298;
	bh=40n7gngEAly5FJva+vd0egwnjagwghY8oO0hd5gTQAY=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=AWIqdIWkM9Gby6brPOCxeHBMJnQW9dlm6SUPmmycwMRDV2pmSm7JBH1+3ThSiGf69
	 B/eV40ZkYrDUn2rwzMxQvBLzD6XIAooFE6BwfWJ1rxObPqh5GT5YSQIc4mG78BU1Py
	 PkO51NO6LAvwZ0U7+co8uyje2Li2ZkmiVS4tzaosy9luOMygayRiT9a1mQ1L6IHWIx
	 bhArk8WntJChWtWxU9KDUPy7Iqz86Js67HONI+7AzLlR0uHWMkbbJO6mPjyVE7cukD
	 qfBuzXUHlsjKzdx4IgV2e0nlMlP0D5bS9rZe4jToQo5AEmnueyWzZ7i0mdAJI/XVvJ
	 FvZiKHxAy76lQ==
Message-ID: <sashiko-outbox-249737@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261204113906.563606-2-gary.yang@cixtech.com>
References: <20261204113906.563606-1-gary.yang@cixtech.com>
 <20261204113906.563606-2-gary.yang@cixtech.com>
Date: Fri, 04 Dec 2026 11:54:57 +0000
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
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-9.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGR0LWJpbmRpbmdzOiBw
aHk6IGNpeCxza3kxLXVzYmRwLXBoeSBvbWl0cyB4NCBQSFkgcmVmZXJlbmNlCiAgY2xvY2sKLSBb
TG93XSBkdC1iaW5kaW5nczogcGh5OiBjaXgsc2t5MS11c2JkcC1waHk6IHVuY29uc3RyYWluZWQK
ICBjaXgsczUtc3lzY29uIFBIWSBpbmRleAotLQoKY29tbWl0IDhkZjQyMTI5OWE4Mzk1MWVhNTE1
YmI2N2U1ZjEzYWUzZGU3NTY0MzgKQXV0aG9yOiBHYXJ5IFlhbmcgPGdhcnkueWFuZ0BjaXh0ZWNo
LmNvbT4KCmR0LWJpbmRpbmdzOiBwaHk6IGFkZCBDSVggU2t5MSBVU0IvRFAgY29tYm8gUEhZCgpU
aGlzIGNvbW1pdCBhZGRzIHRoZSBEZXZpY2UgVHJlZSBiaW5kaW5nIHNjaGVtYSBmb3IgdGhlIENJ
WCBTa3kxIFVTQi9EUApjb21ibyBQSFksIGNvdmVyaW5nIGl0cyByZWdpc3RlcnMsIGNsb2NrLCBy
ZXNldHMsIFM1IHN5c3RlbSBjb250cm9sbGVyCnJlZmVyZW5jZSwgYW5kIFR5cGUtQyBzd2l0Y2gg
cG9ydHMuCgo+IGRpZmYgLS1naXQgYS9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3Mv
cGh5L2NpeCxza3kxLXVzYmRwLXBoeS55YW1sIGIvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2Jp
bmRpbmdzL3BoeS9jaXgsc2t5MS11c2JkcC1waHkueWFtbAo+IG5ldyBmaWxlIG1vZGUgMTAwNjQ0
Cj4gaW5kZXggMDAwMDAwMDAwMDAwMC4uMjAwMjdlOTIzYjRlMQo+IC0tLSAvZGV2L251bGwKPiAr
KysgYi9Eb2N1bWVudGF0aW9uL2RldmljZXRyZWUvYmluZGluZ3MvcGh5L2NpeCxza3kxLXVzYmRw
LXBoeS55YW1sCj4gQEAgLTAsMCArMSwxNTAgQEAKClsgLi4uIF0KCj4gKyAgY2xvY2tzOgo+ICsg
ICAgbWF4SXRlbXM6IDEKPiArICAgIGRlc2NyaXB0aW9uOiBQSFkgQVBCIGNsb2NrLgoKW1NldmVy
aXR5OiBNZWRpdW1dClNob3VsZCBjbG9ja3MgYWxzbyBkZXNjcmliZSB0aGUgcGVyLWluc3RhbmNl
IHg0IFBIWSByZWZlcmVuY2UgY2xvY2sKKENMS19UUkVFX1VTQjNDXypfUEhZX3g0X1JFRikgYWxv
bmcgd2l0aCBjbG9jay1uYW1lcz8KCmluY2x1ZGUvZHQtYmluZGluZ3MvY2xvY2svY2l4LHNreTEu
aCBkZWZpbmVzIGZvdXIgeDQgUEhZIHJlZmVyZW5jZSBjbG9ja3MKKENMS19UUkVFX1VTQjNDX3tE
UkQsSDAsSDEsSDJ9X1BIWV94NF9SRUYpIGZvciB0aGUgZm91ciBjb21ibyBQSFlzLgpDYXBwaW5n
IGNsb2NrcyBhdCBtYXhJdGVtczogMSB3aXRoIGFkZGl0aW9uYWxQcm9wZXJ0aWVzOiBmYWxzZSBw
cmV2ZW50cwpEVFMgbm9kZXMgZnJvbSBkZXNjcmliaW5nIHRoYXQgaGFyZHdhcmUgaW5wdXQgYW5k
IGxvY2tzIGluIHRoZSBBQkkuCgpBbHNvLCBzY21pX2Nsa19vcHNfaW5pdCgpIHJlZ2lzdGVycyBT
Q01JIGNsb2NrcyB3aXRob3V0IENMS19JR05PUkVfVU5VU0VELgpVbmxlc3MgZmlybXdhcmUgZXhw
bGljaXRseSBmb3JiaWRzIHN0YXRlIGNvbnRyb2wgb24gdGhvc2UgSURzLCBsZWF2aW5nIGEKZGVm
YXVsdC1lbmFibGVkIHJlZmVyZW5jZSBjbG9jayB1bnJlZmVyZW5jZWQgcmlza3MgY2xrX2Rpc2Fi
bGVfdW51c2VkKCkKZ2F0aW5nIGl0IG9mZiBhdCBib290LgoKRWl0aGVyIGFkZCB0aGUgeDQgcmVm
ZXJlbmNlIGNsb2NrIGFuZCBjbG9jay1uYW1lcyB0byB0aGUgc2NoZW1hIGFuZApleGFtcGxlLCBv
ciBkb2N1bWVudCB0aGUgZmlybXdhcmUtY29udHJvbGxlZCBjb250cmFjdCBpbiB0aGUgYmluZGlu
Zy4KClsgLi4uIF0KCj4gKyAgY2l4LHM1LXN5c2NvbjoKPiArICAgICRyZWY6IC9zY2hlbWFzL3R5
cGVzLnlhbWwjL2RlZmluaXRpb25zL3BoYW5kbGUtYXJyYXkKPiArICAgIGl0ZW1zOgo+ICsgICAg
ICAtIGl0ZW1zOgo+ICsgICAgICAgICAgLSBkZXNjcmlwdGlvbjogcGhhbmRsZSB0byB0aGUgUzUg
c3lzdGVtIGNvbnRyb2xsZXIKPiArICAgICAgICAgIC0gZGVzY3JpcHRpb246IFBIWSBpbnN0YW5j
ZSBpbmRleCB3aXRoaW4gdGhlIHN5c3RlbSBjb250cm9sbGVyCgpbU2V2ZXJpdHk6IExvd10KU2hv
dWxkIHRoZSBQSFkgaW5zdGFuY2UgaW5kZXggY2VsbCBpbiBjaXgsczUtc3lzY29uIGJlIGNvbnN0
cmFpbmVkIHRvCjAuLjMgKGZvciBleGFtcGxlIHdpdGggbWluaW11bTogMCBhbmQgbWF4aW11bTog
Myk/CgpTa3kxIGhhcyBmb3VyIFVTQi9EUCBjb21ibyBQSFkgaW5zdGFuY2VzIChTS1kxX1VTQl9E
UF9QSFkwLi4zX1JTVF9OIGluCmluY2x1ZGUvZHQtYmluZGluZ3MvcmVzZXQvY2l4LHNreTEtczUt
c3lzdGVtLWNvbnRyb2wuaCksIGFuZCBjb21taXQKInBoeTogY2l4OiBhZGQgU2t5MSBVU0IvRFAg
Y29tYm8gUEhZIGRyaXZlciIgcmVqZWN0cyBpbmRpY2VzID49IDQgd2l0aAotRUlOVkFMIGF0IHBy
b2JlIHRpbWUuCgpXaXRob3V0IGEgc2NoZW1hIGNvbnN0cmFpbnQsIGR0YnNfY2hlY2sgYWNjZXB0
cyBvdXQtb2YtcmFuZ2UgdmFsdWVzIG9yCnJlZ2lzdGVyIG9mZnNldHMsIGFuZCB0aGUgYmluZGlu
ZyBkb2VzIG5vdCBkb2N1bWVudCB0aGUgdmFsaWQgcmFuZ2UuCgotLSAKU2FzaGlrbyBBSSByZXZp
ZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYxMjA0MTEzOTA2LjU2MzYw
Ni0xLWdhcnkueWFuZ0BjaXh0ZWNoLmNvbT9wYXJ0PTEKCi0tIApsaW51eC1waHkgbWFpbGluZyBs
aXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFk
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
