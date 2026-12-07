Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E50D7606A31F
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 02:29:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=x8WdyMQ4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XoqCRNDT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xbM8mOp3CtFAbXNRbROxSQGPAZXTfnACApRGwlLvy9Y=; b=x8WdyMQ46uoPhE9vbKMk6uVlZi
	sm1ENfdcZnEA28uhxZKefvOJicc+4D7QqnwFA5cwRHZVh8SvpBV6sZZot4kkqP9tu6NSMcsoeGinM
	wF+nEUuxVjHfcTniVHBdzPi3NA0x5woGuEWa6jluIRPvZHZUSO5BB2jBsURr5RX6JEhfCxagAJuGX
	1SQ5sT4SYXg7aIJyDu6liEFk8YuV+knAG7GTSDGfB2Sh1QIltxQtp9JEkWav+5pHSgbmYm9v18UZx
	qQMGgiI+kLmOcjSFNJGUydlZU1XYqfi5TXmj2KnBRaXPH2srgrOqGIrukAZ/IL1817MFuSfQY/sGI
	LWGPWKOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOTz-00000004PxA-2krL;
	Mon, 07 Dec 2026 02:29:39 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaOTx-00000004Pwy-2zMt
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 02:29:37 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 155ED43FAF;
	Mon,  7 Dec 2026 02:29:36 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CDD01F00936;
	Mon,  7 Dec 2026 02:29:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796610576;
	bh=VltEETfGFHv7+VbpoFqIceoCx7vPXhp0qbOFYQyKZBM=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XoqCRNDTsNtfN+I35neR1zZadTZR1sZ3W7L5NuAp1xaB8DiPi5MlWr818lpYZlvou
	 UD0dll2+l9ninlHGNVyfyQr/DneN5rAEzce7wGDRGOmFUW0iYOiaRQfm1aTpcUYwvl
	 BJuzlFLufafKocPcElVyEWnXxJhSduzrdeQpVWay8R0zRnBfXE/RK54WGmzNBk0OID
	 SSF6bzx4IWSEqXNhZVAewAQmOo+Dqhyin34zZ4lpRhtvKHWeZN3kL+XUpUweOTp3/v
	 HjzPRCphoas7Z7sR9a8Y9CPJELFQdTXAHODqGcHZoP+RstZq1TIlvVTnwtTNGtH3aR
	 ajGwNL9BYlnVw==
Message-ID: <sashiko-outbox-253127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 1/2] dt-bindings: phy: add CIX Sky1 USB/DP combo PHY
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207021533.1117005-2-gary.yang@cixtech.com>
References: <20261207021533.1117005-1-gary.yang@cixtech.com>
 <20261207021533.1117005-2-gary.yang@cixtech.com>
Date: Mon, 07 Dec 2026 02:29:35 +0000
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MiBwb3RlbnRpYWwKaXNzdWVzIHRvIGNvbnNpZGVyOgotIFtNZWRpdW1dIGR0LWJpbmRpbmdzOiBw
aHk6IGNpeCxza3kxLXVzYmRwLXBoeSBvbWl0cyB4NCBQSFkgcmVmZXJlbmNlCiAgY2xvY2sKLSBb
TG93XSBkdC1iaW5kaW5nczogcGh5OiBjaXgsc2t5MS11c2JkcC1waHk6IHVuY29uc3RyYWluZWQK
ICBjaXgsczUtc3lzY29uIFBIWSBpbmRleAotLQoKY29tbWl0IDVmNGYwNWIxODIxMmM1MDdkMGUy
NmI4Y2YyZjJmZTZlYWIzNWIwZjAKQXV0aG9yOiBHYXJ5IFlhbmcgPGdhcnkueWFuZ0BjaXh0ZWNo
LmNvbT4KCmR0LWJpbmRpbmdzOiBwaHk6IGFkZCBDSVggU2t5MSBVU0IvRFAgY29tYm8gUEhZCgpU
aGlzIGNvbW1pdCBhZGRzIHRoZSBEZXZpY2UgVHJlZSBiaW5kaW5nIHNjaGVtYSBmb3IgdGhlIENJ
WCBTa3kxIFVTQi9EUApjb21ibyBQSFksIGRlc2NyaWJpbmcgaXRzIHJlZ2lzdGVycywgQVBCIGNs
b2NrLCByZXNldHMsIFM1IHN5c2NvbiBwaGFuZGxlLApVU0Igc3dpdGNoIHByb3BlcnRpZXMsIGFu
ZCBPRiBncmFwaCBwb3J0cy4KCj4gZGlmZiAtLWdpdCBhL0RvY3VtZW50YXRpb24vZGV2aWNldHJl
ZS9iaW5kaW5ncy9waHkvY2l4LHNreTEtdXNiZHAtcGh5LnlhbWwgYi9Eb2N1bWVudGF0aW9uL2Rl
dmljZXRyZWUvYmluZGluZ3MvcGh5L2NpeCxza3kxLXVzYmRwLXBoeS55YW1sCj4gbmV3IGZpbGUg
bW9kZSAxMDA2NDQKPiBpbmRleCAwMDAwMDAwMDAwMDAwLi4yMDAyN2U5MjNiNGUxCj4gLS0tIC9k
ZXYvbnVsbAo+ICsrKyBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvY2l4
LHNreTEtdXNiZHAtcGh5LnlhbWwKClsgLi4uIF0KCj4gKyAgY2xvY2tzOgo+ICsgICAgbWF4SXRl
bXM6IDEKPiArICAgIGRlc2NyaXB0aW9uOiBQSFkgQVBCIGNsb2NrLgoKW1NldmVyaXR5OiBNZWRp
dW1dClNob3VsZCB0aGlzIGJpbmRpbmcgYWxzbyBkZXNjcmliZSB0aGUgeDQgUEhZIHJlZmVyZW5j
ZSBjbG9jaz8KCmluY2x1ZGUvZHQtYmluZGluZ3MvY2xvY2svY2l4LHNreTEuaCBkZWZpbmVzIGZv
dXIgcGVyLWluc3RhbmNlIHg0IFBIWQpyZWZlcmVuY2UgY2xvY2tzIChDTEtfVFJFRV9VU0IzQ19E
UkRfUEhZX3g0X1JFRiBhbmQKQ0xLX1RSRUVfVVNCM0NfSDAuLjJfUEhZX3g0X1JFRikgbWF0Y2hp
bmcgdGhlIGZvdXIgY29tYm8gUEhZIGluc3RhbmNlcy4KClJlc3RyaWN0aW5nIGNsb2NrcyB0byBt
YXhJdGVtczogMSB3aXRob3V0IGNsb2NrLW5hbWVzIHVuZGVyCmFkZGl0aW9uYWxQcm9wZXJ0aWVz
OiBmYWxzZSBwcmV2ZW50cyBEVFMgbm9kZXMgZnJvbSBkZXNjcmliaW5nIHRoZW0gYW5kCmZvcmNl
cyBhbiBBQkkgY2hhbmdlIGxhdGVyIGlmIGFuIE9TIG5lZWRzIHRvIGNvbnRyb2wgb3IgcXVlcnkg
dGhlIGNsb2NrLgoKQWxzbywgc2NtaV9jbGtfb3BzX2luaXQoKSByZWdpc3RlcnMgU0NNSSBjbG9j
a3Mgd2l0aG91dCBDTEtfSUdOT1JFX1VOVVNFRCwKc28gdW5sZXNzIFNDTUkgZmlybXdhcmUgZm9y
YmlkcyBzdGF0ZSBjb250cm9sIG9uIHRoZXNlIElEcywKY2xrX2Rpc2FibGVfdW51c2VkKCkgY2Fu
IGdhdGUgb2ZmIGFuIHVucmVmZXJlbmNlZCByZWZlcmVuY2UgY2xvY2sgYXQgYm9vdC4KCkNvbnNp
ZGVyIGRlc2NyaWJpbmcgYm90aCB0aGUgQVBCIGFuZCB4NCByZWZlcmVuY2UgY2xvY2tzIHdpdGgg
Y2xvY2stbmFtZXMsCm9yIGRvY3VtZW50aW5nIGlmIHRoZSByZWZlcmVuY2UgY2xvY2sgaXMgZmly
bXdhcmUtb3duZWQgYW5kIG5vdApPUy1jb250cm9sbGFibGUuCgpbIC4uLiBdCgo+ICsgIGNpeCxz
NS1zeXNjb246Cj4gKyAgICAkcmVmOiAvc2NoZW1hcy90eXBlcy55YW1sIy9kZWZpbml0aW9ucy9w
aGFuZGxlLWFycmF5Cj4gKyAgICBpdGVtczoKPiArICAgICAgLSBpdGVtczoKPiArICAgICAgICAg
IC0gZGVzY3JpcHRpb246IHBoYW5kbGUgdG8gdGhlIFM1IHN5c3RlbSBjb250cm9sbGVyCj4gKyAg
ICAgICAgICAtIGRlc2NyaXB0aW9uOiBQSFkgaW5zdGFuY2UgaW5kZXggd2l0aGluIHRoZSBzeXN0
ZW0gY29udHJvbGxlcgoKW1NldmVyaXR5OiBMb3ddCkNhbiB0aGUgUEhZIGluc3RhbmNlIGluZGV4
IGNlbGwgaW4gY2l4LHM1LXN5c2NvbiBiZSBjb25zdHJhaW5lZCB0byAwLi4zPwoKQ0lYIFNreTEg
aW1wbGVtZW50cyBmb3VyIFVTQi9EUCBjb21ibyBQSFkgaW5zdGFuY2VzICgwIHRocm91Z2ggMywg
bWF0Y2hpbmcKU0tZMV9VU0JfRFBfUEhZMC4uM19SU1RfTiBpbgppbmNsdWRlL2R0LWJpbmRpbmdz
L3Jlc2V0L2NpeCxza3kxLXM1LXN5c3RlbS1jb250cm9sLmgpLgoKV2l0aG91dCBtaW5pbXVtOiAw
IGFuZCBtYXhpbXVtOiAzIChvciBlbnVtOiBbMCwgMSwgMiwgM10pIG9uIHRoZSBzZWNvbmQKaXRl
bSwgZHRic19jaGVjayBhY2NlcHRzIGFyYml0cmFyeSAzMi1iaXQgdmFsdWVzIHN1Y2ggYXMgb3V0
LW9mLXJhbmdlCmluZGljZXMgb3IgcmVnaXN0ZXIgb2Zmc2V0cyBpbnN0ZWFkIG9mIGNhdGNoaW5n
IHRoZW0gYXQgYnVpbGQgdGltZS4KCi0tIApTYXNoaWtvIEFJIHJldmlldyDCtyBodHRwczovL3Nh
c2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDcwMjE1MzMuMTExNzAwNS0xLWdhcnkueWFuZ0Bj
aXh0ZWNoLmNvbT9wYXJ0PTEKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBs
aXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2xpbnV4LXBoeQo=
