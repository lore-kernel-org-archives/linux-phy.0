Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E368606A322
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 03:20:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zn4aHJAP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=onuWgTdJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2GCUaOZb/kYgm8ygp3ZZQqn+SrGdmaXFTxuHD/gYG60=; b=zn4aHJAPP+G+Yeu33bjaFsROXs
	zM/f348Id5bCM/Vl4k4HjlFhWO7qa1A1PaloWH+Bh7A3SVQNZgxPldIrTax/Eq5tcL1c+cjjHh1Kw
	40EWL1a5ZbNiUh83ZatQVnEgoVQQYCG+RYU60aNfEvk21J+OHih3B5JQQdDJ3oXnuhtN4XSrEzY18
	3mpNxv95bRhhp8rjQrf1UNNBr8FmYppV65bIXvFQuBRcAiT9XgY22WMKtsy5YMwQXNW/Ved50zYpH
	HaAkR5XQpCrDJ7INPWIPCG3RsybM+G3rNJ2hAyUHqz7lUPk+wANdcpZ4g8swFQ++N8wvXI2XF1cEx
	a1RHTOLw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJql-0000000GVPP-2hg2;
	Fri, 04 Dec 2026 03:20:43 +0000
Received: from mail-pf1-x431.google.com ([2607:f8b0:4864:20::431])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpf-0000000GUa7-3fFF
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:50 +0000
Received: by mail-pf1-x431.google.com with SMTP id d2e1a72fcca58-8d6a109a402so22339b3a.3
        for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 19:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354375; x=1796959175; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3GHyJWNyeICtA8Pe9BnwQ9ahk1Tq0rG8/kOJyNyrpS8=;
        b=onuWgTdJsBTmaK+5kVqWwAVNSEDua3KAu2hgSHRxFGzxSt+GMts8ww8+Styrp0wxB7
         zZ9/aP8ojOZ9Syt4foUNU84PUxrf6xzQdETJ1pYs1FFdqBIsidPhxA4QxVTVTwHzCi8D
         /2l2sbWagiyvgh6feNoy5VOdp1hXDkOsawZTvyTtfF8+GT3Tphnr6GGKpbrkqZZ2vSSZ
         8juIEgLpQsT7JkTBY8TJ1B2IWnVDcpsb+6dOGt+SdXmBZIlnjkJKjs87fJ5ux5fWryZc
         3w//cZSIIP91jIO0IMFRWwkd055opDi+ov9kQuS79q9+lnzQVpKIAmcsAtP4dHnR9NDq
         PhGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354375; x=1796959175;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3GHyJWNyeICtA8Pe9BnwQ9ahk1Tq0rG8/kOJyNyrpS8=;
        b=J7gOUk3H5wAnnQnAe3G1/GiTp3M52rT8zvmeLkXhq0V5fi01fRRV1pFPYVqDwqwH7y
         AOW8m41D6f/R4nBJxlIT/wo826lEN0YiLNva7oRrHOnCiyIwwMPa1DBZbJ9AHFwCpWcj
         OAxbhOJbmhp/eM3AmTsFYKfLAdTgRSzGtDnr/nVUzYxnDFpG5pUqtuPAwm2zAOM60FMs
         S9HuDBH30KC5rNmzTdpNqS1z2YNKT53BOqqLm7qJLAHcOn8PmNxcjJlJjat+y2J1tGPa
         GRmRJzoXp/MVE6Snoy+0WUm4JgAcwj+KI8p4L7n/Qe3aLyn9TQHNeUJjHKA2btRPl1S2
         3o2g==
X-Forwarded-Encrypted: i=1; AL+hErGJRpLdQxzYk+MiasfpafbrRTFRXyAfbBtqB+8srAM2xWYFB4DlhiyeOknRzJyrOuG/m4nIK2lpojg=@lists.infradead.org
X-Gm-Message-State: APuU4Z8ud/FG3yZI0CG90MO4DiVfL1dCbk9x6rU8zwYQgh6o28bH8Txw
	gvSmR/vs/O5IQ2t8WNNTcv2OF/Bp7Bs2iDJgB6XMVt0hjICPEibaWcLASmF6qbcFSws=
X-Gm-Gg: AZFdTZcwRQTTOU8MICsMPQHz5CxlamO97VbSsPDRRc09dNo0pYuar+8wKcwxh37zW/6
	k/BuolB2Fl+41AdxEl15XDlKLkO6QSSvGVjheMpmSQaPn8g16N1yt/MZ5ugPp7bSi5XEQEPViB6
	wkxTolFQofjCg0NuAL14LToqqcV+/Ew/O131qoysioNuX/sn6XC2p/O745ZG1YZWt0IGvbNWhAu
	cmIhSeJtw91z2Vi5KhUDrL8n+gYb5DzTkRJfAFm1MEEtJ7M7kkTJyVCn/FQkXLwq+0ck0O3hG85
	exWNFaBqqNM5uxJKryLkQzaW5bNiXtAFCOmOCZmPSBzyHFnFgppymrlgdW0aDPjpYnmwqvEB+0P
	MAPDkGeAhAdWTb/xYIvTXtUVXnAyTF98HCqy847nANlRjCg4nD/H6CBgTSrb4GleW8/b/sFrpEl
	pTOreCrOl+C91dXLOI92pToWy86WDpTJGbVBRhRAkd0uIjDVaKAO0ILT5rWXlDItcFBkIEGUqln
	9S2ltjhXHohlTQh8Eqipp2IS0yJoEu9RBtx9UrQZOUJqyKLijjGy8UBlEdAs6r66+PmRgGAZAoj
	WUiAWEzGaqNISsqBXgo2+9nwvpecDrzcKNAgk8XQbtYc3iEbB2tr95vbjSBhJHkAdLa2lLWVVwD
	uIGDjCAzehR6iVQMjbRKE
X-Received: by 2002:a17:903:1b0d:b0:2f0:3cbf:743d with SMTP id d9443c01a7336-2f1ba128fedmr9528315ad.4.1796354374665;
        Thu, 03 Dec 2026 19:19:34 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:34 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:58 +0800
Subject: [PATCH v9 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-dcphy-rx-v1-v9-8-fad1cfe7f536@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=3409;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=AUaZkHQE+oIVR/HqA9GOtYpcsUI8tU79Ey4oHVifaMM=;
 b=YLKOrtpx7hc+PexVdn2Z/8F96OF6bZcs+LEbJCs9YUUm9QkHqYl14TaLfMX8P+u5RfZfYlKmg
 6PA4x/aUN5IAtyc0Jc81UbYWoDfMVnw6OfwtLB3dF5dsfelsgQqr4kk
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191938_746672_0D5AF996 
X-CRM114-Status: GOOD (  13.20  )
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

The binding now selects the PHY with the cell and the mode of the block
with the phy-type property of the provider. Read phy-type in probe,
D-PHY by default.

of_xlate() returns the transmitter for PHY_DIRECTION_TX. The deprecated
PHY_TYPE_DPHY and PHY_TYPE_CPHY select the transmitter as today, so
existing DTs are unaffected.

A phy-type other than D-PHY or C-PHY fails probe. A deprecated cell
value that does not match phy-type gets a warning, and the transmitter
then refuses to power on, as in C-PHY mode today.

Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
Tested-by: Quentin Schulz <quentin.schulz@cherry.de> # RK3588 Tiger CSI1 2-lane IMX219, CSI0 2-lane OV5675+DSI
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 32 ++++++++++++++++++-----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7517cf4d4068..ee1c8f5219ae 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -309,6 +309,7 @@ struct samsung_mipi_dcphy {
 	struct reset_control *grf_apb_rst;
 	struct samsung_mipi_phy tx;
 	u8 type;
+	bool legacy_mismatch;
 
 	const struct samsung_mipi_dcphy_plat_data *pdata;
 };
@@ -1384,6 +1385,9 @@ static int samsung_mipi_dcphy_tx_power_on(struct phy *phy)
 {
 	struct samsung_mipi_dcphy *samsung = phy_get_drvdata(phy);
 
+	if (samsung->legacy_mismatch)
+		return -EOPNOTSUPP;
+
 	switch (samsung->type) {
 	case PHY_TYPE_DPHY:
 		return samsung_mipi_dphy_tx_power_on(samsung);
@@ -1557,13 +1561,21 @@ static struct phy *samsung_mipi_dcphy_xlate(struct device *dev,
 		return ERR_PTR(-EINVAL);
 	}
 
-	if (samsung->type != PHY_NONE && samsung->type != args->args[0])
-		dev_warn(dev, "phy type select %d overwriting type %d\n",
-			 args->args[0], samsung->type);
-
-	samsung->type = args->args[0];
-
-	return samsung->tx.phy;
+	switch (args->args[0]) {
+	case PHY_DIRECTION_TX:
+		return samsung->tx.phy;
+	case PHY_TYPE_DPHY:
+	case PHY_TYPE_CPHY:
+		if (args->args[0] != samsung->type) {
+			dev_warn(dev, "unsupported phy cell %u with phy-type %u\n",
+				 args->args[0], samsung->type);
+			samsung->legacy_mismatch = true;
+		}
+		return samsung->tx.phy;
+	default:
+		dev_err(dev, "invalid phy cell %u\n", args->args[0]);
+		return ERR_PTR(-EINVAL);
+	}
 }
 
 static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
@@ -1574,6 +1586,7 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 	struct phy_provider *phy_provider;
 	struct resource *res;
 	void __iomem *regs;
+	u32 type = PHY_TYPE_DPHY;
 	int ret;
 
 	samsung = devm_kzalloc(dev, sizeof(*samsung), GFP_KERNEL);
@@ -1628,6 +1641,11 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 		return dev_err_probe(dev, PTR_ERR(samsung->grf_apb_rst),
 				     "Failed to get system grf_apb_rst control\n");
 
+	of_property_read_u32(np, "phy-type", &type);
+	if (type != PHY_TYPE_DPHY && type != PHY_TYPE_CPHY)
+		return dev_err_probe(dev, -EINVAL, "unsupported phy-type %u\n", type);
+	samsung->type = type;
+
 	ret = devm_pm_runtime_enable(dev);
 	if (ret)
 		return dev_err_probe(dev, ret, "Failed to enable runtime PM\n");

-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
