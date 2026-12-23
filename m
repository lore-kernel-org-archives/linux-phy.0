Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5544606A33C
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 17:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=YHeP2mIU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oByaLB+W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YZodGQmZ+mHoCTy8+L0OMqRbCCEmi77SVWhp7U8euRI=; b=YHeP2mIU+nSY6LSTB61wJPfJk+
	74shbI+SpOWdtNfvaq6bGhuNms0Ik7KIkBXI7dZi5dbVzwzxXk50mMWenD48X7nATz4z5j/ga4nng
	rvhwrLcD4ezI4jK0Nd2o4Fuw87HihU0lBpO1piDKB0jdBng9ovQBDuJUd/ynY1skLMUQUvVTPZZZP
	TF+IYMOoiX+L11nHdgAtsTEhON4be1WTPrnWbBC5sFGhs+dkp/1w3M7kXxLKApnqrAl+9B4ivTn2k
	z9IgRHrSgcFyshWYyQDeLdz8rDVBJENsu3Tsbt6ZSTVTlyg+SJKCRvYdM93L6lt+BJYUCqGEUiJuo
	9yrW5aGg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPlM-0000000Ds8U-1xVe;
	Wed, 23 Dec 2026 17:04:28 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgPlL-0000000Ds8F-0RBN;
	Wed, 23 Dec 2026 17:04:27 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 92A2C406C6;
	Wed, 23 Dec 2026 17:04:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D47A91F000DA;
	Wed, 23 Dec 2026 17:04:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798045466;
	bh=91Yt8vKprflJsAHI5yKk1Lnm5+x2P2e+omzRPm2hfAY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=oByaLB+WeHt4euhDs0ZbZnmHNFef2AqdSJhPGS1czIzHxSJbqv9rBulFnZ1Ho9SXG
	 hvTBj+aBIAxQvuFDlY1GQvvpIWuRy2OqNkG/YZOyCjYvuYHnEo/6Mey/bImAEC2q+M
	 SmQ5SUTn3tLdpFqbJpHeqOFSXLZ0rFJC2vocmrzO+KicjZfXBAhz3mEvtYtJhwyX2t
	 St9k+aFY10icGOsMJOWO8s21NQm/164HOrvjZk9qU5Y4NHcLHJPmWOeHcm7KjLDc09
	 f6JUM7nFSnkeJJJDsPpVilc8qB1LzTRspVCSEwgF7tBRp2KbX7Yi3QbpiUdB4ajMza
	 JOM1ogt7RuqSw==
Date: Wed, 23 Dec 2026 22:34:18 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Chen-Yu Tsai <wens@kernel.org>, 
	Jernej Skrabec <jernej.skrabec@gmail.com>, Samuel Holland <samuel@sholland.org>, 
	linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
	linux-sunxi@lists.linux.dev, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] phy: sun4i-usb: don't touch PHY0 from the detect work
 after phy_exit()
Message-ID: <ayv-85146MRaysYs@debian>
References: <20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com>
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

T24gVHVlLCBEZWMgMDgsIDIwMjYgYXQgMTA6NTM6MzJBTSAtMDMwMCwgVmluaWNpdXMgUGVkcm9z
YSB3cm90ZToKPiBzdW40aV91c2JfcGh5MF9pZF92YnVzX2RldF9zY2FuKCkgZHJvcHMgdGhlIFBI
WTAgbXV0ZXggYmVmb3JlIGl0Cj4gZm9yY2VzIHRoZSBzZXNzaW9uIGVuZCwgc2V0cyB0aGUgUE1V
IHBhc3NieSBiaXRzIGFuZCByZS1yb3V0ZXMgUEhZMCwKPiBhbmQgZG9lc24ndCBjaGVjayBwaHkw
X2luaXQgYWdhaW4uIHBoeV9leGl0KCkgdGFrZXMgdGhlIHNhbWUgbXV0ZXggYW5kCj4gY2FuIGZp
bmlzaCBpbiB0aGF0IHdpbmRvdzogdGhlIHdvcmsgdGhlbiB3cml0ZXMgUE1VIGFuZCBPVEcgcm91
dGluZwo+IHJlZ2lzdGVycyBvZiBhIFBIWSB0aGF0IHdhcyBhbHJlYWR5IHNodXQgZG93biwgYW5k
IHNldHMgdGhlIHBhc3NieSBiaXRzCj4gc3VuNGlfdXNiX3BoeV9leGl0KCkgaGFzIGp1c3QgY2xl
YXJlZC4KPiAKPiBEbyB0aG9zZSBhY2Nlc3NlcyB1bmRlciB0aGUgbXV0ZXggYW5kIG9ubHkgd2hp
bGUgcGh5MF9pbml0IGlzIHN0aWxsCj4gc2V0LiBUaGUgZXh0Y29uIG5vdGlmaWNhdGlvbnMgc3Rh
eSBvdXRzaWRlIHRoZSBsb2NrIGFzIGJlZm9yZS4gQQo+IHdvcmsgdGhhdCB3YXMgYWxyZWFkeSBy
dW5uaW5nIHdoZW4gUEhZMCBpcyBleGl0ZWQgYW5kIGluaXRpYWxpc2VkCj4gYWdhaW4gbWF5IHN0
aWxsIGFwcGx5IG9uZSBzYW1wbGUgdGFrZW4gYmVmb3JlIHRoZSBleGl0LCBhcyBpdCBkaWQKPiBi
ZWZvcmUuIFRoZSBydW4gdGhhdCBpbml0IHF1ZXVlcyBzYW1wbGVzIGFnYWluIGFuZCBjb3JyZWN0
cyBpdC4KPiAKPiBUaGlzIHJhY2Ugd2FzIGZvdW5kIGJ5IGNvZGUgaW5zcGVjdGlvbiB3aGlsZSBy
ZXZpZXdpbmcgdGhlIFBIWTAKPiBjbG9jayBsaWZldGltZS4gSXQgaGFzIG5vdCBiZWVuIHJlcHJv
ZHVjZWQgb24gaGFyZHdhcmUuIFRoZSBjaGFuZ2UKPiB3YXMgY2hlY2tlZCB3aXRoIGFuIGludGVy
bGVhdmluZyBtb2RlbCBhbmQgYSBXPTEgYnVpbGQuCj4gCj4gU2lnbmVkLW9mZi1ieTogVmluaWNp
dXMgUGVkcm9zYSA8dmluaWNpdXMuZWR1YXJkby5wZWRyb3NhQGdtYWlsLmNvbT4KCkFzIFNhc2hp
a28gbWVudGlvbmVkLCB0aGlzIG5lZWRzIGEgRml4ZXMgdGFnLgoKLSBNYW5pCgotLSAK4K6u4K6j
4K6/4K614K6j4K+N4K6j4K6p4K+NIOCumuCupOCuvuCumuCuv+CuteCuruCvjQoKLS0gCmxpbnV4
LXBoeSBtYWlsaW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9s
aXN0cy5pbmZyYWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
