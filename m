Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CABC660A2615
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 14:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=v1lOpfP4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=e7z42Nx9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=SKNi9ewj
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=D8KBgezFlFo6qp4D/p+Rmik3X9Uj2U4s1EKzv+vFQGg=; b=v1lOpfP4O0NktiViP1qbbFLBTk
	eToYEdW11aDyL6S2sWnkn4wGsg4nZozFlkEwcJ0dmkYJNUghJU2ePULeWEqLpZwUqTBGxqK+a2pgi
	DGWtIVh3x5E56McAPqUrUUK8/KsuopwTPyhvaY1CECD5FqXPvFj+kKdQd8NOgaPcDwyTprOOfDIoi
	gi2/giCRCWh+TKls8JAEPEJEmAZzUUvTIqe8X7lUhjIEwWrdS8lZB2ca+X2hFKaKG38W4ebMByery
	Kx3gu8JKG+E38+vW6tRzVMtDoZA535mVE5pZLxBFgPqBQd5NfW8XMENHwuvjkybfaAhNGbq5skVjw
	z32aaAgQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfcR-0000000FeG6-1Ul0;
	Thu, 10 Dec 2026 14:59:39 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfcP-0000000FeDU-0Him
	for linux-phy@bombadil.infradead.org;
	Thu, 10 Dec 2026 14:59:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=RsWsHzJ+zhhDj/dVglmqlrwZAsLWc7t6I5YQWK/Mt6M=; b=e7z42Nx9I+lXyqRFdpirn9xqvJ
	I4dPb7fDTMYC+sW+VFc4GKBNnEGV5abLBvZShcWm1QnmoW+Y9MM0ubHG2fIMh3Rdy3QaugBNHJWaE
	4ZZVaUvGChasxsziJWyAAUJZM+ellQQJWWARS2Z+78V7MOljbQJoqzZxFDo8stDUH4SzLcOQcgu7T
	M1dDg1hzMuW8IvhxF/qX7WShhRSJgn0vPE19RoP5JIymYrCnQOFQQKkruaIqtXivJfozQSS9ca/LA
	4LhHH/ykINtjWeeYKr7Rc98M70Vt3+IjiGNBG0OG7t8j4T3pW6MLFYNXey3NBm7zyHTikEvliHNIU
	tIRB7paQ==;
Received: from smtpout-02.galae.net ([185.246.84.56])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfcL-00000001ml0-45bD
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 14:59:35 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id C58D11A1A15;
	Thu, 10 Dec 2026 14:59:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 91518604ED;
	Thu, 10 Dec 2026 14:59:32 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id C523211ED12BB;
	Thu, 10 Dec 2026 15:59:21 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914765; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=RsWsHzJ+zhhDj/dVglmqlrwZAsLWc7t6I5YQWK/Mt6M=;
	b=SKNi9ewjXz4wqGlDBxQtUWPIWdQoQVoi8pW/WT6+nrkytcnGJheBl3ne91/NGCdXD5GO7v
	QBESNkYAtz+MUX4KrKHL/8fWhuMpjdALI9jpTtNCk0mbQ+pF2OJFmA4yHn1bJ9MADScLAR
	c8U3bG/z7FBdhXZm9Y7RcMIY2+QDP1ulSg8qaa1DPkS3WKmrw3NQsEalRNf2yyNIx6+V44
	lT4nz/1jTNFWsLzOQLPRP5DuW6RrwoG3I3MHH1tGrxjNPN0XAOa0qHPaQBIxWCT40xoHLk
	1RTqPCnQGtGiS8GOyhp5z2ggvL7zxOZUu6eMMMqhZa6pHH6ePcGGMe7DaGyGzQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:22 +0100
Subject: [PATCH v3 14/21] phy: cadence-torrent: factor out DP PLL frequency
 update
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-phy-cadence-torrent-ng-v3-14-2ccdd4be45dd@bootlin.com>
References: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
In-Reply-To: <20261210-phy-cadence-torrent-ng-v3-0-2ccdd4be45dd@bootlin.com>
To: Nishanth Menon <nm@ti.com>, Vignesh Raghavendra <vigneshr@ti.com>, 
 Tero Kristo <kristo@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, Andrew Davis <afd@ti.com>, 
 Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Vinod Koul <vkoul@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, 
 Swapnil Jakhade <sjakhade@cadence.com>, Milind Parab <mparab@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Abhash Kumar Jha <a-kumar2@ti.com>, 
 Thomas Richard <thomas.richard@bootlin.com>, 
 Gregory CLEMENT <gregory.clement@bootlin.com>, 
 =?utf-8?q?Th=C3=A9o_Lebrun?= <theo.lebrun@bootlin.com>, 
 Tawfik Bayouk <tawfik.bayouk@mobileye.com>, 
 Vladimir Kondratiev <vladimir.kondratiev@mobileye.com>, 
 linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 linux-phy@lists.infradead.org, Benjamin Robin <benjamin.robin@bootlin.com>
X-Mailer: b4 0.17-dev
X-Last-TLS-Session-Version: TLSv1.3
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_145934_415873_D938B829 
X-CRM114-Status: GOOD (  10.72  )
X-Spam-Score: -0.2 (/)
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The initial DP PHY configuration and link rate changes both select VCO
settings based on the reference clock and program the associated lane
rate registers. Factor this sequence into tp_dp_update_pll_freq() and
call it from both paths.

No functional change intended.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 40 +++++++++++++++----------------
 1 file changed, 20 insertions(+), 20 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 92f8c7ab55f1..2c8971388688 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -1181,6 +1181,23 @@ static void cdns_torrent_dp_pma_cmn_rate(struct tp_data *tp_data,
 			     XCVR_DIAG_HSCLK_DIV, hsclk_div_val);
 }
 
+static void tp_dp_update_pll_freq(struct tp_data *tp_data, struct tp_link *link,
+				  u32 bit_rate, bool ssc)
+{
+	/* DP Rate Change - VCO Output settings. */
+	if (tp_data->ref_clk_rate == CLK_19_2_MHZ)
+		/* PMA common configuration 19.2MHz */
+		cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(tp_data, bit_rate, ssc);
+	else if (tp_data->ref_clk_rate == CLK_25_MHZ)
+		/* PMA common configuration 25MHz */
+		cdns_torrent_dp_pma_cmn_vco_cfg_25mhz(tp_data, bit_rate, ssc);
+	else if (tp_data->ref_clk_rate == CLK_100_MHZ)
+		/* PMA common configuration 100MHz */
+		cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(tp_data, bit_rate, ssc);
+
+	cdns_torrent_dp_pma_cmn_rate(tp_data, link, bit_rate, link->max_lanes);
+}
+
 /*
  * Perform register operations related to setting link rate, once powerstate is
  * set and PLL disable request was processed.
@@ -1221,18 +1238,8 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 	}
 	ndelay(200);
 
-	/* DP Rate Change - VCO Output settings. */
-	if (tp_data->ref_clk_rate == CLK_19_2_MHZ)
-		/* PMA common configuration 19.2MHz */
-		cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(tp_data, dp->link_rate, dp->ssc);
-	else if (tp_data->ref_clk_rate == CLK_25_MHZ)
-		/* PMA common configuration 25MHz */
-		cdns_torrent_dp_pma_cmn_vco_cfg_25mhz(tp_data, dp->link_rate, dp->ssc);
-	else if (tp_data->ref_clk_rate == CLK_100_MHZ)
-		/* PMA common configuration 100MHz */
-		cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(tp_data, dp->link_rate, dp->ssc);
-
-	cdns_torrent_dp_pma_cmn_rate(tp_data, link, dp->link_rate, link->max_lanes);
+	/* Reconfigure registers associated with link rate */
+	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, dp->ssc);
 
 	/* Enable the associated PLL (cmn_pll0_en or cmn_pll1_en) */
 	tp_reg_set_bits(reg_base, PHY_PMA_PLL_RAW_CTRL, pll_mask);
@@ -1590,14 +1597,7 @@ static void cdns_torrent_dp_common_init(struct tp_data *tp_data,
 	 * PHY PMA registers configuration functions
 	 * Initialize PHY with max supported link rate, without SSC.
 	 */
-	if (tp_data->ref_clk_rate == CLK_19_2_MHZ)
-		cdns_torrent_dp_pma_cmn_vco_cfg_19_2mhz(tp_data, link->max_bit_rate, false);
-	else if (tp_data->ref_clk_rate == CLK_25_MHZ)
-		cdns_torrent_dp_pma_cmn_vco_cfg_25mhz(tp_data, link->max_bit_rate, false);
-	else if (tp_data->ref_clk_rate == CLK_100_MHZ)
-		cdns_torrent_dp_pma_cmn_vco_cfg_100mhz(tp_data, link->max_bit_rate, false);
-
-	cdns_torrent_dp_pma_cmn_rate(tp_data, link, link->max_bit_rate, link->max_lanes);
+	tp_dp_update_pll_freq(tp_data, link, link->max_bit_rate, false);
 
 	/* take out of reset */
 	tp_dptx_deassert_phy_reset(tp_data);

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
