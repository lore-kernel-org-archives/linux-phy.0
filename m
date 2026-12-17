Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B2B6606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kwNzqVh1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nXdkqaVN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=oLzvfSFNUvX4HN0FFJ4ij11wF+iUISTESgQKuW0KB/U=; b=kwNzqVh1WDSDX45KhXTguQpD+X
	3+n4G2vGbRrOjcxvR50YNN1IXDGEFdIa2cYXAVfxtsY+qsF/r5kQw+vqPY4fPMb04YVdtR2ALe3+7
	PJoFC7AixX6Iy47mgW8c3S9zvIvywsjnVKdR9PZdXi/KrH+vtuSHUXwhA5L5VXHhnkz/LW8zhY34k
	tPt9AjB1DIsfejx4KZ5DKIxY4CWp9Vg4A4+FXei4PwunlQvRTVhiRtmheXZjtryOIeXVftkC+C3fk
	7ZRUBfNPxXn2B2d3QjCsovo6kU9qxbENqT8HmBtGBMqATx5LO4uv2/AMHxvg6+JSAwU7vkuU2k72g
	Cn42AsUA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Cg-0000000FsPn-0hVT;
	Thu, 17 Dec 2026 06:43:02 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe5Ce-0000000FsPG-26sH
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:43:00 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 4589340FE7;
	Thu, 17 Dec 2026 06:43:00 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A80C1F00936;
	Thu, 17 Dec 2026 06:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797489780;
	bh=oDZX3Ab2zOkehlA5xerrvluDiIHD9zJYQK303VACOik=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nXdkqaVN/JLnBrH6kbxOED76QvxqYEs/SijPmX5u7T8+wZQ/J+gpn7mw6sOA4HJf3
	 axUCupxUgpRbJbZTmo1BSv7RTPw9hUGKEAiLYL67rQxi03+csUTpTcJAiKs9/7it8D
	 GWw7nkTZZfB40hIer4BOc7ZjazHCztgMvCKlqZfSpar5C/WTsQK7kaJxNOe9VX1fFa
	 Ey09JJR/VAyGUkslClaSufx/nNuYpz9dj6VBuOTOFRbv6mFzCPy4/LRg4jnj79tICv
	 4hh42+R2UQOV0OBP4BZWZXhh+TnPGNl2BMTJxv+USqxasLe5uunYR9YuclWKWqfxEJ
	 Q3RBWoWbR18Eg==
Date: Thu, 17 Dec 2026 12:12:52 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: Ben Cressey <ben@cressey.dev>
Cc: Vinod Koul <vkoul@kernel.org>, Nathan Chancellor <nathan@kernel.org>, 
	Kees Cook <kees@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
	Nick Desaulniers <ndesaulniers@google.com>, Bill Wendling <morbo@google.com>, 
	Justin Stitt <justinstitt@google.com>, "Gustavo A. R. Silva" <gustavoars@kernel.org>, 
	linux-phy@lists.infradead.org, llvm@lists.linux.dev, linux-hardening@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH] phy: cadence: Sierra: Assign .num before accessing .hws
Message-ID: <ayOEVnTrrTyoLMN4@debian>
References: <20261203-phy-sierra-count-order-v1-1-eb023a382fdc@cressey.dev>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20261203-phy-sierra-count-order-v1-1-eb023a382fdc@cressey.dev>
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
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCBEZWMgMDMsIDIwMjYgYXQgMDQ6MDg6NTZQTSAtMDgwMCwgQmVuIENyZXNzZXkgd3Jv
dGU6Cj4gaHdzW10gaXMgYW5ub3RhdGVkIHdpdGggX19jb3VudGVkX2J5KG51bSksIGJ1dAo+IGNk
bnNfc2llcnJhX2Nsa19yZWdpc3RlcigpIHNldHMgbnVtIGFmdGVyIGl0cyBoZWxwZXJzIGhhdmUg
ZmlsbGVkIHRoZQo+IGFycmF5LiBUaGUgY291bnQgaXMgc3RpbGwgemVybyB3aXRoIENsYW5nIDIw
IGFuZCAyMSwgd2hlcmUKPiBkZXZtX2t6YWxsb2NfZmxleCgpIGRvZXMgbm90IHNldCBpdCwgYW5k
IG9uIHY2LjYgdG8gdjcuMywgd2hpY2ggdXNlCj4gZGV2bV9remFsbG9jKCkuIFdpdGggX19jb3Vu
dGVkX2J5IGVuYWJsZWQsIENPTkZJR19VQlNBTl9CT1VORFMgcmVwb3J0cwo+IHRoZSBhY2Nlc3Nl
cyBhbmQgQ09ORklHX1VCU0FOX1RSQVAgbWFrZXMgdGhlIGZpcnN0IG9uZSB0cmFwIGR1cmluZwo+
IHByb2JlLgo+IAo+IFNldCBudW0gaW4gY2Ruc19zaWVycmFfcGh5X3Byb2JlKCksIGFmdGVyIHRo
ZSBhbGxvY2F0aW9uLgo+IAo+IEZvdW5kIGJ5IGFuIExMTS1hc3Npc3RlZCBjaGVjayBvZiBfX2Nv
dW50ZWRfYnkgdXNlcnMuCj4gCj4gRml4ZXM6IGYzMTZjZGZmOGQ2NyAoImNsazogQW5ub3RhdGUg
c3RydWN0IGNsa19od19vbmVjZWxsX2RhdGEgd2l0aCBfX2NvdW50ZWRfYnkiKQo+IENjOiBzdGFi
bGVAdmdlci5rZXJuZWwub3JnCj4gU2lnbmVkLW9mZi1ieTogQmVuIENyZXNzZXkgPGJlbkBjcmVz
c2V5LmRldj4KClJldmlld2VkLWJ5OiBNYW5pdmFubmFuIFNhZGhhc2l2YW0gPG1hbml2YW5uYW4u
c2FkaGFzaXZhbUBvc3MucXVhbGNvbW0uY29tPgoKLSBNYW5pCgotLSAK4K6u4K6j4K6/4K614K6j
4K+N4K6j4K6p4K+NIOCumuCupOCuvuCumuCuv+CuteCuruCvjQoKLS0gCmxpbnV4LXBoeSBtYWls
aW5nIGxpc3QKbGludXgtcGh5QGxpc3RzLmluZnJhZGVhZC5vcmcKaHR0cHM6Ly9saXN0cy5pbmZy
YWRlYWQub3JnL21haWxtYW4vbGlzdGluZm8vbGludXgtcGh5Cg==
