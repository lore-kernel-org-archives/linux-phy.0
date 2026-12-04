Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEB14606A322
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 03:20:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QOk+xnoU;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=All+Brcf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G1aILA5X
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=VJwFjWAzKSO6jAueVL5bWh861dOkAFZQPuQYwbPI1yw=; b=QOk+xnoUJM3DXh0KhgUNtdeFKm
	wmVgQVQMN2WxryQyvor/nKWELU/u93NTbu/nIT5pxYMXT1ACLZ4sBby8V4Q1Ww5zarpm/PZ9STNg5
	XmmgE9R0/1qbjNDCQ1x0b7IL3avAKKAzR7J4I5sPUIDvdyUvvRn12TZt8yb5hK4c3QzSCEZ2YlEAF
	oJ3K0tEcVoBD5Ss4S5SVmLQfnrEJz6yc0AZ7ubDqQeLBxNv6yqDCm+pyHwg8LTLNCcwv3QI0MgDXT
	vGId8BeKf9OfcAlXCVU+5Wv8cvXsykv6ULHNdUbx3oShMZipHLlcD+EglaWQpYrczEnnRb3+kNm2f
	Cm7yMBuQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJqe-0000000GVKH-0hsv;
	Fri, 04 Dec 2026 03:20:36 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpn-0000000GUg1-1Fba
	for linux-phy@bombadil.infradead.org;
	Fri, 04 Dec 2026 03:19:53 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Cc:To:In-Reply-To:References:Message-Id
	:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:From:Sender
	:Reply-To:Content-ID:Content-Description;
	bh=A/f7zIsFvh//CAFfe9SoBpsUYm7vtbf8yvfJVyosCf8=; b=All+BrcfeJaz+vPmC8QvIlPIRq
	jCGM2qpYZjocZRtyEMk/T0srFYOd6XYygrgQLu14lyJfpIxSUnYWF4elVNSLQuortWR4g3TxAhAEx
	WK1NuS/L6JV3arzvQtLd07LlIzZqXClXX3DxBmujTXHCA3+x/Et+HNf+0JpKXWi0h5fNLw3FhZ656
	C3k5Z/o5+U3pR3PvcGaj4DI6dr2SuUOHrmAgoApJxTfTkRP2JgNcs65njwPxYh1i+G9scheG9l4F7
	Ri7eC256RbotQ8MC28x4jqMhvJLma4507tBfZvyqT4NxwJXzfWb1RM9h6VwGIoENDUFV48IbvW+lR
	IHYTI6LA==;
Received: from mail-pf1-x433.google.com ([2607:f8b0:4864:20::433])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJph-0000000200i-2XoH
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:40 +0000
Received: by mail-pf1-x433.google.com with SMTP id d2e1a72fcca58-8cda7e349b5so23288b3a.0
        for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 19:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354367; x=1796959167; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=A/f7zIsFvh//CAFfe9SoBpsUYm7vtbf8yvfJVyosCf8=;
        b=G1aILA5X93uIyDDkgHBbOcbRU1Enj1cvExKnPFtqF6HKMP0TEJBQsq11YGxBkmq5pM
         RUaDSD5a24N0wZUvc3C5OchLSbl2LXJRd+TXzijjfSwRhyfVgtZA27AzZhJT3Gbzu+V/
         PhKSa3i5AG6H8yLGLcqIgDH1PsVuDBCwHiaknfgvNM+ivSeSoTKG7Ds2JyQW9JHIQs4O
         sAziU8J9om89PczZDUsX/MHRsLeWQQc2lVm9uOS3eEhDJ2Mr9yj6DM98wjR5vihjZrVC
         RMAwHlFZOttAHFifm6paRR0d7Cs5iulSvicytV8RD05uZOWXzQiWBKcxMpY4W9ParZKY
         TB0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354367; x=1796959167;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A/f7zIsFvh//CAFfe9SoBpsUYm7vtbf8yvfJVyosCf8=;
        b=UHYxHeuSrPxCDI48rt4X+WaJ2njUnJ+ZWKPNa4/GE2OkzVIBUuf0ZqkB8QMjLmr5uL
         B88nAIjnJrYpV09NspPcE1+6EJRpRgIg4IuAFvRTYwlEFhlWOFY8zOkz7iDRMDnBr1Bx
         Uospig/n3Ksph2DaW0+22LSgOPrwux9xaQ8Pyj6hTyuyAXzLn8i1QYU/uVi5nH+gPume
         EH28idueAJx4y/HAfKWpI7RUUKhNkWKTnUcUGY5J2JQ72oIpkxlRCxHtmTsbqlcAw40k
         gOeEfNELkkR0Eg53aeg2Rtq0/PDjEQcyv6DhZNptjSE2fD3Ur+6zRQQQvTdX1JgmsM2J
         pxqA==
X-Forwarded-Encrypted: i=1; AL+hErEMb2x0C1YTVze0PaStx4zH4ak7FhaeXbq5GgP9/3pgzgDHA2SuhUrOIlI5oWxF732dv2bLzimC49c=@lists.infradead.org
X-Gm-Message-State: APuU4Z/ZQLvrwFLpIO1QDWGlbSYjtvLGHTk3DNMb4VMv2udKCqJusnFc
	omu6sZkmsguupZsxdL6fiHtuku54R0viZPrC9pHepuOXmEuZaJARWhguLqgHbKlnFHA=
X-Gm-Gg: AZFdTZd7kpY0BGEYRtyShe0CODXs1RgEPm7lJmL7gRMUq/xbYYdypz3FmMvEYUvq8+/
	ILnRAnE0K8/Blgl/UISXSuv2xoTuA13mcdDtyQECQt0or87OgfWOVPfqxHCtpyAsmuimGvdg4qy
	7eTy8tVLio79CU57aZYKMhP+rGt6q8T7zN9+A1fnLP//0bur4hNh/jJZB+e8XbgqLocMCQtVP2G
	P+S2RiZ8rFV5fm7WXQPa38c/W0ZiPasME0WN/UFVdCTHF9v9EGIFr89YXmIdDzoh9cYMXSqzJ9L
	lKuiZoJyd/zWDqbd3UKe6oYOcYBnQo87uYUZjYsQF2C9vDRan9w8p7hDIPVa8Mwtk1QKhucbbi/
	tr9qSXRopsRgUr1Rkseii3iIVQFbuY/I1FQDkQDCEMwP4eEZNn4YBY2KXyH5ayVvkUCZ0UBi6YF
	ETsm1LQYIDFB1pBMYWZUOtU7oDhAgAuIptj8biSJrqyNm9sJYPtcUF7CqcE5zrNPHTA2TNZpZU4
	3hLTgl4NMucysooqgZBORdOliqSp/vU3Shg/BjfFSB/rG3UbwPsSNrb7P1oSnlLFhv4mgqUDCyz
	7WAtJoy7eDPIeVye2MW0M2GjK3Jx/NaYaA8ze7qF00MMqvQEnfnkf/xi4CMFsHqe1swiDwXnOdL
	ks7msafxlucxf94ofTrx3
X-Received: by 2002:a17:903:388e:b0:2ed:4b23:c41b with SMTP id d9443c01a7336-2f1ba0ee4e8mr10263665ad.3.1796354366252;
        Thu, 03 Dec 2026 19:19:26 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:25 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:56 +0800
Subject: [PATCH v9 06/10] phy: rockchip-samsung-dcphy: Explicitly request
 exclusive reset controls
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-dcphy-rx-v1-v9-6-fad1cfe7f536@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=2028;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=EoR4W8V4/5mNIEtrKUNQbS1HekuiTOQnEYbc1lb5h7o=;
 b=10KX4h1/iCxB8+nFSknenrAUFDMm68RVHv5OOX7PxRSzrKEFv73DnaVcg6Rviwas5pK08dMEb
 9SdpayS4HIAAwxg+REPt1J3R5ZuCE12CiUtuUfbN86kFPoxkCfZqqGj
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261204_031937_662036_61A4827A 
X-CRM114-Status: UNSURE (   7.30  )
X-CRM114-Notice: Please train this message.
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

Since the reset controls obtained in the DC-PHY driver are exclusively
used by the DC-PHY, use exclusive reset control request API calls.

No functional change intended.

Suggested-by: Philipp Zabel <p.zabel@pengutronix.de>
Signed-off-by: Jason Yang <jason98166@gmail.com>
---
 drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
index d6acc3e2d448..4685a9dead6d 100644
--- a/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
+++ b/drivers/phy/rockchip/phy-rockchip-samsung-dcphy.c
@@ -1596,22 +1596,22 @@ static int samsung_mipi_dcphy_probe(struct platform_device *pdev)
 	if (IS_ERR(samsung->pclk))
 		return dev_err_probe(dev, PTR_ERR(samsung->pclk), "Failed to get pclk\n");
 
-	samsung->m_phy_rst = devm_reset_control_get(dev, "m_phy");
+	samsung->m_phy_rst = devm_reset_control_get_exclusive(dev, "m_phy");
 	if (IS_ERR(samsung->m_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->m_phy_rst),
 				     "Failed to get system m_phy_rst control\n");
 
-	samsung->s_phy_rst = devm_reset_control_get(dev, "s_phy");
+	samsung->s_phy_rst = devm_reset_control_get_exclusive(dev, "s_phy");
 	if (IS_ERR(samsung->s_phy_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->s_phy_rst),
 				     "Failed to get system s_phy_rst control\n");
 
-	samsung->apb_rst = devm_reset_control_get(dev, "apb");
+	samsung->apb_rst = devm_reset_control_get_exclusive(dev, "apb");
 	if (IS_ERR(samsung->apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->apb_rst),
 				     "Failed to get system apb_rst control\n");
 
-	samsung->grf_apb_rst = devm_reset_control_get(dev, "grf");
+	samsung->grf_apb_rst = devm_reset_control_get_exclusive(dev, "grf");
 	if (IS_ERR(samsung->grf_apb_rst))
 		return dev_err_probe(dev, PTR_ERR(samsung->grf_apb_rst),
 				     "Failed to get system grf_apb_rst control\n");

-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
