Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8834A606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 04:11:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Jm+F96+r;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RZIZJ6Iu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:In-Reply-To:MIME-Version:References:
	Message-ID:Subject:Cc:To:From:Date:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fONp9W0XQOfdM8vVpTLCdtxlLeud++TmWRDs50Rvoqo=; b=Jm+F96+rY6gx9bKxl0Z+9IEtsl
	q7kz28JGa/HLGEvT/fjoZKLgNDLxf4I/WJyayboMMVEJDP8NzHLmbxxifyTAgE2uiy19/zf/dCmWT
	OSDhRxPFvl+a2IFpwjnGQu7BjxnPffI8PMXGoGwPDbEwye+nO1vvM49Te4uqMic1o5kaDG0n4XSyU
	ilCPUdI2dghRtPBys/I7PedAbC5e/AwdqgETyap9mogDWA83gtzpat3KgaG30rqHcehuLCExEEzJ1
	0odqyqWN/6HoA8H0thNdYAetgtii8UwLexr1bUI2nldEGSR82osHmxIUo3epvckdJTHO93rc/a+nC
	bpQa6X+w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2pg-0000000FesH-0NlB;
	Thu, 17 Dec 2026 04:11:08 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe2pe-0000000FesA-2838
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 04:11:06 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8B3B245AFF;
	Thu, 17 Dec 2026 04:11:05 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6A4351F00936;
	Thu, 17 Dec 2026 04:11:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797480665;
	bh=PZOz388eWXSJDlH2qamjIGgvmr+Gw7Y3zn6f8iJOms4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=RZIZJ6Iu935FNW6dJwFJgXmQPv7g0YxF4rK/cqg+PL9hOLLyRO6FtI5KTIEfIpJVx
	 8v/UuHtXGZfNSkNFvmNI0DyOYnzN+sSF2B9D282p1YFivOI7oI+tkPjdJmaxQ8poP9
	 qUSNb32IgwgaGc5dH11JN2c0g68DxiBd2A7NywmlYROLMyVsqYbgkcZ7vg3vM2BWSF
	 nPv1aH9phyem/ovdiQSzQdCHJXM2M3nsfugdcu6zEcm28cTVxSaI1Suet1W+ik6vEs
	 SZSHAIzGKB+bnTbk8f2OheC5fSN/FPAhr8hAZi/7ahBqPVKP98aS8Sz/cJkY97Yczo
	 qREI/+qfaG3iw==
Date: Wed, 16 Dec 2026 20:11:05 -0800
From: Kees Cook <kees@kernel.org>
To: Ben Cressey <ben@cressey.dev>
Cc: Vinod Koul <vkoul@kernel.org>, Nathan Chancellor <nathan@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Nick Desaulniers <ndesaulniers@google.com>,
	Bill Wendling <morbo@google.com>,
	Justin Stitt <justinstitt@google.com>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	linux-phy@lists.infradead.org, llvm@lists.linux.dev,
	linux-hardening@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH] phy: cadence: Sierra: Assign .num before accessing .hws
Message-ID: <20261217041102.0c519e-kees@kernel.org>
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
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-10.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:08:56PM -0800, Ben Cressey wrote:
> hws[] is annotated with __counted_by(num), but
> cdns_sierra_clk_register() sets num after its helpers have filled the
> array. The count is still zero with Clang 20 and 21, where
> devm_kzalloc_flex() does not set it, and on v6.6 to v7.3, which use
> devm_kzalloc(). With __counted_by enabled, CONFIG_UBSAN_BOUNDS reports
> the accesses and CONFIG_UBSAN_TRAP makes the first one trap during
> probe.

Thanks! Even if we raise the Clang version needed for __counted_by,
the stable trees still need this, since there the count isn't set by
the allocation with any compiler.

Reviewed-by: Kees Cook <kees@kernel.org>

Vinod, I can take this if you want?

-Kees

-- 
Kees Cook

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
