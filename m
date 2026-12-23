Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 086C5606A6A3
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 12:23:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=cd8YpMTB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UxnFu15y
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=sPjH9toSqbYxXj7Gyg2JRqxcPue9HDd+uIdwj9rAe0k=; b=cd8YpMTB3uYuc3gNdMLTrYcbe/
	6mukSOIOpGmFWuwj2RaWNmv8qsevd9XKWmGt7kObq+YGrm7ZRsNgFPeA0kR1qaZjkjNqVYoQ13tuu
	PkIfpFbHjRok/RQUkKZNXdtlHess5/nRoxgeOz8Psr3AGYdrV5CJp739e9SuQzgLIsLKL7Y20vZe8
	SpS5sZ4ep5Ve6sfgqYPn3zJJoNb5xqrspqiZy/ZjhKXfvNrpEq9LXE+qEGL4TKLjsgavU20iLAyai
	WoX+g1uBbmg1sdmuYHt3jtMY6C1R2XC/K8kfpcXRNS5FCMH5ye5lGEfc8fifWIkRGFtQKH7JKmP9L
	tLNTa9Aw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLNL-0000000DCuo-2vRr;
	Wed, 23 Dec 2026 12:23:23 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgLNJ-0000000DCtH-2Hgg;
	Wed, 23 Dec 2026 12:23:21 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 336F6414E7;
	Wed, 23 Dec 2026 12:23:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8EBBC1F000DD;
	Wed, 23 Dec 2026 12:23:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798028601;
	bh=MD7nDw8LEEHhSomFmXDTVaqWAcyhAPvA/jshOP3jVBs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=UxnFu15ysHuscu54KHJatDoBER4266WJUjc4x42KxKlH4rXw0f//P8RTOlvgcciq8
	 mtwC4gBbOoc5aThu8gwHwY97MuVkIJSzxVgEcUDC/obySLSrChJ4RUpjaCaU+B6V0r
	 CnAWk3rG7IdChAgXM4GURz1hXL2DWKhCxZCOCJ67a5l55ABtHltYgXmN71+ZhA7ITD
	 LhwsPVmvUBvG8c0FEBM+6hOx6XYxsImqzOcyGYE411eWnNy/3qqDyqOBvZb4jFCskN
	 7PdCNShsEVrULjIZKAwsMSSG7aDnE1uYthx6mu6P3BecbOk7EyheEqc3wbzEkZpbZP
	 4fOyf6lRGdB3w==
Date: Wed, 23 Dec 2026 17:53:10 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Bobek Brzeczyszczykiewicz <admin@roadbobek.com>
Cc: Bin Liu <b-liu@ti.com>, 
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	Philipp Zabel <p.zabel@pengutronix.de>, Felipe Balbi <balbi@ti.com>, Hans de Goede <hansg@kernel.org>, 
	Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Maxime Ripard <mripard@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>, 
	Andre Przywara <andre.przywara@arm.com>, linux-usb@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org
Subject: Re: [PATCH v3 3/3] phy: sun4i-usb: Fix phy2->clk2 reference
 imbalance in sun4i_usb_phy_init()
Message-ID: <ayu9INgFPN9NP7iW@debian>
References: <20261125-usb-sunxi-reset-fix-v3-0-855c43694f78@roadbobek.com>
 <20261125-usb-sunxi-reset-fix-v3-3-855c43694f78@roadbobek.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261125-usb-sunxi-reset-fix-v3-3-855c43694f78@roadbobek.com>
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

T24gV2VkLCBOb3YgMjUsIDIwMjYgYXQgMDI6MTE6MThQTSArMDAwMCwgQm9iZWsgQnJ6ZWN6eXN6
Y3p5a2lld2ljeiB3cm90ZToKPiBJbiBzdW40aV91c2JfcGh5X2luaXQoKSwgdGhlIG5lZWRzX3Bo
eTJfc2lkZHEgcGF0aCBlbmFibGVzIHBoeTItPmNsazIKPiB0byBhY2Nlc3MgdGhlIFJFR19IQ0lf
UEhZX0NUTCBQTVUgcmVnaXN0ZXIgZm9yIFBIWTIsIGJ1dCB0aGVuIGRpc2FibGVzCj4gcGh5LT5j
bGsyIGluc3RlYWQgb2YgcGh5Mi0+Y2xrMi4KPiAKPiBUaGlzIGxlYWtzIGEgcHJlcGFyZS9lbmFi
bGUgcmVmZXJlbmNlIG9uIHBoeTItPmNsazIgd2hpbGUgcHJlbWF0dXJlbHkKPiBkaXNhYmxpbmcg
cGh5LT5jbGsyLCBjYXVzaW5nIGEgY2xvY2sgZGlzYWJsZS91bnByZXBhcmUgdW5kZXJmbG93IHdo
ZW4KPiBzdW40aV91c2JfcGh5X2V4aXQoKSBsYXRlciBydW5zLgo+IAo+IERpc2FibGUgYW5kIHVu
cHJlcGFyZSBwaHkyLT5jbGsyIGluc3RlYWQgb2YgcGh5LT5jbGsyLgo+IAo+IEZpeGVzOiBiNDVj
NmQ4MDMyNWIgKCJwaHk6IHN1bjRpLXVzYjogSW50cm9kdWNlIHBvcnQyIFNJRERRIHF1aXJrIikK
PiBTaWduZWQtb2ZmLWJ5OiBCb2JlayBCcnplY3p5c3pjenlraWV3aWN6IDxhZG1pbkByb2FkYm9i
ZWsuY29tPgoKUmV2aWV3ZWQtYnk6IE1hbml2YW5uYW4gU2FkaGFzaXZhbSA8bWFuaXZhbm5hbi5z
YWRoYXNpdmFtQG9zcy5xdWFsY29tbS5jb20+CgotIE1hbmkKCi0tIArgrq7grqPgrr/grrXgrqPg
r43grqPgrqngr40g4K6a4K6k4K6+4K6a4K6/4K614K6u4K+NCgotLSAKbGludXgtcGh5IG1haWxp
bmcgbGlzdApsaW51eC1waHlAbGlzdHMuaW5mcmFkZWFkLm9yZwpodHRwczovL2xpc3RzLmluZnJh
ZGVhZC5vcmcvbWFpbG1hbi9saXN0aW5mby9saW51eC1waHkK
