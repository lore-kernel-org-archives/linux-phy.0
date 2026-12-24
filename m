Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7496D606A321
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=adBBv0jR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T1FdEsmm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S3X1NyZjbAZ51FMAel12cr5cPWMSRwwhn2eeGiIVupM=; b=adBBv0jRuz5vFU4x5d6nn03g5/
	ti5dtsNv/1qUrU4RIMtMxN14RbhKcQXQxqXBi+nqiySUeLN5fvJkCkmpwp5fZmYs3mkRpNTB/5wkA
	JNHyXLAyZnwwg0c6iOQ/COF7QZjpTR1WwdkjLJ4govtwmigWiA3wIP2WcKe69uSoSnP735Qluguf1
	8aF75Y57C1yUExXToteEcpiuHt1ArRT5gvE2fFtE0T/IxvSFwo+tY01flGClsB9UpAwlKkV14B7jv
	FcCv7xmh2M1dQ+1MeXM5sh+VoJke0OOu1mkEmk7ysTNlrdUvzulXCPHunhQFu7+Ve96SW7teH6HT8
	EDojAt4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5T-0000000ElcK-0G0G;
	Thu, 24 Dec 2026 09:26:15 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5H-0000000ElJS-1KiO
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 09:26:04 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3bb7a9e2d1bso419329a91.2
        for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 01:26:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104362; x=1798709162; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xhanf0+17TqCDL3aHU3UDMgkW2j/tmSxPUbxJZjlhY0=;
        b=T1FdEsmmKEoGH/kfG0yWLfoF8qyo0AQgaWXui3jDu86VivrX/f4xJNQSytDDSV+w/D
         MxFlBQNL131y5XKtGtnmCgqprwK7aIioZMU8cd+J3EAVv9V+8CGgctVVkh0DWrfCRImV
         W1fFiUu4qYkw5+Z9wFOy7F8gcUP/c1wQowMjBm8f8+IRZmc6LTmHxipE9vgNY+NjTGLc
         MzzZtnoqrDMzw596vB2ORmnaQHAGIBukif7ahfoM2Oox0k5v6iRhm6+Zq34ABLZlLIHG
         2sKoNYNZz4j9tAOnuiL6LMJYuyQMERqXLEUSRtkTmqHCvz0eOeoU0j3yBCKSdQINsxnr
         1VZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104362; x=1798709162;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xhanf0+17TqCDL3aHU3UDMgkW2j/tmSxPUbxJZjlhY0=;
        b=zXAWEQQ+S7xD2tyH0GV24AF/U6+8nHcbTVmJ4PwoHNkAafwb5m5sSwspP9PcuN/ddb
         p4iPbtJk305VZ+ZCSug3k1WqtgX7TGBi48NbxOvJ/2J2Lbi/eQ37ukqjGkNzhuvpU3SI
         xoDd458LTn4SlC6Z3JRbHsSWe7jbnZ1v9or7nbZBJU8SGVQusXVy7NvvBJ5Sl/enjVQy
         kJi4xDecQMU6vdo7HTr995Uma2Td+VgTwaMy4AWMoBcTd+dMnoyevOMC4zLpSKMfOIQk
         uhDsPKTVj+QIQggR9nSjKPzCtOWacUx1bbA50S7S8N2p/sme3IAD+L/2iZZbEGI9Kw1g
         tHNw==
X-Forwarded-Encrypted: i=1; AL+hErHi9omHmair5MWeDknjU9eHt10NQ/U/PIXlynhPyp7gnkSyQWR55PuL5xKB4ZgZOUBI6B0uPXn07to=@lists.infradead.org
X-Gm-Message-State: AB4q+uFopTcaAy7EGOYo2KcXvtSHqcpb3UXftaB8hnb7RwejkxYliRvU
	h+n322SR6vsZNJrL3g9uiy9ZY0jCYw8swSemEUDzu9QRlOvA9a2U6ayb
X-Gm-Gg: AZFdTZfz8pwbyecpUaa6d4LYJ6zbhsl8Cv4m5ceMrj725jHZIW9ZXrwQv1yqmfmLj7x
	+AuPxIqoynbw/wYsK4FKkPIG2G37Im3Xphzi1tMutmOztzh9bvyEG1jmwVrOMVhBBsSxs6Eo9BY
	WIOvaOMuRO42NCEpML2nhQcseFf3y69LB8dRSVpC7M0z3oklv6BEjw3hLi7YA8FCVEzL4ka1TnM
	oZmG2nPecxLcN/SW5YkATX7Tr0Dn1s/YOwjVuvEnxOmHECFPgg1s0Vmt1bn21NPzCMgLVtt+EIh
	SknpdCqZ1WuzZGg7tHFI5NunCWzAHFpHQvSAUgX+ch34/7a0UE4YHXP4EnBD56s1m9genQ3ObhX
	xna7MfKEQQ4gyRzPhpik58O8lpT4fwnIB/XlYW7qWljBT7bEUA4bI1/SZutHZ/5WbI3qqhmIiwD
	d5Vnt6eJq1UkzqqOMKIkOUrVAJw7JpJ8JgL0M8NSiF4zQX6wRIQtB8PpMtvvnCHPp5RtieeTcTR
	c0KozkOTe4ZPGJXlbREq5mHYTqN/npB+k3Q39pqYuNFqcwQGtN69ghbBjyN3cmJOBn6PPFavv6c
	HUjT2KHOiFeGNF30XJ2JqVsQQn2FRHRJPcTWJfqXSYbIpIBC9uCBDha9q6vXgqUpL8eIUpQxPme
	MizfNTVIUq8TAS4BBqeWTU8cVQP03EKXVWfF7PGRVsA==
X-Received: by 2002:a17:90b:2745:b0:3bb:f37d:efec with SMTP id 98e67ed59e1d1-3bbf37df3f3mr5392278a91.0.1798104361976;
        Thu, 24 Dec 2026 01:26:01 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:01 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:09 +0800
Subject: [PATCH v10 04/10] phy: rockchip-samsung-dcphy: Always write the
 rate-dependent registers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-dcphy-rx-v1-v10-4-cbec238464e8@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=2946;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=rcNPNIK3lwPqMgAsso2GLtMzRe7L2hBY6m09ZEBThrw=;
 b=AFrl5wMHkiSREpOoSvQrdXU9RsaK1Ait2xCgBHIYT6WXmubPwDvDvMSOWKyxcfodQCBG8MRT0
 dvK9cMo/kaqCm4QmRsEAoObxcDpHeRXMIJryVAAr5+U3+tAn7QYzZi5
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012603_370824_EFE8095F 
X-CRM114-Status: GOOD (  10.44  )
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
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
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
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
