Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1915606A33B
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 16:38:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=43um1G7v;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=o3P8Aq++
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S3zx1AwTqSY/xqwB6ahKuZOCE0XUfu8q3zH6ZEBPq1U=; b=43um1G7vsxwC+4QmEGl/Mr4qXX
	GEvdo+zz0b4rAHy/d4aoE8MCmePr4vwjWeEn0kQp4XJAquFLAZqbTq6xi8/D5z3ED4asacPmVxVUB
	jGRb+zE+c0WzpE0gKsLIl06MrdGICx41uPZN7NFoEckAYmmZtfoSB/r0Lvv5tQ7wIUTx5kAWm4xIW
	ehKQHOFYLwIeayDRgxNjZ+xWLNbklx6cV/4aNqi/KubipwBOBSoGFMo0SJLH6mEgvdIqo/vw8Fxzb
	7phqgIvBPjguwxBv+8PyQ32u9kGx0bsAqcigSA26suXW+Ap055SIJWMl8kTCwMjajPRx3uROgujj6
	oy0mfCZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPML-0000000DplH-2hPY;
	Wed, 23 Dec 2026 16:38:37 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPMG-0000000DpkM-2jFK;
	Wed, 23 Dec 2026 16:38:36 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id EB181601CF;
	Wed, 23 Dec 2026 16:38:31 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA4131F000D9;
	Wed, 23 Dec 2026 16:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798043911;
	bh=3e4R8NAnqZP4iQ2Cdns0f48TX1dRV8z4gMjaZuRRHQI=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=o3P8Aq++rLYQH+p+frzA8l6+4e2wqZX5g0tPfJHJvr+ZPpuULFeuQsA0Ug7F1MWug
	 L3I46zuFBJ/V5NKWBSaTxs4ani6/4YKkAK5zxebGZIgo2mRU7Z9B6z06x24Y5/yVa+
	 lpU6KQ91rGaEMsEx7RnmthMOvDOFf5kfzAWLj1eEPc+Y8uhEO24efuSU/VtKxdUVlJ
	 Jg2LKqh56jlkhGpk7EoOX+ueaPvfmeA5P290jGNrxUrGJFru+lHcBJZy1co+XktsoP
	 B/XtH1SfT9R8ykT0HHuHk1eXRwMuXgJr6Fgnv5LS1pcmFqzOljK2ry5pVw8pyEJrQT
	 4OSNPrSBEk5WA==
Date: Wed, 23 Dec 2026 22:08:21 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Jason Yang <jason98166@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Guochun Huang <hero.huang@rock-chips.com>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Michael Riesch <michael.riesch@collabora.com>, 
	Sebastian Reichel <sebastian.reichel@collabora.com>, Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
	Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 07/10] phy: rockchip-samsung-dcphy: Name the
 transmitter helpers and ops
Message-ID: <ayv4xSf5o0aATY60@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-7-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261204-dcphy-rx-v1-v9-7-fad1cfe7f536@gmail.com>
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

T24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMTE6MTg6NTdBTSArMDgwMCwgSmFzb24gWWFuZyB3cm90
ZToKPiBUaGUgYmxvY2sgaXMgYSBjb21ibyBQSFk6IGl0IGV4cG9zZXMgYSB0cmFuc21pdHRlciBh
bmQgYSByZWNlaXZlciwgYW5kIGEKPiBsYXRlciBjaGFuZ2UgcmVnaXN0ZXJzIG9uZSBzdHJ1Y3Qg
cGh5IGZvciBlYWNoLiBQcmVwYXJlIGZvciB0aGF0LiBHaXZlCj4gZXZlcnkgaGVscGVyIHRoYXQg
cHJvZ3JhbXMgdGhlIG1hc3RlciBsYW5lcyBhIHR4XyBwcmVmaXgsIGFuZCBtb3ZlIHRoZQo+IHBo
eSBwb2ludGVyLCB0aGUgbGFuZSBjb3VudCwgdGhlIG1hc3RlciByZXNldCBhbmQgdGhlIFBMTCBz
dGF0ZSwgd2hpY2gKPiBvbmx5IHRoZSB0cmFuc21pdHRlciB1c2VzLCBpbnRvIGEgc3RydWN0IHNh
bXN1bmdfbWlwaV9waHkgdGhhdCB0aGUKPiByZWNlaXZlciBjYW4gaGF2ZSBvbmUgb2YgdG9vLgo+
IAo+IE5hbWUgdGhlIHBoeV9vcHMgYW5kIGl0cyBjYWxsYmFja3MgYWZ0ZXIgdGhlIHRyYW5zbWl0
dGVyIGFzIHdlbGwsIHNvCj4gdGhhdCB0aGUgcmVjZWl2ZXIgY2FuIGJyaW5nIGl0cyBvd24gcmF0
aGVyIHRoYW4gc2hhcmUgdGhlc2UuCj4gCj4gTm8gZnVuY3Rpb25hbCBjaGFuZ2UgaW50ZW5kZWQu
Cj4gCj4gU2lnbmVkLW9mZi1ieTogSmFzb24gWWFuZyA8amFzb245ODE2NkBnbWFpbC5jb20+CgpS
ZXZpZXdlZC1ieTogTWFuaXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5pdmFubmFuLnNhZGhhc2l2YW1A
b3NzLnF1YWxjb21tLmNvbT4KCi0gTWFuaQoKLS0gCuCuruCuo+Cuv+CuteCuo+CvjeCuo+CuqeCv
jSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCi0tIApsaW51eC1waHkgbWFpbGluZyBsaXN0Cmxp
bnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlzdHMuaW5mcmFkZWFkLm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
