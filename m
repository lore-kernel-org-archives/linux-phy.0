Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D250606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 13:11:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k6pIvYkn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XG8l6/YG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Date:MIME-Version:References:
	In-Reply-To:Cc:To:Subject:From:Message-ID:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1LlLu6uEB+ZSco66tk2d5tVRSE/hHnM7FPM+YoUcqW8=; b=k6pIvYkn6HYSqc6SilXuFTI4Ny
	1LA39+K6xYZjl/mXf0xoUuUEvTS5QE8ZiyE1SF66knF4E7AtRqvBMDq2AxQKg5+n3xmHNQVZqj4sb
	9caLPLx+Ep3AlxY5RrC9K9ShWiDyUWO005yMPD13oDoeKt+Mdk6LiKhgDeRKDE6AXBXOvw7+YxaA0
	+8YkRg9A6baITsFLY/+DgPFlYynjmJ497aYxvBCV4NNNuUssNdZR29V0reQycY0y1vBHz84BEAL7f
	+Wci0dF2/WjlAyfpIMn4WDhuOS/6rt/WrBvgMMEZGB2p34WA6QDR+ZxhTFPfBfanZPE0vXU8zgyHs
	viBMx1kg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBGc-0000000GqiB-3cG3;
	Thu, 17 Dec 2026 13:11:30 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeBGa-0000000Gqi2-3Fhe
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 13:11:28 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 6265840855;
	Thu, 17 Dec 2026 13:11:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B78B71F00936;
	Thu, 17 Dec 2026 13:11:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797513088;
	bh=hsZW2Txbh8HIFuZOeHV4jEG1e7nYu9f+xkchHY6bero=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=XG8l6/YGExfPZR/2B3d/bXVDCffKzUXq7TKX+3+2JcCiVbid5DMOjUix7EGMzeFNN
	 1MArH+Yg1p78SO50VVTFL92jjm/KggE8T9MWrRik/HT7VOaAZpz8lMtaoRVywSCHmo
	 js4R/YsGh8TQLCWkbCRCspOJ7JEydgy5TaB4NUU0/evF3neOswMOTQaxTfjAJZXI/v
	 oQLqrMP9WkRI01DzD8AHBAaDiENKVI5Cjvlq3duFniFjjzFVUfs2LAE/g0R2hTrJuJ
	 iDLbHrP5LAgrUuuro5SBtHsrLrh3iMQ7iUq7Bh4CpoUnxI3/GqdD0O5YYJpvrNujGW
	 JMfZGiI53gQ3g==
Message-ID: <sashiko-outbox-275304@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v9 06/10] phy: qualcomm: qmp-combo: Add v8 pre-emphasis
 table for Glymur
To: "Nabige Aala" <nabige.aala@oss.qualcomm.com>
Cc: linux-phy@lists.infradead.org, vkoul@kernel.org, neil.armstrong@linaro.org, olteanv@gmail.com
In-Reply-To: <20261217-glymur-phy-v3-v9-6-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
 <20261217-glymur-phy-v3-v9-6-d3562462dfc1@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 13:11:26 +0000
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
X-Spam-Status: No, score=-5.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhhbmsgeW91IGZvciB5b3VyIGNvbnRyaWJ1dGlvbiEgU2FzaGlrbyBBSSByZXZpZXcgZm91bmQg
MSBwb3RlbnRpYWwKaXNzdWUgdG8gY29uc2lkZXI6Ci0gW0xvd10gcGh5OiBxdWFsY29tbTogY29t
bWl0IG1lc3NhZ2UgY29udHJhZGljdHMgcHJlX2VtcGhhc2lzX2hicl9yYnIKICBkaWZmCi0tCgpj
b21taXQgZmRmMTE1Mjc3OGJkNGM0NTk2ZWNjYjllZDA3NTJlMjU5OTVjMzZjNQpBdXRob3I6IFJp
dGVzaCBLdW1hciA8cml0ZXNoLmt1bWFyQG9zcy5xdWFsY29tbS5jb20+CgpwaHk6IHF1YWxjb21t
OiBxbXAtY29tYm86IEFkZCB2OCBwcmUtZW1waGFzaXMgdGFibGUgZm9yIEdseW11cgoKVGhpcyBj
b21taXQgYWRkcyBxbXBfZHBfdjhfcHJlX2VtcGhhc2lzX2hicl9yYnIgYW5kIHdpcmVzIGl0IGlu
dG8KZ2x5bXVyX3VzYjNkcHBoeV9jZmcgYXMgdGhlIHByZV9lbXBoYXNpc19oYnJfcmJyIHRhYmxl
LgoKPiBXaXRob3V0IHRoZSBjb3JyZWN0IHY4IHByZS1lbXBoYXNpcyB0YWJsZSB0aGUgZm9sbG93
aW5nIGlzc3VlcyBjYW4gb2NjdXI6Cj4gLSBMaW5rIHRyYWluaW5nIGZhaWx1cmVzIG9yIGluc3Rh
YmlsaXR5IGF0IGhpZ2hlciByYXRlcyAoSEJSMi9IQlIzKQo+IC0gSW5jb3JyZWN0IExGUFMgc2ln
bmFsaW5nIHRpbWluZywgcG90ZW50aWFsbHkgYnJlYWtpbmcgVVNCMytEUCBjb21ibwo+ICAgbW9k
ZSBlbnRyeS9leGl0CgpbU2V2ZXJpdHk6IExvd10KSXMgdGhpcyBkZXNjcmlwdGlvbiBhY2N1cmF0
ZSBmb3Igd2hhdCB0aGUgcGF0Y2ggYWN0dWFsbHkgY2hhbmdlcz8KCnFtcF9jb21ib19jb25maWd1
cmVfZHBfc3dpbmcoKSBvbmx5IHVzZXMgY2ZnLT5wcmVfZW1waGFzaXNfaGJyX3JiciB3aGVuCmRw
X29wdHMtPmxpbmtfcmF0ZSA8PSAyNzAwIChSQlIgYW5kIEhCUikuICBIQlIyIGFuZCBIQlIzIHRh
a2UgdGhlIGVsc2UKYnJhbmNoIGFuZCB1c2UgY2ZnLT5wcmVfZW1waGFzaXNfaGJyM19oYnIyLCB3
aGljaCBpcyB1bmNoYW5nZWQgaGVyZS4KCnFtcF9jb21ib19jb25maWd1cmVfZHBfc3dpbmcoKSBh
bHNvIHdyaXRlcyBwcmVfZW1waGFzaXNfY2ZnIG9ubHkgdG8KUVBIWV9UWF9UWF9FTVBfUE9TVDFf
TFZMIG9uIHFtcC0+ZHBfdHggYW5kIHFtcC0+ZHBfdHgyLCB3aXRob3V0IHRvdWNoaW5nCkxGUFMg
c2lnbmFsaW5nIHRpbWluZyBvciBVU0IzK0RQIGNvbWJvIG1vZGUgZW50cnkvZXhpdCByZWdpc3Rl
cnMuCgotLSAKU2FzaGlrbyBBSSByZXZpZXcgwrcgaHR0cHM6Ly9zYXNoaWtvLmRldi8jL3BhdGNo
c2V0LzIwMjYxMjE3LWdseW11ci1waHktdjMtdjktMC1kMzU2MjQ2MmRmYzFAb3NzLnF1YWxjb21t
LmNvbT9wYXJ0PTYKCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5p
bmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZv
L2xpbnV4LXBoeQo=
