Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20A35606A334
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dcjNZ+bH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wfAV2g3L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Kn7zYcYqQtaVbkm20loKj/Unu9j0/6vmDORh+kUMpNI=; b=dcjNZ+bHUGBu/Af5U57IvgUC53
	fyyGok8PLz0ZYTwkLu+s39/DrapQoi4HABwwGb1H05x1YJbYrTFS943jPpkWATs/nwzMPKhsfduks
	R7gLNArGkQaXGP5BRs1EOhodMRQ6OoG7jAW2MSYpJjtM3nO542yK3E5iJvCdGdwj7Wc1PrxnjBxxE
	Oj7oPtjXRvKnkfB9hUf78HOwA4gSuZjUpi/Gwz8BE7PK2DybosCjfFUozVAlVXJp8wfyp6zB4O4XW
	UfzHDBDO9abbyuvF9+C9BpJ+CuehfaN7tlazVjNldRaDDax0ikVS0jtpDUGDA8ga+NZ9bauLrvoNG
	co8G2jZA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5I-0000000ElM8-2Kim;
	Thu, 24 Dec 2026 09:26:04 +0000
Received: from mail-pj1-x102c.google.com ([2607:f8b0:4864:20::102c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5D-0000000ElFq-2BAn
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 09:26:02 +0000
Received: by mail-pj1-x102c.google.com with SMTP id 98e67ed59e1d1-3bb68461a86so370502a91.2
        for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 01:25:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104359; x=1798709159; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vVUbsKHc/obfsWc4pcvfZT1uNredbPjt4EkPtnmHX5k=;
        b=wfAV2g3LJSkgCU/sHYgsdjMXY/9rASwqDMcYZ33VsR7VyJ4t8wvh15caUlKW2Z8ZMd
         KCNxMnqzAFpU7pneHMwu3JA7d40E/VBadPVRp8DqLLOq2R0EVPlULQoKn9XqPUHAcry4
         2JFtjQdnvSweIXqxn9dOMiMCiYhDBl0O34XYCFDBNmR5E+gMNDc1kky8tPXeSuIJR44Z
         +9uvv0Pwotn6FyjmsZKuPJ+gH5z56hNGCcEMwbWkz+Hs6jFTe7nZSC5fSc0l/b6ykMRR
         mMb698qiLCgmwLxyKMZCWiadIHUisq7gHx3Ay8dQmIIFS6f7Byy0ght7+RU90q77S9LO
         4edg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104359; x=1798709159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vVUbsKHc/obfsWc4pcvfZT1uNredbPjt4EkPtnmHX5k=;
        b=AR8w/iWn/cU0cO+mzTC4Uck/S+fy88l3vU1YA3gVS5IxzWvyN86pL0zmbmY+MHl0Vq
         f/Fuh6gfSQdkO+5M4gnumue29FZnyDOsBm3M4fkmzPlQpY77sx17DhhdwXwu8lmS6DNa
         5owgaRIIIG300Al2oXxloynfvWOoEMmxVptUrHbznOSuwFIN/6TnXHY2G1k1bPaK+rFu
         j+VxVP4cXgWs8Fv38OBfgI8SESmTax5DP8uZuh/cQb5gpTlsrz10AYkej32fivZrIcDq
         tPNnR3bOiYJGrD/zlpRT8rGr0Gf2TEUz3x7eea/MjmLF4SXBfVwFv1JNgKnDsbReua3N
         D9kQ==
X-Forwarded-Encrypted: i=1; AL+hErFgC/949tjfxz1mFykob8qxP8Vez8wfxPlNmL5ZWafUdebwA4HTvmYvbxuriwxJ0rf9c5kIEgkB2PU=@lists.infradead.org
X-Gm-Message-State: AB4q+uFlaY2cYhxRurbDi09iugvcr0fcxVHbQDeExLo8FdQxFP8+1t/g
	5+Z8pYKAiJvd2zMyVMIRPbh/ZOcIG3jRuZBj4fqVyezRCuGubixeUUd3
X-Gm-Gg: AZFdTZeayuE770n9Zk0hew8or5m7hqsuG2B3Y4l/rFYows0ZcGqnwKR6s8I0eFleQ9P
	jUZ871BSVhU7G5J1H3L3CjGmi4HYWa5VUXw/jxqGYDV86LUUdsGpfF0muOxanEw2Q8XnlLNj8j+
	/XR1Yv2szSfmjYAPfLszGa1KwNHA4q4FR2nh/le4D3OXHPDX844quwLOKrqjbv6oBGrh3lRAOzL
	krv4kXg7Y1xjsJQEbi5P29xRYdBRORu720a5G1VBVQraa4fPjAXZDX+HTZ6SFrmhHkBO8Yp0YKv
	ZZl3I7wvEMi7UBkXz11QirQg9nFm1SMUkUjrPVA3ekwyQVupTrI6Zwmc3s94hqGrFM9ujrbWmUR
	6I8Wh1ZqyY/+P7yLSeWW7Jn7tQpaYdcIyYvIUb/sP9fTfUzcFSQ7jSbY82CJ2q05R8GMtCVHWso
	QtUdF5wbs94rwreWRGI3Tjg00IMxqhtVkiibMQf6yg23cBgUWQXG12GnMgdQ++cJ8kWr00xZ6X2
	oD5hcTo1w3JadLvEFC8KvQtuZ3BI8wK+ZtGB6nmXEPNzkjf71jgsGnJBPLq8cyi47GGIEqWiqPY
	7ui6MNH+P3X506wGON+nasmgjfWfvOJKSZEUgUHhfhyRZWqxgK2XiEgKziESdt6niB9m5Jx3D1o
	4aVVVnxu2bZq75alkWqKT9/KNtrhNXrKDey5lb7RgCplFNbm/Zelj/7uO0yKRefY=
X-Received: by 2002:a17:90b:3f87:b0:3b3:bcc2:490 with SMTP id 98e67ed59e1d1-3bbbaec49d7mr12581661a91.1.1798104358279;
        Thu, 24 Dec 2026 01:25:58 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:57 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:08 +0800
Subject: [PATCH v10 03/10] phy: rockchip-samsung-dcphy: Unwind power-on on
 PLL lock failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-dcphy-rx-v1-v10-3-cbec238464e8@gmail.com>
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
 Sashiko <sashiko-bot@kernel.org>, Jason Yang <jason98166@gmail.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=1805;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=pakcFtBtt+O8jU7ziEaV42XDA8xQmwA1YpWxMz5BpEU=;
 b=6vgnEAOFtJie4hJKxp1d8x3Q5bjWhg7h4iV017fwlmH3LevC005qLwXwu/thIgnOV04JcJOQ3
 nFR8JuSg+npBFQ9FwmsIHqE+1U7zwDW5eSQFaOSXzc6RbM3WbXUaiI6
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012559_642413_094CACC5 
X-CRM114-Status: GOOD (  12.44  )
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

samsung_mipi_dphy_power_on() returns on a PLL lock timeout with PLL_EN
set and m_phy_rst still asserted, and the PHY core does not call
power_off after a failed power_on.

Today the APB reset at the start of the next power_on cleans this up.

A later change moves that reset to runtime resume, so the leftover
PLL_EN would stay set, and regmap_update_bits() would not even write
it again.

Unwind the power-on before returning the error.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-phy/sashiko-outbox-174059@kernel.org/
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7382043e1f31..ce1bc62497c5 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1343,8 +1343,11 @@ static int samsung_mipi_dphy_power_on(struct samsung_mipi_dcphy *samsung)
 	samsung_mipi_dphy_clk_lane_timing_init(samsung);
 	samsung_mipi_dphy_data_lane_timing_init(samsung);
 	ret = samsung_mipi_dcphy_pll_enable(samsung);
-	if (ret < 0)
+	if (ret < 0) {
+		samsung_mipi_dcphy_pll_disable(samsung);
+		reset_control_deassert(samsung->m_phy_rst);
 		return ret;
+	}
 
 	samsung_mipi_dphy_lane_enable(samsung);
 

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
