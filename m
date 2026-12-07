Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2240C606A31F
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 02:37:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U5w+xDy1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NBnegLpS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HFJdb0sCiGvbMIZjwEXwowIq8Adv+6Qfas8Q5l6z0d8=; b=U5w+xDy1splxTfl+LbL5YQ2xnj
	BE4moo6lIZFg/QEPSgsaC+0OZxBf+o7yjI2Fp2fu3L9a7dQ2NTz4SqtWoq/KD7snqajJLDCw7m+81
	ayLxYbFSOU7UlXvvhaeA52fiyu6KM0OV8cO8DxKuwpyVfP5bGT0uVabXCrlZUQpVjvxRNj+KACb3Q
	y1EDVA2Mc/KOdTYot5AoGpOQbHPE02NyIINU21YWrPRi7hexPgWS5vSEjcG1cPLgi3tslLHZ/k37E
	huT1tzOxIblVJuXcNcRHwK8TKP2ffq7BAP8sgbp6MFmF5EdA8qOxMCF296WX6orKOwcXj0n//2tyX
	SiQ/kaNg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaObs-00000004QsV-33LT;
	Mon, 07 Dec 2026 02:37:48 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaObp-00000004Qry-1S1Y
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 02:37:45 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 70C3C419D9;
	Mon,  7 Dec 2026 02:37:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F35D81F00936;
	Mon,  7 Dec 2026 02:37:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796611064;
	bh=YdbTRgC+l2eN1QsCrTNf+gGWkdBoqjqUAtw95H1znWI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=NBnegLpSkHmy2RUdsV2MLyb2o/MgI5mRGEjMg9/fIEAbpODhgAV3NKy1RgaGQtC0M
	 /YBP6r8Cg6eht8t++CeViIevaYkU2Bq9qnOA2ZosNCYGhNl14fyTxvMXCQFszKK5tP
	 zAAJvr4AZ0QWIfgsNPJ1gdt95e98m4luByp/MFYrAt9AMc5HK9aOiEvsqqbqinTYTS
	 P4p0y1q1D9uARf2qppW1ru1+ub/syQTx+nNYUZ8z/bxuUm26TdvIYFkFe0e5Aa9LGs
	 S9pYA1GnPF1PugvWyMYsVXM2Rk+Ho7RjboPxlHve3O9MBI7ky06XSd1pY99/2DqsTg
	 4ZpFAQvB5jSHg==
Message-ID: <sashiko-outbox-253131@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH RESEND v10 1/2] dt-bindings: phy: add CIX Sky1 USB/DP
 combo PHY
To: "Gary Yang" <gary.yang@cixtech.com>
Cc: linux-phy@lists.infradead.org, devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207022411.1118675-2-gary.yang@cixtech.com>
References: <20261207022411.1118675-1-gary.yang@cixtech.com>
 <20261207022411.1118675-2-gary.yang@cixtech.com>
Date: Mon, 07 Dec 2026 02:37:42 +0000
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
ICBjaXgsczUtc3lzY29uIFBIWSBpbmRleAotLQoKY29tbWl0IDAyNzY4MTYxZWRjYjgxOWI4YzBi
M2RhZDc3YzQzZWIzZDcyMjc3OTcKQXV0aG9yOiBHYXJ5IFlhbmcgPGdhcnkueWFuZ0BjaXh0ZWNo
LmNvbT4KCmR0LWJpbmRpbmdzOiBwaHk6IGFkZCBDSVggU2t5MSBVU0IvRFAgY29tYm8gUEhZCgpU
aGlzIGNvbW1pdCBhZGRzIHRoZSBkZXZpY2V0cmVlIGJpbmRpbmcgc2NoZW1hIGZvciB0aGUgQ0lY
IFNreTEgVVNCL0RQCmNvbWJvIFBIWSwgZGVzY3JpYmluZyBpdHMgY2xvY2tzLCByZXNldHMsIFM1
IHN5c2NvbiByZWZlcmVuY2UsIGFuZCBUeXBlLUMKc3dpdGNoIGdyYXBoIHBvcnRzLgoKPiBkaWZm
IC0tZ2l0IGEvRG9jdW1lbnRhdGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9jaXgsc2t5MS11
c2JkcC1waHkueWFtbCBiL0RvY3VtZW50YXRpb24vZGV2aWNldHJlZS9iaW5kaW5ncy9waHkvY2l4
LHNreTEtdXNiZHAtcGh5LnlhbWwKPiBuZXcgZmlsZSBtb2RlIDEwMDY0NAo+IGluZGV4IDAwMDAw
MDAwMDAwMDAuLjIwMDI3ZTkyM2I0ZTEKPiAtLS0gL2Rldi9udWxsCj4gKysrIGIvRG9jdW1lbnRh
dGlvbi9kZXZpY2V0cmVlL2JpbmRpbmdzL3BoeS9jaXgsc2t5MS11c2JkcC1waHkueWFtbAoKWyAu
Li4gXQoKPiArICBjbG9ja3M6Cj4gKyAgICBtYXhJdGVtczogMQo+ICsgICAgZGVzY3JpcHRpb246
IFBIWSBBUEIgY2xvY2suCgpbU2V2ZXJpdHk6IE1lZGl1bV0KU2hvdWxkIGNsb2NrcyBhbHNvIGRl
c2NyaWJlIHRoZSBwZXItaW5zdGFuY2UgeDQgUEhZIHJlZmVyZW5jZSBjbG9ja3MKKENMS19UUkVF
X1VTQjNDX0RSRF9QSFlfeDRfUkVGIGFuZCBDTEtfVFJFRV9VU0IzQ19IMC4uSDJfUEhZX3g0X1JF
RiBpbgppbmNsdWRlL2R0LWJpbmRpbmdzL2Nsb2NrL2NpeCxza3kxLmgpIGFsb25nIHdpdGggY2xv
Y2stbmFtZXM/CgpDYXBwaW5nIGNsb2NrcyBhdCBtYXhJdGVtczogMSB1bmRlciBhZGRpdGlvbmFs
UHJvcGVydGllczogZmFsc2UgcHJldmVudHMKRFRTIG5vZGVzIGZyb20gbGlzdGluZyB0aGUgcmVm
ZXJlbmNlIGNsb2NrLCBjcmVhdGluZyBhbiBBQkkgZ2FwIGlmIGEKZHJpdmVyIGxhdGVyIG5lZWRz
IGl0LgoKQWxzbywgc2NtaV9jbGtfb3BzX2luaXQoKSByZWdpc3RlcnMgU0NNSSBjbG9ja3Mgd2l0
aG91dApDTEtfSUdOT1JFX1VOVVNFRC4gIFVubGVzcyBmaXJtd2FyZSBmb3JiaWRzIE9TIHN0YXRl
IGNvbnRyb2wgb24gdGhlc2UKY2xvY2tzLCBjbGtfZGlzYWJsZV91bnVzZWQoKSBjYW4gZ2F0ZSBv
ZmYgYW4gdW5yZWZlcmVuY2VkIFBIWSByZWZlcmVuY2UKY2xvY2sgYW5kIGJyZWFrIFVTQjMgYW5k
IERpc3BsYXlQb3J0IG9wZXJhdGlvbi4KCklmIHRoZSByZWZlcmVuY2UgY2xvY2sgaXMgbm90IE9T
LWNvbnRyb2xsYWJsZSwgZG9jdW1lbnRpbmcgdGhhdCBoZXJlCndvdWxkIGV4cGxhaW4gdGhlIG9t
aXNzaW9uLgoKWyAuLi4gXQoKPiArICBjaXgsczUtc3lzY29uOgo+ICsgICAgJHJlZjogL3NjaGVt
YXMvdHlwZXMueWFtbCMvZGVmaW5pdGlvbnMvcGhhbmRsZS1hcnJheQo+ICsgICAgaXRlbXM6Cj4g
KyAgICAgIC0gaXRlbXM6Cj4gKyAgICAgICAgICAtIGRlc2NyaXB0aW9uOiBwaGFuZGxlIHRvIHRo
ZSBTNSBzeXN0ZW0gY29udHJvbGxlcgo+ICsgICAgICAgICAgLSBkZXNjcmlwdGlvbjogUEhZIGlu
c3RhbmNlIGluZGV4IHdpdGhpbiB0aGUgc3lzdGVtIGNvbnRyb2xsZXIKCltTZXZlcml0eTogTG93
XQpTaG91bGQgdGhlIHNlY29uZCBpdGVtIG9mIGNpeCxzNS1zeXNjb24gY29uc3RyYWluIHRoZSBQ
SFkgaW5zdGFuY2UgaW5kZXgKdG8gMC4uMyAod2l0aCBtaW5pbXVtOiAwIGFuZCBtYXhpbXVtOiAz
LCBvciBlbnVtKT8KClNreTEgaGFzIGZvdXIgVVNCL0RQIGNvbWJvIFBIWSBpbnN0YW5jZXMgKFNL
WTFfVVNCX0RQX1BIWTAuLjNfUlNUX04gaW4KaW5jbHVkZS9kdC1iaW5kaW5ncy9yZXNldC9jaXgs
c2t5MS1zNS1zeXN0ZW0tY29udHJvbC5oKS4gIFdpdGhvdXQgYQpjb25zdHJhaW50LCBkdGJzX2No
ZWNrIGFjY2VwdHMgb3V0LW9mLXJhbmdlIHZhbHVlcyBhbmQgbGVhdmVzIHRoZSB2YWxpZApyYW5n
ZSB1bmRvY3VtZW50ZWQgdW50aWwgcHJvYmUgZmFpbHMgYXQgcnVudGltZS4KCi0tIApTYXNoaWtv
IEFJIHJldmlldyDCtyBodHRwczovL3Nhc2hpa28uZGV2LyMvcGF0Y2hzZXQvMjAyNjEyMDcwMjI0
MTEuMTExODY3NS0xLWdhcnkueWFuZ0BjaXh0ZWNoLmNvbT9wYXJ0PTEKCi0tIApsaW51eC1waHkg
bWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMu
aW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
