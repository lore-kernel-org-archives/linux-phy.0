Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4ACA606A330
	for <linux-phy@archiver.kernel.org>; Mon,  7 Dec 2026 10:40:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zFC6yhcC;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bTb0l5pF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Date:
	Message-Id:From:Subject:MIME-Version:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=EMOym/YGdE6FVxlVvffjnv/AnUL59H8s1rNwAzsWwWo=; b=zFC6yhcCt838XDkv1QJba0n8mg
	ntz117VIralSGfuJP8U8AaLhBAmadKPCM5zRcGLQ5SCbqR6/0WpmZ0hGQLV9E1d1UH741SNb0WZwG
	Ce9lITBBm3qS+8av9IvmmVu3oXZfO8HsXm4nbAQnABtKn/qMEjmCoF3m18ncmv1sdmjMj+2iXBvY6
	gjBuudHfSDo46PvqardR4Y4wMwWM7u8Wf5WlAoZ10ztUVc9SjPEcpr3VbA3vZvjGv0iYCC/4BQZtb
	6D8Z5D/IBSSG1Eyr5dvK7R8GQmGgmffGQkLTPOQJgoqIXByecsB+WYIrMPEwKUDXKA19ezGKLStjf
	TXarT1ow==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaW8g-00000005GSb-1KXb;
	Mon, 07 Dec 2026 10:40:10 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xaW8e-00000005GRg-0J9x
	for linux-phy@lists.infradead.org;
	Mon, 07 Dec 2026 10:40:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 8618A4222C;
	Mon,  7 Dec 2026 10:40:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 633FE1F00A07;
	Mon,  7 Dec 2026 10:40:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796640007;
	bh=jNfY7VmFUT1KVbPVr7mbaajaERQ3rZmVJ9xjh5UOcvQ=;
	h=Subject:From:Date:References:In-Reply-To:To:Cc;
	b=bTb0l5pF9KgF2dkPlTzSrE5HU4XiluGmuW7O/FnPoi46wnIL+8GFFQ3rlJRuJPZYL
	 xhorBEjCqogZ5qQBP1+aOj8jpZD4f1FQBXYF3K1MJmrpgZqTMoFOjPejqSxso4SG1W
	 c9rbZ5wnHkQGIy3eW1dhK1Nz7s46BQzYTNNihm/0KOEPrOEQwxRsqZZzO/MH5YTWf/
	 HjLGfA+gYVwONgGuj4Fhzu/y1fdweFaRNY7muTVcaDIWAz5rNJz+H3EMAY3VQ9pP+n
	 OvXAn6LJfO1xC2c/4O9pp2tdUY8ym3evHZ+/q42JBmR50++XIwXNqaSxeSTZ0s74Vf
	 eVDxs6X9A2lEQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 59A993808236;
	Mon,  7 Dec 2026 10:40:07 +0000 (UTC)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: Re: [PATCH net-next 0/5] net: ethernet: ti: am65-cpsw: Add
 10GBASE-R/XFI support for J784S4
From: patchwork-bot+netdevbpf@kernel.org
Message-Id: <179664000615.3564770.4703499822737357825.git-patchwork-notify@kernel.org>
Date: Mon, 07 Dec 2026 10:40:06 +0000
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
To: Leonardo Costa <leoreis.costa@gmail.com>
Cc: vkoul@kernel.org, rogerq@kernel.org, neil.armstrong@linaro.org,
 mani@kernel.org, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 linux@armlinux.org.uk, c-vankar@ti.com, s-vadapalli@ti.com,
 nora.schiffer@ew.tq-group.com, matheus.barbosa@toradex.com,
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
 netdev@vger.kernel.org, leonardo.costa@toradex.com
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
X-Spam-Status: No, score=-9.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello:

This series was applied to netdev/net-next.git (main)
by Paolo Abeni <pabeni@redhat.com>:

On Mon, 30 Nov 2026 08:02:42 -0300 you wrote:
> This patch series adds support for the 10GBASE-R network protocol over
> XFI for the TI J784S4 SoC family. The J784S4 has a CPSW9G with support
> for USXGMII/XFI on ports 1 and 2.
> 
> The patches introduce the following changes:
> 
>  - Patch 1: Make phy-gmii-sel accept 10GBASE-R using the shared
>    USXGMII/XFI encoding, and enable it for J784S4.
> 
> [...]

Here is the summary with links:
  - [net-next,1/5] phy: ti: gmii-sel: Add 10GBASE-R mode for J784S4
    https://git.kernel.org/netdev/net-next/c/1182ca9352bf
  - [net-next,2/5] net: ethernet: ti: am65-cpsw: advertise asymmetric pause support
    https://git.kernel.org/netdev/net-next/c/b2f020d7d7b9
  - [net-next,3/5] net: ethernet: ti: am65-cpsw: Add 10GBASE-R support
    https://git.kernel.org/netdev/net-next/c/cf21641edfa8
  - [net-next,4/5] net: ethernet: ti: am65-cpsw: Add PCS for 10GBASE-R ports
    https://git.kernel.org/netdev/net-next/c/ce4a0fb3b210
  - [net-next,5/5] net: ethernet: ti: am65-cpsw: Enable 10GBASE-R/XFI mode for J784S4 CPSW9G
    https://git.kernel.org/netdev/net-next/c/f1960285c9f7

You are awesome, thank you!
-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/patchwork/pwbot.html



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
