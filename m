Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E24FD606A32E
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 11:27:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dBZJv7ek;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CG5NbcGg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S5ZafQ67tYWhFSAa7Pt9isul8NkQ/tmnNDzkOeiGurY=; b=dBZJv7ekvRU9B2umQuAAH6hgFz
	zKUPxFwawbbyHT1bGFz7SUZ1mGHBjI/AV6TDN2n25lsg9hWtN87PlBOR2kqhWgkTTBA8ydqNqFo7d
	1Ed5p8Oy0+YANmQ0PVGeGQKlb2jv6ARDiqkOeilHFRIaV9FHZ2HprVf6tYoIkIzYiH4/Q2k7rs50n
	+s2NSzA0b9vIIC0qbAgVKp7HSI/z55iU5sFdG3yARyEYNV8TeTY1TYZvcWU4gaZok06BIlBgd+b7f
	ZkIXGRIkDRQONla4V08FmVO7htFxL7Lr9IUTIqsSITle4Q3VX3JxVdVz/7IBNIsF2OosffrFejZRl
	RqiwJl1A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcIe-0000000ElF2-3Ft5;
	Thu, 10 Dec 2026 11:27:00 +0000
Received: from mail-dy1-x1329.google.com ([2607:f8b0:4864:20::1329])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcIC-0000000Ek9c-3m2F
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:45 +0000
Received: by mail-dy1-x1329.google.com with SMTP id 5a478bee46e88-389abda70cbso2696311eec.0
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 03:26:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901992; x=1797506792; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=CG5NbcGgyk1/QRhLgICBsU+S/GVrgIRxa8SJ1hSMlHtAa6y0MEKfJ+LifK4XT1gfW/
         9QMxEjL9nn/feu0gR1SE/vg/vEy3mx8azvzNKBAIvJWDKw1L8h+cSZ8iYrnkQMOMj2HJ
         ETKES2bODmwG8QyRU5k78+c7TX6v+a0Yg/XS3HsRtfJCRMgzBuETy8GDv9qwLXNX3UuY
         JR6o8Nz65HyVRRLjeVfJqaKnzeMCiwDtd/BJrDh1NcDKHJnM+7nFtzF815QZqlqqb6nU
         8U32xXvFvVGOMlQSMagpM1j0dhmV0oEgJ2K3T78FNm2z9Gx9P3RBuyKQwEjmP7ffKu+C
         sBzA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901992; x=1797506792;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=fYivGEwBTAH5JSrEsWLmdQj8210brr8CCe4DRtzXyQVsJOQCfq74f8TAsyuhSVCi4R
         5mLi/kjP6ErS87UQiL8x7UvlsUsbP285rPwG8KV7scb2CsxjaGyo4XS59pcOwS1S8Qun
         0+lRMyCCqBBOkFCm357QyHC4uTDqsEFpcNG0uI+mNg0w+hiZlbm0PomgDNDbKHZ9bdO6
         4+7OvmqDa3z2TUOqsXzLumXs13CqMIPQae7r0PvUqb3OfvzTO89tLYfRYdqpv1E+yLUx
         /u0XxWChGZFNlbPTtsk2rgedNVJ/GpVenTX319brgPFrsFYGa6zz2X83QlYosBl6qACs
         HF4A==
X-Forwarded-Encrypted: i=1; AL+hErGKUffd0jz5iZpAlo2mxBefxwUiH+xVTxotc3GmpY7hQDZOAJflTfj5qKuuNCmr0HnMCc+cWGq3UlQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uH5S5w40f9y//u8hwm4s0wANcayq/Q36oeA1VvQMSpzwZkO0PUQ
	PvpITPItIfIBdf042lz00ap+r263FlhWsH0qYIZUa7K/+iS4EPVQ3RH5
X-Gm-Gg: AZFdTZf0xnaGWH36+4DpxBqjoU7b28q/dndxVcEe6hAAtCIj/6oH4Gzo6i99NzXAQo6
	vYZGh0pI/FKKQEyu8vaEOEamdybOKBjd1safTmq0KTCIXUbEse6Y2KeMfK5fLgvxECEgK8RZmQp
	Pz03W3dYku1XG13ERmWEfZgQEQeu03iRnGOsz26/JNDJm7J8bwd2ItvbDQu+FBQJTvTg0IONOas
	Ez3wy9HHMl/4wTgo7vgZkt/05R+GE8BjseHRGfIBDQ5+TxklVZZVTCT7SSxMB46orKTJLDLal03
	kKR/CWTHTnU4H1B00Jq0GZRGNQf+6d/r+rttROplJ2BU1sSdjOcGhcRU1VAO8f6whnwxBx60gNI
	/3MGfmKKe0azn3jnUUkr2qB42DCiREtZrprf/n54RLqbq3t8W3T+IAlckqJf0wjLmQA8bFSXR5f
	E6gL4mulQGx4paliE/cnSS7KMlLvk4U2aqIKK+SM6ukRmkoc4+8o8u1Zm5n6mZTZ8YME5e0r2g1
	DTB7IOBSS9DsrLXuf61Bg/p1MdzKnSdbd9suM7EhwOiFbwkPF6tiA1xBIPjmKSzPQZihUfrwXd0
	5wkMLOQXBjx9nCnZx4HU4m6WHTPKF13ow9O6FdCKnNVvx7wgwCx8BXsUfxPiIKcearklMmFI/8j
	iQJ8lCj2TFsLKbuyi80GW7duhk/p3GVvJQxValtje7mtDB3wJ
X-Received: by 2002:a05:7300:2148:b0:387:cb1:2214 with SMTP id 5a478bee46e88-389bc5fd6femr8090914eec.22.1796901991897;
        Thu, 10 Dec 2026 03:26:31 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:31 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org,
	Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Subject: [PATCH v4 2/3] phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
Date: Thu, 10 Dec 2026 08:25:56 -0300
Message-ID: <20261210112557.36960-3-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032633_147377_AA778FEC 
X-CRM114-Status: GOOD (  17.95  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sun4i_usb_phy_init() deasserts the PHY reset first and clears SIDDQ in
the PMU HCI_PHY_CTL register afterwards. The order comes from the H3
support and the reason for it isn't documented.

On a Cubie A7Z (A733), the Wi-Fi module on USB1 sometimes came up
at full speed on the OHCI companion and failed enumeration with -62.
This happened in 3 of 40 warm boots with a separate local PHY tuning
change applied.

With that tuning disabled, the current order failed once in 31 warm
boots. Clearing SIDDQ before releasing reset had no failures in 60
warm boots in the same interleaved run, or in 10 cold boots.
Why the order matters is not understood.

The vendor BSP clears SIDDQ while the PHY is still in reset, in its
common host path.

Add a config flag for the early clear and set it only for the A733,
whose config is otherwise the D1 one. The other SoCs keep the current
order: the manuals don't specify one and they weren't tested.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Alastair D'Silva <alastair@d-silva.org>
Tested-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 35 +++++++++++++++++++++++----
 1 file changed, 30 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..c918085a9281 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -105,6 +105,7 @@ struct sun4i_usb_phy_cfg {
 	bool phy0_dual_route;
 	bool needs_phy2_siddq;
 	bool siddq_in_base;
+	bool siddq_before_reset;
 	bool poll_vbusen;
 	int missing_phys;
 };
@@ -253,6 +254,19 @@ static void sun4i_usb_phy_passby(struct sun4i_usb_phy *phy, int enable)
 	writel(reg_value, phy->pmu);
 }
 
+static void sun4i_usb_phy_clear_hci_phy_ctl(struct sun4i_usb_phy *phy)
+{
+	struct sun4i_usb_phy_data *data = to_sun4i_usb_phy_data(phy);
+	u32 val;
+
+	if (!phy->pmu || !data->cfg->hci_phy_ctl_clear)
+		return;
+
+	val = readl(phy->pmu + REG_HCI_PHY_CTL);
+	val &= ~data->cfg->hci_phy_ctl_clear;
+	writel(val, phy->pmu + REG_HCI_PHY_CTL);
+}
+
 static int sun4i_usb_phy_init(struct phy *_phy)
 {
 	struct sun4i_usb_phy *phy = phy_get_drvdata(_phy);
@@ -270,6 +284,10 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 		return ret;
 	}
 
+	/* Some SoCs want SIDDQ cleared while the PHY is still in reset. */
+	if (data->cfg->siddq_before_reset)
+		sun4i_usb_phy_clear_hci_phy_ctl(phy);
+
 	ret = reset_control_deassert(phy->reset);
 	if (ret) {
 		clk_disable_unprepare(phy->clk2);
@@ -321,11 +339,8 @@ static int sun4i_usb_phy_init(struct phy *_phy)
 		clk_disable_unprepare(phy->clk2);
 	}
 
-	if (phy->pmu && data->cfg->hci_phy_ctl_clear) {
-		val = readl(phy->pmu + REG_HCI_PHY_CTL);
-		val &= ~data->cfg->hci_phy_ctl_clear;
-		writel(val, phy->pmu + REG_HCI_PHY_CTL);
-	}
+	if (!data->cfg->siddq_before_reset)
+		sun4i_usb_phy_clear_hci_phy_ctl(phy);
 
 	if (data->cfg->siddq_in_base) {
 		if (phy->index == 0) {
@@ -1013,6 +1028,15 @@ static const struct sun4i_usb_phy_cfg sun50i_h616_cfg = {
 	.siddq_in_base = true,
 };
 
+static const struct sun4i_usb_phy_cfg sun60i_a733_cfg = {
+	.phyctl_offset = REG_PHYCTL_A33,
+	.dedicated_clocks = true,
+	.hci_phy_ctl_clear = PHY_CTL_SIDDQ,
+	.phy0_dual_route = true,
+	.siddq_in_base = true,
+	.siddq_before_reset = true,
+};
+
 static const struct of_device_id sun4i_usb_phy_of_match[] = {
 	{ .compatible = "allwinner,sun4i-a10-usb-phy", .data = &sun4i_a10_cfg },
 	{ .compatible = "allwinner,sun5i-a13-usb-phy", .data = &sun5i_a13_cfg },
@@ -1029,6 +1053,7 @@ static const struct of_device_id sun4i_usb_phy_of_match[] = {
 	  .data = &sun50i_a64_cfg},
 	{ .compatible = "allwinner,sun50i-h6-usb-phy", .data = &sun50i_h6_cfg },
 	{ .compatible = "allwinner,sun50i-h616-usb-phy", .data = &sun50i_h616_cfg },
+	{ .compatible = "allwinner,sun60i-a733-usb-phy", .data = &sun60i_a733_cfg },
 	{ .compatible = "allwinner,suniv-f1c100s-usb-phy",
 	  .data = &suniv_f1c100s_cfg },
 	{ },
-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
