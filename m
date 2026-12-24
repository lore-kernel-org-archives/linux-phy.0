Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B01A3606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iO46tsXM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BUPRZoZ4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qJlcBVkO/OyaSLauYslNHZtPgy98GTRpwbB3v+zFGsY=; b=iO46tsXMGqVaCz4Zwi5wTNiHeI
	mWj6tRurSQrhI054DVjFlYdAcBlaQLMdUP/cCv5KqYJngYyKu/lEP9NAVLtMQD+7RA02QToBpG0Y5
	E6uIrrCLb8246Shj2f9h0R8qVpv7HJG3LVZAjumDckxzwi9ZgymEwGAuV4CnmtjI3FIkfMeY150aH
	J0guqHPapLJ95Kt0Enm0cTT0HH1WyWM6gZfhOEMmVqkOLkgXAMIWgly39oRFKlIVSNSiIw/ZDV8px
	NM2EJkzLapXNtSIia0eHCvKxOHbLMUI0mEf8orYTMLUR9VNmBzK1+1o5P4rlh/PGWrUrB2mCG1CHn
	E1IZ4ndQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5x-0000000EmD7-0woQ;
	Thu, 24 Dec 2026 09:26:45 +0000
Received: from mail-pj1-x1030.google.com ([2607:f8b0:4864:20::1030])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5V-0000000Elfi-18KZ
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 09:26:27 +0000
Received: by mail-pj1-x1030.google.com with SMTP id 98e67ed59e1d1-3bba839b6caso367460a91.0
        for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 01:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104376; x=1798709176; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wSaivpmCofC9KD1/xK5+fD+2XLJZdfewksrjV3qGwHo=;
        b=BUPRZoZ484TTHsGNZ2s5waaBODw2TlNmUFajdwjp+CrQaNyCHNsE+wqmoQKu+neV36
         PpxF1YW0U99Fgyd16GOytmBQ160xjKEFDmXN08DorLT/9/mGGTJa+K7t82Hjq3CBM322
         txhpZLLaLxE5s0x6V8BaOoeHHd69zaqk0jAu3+gh1FsvLTJFGju/V93Hnn4OPJqMnF35
         hafzgRPKZbUnHQ7ItWkB0Xc6SsPdkcNfExqZSP01aS7KcIpi7Xvixa9Ug7/8tl0aRYs8
         /3NoY8Phtq/ZAXSn56gYlGyWiJQwG0U/RdGWCiP1joAR/YmtVTUs+vvhQoarfzQ0hBf0
         YHWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104376; x=1798709176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wSaivpmCofC9KD1/xK5+fD+2XLJZdfewksrjV3qGwHo=;
        b=Fmm+yJVrB4/WKg0KfIGcx6DjWFM5DuD+YQU1suV8DxKgKiwpqUMfSrAlHehh/PilxM
         Wapo39wapTkAb1iwuAxebIp7Wu7mkqUTf/6eWjPqEGH4tkFH85nZvvHEEmeSOQhmthxk
         ZCqmlwkyXt7wyeboRQUTIIXXmKLh11rjnc3l1JQSirY/NUP9WNHyENCo/d6HYsSO5k6F
         lgSMoAm2TzYIXIFh5LV8vsGpsdId7oJhFeW/1t6e6IiayIPxOq0gxdc7FNgXNTFd6v+U
         tJL8AB/1Fqej8YTIJ24WVjlmunXcdyU07kIbx8f0PxLToQTraIaAE3V0Ahzyf0yLmPFK
         64oA==
X-Forwarded-Encrypted: i=1; AL+hErEjsM+7cZmBNA1kViZIrTZWCS9CN0OejdoHOecwcR3Ykui3BU1Zhw5U/fC8sTI0OtxlyxwIgQd14MQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uGXCvbEY3AhmyFLoAC9BhZDpC38APAhcaWeRrKogrPPefyZbK5W
	pj3tNhRj5wQTRfcspiRJkSWgp6TwnHz9xqBXsMGElk6kz/wXep1nSmUB
X-Gm-Gg: AZFdTZcAYk8PQz1MOjQ3GywSuK/2FtDsWa0M+lztc8rUuj5xUZKKGfBPos9t57aN38+
	2JMiD3BokkoIXYymUCrIc7awAdLBM1tfAJKVJvbZncHhmXrGtD6A8AA3QHvPMWz5hk1ugGubW5f
	TA58v/nMHMq5hADzQIXaMsxqz0SdHV2uU/Ywr48CIeqDmIsjgf/CyVeD4tVu5wFTeura6KK6udm
	OFINyUa89Z1X9On0daCju2SBEgepKx7/XiLbhBSNzBxTW60NNksHXy7OajAjmdRnUYqUfWMPrLZ
	/WAjkZlXdanG2MT7TTz2lCJk1n2VbNP4IkYUZcfpjL4HjT7n4900h4/YzU52NKjcOmqUziYuOR7
	+HW6q8uwuvwZYmitrpEh+AdBJ6YyJN7drXcfGPSJ1+qXh2j3PDzYUZY3S4M7fFefN1YlKGBgUN7
	iv0DYRfqVGKv5blEPZf39tfqnamf5boXdQ2hib9mFdohP5uXbWIQ5cBhg83iHcLW8PU9KEGPvyA
	2wosAlZFk8QocjpWQNehF+4/m5HNmudeTGobF8ceHGS8oF8DloJ5lcv9jWjxiTORUEFRaJnv2W3
	jnttqZQjA+UyMy2iK4K+HP2TZCfJubw8RqQgqbbD9D9w6NulATwye2f5X0a6/WX13bdECeH6H7L
	z/dIKDXoPPu7pohIPKI643ZtKGLWCTqMCC7jvY3R66lE=
X-Received: by 2002:a17:90b:5102:b0:3bb:f0e9:7b4d with SMTP id 98e67ed59e1d1-3bbf0e97fafmr4949769a91.4.1798104376021;
        Thu, 24 Dec 2026 01:26:16 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.26.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:26:15 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:13 +0800
Subject: [PATCH v10 08/10] phy: rockchip-samsung-dcphy: Support the new
 phy-type and direction binding
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-dcphy-rx-v1-v10-8-cbec238464e8@gmail.com>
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
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=3511;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=4rfW/SIMmZMpdf5kZZlXfl1ClGoJQQnDCOpoypaIoP0=;
 b=7x46h1N5YuJ5ySflXyNFYW89Fvay5i/ZK3HHgKQpx7Z7COSmDv7L9i981GtQLdfBA0bLJb5IE
 mF89NFdcnCHC0jNpMGLi4uB/ZDF/WSKhESh/QaLCn94SKY01FGG9YSf
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012617_335593_CB3245D1 
X-CRM114-Status: GOOD (  12.77  )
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
Tested-by: Sebastian Reichel <sebastian.reichel@collabora.com> # RK3588 EVB1
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 32 ++++++++++++++++++-----
 1 file changed, 25 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index 7517cf4d4068..01b2c81a78a4 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -309,6 +309,7 @@ struct samsung_mipi_dcphy {
 	struct reset_control *grf_apb_rst;
 	struct samsung_mipi_phy tx;
 	u8 type;
+	bool legacy_dt_phys_mismatch;
 
 	const struct samsung_mipi_dcphy_plat_data *pdata;
 };
@@ -1384,6 +1385,9 @@ static int samsung_mipi_dcphy_tx_power_on(struct phy *phy)
 {
 	struct samsung_mipi_dcphy *samsung = phy_get_drvdata(phy);
 
+	if (samsung->legacy_dt_phys_mismatch)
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
+			samsung->legacy_dt_phys_mismatch = true;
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
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
