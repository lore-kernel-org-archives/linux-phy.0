Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEF28606A322
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 03:20:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BWxxjCrL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lxsS9gRc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2+agwmzvVfDVeTR5OmH97jdJroe2aCaNVGnitk5yn6k=; b=BWxxjCrLHDjqZFGHJCGtUcG4M7
	r2CfLqlhZKiuHtjYCHykdpcHKHzDaj+ucawVirMmt8TbvHj2uVyzGZZUx94b/UhtPiu5gtg/IgYrr
	U5ool03TyRKMtltkZ/1BBcWJN+g5DGK9byziy6gcpj+kpeNBj8SKZ9HhSztzQukHAUPstoFKUEYMu
	V8c+W6vit/dCcdCMPXwit8Km7GOpl1ERycDGe1wi2edkvvIFeS5sl6+6hx23Li3p/MsZeRf66ttf1
	f54AvbxgaUC+tQW/HMESsjuODY/sGi13y4aoD8umEtbhDvgsc47j9DmioAdVGeLM7x+4ZCntnL384
	rWwajs1g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJq6-0000000GUxO-2PGD;
	Fri, 04 Dec 2026 03:20:02 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpP-0000000GUOY-3226
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:32 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3b557590835so92050a91.2
        for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 19:19:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354359; x=1796959159; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iHpEgxPbFinlelTShydiqMdXL6WmYaYuO85mjvtFPkY=;
        b=lxsS9gRc+kK3E8UhOLrTLFqbtOIPuH6qk+UxKDV1EneSQF8TORfldKmMg8Y8Fz+oGz
         7oKGBNcbuL8U6VHtwAZ7AsOvLgL2tFFj2HmawgGypPmIxd/zY4W2lp6flUmL6mFlT3ME
         JFj/CRQwwmH16E4zvc5G410kLmrcm9b7RER7N7jBXk+yxfzaNjPWlktzMwLU2fxod7ie
         7exoVDLanrpy0nkZoHXps8zQcz7z7MnSfK2y5D8pK1gizhSPlicPaOMdiNOckupxK/qO
         RjA0V4hdkgofS1dON4kXKwcxvi9kOKB8ftCRvYefLZOJM71ogRVMwwt5Ipr8e1W5UZgn
         wAPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354359; x=1796959159;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iHpEgxPbFinlelTShydiqMdXL6WmYaYuO85mjvtFPkY=;
        b=ZjsNJgDoWFOLKsBiYMV4zhg13ZZfY083+HKbbH8y0kiPYaDJWPOhrt9QMgVACkUqnl
         GRUZjbB1hzx1SS6VaGiflVVz5f2YgbDlqFy5vdVS86BkRxCQdtpADt/ZPBeDs09oJe9C
         ZhUYby+savYqmmSpYg2RL9fuU6KQp1b2eHZa2aXhdjhQFiD09zSMwbaaQqapKChlvqoo
         fNry20Gr+51/ROBq6OWTIWX+LmX5efpHsWBRHSDDWWufkXPOVOKxCw4Dw+gG24X7VsMS
         B1n34AwV2RJHhe4eGvfeHteMT/yZaI8badHlBwyfDkzkrNT4k5lnXoMaNQNLSMwHt8U+
         l/LQ==
X-Forwarded-Encrypted: i=1; AL+hErECE0umuRiYBG44gxk8LpS/o+kxJ1sxDjwI06lw3DUNA4Igoez6O2dQfm33FsNwDq741/9zTWdFa+M=@lists.infradead.org
X-Gm-Message-State: APuU4Z8SEV1NmWf14/RwWvZFq+KSyFwSyFi3lefmzLDX7TtKZeRgURoV
	v08pCylVsQYMbS2Bq0F/qOSnU9WoKB1/yDSSNEw584GisUcv9txZQGvOJfkUzJpZFYg=
X-Gm-Gg: AZFdTZf6vu1MBPqjioX41m3g+dhScf6tLL290bc96lmKV03BJRXVM+BMzCYkHkJ/y2F
	kK5jEXE6AaQ4jAFAhUtASmjXNNce6Z4AbKjzgdaVmBpwe59sY/XarG1hKoTEtQeUi3kF2wJ9wK8
	/Ho1T7FZgAKVYKhYzfiRFVFvwK0a1ThFCfqB4rBg6zLyR0IGWF4qRX3qgsniXXYhGI6HcTZ1UR2
	ok+uVm5n9NtDFdcqxKnMoFR3uAxVbKEpH8YKsbaDwYI2WGM9YDThv2A3bz53/dmObXiVIzUrT/i
	x1AmZPHjataQE0fHFRRrwZKFwCyPDrwxN2R361ZTSBtZvkuaWZKiztpxLPkR64FrtqCcIG4gq1x
	cKHNpHU9R3R014uyG+WU+R8gAyoKPeNFBP1hSRxyJceqnsMRcGhOTr5NZISIraAoqMarHwybt0T
	wWaYmr6zvupkoBTvEMWMq0GSa10mAaXOHuYhk4XEgezotg1mxMsonlDDHQj1E9LTy5q/VNy1kX5
	y+h8+kLObEa0FT+Ut+LMtnS4gFo69X7hXmtH22WrVhDW6T0NDEE0m/1wZ5SEo/hiPko3UmyVjlz
	J1oWYWWoZBbNY2BJaZWv/JmvnbiTiLIgsQmJAjzpqooBurlWb1PmJQeNB8IWg8t+yVJUN6PdBRo
	Df9GWcv4HapkaCqcAk9A2
X-Received: by 2002:a17:903:1a2b:b0:2e9:9263:a58 with SMTP id d9443c01a7336-2f1b9e67e77mr11159945ad.1.1796354358230;
        Thu, 03 Dec 2026 19:19:18 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:17 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:54 +0800
Subject: [PATCH v9 04/10] phy: rockchip-samsung-dcphy: Always write the
 rate-dependent registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-dcphy-rx-v1-v9-4-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
In-Reply-To: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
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
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=2791;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=jOoW884/QWxzl0iQgg361AUaX2tfS/RGrsDEUvgeOSs=;
 b=9gkqoJ3a2U9D5AyxaUaXM+/NhFZ+liJBVBNSJWmza7EYzY1pJMRmX84EPiS7jvfX88wsa4mOE
 c/Y4Y/uaQa9BAWFPN19JfIThii37BF3YyYOpiH5X5JWK6U/DJOiLy3y
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191928_626370_ECED84D9 
X-CRM114-Status: GOOD (  10.87  )
X-Spam-Score: -1.9 (-)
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

The lane timing init functions write DPHY_MC_ANA_CON1, the four data
lane ANA_CON1 registers and DPHY_MC_DESKEW_CON0 only above a data
rate threshold, and the registers have to be zero below it [1].

Today the APB reset at the start of every power_on provides the zero.

A later change moves that reset to runtime resume, so a power_on at a
lower rate after a higher one would keep the old values.

Write the registers on every power_on, with zero below the threshold.

[1] RK3588 TRM: sections 22.4.2 (reset values) and 22.4.3
    (DPHY_MC_ANA_CON1, DPHY_MC_DESKEW_CON0)

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 24 +++++++++++++++--------
 1 file changed, 16 insertions(+), 8 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index ce1bc62497c5..7a009d87a665 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1228,7 +1228,10 @@ samsung_mipi_dphy_clk_lane_timing_init(struct samsung_mipi_dcphy *samsung)
 	regmap_write(samsung->regmap, DPHY_MC_ANA_CON0, val);
 
 	if (lane_hs_rate >= 4500)
-		regmap_write(samsung->regmap, DPHY_MC_ANA_CON1, 0x0001);
+		val = 0x0001;
+	else
+		val = 0;
+	regmap_write(samsung->regmap, DPHY_MC_ANA_CON1, val);
 
 	val = 0;
 	/*
@@ -1259,7 +1262,10 @@ samsung_mipi_dphy_clk_lane_timing_init(struct samsung_mipi_dcphy *samsung)
 	 * under 1.5Gbps or equal to 1.5Gbps.
 	 */
 	if (lane_hs_rate > 1500)
-		regmap_write(samsung->regmap, DPHY_MC_DESKEW_CON0, 0x9cb1);
+		val = 0x9cb1;
+	else
+		val = 0;
+	regmap_write(samsung->regmap, DPHY_MC_DESKEW_CON0, val);
 }
 
 static void
@@ -1284,12 +1290,14 @@ samsung_mipi_dphy_data_lane_timing_init(struct samsung_mipi_dcphy *samsung)
 	regmap_write(samsung->regmap, COMBO_MD2_ANA_CON0, val);
 	regmap_write(samsung->regmap, DPHY_MD3_ANA_CON0, val);
 
-	if (lane_hs_rate >= 4500) {
-		regmap_write(samsung->regmap, COMBO_MD0_ANA_CON1, 0x0001);
-		regmap_write(samsung->regmap, COMBO_MD1_ANA_CON1, 0x0001);
-		regmap_write(samsung->regmap, COMBO_MD2_ANA_CON1, 0x0001);
-		regmap_write(samsung->regmap, DPHY_MD3_ANA_CON1, 0x0001);
-	}
+	if (lane_hs_rate >= 4500)
+		val = 0x0001;
+	else
+		val = 0;
+	regmap_write(samsung->regmap, COMBO_MD0_ANA_CON1, val);
+	regmap_write(samsung->regmap, COMBO_MD1_ANA_CON1, val);
+	regmap_write(samsung->regmap, COMBO_MD2_ANA_CON1, val);
+	regmap_write(samsung->regmap, DPHY_MD3_ANA_CON1, val);
 
 	val = 0;
 	/*

-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
