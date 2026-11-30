Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF93606A330
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 11:04:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v/tnHIr9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TkHpYHHT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ibmytw/6uUlvce3aK0Sy8tGsXcX/K1nh9+Ap95q8Wmk=; b=v/tnHIr91LWe4b8cGLHKWaivQk
	50enHzlVQLayD7S6LuNl9sfzRO8F3ivumCycqqYvAvrFoqDvQKznL5QJanH3/thi8I699goYjfGBC
	/t+ubQUxFORPa6/iWJs663MMbwAAyEQugfDx7NoWdQGojQy57MZ2xDFCeb0Km2QI/HTcv8YlC9xYu
	EG/HJVhoxexZlZqEa5OSpTnhzAR1stPgYV7T/kjA/rP7sBlrpugzGAz12Pake9ZLs5+ppTGBZH9Yv
	nQIelove8F3FCOTGQd9/GTUj3a1NLg8NlZ4OeLRY/sWkXJwx1fJRFWImpB13Uxdq7Wo1knU8CqGR8
	HchQ+91g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzBV-00000004GOg-1FUg;
	Mon, 30 Nov 2026 11:04:37 +0000
Received: from mail-vk1-xa30.google.com ([2607:f8b0:4864:20::a30])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzBM-00000004GJr-1NQB
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 11:04:33 +0000
Received: by mail-vk1-xa30.google.com with SMTP id 71dfb90a1353d-5ee029fd76aso6809572e0c.1
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 03:04:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036667; x=1796641467; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EUk+UysylNWmSyJNNRMO0uJXZ71DnwqM3YtqR81XcWo=;
        b=TkHpYHHTeBsCoswOwU151u1gWteG+V6OjufAEVos3se0k2jb2Wl7lP4CCpIOXCJirb
         6n47y6La4+5Rp6ByklCcX/qYHlmExdSU3mVSsKFScyPuMKiArJtY8l4w6e8bjsjum4Nf
         C+tJ+Mdrh7ycMl3ipKsEwUWKK7uweTxHwKlbp3jY/XqtSHrYde6/lNARmm9iKhEiUj4p
         3luwJSCvQDHXUYeq47hSc5B3BubHVf5yOxvVLIRu1uSPUmR9C1MgFYaRoYjT1bmM71T3
         8vCUiZ34v/96uV9X2FO4Bxs7bSphH10v5aDmI4zsp9O/ZMxHf7dKkLW7u3GbSmQBiG8V
         /FZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036667; x=1796641467;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EUk+UysylNWmSyJNNRMO0uJXZ71DnwqM3YtqR81XcWo=;
        b=ARw816m6QnQ9Wz8dbS9841foJxlICFhFc05Ci6R+WnNC9iZ4NwQGQ/gpVH7Bf8CUds
         HINYgD8QgjgtE+oTKcj2VuGK0NlIQjXZSreR5+G5Gt8ezM5bO0nJ3pCCwtzJhE1Nt7Ap
         zsN1JaK5jxRTNzZqwR6zxX2lHGMNmhQrqbx/yYPB/+mfG14lYtxPtjphMaA74QfeQJCm
         RWpaKA5UTaAAl32SeXXyJba5e1AxIwZgaxCg3qQQQ9DL/v2lr8GvmZ2CnQJLAqvdgt47
         IAy3w4Hpt2IeKKhTgtmlK9ass3gnBkIg1yThwUMBN6dOTqXK7Kmq9E7EV/rase/lXx16
         e70g==
X-Forwarded-Encrypted: i=1; AL+hErEzHroTHGSDopaVw96qPasmHU3UsrgmrEKirtVj3GSOSRJDkzbu8p877S6xjRKtcjm/Xue5CgVSots=@lists.infradead.org
X-Gm-Message-State: APuU4Z+7ooZPgx5oWzXwvaEQ7z9WwfX0G+k/BOmuMs2Y8Q9iCe0ZavXw
	QRvrxdr4dAR3LLJv+OA54+fGJuHpd7snMJHUSmwZ/cCbAMuRTwJxqSK8
X-Gm-Gg: AZFdTZdSxoXotFfM0eeb/LUwPMlx9aA6dG+eKtuJYrUqfXmuDN2hgeRpHmk5bnhHQ27
	MWMcZ5/WXhlX7e9krYY+8/0+rYPAm0PSKfVJYlxH71Jh7lywgc6zko6EcHwFc6ET13W+KG38Ovh
	08j7lCafic3eQYGoI3TFeXXE/YFhpcKlcrmoL0I1kbs6vSc9tUnuFmvvzvF4K5OLXKuozliIj0T
	Wyxg0RiTNrCPWhg1CVtSOYzFLiyZUTvM8zWkF3Mwch4wfrwHTc8ZRCGlYdfNKcsninrqgYeOaC4
	N4ziBSX3hoxHxKza4Cb0qIESf3DR14mM3TUrINObxEx54LeizmAG4ypF4y551/ab0KvQLvcQzi6
	mKtaquRd1wyaX7ld1LTd6WK0KPPS5d2d3EVJIIRt7v280pZFARAdLYndXf3wQX05MPdPcJCY7z5
	wYqSdhEC+gr+bDBxQOuRYHk2mejSIyMIFR4T0bXwjqBDFaBnkx125Eq7udfMuflmPAXBx6GEnlQ
	s+Bl4WfYWtcaNDfP0Wq0C/ZJvwpNQ68Oh6x3yFCctC+ZnQWnExe5+mCNeDuCRtGo2OUisH8aKRj
	aL4+kZ1CWEnFZ4UeQVjGxNj+KNFfh58TfWkn4oThF4k8+VPfO37Qhu+R
X-Received: by 2002:a05:6122:17a2:b0:5c9:a7af:8178 with SMTP id 71dfb90a1353d-5ee8adf15bcmr19517651e0c.2.1796036666676;
        Mon, 30 Nov 2026 03:04:26 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:26 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:45 -0300
Subject: [PATCH net-next 3/5] net: ethernet: ti: am65-cpsw: Add 10GBASE-R
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-3-d2a3ca4f284f@toradex.com>
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
To: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Chintan Vankar <c-vankar@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Matheus Barbosa <matheus.barbosa@toradex.com>, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=2207;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=fUPgwxhZvByea+JHu8U7hAOU1hubeaJy9DytvV2oQKg=;
 b=QuT6RwnbnynjccSFFAT18nLK+7T2gym8FrOGnW8jmaLGOFanJC1hRRvYTzyO7XMAOHjGbHTdY
 8ECskAZtrVUAV+mI3haEhDXueVhUdnvjZSIF39bkUznPl9qeIdY4ipz
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_030431_532841_DC2925A7 
X-CRM114-Status: GOOD (  14.00  )
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Leonardo Costa <leonardo.costa@toradex.com>

Accept 10GBASE-R as phy-mode on SoCs that list it in their extra modes
and add the 10G MAC capability to ports configured as 10GBASE-R.

Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---

Running sashiko locally, it pointed out that the MR_AN_ENABLE write at
the end of am65_cpsw_nuss_mac_config(), which runs for every extra mode,
now also runs for 10GBASE-R. This enables SGMII in-band autonegotiation
in the port's CPSGMII block.

        writel(AM65_CPSW_SGMII_CONTROL_MR_AN_ENABLE,
                port->sgmii_base + AM65_CPSW_SGMII_CONTROL_REG);

We don't think this is an issue. The ports on the CPSW9G that support
10GBASE-R use the PCSR, which doesn't have in-band autonegotiation,
while this line configures the CPSGMII, used by other interfaces, so
the write is harmless.

Ports configured for USXGMII also use the PCSR instead of the CPSGMII,
so this behavior already happens in the driver, and in this patch,
10GBASE-R follows the same logical path.
---
 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index 30e054dc57985..f04ed95ba2ca8 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -2072,7 +2072,8 @@ static void am65_cpsw_nuss_mac_config(struct phylink_config *config, unsigned in
 			cpsw_sl_ctl_clr(port->slave.mac_sl, CPSW_SL_CTL_EXT_EN);
 		}
 
-		if (state->interface == PHY_INTERFACE_MODE_USXGMII) {
+		if (state->interface == PHY_INTERFACE_MODE_USXGMII ||
+		    state->interface == PHY_INTERFACE_MODE_10GBASER) {
 			cpsw_sl_ctl_set(port->slave.mac_sl,
 					CPSW_SL_CTL_XGIG | CPSW_SL_CTL_XGMII_EN);
 		} else {
@@ -2827,6 +2828,9 @@ am65_cpsw_nuss_init_port_ndev(struct am65_cpsw_common *common, u32 port_idx)
 			  port->slave.phylink_config.supported_interfaces);
 		break;
 
+	case PHY_INTERFACE_MODE_10GBASER:
+		port->slave.phylink_config.mac_capabilities |= MAC_10000FD;
+		fallthrough;
 	case PHY_INTERFACE_MODE_QSGMII:
 	case PHY_INTERFACE_MODE_SGMII:
 	case PHY_INTERFACE_MODE_USXGMII:

-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
