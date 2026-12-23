Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0FD606A33A
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 16:50:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=afJfrPjm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OAFJ3b1e
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VQDy8z2tj7oAqwECZTYDCi7qGhlNVwJRxX8yV/AQaFw=; b=afJfrPjmPIcNV2Vaidw17O7fIA
	IOQ8vm2IaVG2Qy8PiTVq/Q/Aohd0sk4zsxRUyq90WP+/hIsqkfboIlCv4P4GOBiYur/60qXA9sqEE
	1WvvaHJj9z4zbEcLV83qWxFwS0pP0yOXd5XVlWDT76up5Z0Bvr+s2xBr9x3WdJnZ3/NTyzQ1ie7vr
	RtAOX5C8Ym1UjXzgDvZsG3F1QnwuGvQHYlL0PMab8yoC97eNW1q7eBQ0y8vB2+SrNEgE9vTwh29B2
	Xl4U9v472tXT6ahTULQBu0HO7KqVu5YP4BuYIxkYTWcoVAGZDLCUaiiV1wwGG152FtnzSjxiswt7U
	5KD7VG2Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPXq-0000000DrI2-0wCJ;
	Wed, 23 Dec 2026 16:50:30 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPXo-0000000DrHk-2SdQ;
	Wed, 23 Dec 2026 16:50:29 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id D669A60E42;
	Wed, 23 Dec 2026 16:50:27 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D00931F000D9;
	Wed, 23 Dec 2026 16:50:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798044627;
	bh=oTMHUbHayro+3Je8tZXNxMro+Xq2rWbaUs1trK/tYGw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=OAFJ3b1eOTe2c1vOynxEmX+V1/kEJjMm9Rbr4dIgqHXBAVnw8sSQdQNAWn6mXIrnQ
	 HyYoP+qZ8tGsetU1d9a8DzNlOg5+dmPZZIJyLZ1U1wc5Hhn7IUi5JzGPGSL9aP8BoY
	 c0KRWXoFsre1Xi/EpnZ6lPofysMQUD6/zIYSgtVr0FhLlnYgHbK7IvyYJa3dwOEw7t
	 J7En0E1ZXJV9/nsAkfb5lAG337dvVtgW8Cf7aXwwTUuZSHJDzcGjv0B5rv0087zcJL
	 U8rp0diuqKO+4NGkhEYzdqE/zAp9d8Qj0MZDcDQwLTiNxp3gSIgaYMdyxH0DIsFH0T
	 eCNCk9vO1cDfA==
Date: Wed, 23 Dec 2026 22:20:17 +0530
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
Subject: Re: [PATCH v9 09/10] phy: rockchip-samsung-dcphy: Add MIPI D-PHY
 receiver support
Message-ID: <ayv7j9snrsM7qTbE@debian>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
 <20261204-dcphy-rx-v1-v9-9-fad1cfe7f536@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261204-dcphy-rx-v1-v9-9-fad1cfe7f536@gmail.com>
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

T24gRnJpLCBEZWMgMDQsIDIwMjYgYXQgMTE6MTg6NTlBTSArMDgwMCwgSmFzb24gWWFuZyB3cm90
ZToKPiBBZGQgdGhlIHJlY2VpdmVyIGhhbGYgb2YgdGhlIGJsb2NrLCBzbyBhIE1JUEkgQ1NJLTIg
Y2FtZXJhIGNhbiB1c2UgdGhlCj4gc2FtZSBQSFkgdGhhdCBhbHJlYWR5IGRyaXZlcyBhIE1JUEkg
RFNJIG91dHB1dCBvbiBSSzM1ODguIEl0IGZvbGxvd3MgdGhlCj4gcmVjZWl2ZXIgc3RhcnQtdXAg
c2VxdWVuY2UgaW4gdGhlIFJLMzU4OCBUUk0gWzFdLiBUaGUgSFMtUlggc2V0dGxlIHZhbHVlcwo+
IGNvbWUgZnJvbSB0aGUgUkszNTg4IHZlbmRvciBrZXJuZWwuCj4gCj4gVGhlIGluaXRpYWwgZGVz
a2V3IGNhbGlicmF0aW9uIHRoYXQgdGhlIEQtUEhZIHNwZWNpZmljYXRpb24gYXNrcyBmb3IKPiBh
Ym92ZSAxLjUgR2JwcyBpcyBub3QgaW1wbGVtZW50ZWQ7IHRoZSB2ZW5kb3Iga2VybmVsIHByb2dy
YW1zIGl0IGZyb20KPiBSSzM1NzYgb253YXJkcyBvbmx5LiBEYXRhIHJhdGVzIGFib3ZlIDQuNSBH
YnBzLCB0aGUgZW5kIG9mIHRoZSBzZXR0bGUKPiB0YWJsZSwgYXJlIHJlamVjdGVkIGF0IGNvbmZp
Z3VyZSB0aW1lLgo+IAo+IFRlc3RlZCBvbiBSSzM1ODggd2l0aCBhbiBJTVgyMTkgb24gdGhlIHJl
Y2VpdmVyIGFuZCBhIERTSSBwYW5lbCBvbiB0aGUKPiB0cmFuc21pdHRlciBvZiB0aGUgc2FtZSBQ
SFkuCj4gCj4gWzFdIFJLMzU4OCBUUk06IHNlY3Rpb25zIDIyLjYuMyAoc3RhcnQtdXAgc2VxdWVu
Y2UsIHN0ZXAgMyBmb3IKPiAgICAgc2xhdmUtb25seSB1c2UpIGFuZCAyMi42LjQuMyAod29ya2Vk
IHJlY2VpdmVyIGV4YW1wbGUpCj4gCj4gU2lnbmVkLW9mZi1ieTogSmFzb24gWWFuZyA8amFzb245
ODE2NkBnbWFpbC5jb20+CgpSZXZpZXdlZC1ieTogTWFuaXZhbm5hbiBTYWRoYXNpdmFtIDxtYW5p
dmFubmFuLnNhZGhhc2l2YW1Ab3NzLnF1YWxjb21tLmNvbT4KCi0gTWFuaQoKLS0gCuCuruCuo+Cu
v+CuteCuo+CvjeCuo+CuqeCvjSDgrprgrqTgrr7grprgrr/grrXgrq7gr40KCi0tIApsaW51eC1w
aHkgbWFpbGluZyBsaXN0CmxpbnV4LXBoeUBsaXN0cy5pbmZyYWRlYWQub3JnCmh0dHBzOi8vbGlz
dHMuaW5mcmFkZWFkLm9yZy9tYWlsbWFuL2xpc3RpbmZvL2xpbnV4LXBoeQo=
