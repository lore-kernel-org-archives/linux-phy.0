Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58C64606A336
	for <linux-phy@archiver.kernel.org>; Wed, 23 Dec 2026 10:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lFePEeec;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=N2IcKddG
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=u6AmCKjunSKX0xwqKBC+nOKGaJXstj1nTn8Iysjw1XA=; b=lFePEeechptsTU+G7y0aQN3ewG
	U1scQ8CbdRKFKWak6u3qaC+AAzIBqDRDQICHbDorid8/sDljjw/bDurVvQkq7fe2SA5r92lhbeM+g
	NIi5DD0DhsKWOZfBB90VZe6dl86cgEFbbdPvbeX1Bw5KBuZQs36PKBKYf3s3/75wc+BZY2JLhadw8
	iK1CQhhPpr0jQy/uoUzmI0F3OAjp03d86a+BQe81cR55zrm5ecHcjvKZdrATVY+VW57KySrxpX5GW
	beb5JSFGkb3eRNWAjcYjDP44Nn7YWgZPh1PJWMKBseniFVYSWCibIK6G+r8Lttt01Ya4cjoi3ujir
	WSbn5vNA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJXs-0000000Cy55-0yYv;
	Wed, 23 Dec 2026 10:26:08 +0000
Received: from tor.source.kernel.org ([172.105.4.254])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgJXf-0000000Cy2l-3uI2;
	Wed, 23 Dec 2026 10:26:03 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 6067F605DD;
	Wed, 23 Dec 2026 10:25:55 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA3711F000D9;
	Wed, 23 Dec 2026 10:25:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798021555;
	bh=z6J8NHkvGG9Zi7sDXTddJwwh+BM52w4nvD6bpeg9s9Y=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=N2IcKddGdox6F0k1R4b2SZCo/pfemIbgX6XaI4D7G52VTLbMD3YQHkTjRleVaJY15
	 tVWb0oUPQX5ZiPl1BnC+cPVEO4XIryaX6lfOXTzb6LtdvDrnQVpYoewOgpSM6mYVe9
	 RUmQ7G9tBCCDpE6Z0v6uH81Kdaqe7Krp8tt/EAwVmQTvJdT98A+Y+8fFSiYLonOy9a
	 3N5zfdd9JtPWyCPPWZ1oElyuW3/Z+KUiQhUauuRX+US8+OyhzPy23P+hfcuRz1OT+y
	 oJxJgJGtg95F1/QS7I1vbR+T6ph1da1vEvlWKbgylYDjM8Okmt2ihbCXt5atdpIoG1
	 9gtxLrmqKkpqg==
Date: Wed, 23 Dec 2026 15:55:43 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Michal Wilczynski <m.wilczynski@samsung.com>
Cc: Vinod Koul <vkoul@kernel.org>, 
	Neil Armstrong <neil.armstrong@linaro.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	Heiko Stuebner <heiko@sntech.de>, Emil Renner Berthing <kernel@esmil.dk>, 
	Hal Feng <hal.feng@starfivetech.com>, Dominique Belhachemi <db@domibel.de>, 
	Andy Yan <andyshrk@163.com>, linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-rockchip@lists.infradead.org, linux-riscv@lists.infradead.org, 
	Marek Szyprowski <m.szyprowski@samsung.com>, Icenowy Zheng <zhengxingda@iscas.ac.cn>, 
	Chaoyi Chen <chaoyi.chen@rock-chips.com>, Joshua Peisach <jpeisach@ubuntu.com>
Subject: Re: [PATCH v8 1/5] dt-bindings: phy: Add
 starfive,jh7110-inno-hdmi-phy
Message-ID: <ayuhkQ47LoynVR7D@debian>
References: <20261124-jh7110-inno-hdmi-phy-v8-0-5e3008122cba@samsung.com>
 <CGME20261124095555eucas1p1bf8a1e59f2197aafda6bc4f048384eec@eucas1p1.samsung.com>
 <20261124-jh7110-inno-hdmi-phy-v8-1-5e3008122cba@samsung.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261124-jh7110-inno-hdmi-phy-v8-1-5e3008122cba@samsung.com>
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

T24gVHVlLCBOb3YgMjQsIDIwMjYgYXQgMTA6NTM6NThBTSArMDEwMCwgTWljaGFsIFdpbGN6eW5z
a2kgd3JvdGU6Cj4gQWRkIHRoZSBkdC1iaW5kaW5nIGZvciB0aGUgU3RhckZpdmUgSkg3MTEwIElu
bm9zaWxpY29uIEhETUkgUEhZLgo+IAo+IFRoaXMgZGV2aWNlIGlzIGEgY2hpbGQgb2YgdGhlIHN0
YXJmaXZlLGpoNzExMC1oZG1pLXN1YnN5c3RlbSBub2RlLiBJdAo+IGZ1bmN0aW9ucyBhcyBib3Ro
IGEgUEhZIHByb3ZpZGVyIGZvciB0aGUgY29udHJvbGxlciBhbmQgYXMgYSBjbG9jawo+IHByb3Zp
ZGVyIGZvciB0aGUgdmFyaWFibGUgcGl4ZWwgY2xvY2sgKGhkbWlfcGNsayksIHdoaWNoIGl0IGdl
bmVyYXRlcwo+IGZyb20gaXRzIHJlZm9jbGsuCj4gCgpuaXQ6IHMvcmVmb2Nsay9yZWZjbGsKCkFj
a2VkLWJ5OiBNYW5pdmFubmFuIFNhZGhhc2l2YW0gPG1hbml2YW5uYW4uc2FkaGFzaXZhbUBvc3Mu
cXVhbGNvbW0uY29tPgoKLSBNYW5pCgotLSAK4K6u4K6j4K6/4K614K6j4K+N4K6j4K6p4K+NIOCu
muCupOCuvuCumuCuv+CuteCuruCvjQoKLS0gCmxpbnV4LXBoeSBtYWlsaW5nIGxpc3QKbGludXgt
cGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZyYWRlYWQub3JnL21haWxt
YW4vbGlzdGluZm8vbGludXgtcGh5Cg==
