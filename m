Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00575606A321
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xaD2ZyMV;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXB9e9Z8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TPKBKYKfL9iIQ9/LN4aw9urxKv8zzvfmjYcXFDmg34g=; b=xaD2ZyMV1HtpIha6BKSWoXX3c0
	dZB4RzBjUqRe1gOE8zV/U0sl4Lhly4iYxj2MdP8ejJTp0Y35Ddi5zFnRCuI8pEQL70LBCXGwWmdsy
	Mjf/6ZwoQinuUMOYxOukhkfN1mMoUm4PcdRaImk7QgBfKtXZsGccnBNi6q8PEJVCuOMtJnO5pzU3F
	6xzStugeQ92SxFAQ5FIyAIBZWwiQB3DwZ9kcU4tgpTrZb55dvS5c9vVHdARgI/dJhmipe10hggM9W
	0ecLFepfr6PcPU/wpcJbW1IbkK7GHCcnGL1n2k7/PrYxnc4hVQI4s2pEIzQepWyKYS6Urjo7ovjd7
	F854e+3Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5T-0000000EldF-2Rwp;
	Thu, 24 Dec 2026 09:26:15 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5K-0000000ElPk-3Otb
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 09:26:08 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3bba839b6caso367443a91.0
        for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 01:26:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104366; x=1798709166; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6Yrpt0qqRnVXNJzwU99sFptnMV81MK9S+VAmJUqurFo=;
        b=fXB9e9Z8mG0loRTUdPA6iKFZAYPS433b8QFwMl+Rce3wMMRi6XDaThH/HRpaRWeoHB
         DAeIY8+wnYByjL0diByJuQHjC14RZPF8DrHyfQSB5eE1g6Mt0Ut6ycw8O5AfDuHPXdX0
         oRuLv4P5fuAIM7pD2xGMUu/ms0xjFGqy9nOFaSamyysfcJN+NkKICEG+CX1jrjHW5BdT
         oPuvQjefLInETrgs20B4FCACRIt4JvRS0uhrM11QzBaaRrV4BeG07Yt7ZxV72GcNx9Sj
         CxVEMsH4IeWGJniQtBs1RHHgSF7SkH5dQoaoJFgZiVniC1gwE5wqMjiFExt5DqZL/gXi
         S+1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104366; x=1798709166;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6Yrpt0qqRnVXNJzwU99sFptnMV81MK9S+VAmJUqurFo=;
        b=Bv1pUkUbrr+mqrzOroXAPpAo5IrFdRHzlBE4b+7MTdiPcGGxj7xRFV1bSlRXWjjUrm
         o3odWhyKJByNOowpddje1fO+nq4exDnyL+Wx2+NrcomAC+ten2oCqygFqENk6Tzi2dzW
         Vd6J3UMo/iPfSfavtAZSkFUqFb2KPj5bn+/HP5XBfXO0AE6MfKcH96YxJabQb8P469a8
         HAV7CyLx9SKdCIELpL8V9GmCiDz/zMAnu0ceDZQwrFfKpWqf1Ca1VCFuLo2f55Zk/Kjh
         Foc4UYo/JnFdMf1Nn/BSexfhw5aHAISFKM/19WajVoVhTwhlQSv/1yTZdPE++ka738FK
         XDVQ==
X-Forwarded-Encrypted: i=1; AL+hErEoKHC70j8xG0KphSvdy8qiKsGT+NYZRFvh0oZfBxuRF+8BYXUZMFDUsVIqHJdVkpn0ERgsigsQfFY=@lists.infradead.org
X-Gm-Message-State: AB4q+uFBWczU7EzW2Jxx4tBwA4BtQh5XjJm7v47b8UO6r+0lTKXk8uri
	maa1tk2QRcaA9YoDvSWYp/1FvVcsQ3zpGwQYqTaNmiJnlrgCFrtYSDwA
X-Gm-Gg: AZFdTZfap/wiaUqY4Pk+LpYhQ+8BgHIgbP9LUuA1KlWOoAEgsAdBMTqkRlbM2UtvSNv
	iznz5rz6HydFSh9gtPW0KQTITGSNVdql1TvYGbIr9wQv6ACXTkoLIZsBcnqKCqHMKdBz+wpX6LD
	1YIPKzsv+y52TmXEHwVVO0laqHXbSvpKHqBNgOI6yZTH2C9vJfqdK1+ewNxxlHMzaIUKLADXqNA
	W8WES7orr4QC8l53DlSgi4cCbaP8nF2Eyf8BAY5tl2O5PAxLyOwRGzbcjgfeYxdZjvWqVNE2/yY
	1n9tDoO/mIWn7eP/DU5J1EnO3e4IC62pDzK7G8CAXnKWkoYJEGdOT9hREqNniJBgPrDJscfSWDQ
	8iiLcR+9pd42H0owy4yOUCzAtdztMd56NePW8W3RsZ00lxu8oT7Ju9fsg7RI/2AWBhtLBsr3fSr
	rP2LlxxWvcYcpJYa7ybW5JIHyH7LHa56ompG8DrrVkxwTFk2Rd6r3RxDtcfTodb1kTnNw7F1juw
	AoT/vXktLLxXw73e56FBJBrWozCqZUadnr8gECEX2Zbvf0MHT7emxWSWcmmNs0m1FP7U4/hLVC1
	v2x5s/ym0zcQc82pb8uaW/WDj529TH+sJzRBVLCbcx+sFYEqJqiyx+Jf/i0T3d6mW07Q0cshn6a
	aY6TFwpzPTjwlZllA+aEybUXHv8lZ/5da+ToAkdAw7Q==
X-Received: by 2002:a17:90b:3d92:b0:3bb:9904:9a4c with SMTP id 98e67ed59e1d1-3bbbbce2405mr9974619a91.6.1798104365538;
        Thu, 24 Dec 2026 01:26:05 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:05 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:10 +0800
Subject: [PATCH v10 05/10] phy: rockchip-samsung-dcphy: Move block-level
 setup to runtime resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-dcphy-rx-v1-v10-5-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=2731;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=Xw96QQuBGXY164kIhyUuYsYAKDgEAZGC7ssl8b5erOo=;
 b=Oi+RxIjNHRGSkfXPcmJ2+khB19xy9pIxSnIfAnURYd544ny7TkckGzXHaJGhD/Hh7/ZaGbOtW
 2NKCG0oFVtRDC2EpoGEFqAfxeD7mITTI7phJszz2cxruM4gAWlEpwnI
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012606_911576_425075C8 
X-CRM114-Status: GOOD (  11.32  )
X-Spam-Score: 1.5 (+)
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The APB reset and the BIAS references have to be treated as block-level
[1]: both the transmitter and the receiver need them, and they only have
to be programmed once. They are programmed from the transmitter's
power-on path today.

A later change registers one struct phy for each of them, and a second
consumer coming up would then reset the block underneath a PHY that is
already running.

Program them from runtime resume instead, where whichever of the two
comes up first brings the block up and a second one no longer resets it.

This puts the BIAS writes ahead of the per-PHY reset assert, where the
TRM's worked example has them after [1]. That is safe: neither M_RESETN
nor S_RESETN covers the BIAS registers, and the values written are those
registers' reset defaults.

[1] RK3588 TRM: sections 22.4.1 (address map), 22.4.2 (reset values),
    22.6.1.2 (reset) and 22.6.4.1 (D-PHY transmitter start-up)

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7a009d87a665..d6acc3e2d448 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1346,7 +1346,6 @@ static int samsung_mipi_dphy_power_on(struct samsung_mipi_dcphy *samsung)
 
 	reset_control_assert(samsung->m_phy_rst);
 
-	samsung_mipi_dcphy_bias_block_enable(samsung);
 	samsung_mipi_dcphy_pll_configure(samsung);
 	samsung_mipi_dphy_clk_lane_timing_init(samsung);
 	samsung_mipi_dphy_data_lane_timing_init(samsung);
@@ -1373,10 +1372,6 @@ static int samsung_mipi_dcphy_power_on(struct phy *phy)
 {
 	struct samsung_mipi_dcphy *samsung = phy_get_drvdata(phy);
 
-	reset_control_assert(samsung->apb_rst);
-	udelay(1);
-	reset_control_deassert(samsung->apb_rst);
-
 	switch (samsung->type) {
 	case PHY_TYPE_DPHY:
 		return samsung_mipi_dphy_power_on(samsung);
@@ -1667,6 +1662,12 @@ static __maybe_unused int samsung_mipi_dcphy_runtime_resume(struct device *dev)
 		return ret;
 	}
 
+	reset_control_assert(samsung->apb_rst);
+	udelay(1);
+	reset_control_deassert(samsung->apb_rst);
+
+	samsung_mipi_dcphy_bias_block_enable(samsung);
+
 	return 0;
 }
 

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
