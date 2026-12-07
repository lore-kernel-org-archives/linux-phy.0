Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96846606A31D
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 17:35:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EMlYO6CB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DllA3bJk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:MIME-Version:Reply-To:List-Subscribe:
	List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:Date:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CPvoUManEpJFTBgPErOdp8qzBbACYbvwh4qdfBAYjBk=; b=EMlYO6CBA99zyTJPinYj6oP1Hg
	43OpLJO06+XmU5nuZpzjbF9iu+B4FG5ioXKMQxL0ATvF0uK1HHzethQp3exzw3Lgl1ctmNjFALN1y
	sLgJ/f82/h1vNxH0HvU9zNkzO0fB6IHdCi8F/VB4Xb4xibQC+BrLiOM2QgF/eukYiJf2GiMv9/L7k
	iB/Nzig/C27Y1YbKtqy/UMBBWwmb130zdXjwZs7zhfBbOCcPI7rkQdLoksCNs+vagi/hdRclIOkxB
	CgRWYd1nBgdX6oc/HVz2QgV9wBob5ii3kRCBvMV7yrvR6if5fjF8Fe8rKu0+CzT7/btBI68Qgk/WC
	6R6y1i9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaccp-00000006i5H-1UkS;
	Mon, 07 Dec 2026 17:35:43 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaccn-00000006i4u-17kH
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 17:35:41 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 01D71448DB;
	Mon,  7 Dec 2026 17:35:41 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B33DE1F0093B;
	Mon,  7 Dec 2026 17:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796664940;
	bh=/GG1iBdtFUOZW4nwrl/siAYu4epJeEgY4ba2bmFB3kU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=DllA3bJkw9yErfikXmeJIqViVPCz52wvAYqeAUV34Xak5i1KTTYEE7JhV14zvJkqF
	 x+OPrGV8NcB53olKdkIoWNRNGJPLUdTDy0HE318v+DStfhtaCpKPH1dhqpBMQQf0d/
	 e6uZThaRW5SBME/EZGfego1v3BoUl/ym+CQD6hRgt9zKARiqm8Ga/1I5mLBuQ+hoQv
	 POdT5/Z58jkFqXQ6LpHBNbi2oyOGKpBHBYkXkiFmlHu92rJAFJVPxkc8XSkQa6+Y5E
	 TuVC3f7E4ERzIZNHrJXjUDJUU3OlBFTFRgpj54dLRl1eGZ73FrUIU3cywC/Jh0d8WB
	 SVGGPjdHcEGnA==
Message-ID: <sashiko-outbox-254620@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] phy: xgene: Use devm_clk_get() for the optional clock
To: "Suyuan Wang" <shyckless@gmail.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261207-xgene-phy-v1-1-1ebfb7eedc49@gmail.com>
References: <20261207-xgene-phy-v1-1-1ebfb7eedc49@gmail.com>
Date: Mon, 07 Dec 2026 17:35:40 +0000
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
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW01lZGl1bV0gcGh5OiB4Z2VuZTogY2xr
X3B1dCgpIG9uIGVuYWJsZWQgY2xvY2sgZHVlIHRvIHVuYmFsYW5jZWQKICBjbGtfcHJlcGFyZV9l
bmFibGUoKQotLQoKY29tbWl0IGZiYzdiNGI1ZWI2NDQxM2Y5YWJmNDcwOGI1NThjZDUwOTI1NGU4
MzkKQXV0aG9yOiBTdXl1YW4gV2FuZyA8c3RldmV3b25nQGh1c3QuZWR1LmNuPgoKcGh5OiB4Z2Vu
ZTogVXNlIGRldm1fY2xrX2dldCgpIGZvciB0aGUgb3B0aW9uYWwgY2xvY2sKClRoaXMgY29tbWl0
IHN3aXRjaGVzIHhnZW5lX3BoeV9wcm9iZSgpIGZyb20gY2xrX2dldCgpIHRvIGRldm1fY2xrX2dl
dCgpIHNvCnRoZSBvcHRpb25hbCBjbG9jayBpcyByZWxlYXNlZCBvbiBwcm9iZSBmYWlsdXJlIG9y
IGRyaXZlciB1bmJpbmQuCgo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL3BoeS9waHkteGdlbmUuYyBi
L2RyaXZlcnMvcGh5L3BoeS14Z2VuZS5jCj4gaW5kZXggNTlmMThlMTZiYmJiNi4uMWFmYmY1MDNh
NTA5NSAxMDA2NDQKPiAtLS0gYS9kcml2ZXJzL3BoeS9waHkteGdlbmUuYwo+ICsrKyBiL2RyaXZl
cnMvcGh5L3BoeS14Z2VuZS5jCj4gQEAgLTE2NjcsNyArMTY2Nyw3IEBAIHN0YXRpYyBpbnQgeGdl
bmVfcGh5X3Byb2JlKHN0cnVjdCBwbGF0Zm9ybV9kZXZpY2UgKnBkZXYpCj4gIAkJcmV0dXJuIFBU
Ul9FUlIoY3R4LT5zZHNfYmFzZSk7Cj4gIAo+ICAJLyogUmV0cmlldmUgb3B0aW9uYWwgY2xvY2sg
Ki8KPiAtCWN0eC0+Y2xrID0gY2xrX2dldCgmcGRldi0+ZGV2LCBOVUxMKTsKPiArCWN0eC0+Y2xr
ID0gZGV2bV9jbGtfZ2V0KCZwZGV2LT5kZXYsIE5VTEwpOwoKW1NldmVyaXR5OiBNZWRpdW1dCkNh
biB1bmJpbmRpbmcgdGhlIGRyaXZlciBhZnRlciB4Z2VuZV9waHlfaHdfaW5pdCgpIGhhcyBydW4g
Y2FsbCBjbGtfcHV0KCkgb24KY3R4LT5jbGsgd2hpbGUgaXQgaXMgc3RpbGwgcHJlcGFyZWQgYW5k
IGVuYWJsZWQ/Cgp4Z2VuZV9waHlfaHdfaW5pdCgpIGVuYWJsZXMsIGRpc2FibGVzLCBhbmQgcmUt
ZW5hYmxlcyBjdHgtPmNsayB0byB0b2dnbGUgdGhlCmhhcmR3YXJlIGNsb2NrLCBsZWF2aW5nIGN0
eC0+Y2xrIHdpdGggYSBuZXQgKzEgcHJlcGFyZSBhbmQgZW5hYmxlIGNvdW50Lgp4Z2VuZV9waHlf
b3BzIGhhcyBubyAuZXhpdCBjYWxsYmFjayBhbmQgdGhlIGRyaXZlciBoYXMgbm8gcmVtb3ZlIHBh
dGggdG8gY2FsbApjbGtfZGlzYWJsZV91bnByZXBhcmUoKS4KCldpdGggZGV2bV9jbGtfZ2V0KCks
IHVuYmluZGluZyB4Z2VuZS1waHkgY2FsbHMgY2xrX3B1dCgpIHZpYQpkZXZtX2Nsa19yZWxlYXNl
KCkgd2hpbGUgY3R4LT5jbGsgaXMgc3RpbGwgZW5hYmxlZCwgdmlvbGF0aW5nIHRoZSBjbGtfcHV0
KCkKY29udHJhY3QuICBCZWNhdXNlIF9fY2xrX3B1dCgpIGxlYXZlcyBwcmVwYXJlX2NvdW50IGFu
ZCBlbmFibGVfY291bnQKdW5jaGFuZ2VkLCBhIGxhdGVyIHJlYmluZCBuZXZlciBkcm9wcyBlbmFi
bGVfY291bnQgdG8gMCB0byB0b2dnbGUgdGhlIGNsb2NrLgoKQWRkaW5nIGEgLmV4aXQgY2FsbGJh
Y2sgdG8geGdlbmVfcGh5X29wcyAob3IgZGlzYWJsaW5nIGN0eC0+Y2xrIG9uIHRlYXJkb3duKQp3
b3VsZCBiYWxhbmNlIGNsa19wcmVwYXJlX2VuYWJsZSgpIGJlZm9yZSBjbGtfcHV0KCkuCgotLSAK
U2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNoc2V0LzIwMjYx
MjA3LXhnZW5lLXBoeS12MS0xLTFlYmZiN2VlZGM0OUBnbWFpbC5jb20/cGFydD0xCgotLSAKbGlu
dXgtcGh5IG1haWxpbmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczov
L2xpc3RzLmluZnJhZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
