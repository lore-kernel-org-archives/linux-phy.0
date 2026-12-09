Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C498606A334
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 10:41:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vhpf0gUF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AyIKJ7F4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S5ZafQ67tYWhFSAa7Pt9isul8NkQ/tmnNDzkOeiGurY=; b=Vhpf0gUFaIM++QwY4yL5NkB+K1
	Cf4vYGrZi3fyYIicyUVU6VgcAe8lNBgGhlPSNi+uCakvAAMOhMcnHCXohzA4pBzA1DknE/mVI9Bgm
	4ey4ItDOwXVEEbHOcPr7nRRZWy85M8obtyJv/fZP2pPpJsKOtDmCKNR34gDPmC+7Wjx290ZxRWB26
	R0DJb/OCJf4FiYlIXtqWFxhueaeYL9OkgIwYGenARSfkDAy2ZeWq1BQXkq5P+x1kdX9jgRLZ+oqra
	OwjcT/O3rYKNvfddkxDWNUFXhcnnlyMJi51Gv/XfGuvzN1nooDK8stsqF4D5avTifT4rqD2COfSGU
	3tChcj0Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6x-0000000BcBN-3dwi;
	Wed, 09 Dec 2026 10:41:23 +0000
Received: from mail-dl1-x1234.google.com ([2607:f8b0:4864:20::1234])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6s-0000000Bc6a-0uBI
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 10:41:20 +0000
Received: by mail-dl1-x1234.google.com with SMTP id a92af1059eb24-1b5ffcf1681so576962c88.1
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 02:41:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812878; x=1797417678; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=AyIKJ7F4rUAEVo4O/w7BbFaTr4C0cAVe9bZjlAaL6aJIcorq+LAqk7M0kBfVv3d4kd
         zLNq1Oh8SA3bc6i3vgTDdaKxOtbC6u+9SqLZeTX+m59P6oqcvq2QX2EjPsR8b3SGPXW3
         jRDBK6hnVnLk3U2ct1B4wdHiXNZBT/XtE6HxOyAA5oSYYdKahovaDa19IvddZ8tFWP2Z
         CUmUKuflZgPlf0umcHsm/67lqnZInj0uAGqjQDNwh1eZIv+05dWdL6ZJDoNxkQJvZVwZ
         kZm9CygPzOAx47B3HHykt+WzUmwaCXLVkcDpB30N0X1AybvxuiseXPMwjwnqXeuCh43W
         O1gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812878; x=1797417678;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2G5+C6FJ0gvmSkJ6vu6+eQ8KlQsBdrxfFtGbbxGX9n4=;
        b=ie2jYp5Fjm7BUZ1VMJBEVsWdd9bwVXxfiKyLzwM/Zwjlk+hfZcb7hJJGiAQpV7s3BD
         5nlKdDBfb/XPdBHPS0H0iBlzOCJ4eMHmHoouYxHmNi1Jf74kTzMTCAsvRBvq0Gs+YdyF
         3m4jDpuCrgdOonmQrgEVL08unsRFTq7nM+EfhbV97c7dSoKMn1SlRkW49eFt1FV6Nb4H
         f821Bl30YyREFCJVwNd6uwM3epPRYxuVUbpPLRfNwbBGR9RuQeY0YmlooX7kO4KhoDre
         lzCfxJhKmlJBUJPv4rm2gd2CK9pcV4R+wo00YMytgp4TP9tNc8h0u9FfOxubikpaD396
         yIkw==
X-Forwarded-Encrypted: i=1; AL+hErHujD6wviQ6lWCkEAImWyqVqjruzo3OMKM8bGbtowTILPXN9a0HXaJ2Vo43NF+8pQewKPHVRxyG0aQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z8HFklcaq1FLBhtqgnhmlFc+Lj73non5VYZhC7gZJ4q3PEEoOIx
	AUuT3yhGoZBsBoSQ5nhvGlbnKjgQoLhnLUtdEd7+OOU9F57C734PU843
X-Gm-Gg: AZFdTZeVrZZcPYbfuGGoSk4fUc8sAdFiFon6YhpjDExHzdux9nU9f43Wk97RQmgZHaV
	iogAuF09QoSbx/yeUwTVmVVIwg5ybzW8/hGwVQQaPZcLkDQKU9OnCsRzLH7T4EnefoMBK2X9G/V
	RpEUjabW0iebBNbK/HCfR+/dl2Tacw5yezUybLk2FAsyNNJ59HruZbBMc4DIhWqs9qVVv94Xw2b
	oq0oVFlkkZ+1Rpp7S/8e5MK2xIcQ4KWFdGmUNU2lpTYuqrqekM6/7vc6vAp/gGetrFutxCIE98r
	CpuvVNt6aQmzSBSp3LhgTfKMC0wbwIwvkL4gk69xnCOsztpSKZR5rTedeggDKfG2inUFgJw7qhW
	UG+QcCUEYLWgwTmtg9tTsZocvAwalC54xxKDTkejCXZQLLUmFYivg3UaXymFoTx1hDPFFLd8JTp
	zZPkqZUiXHInWO32p8TcCyaR0/gEayZ0lQCSvvvJSpLpQWuh9Ea4grdzRUDIhRcqA+Xa8mdcnMO
	Qjt7K+sk1hvh2Aofa+YnJTiMlwpk93Z2p7Hn8YAbL5LkLP/K7QSQIMobgSP8uFvo9iJrjn4UZam
	HASscuGJ+UyhuXhkJOWh9t41HfUYehbq1C+loN34dmL+pD4bOc8eWGgxbIrlzPv3xz03Tx9C1Va
	02QIYoxfbCHDeAIsjruKSlsBxeWnomVHwgTQlpijQxv/Tj+o=
X-Received: by 2002:a05:7022:b194:10b0:1b5:4aba:b087 with SMTP id a92af1059eb24-1b5fe6ff4dbmr1801429c88.3.1796812877551;
        Wed, 09 Dec 2026 02:41:17 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:17 -0800 (PST)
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
Subject: [PATCH v3 2/3] phy: sun4i-usb: clear SIDDQ before the PHY reset on A733
Date: Wed,  9 Dec 2026 07:40:24 -0300
Message-ID: <20261209104025.84201-3-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024118_512763_573775B6 
X-CRM114-Status: GOOD (  18.02  )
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
