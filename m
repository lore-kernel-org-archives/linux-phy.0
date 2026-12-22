Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF67606A33B
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 16:47:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=t2BC1vxB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Dbf7ZjJn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=0udhnSqT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jEsUpiOGcCyDY0LEntucLivvaWZ9VCu+48v76P1J83o=; b=t2BC1vxBjWx8n/akdEhaQ1fZho
	0Bk5/wtBnq+tfvdpVIS/D14jd5c/2uurisZpFD48gWxmvDA3gM0x5fay3etCS/Kf2y1WMGo7fHQJu
	u4J5LXNxECwxBoaAiDPq6kSnVfFN2IMdyfviRmSk49siZt2+ykgVVwXEeS7HHkc/e63ENyqbVW/rL
	UaeEOdhqBWNN68dM3yBo3QK6iyiWUvHRy3bBtSLTljPaVh45U+OS1i8WepjDAV8XjmbG3CxFPtxo6
	lISTKav/zxbPTkQs0SL9V127aO0CWe6TqbjORgOlJg6mASgplnSw9gQHXCpeOzhln9i1dO7gQa2MJ
	DXJcnQgw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg316-0000000B7My-2X3s;
	Tue, 22 Dec 2026 16:47:12 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg312-0000000B7IU-42iu
	for linux-phy@bombadil.infradead.org;
	Tue, 22 Dec 2026 16:47:09 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=hFBBBHWG+8yC9vvHwjI2mpflD9xavHyHyI0h91vX9io=; b=Dbf7ZjJnJomt6MaZgzegJkZuxJ
	K8Sz6O0zZ6vh4BY991LkThcwd3nSiRRqECupDCMCSm8qKTGcnutBlhVnnh0MyPg0YC0JnZNHG9+R3
	2bWgyUd260qSjSXuzLz84seJFQrikww3EX/6P5HAmUvyoWnz7LUbxy/U4iAVprs8T+U6bqCoW76X/
	8DDh71X1tqza+BO6G1gJBctJyysaMX4jvuZt3ZyrLpTiS4qXreOInRBNSZ8DPkuYrnAvJfrbhn4Du
	RQXVuRBkXcZCv+uvyoHOIke1XYtyuAg2O12rsZTpE/hKJWE7PaYPznkkDiePwAR5rvrQ9flP4YJP3
	1CCz0yug==;
Received: from smtpout-02.galae.net ([185.246.84.56])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xg30z-0000000BW0o-0IIJ
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 16:47:07 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id DF3B61A1B87;
	Tue, 22 Dec 2026 16:47:03 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id B3296602E5;
	Tue, 22 Dec 2026 16:47:03 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3A80C103C1215;
	Tue, 22 Dec 2026 17:46:56 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797958021; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=hFBBBHWG+8yC9vvHwjI2mpflD9xavHyHyI0h91vX9io=;
	b=0udhnSqTDpNVDwCyOdWbRPyozTUnDgQhBvNRHyuBgn7ZubLW5OEOnbd0aY/u8P1C6YPLLG
	QWs7dMoiaParHrWcDo46bK6yliUZB8ymn+yyYzn+au2fY7dDYOihOtEEr4aKMf6h5yy/MP
	n8UEDa7FyMyGJybNyP3/EJySk93sK5bCDWpb0EkTKm3nNSOz9W7nd5+gMusHT3W0uwegkm
	lDwaxF4tH7bzZWTyXMSyfNZlsofB90kwaqJ40KsBT/ov1WMX9c7CgBCJB+TE5VTkZWx/d3
	PNowrwtySwhPuW9YaLfxBVO4vi7PGhfiXzMYw15+D1sTO8wmv2/7GaHcaXwgtQ==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Tue, 22 Dec 2026 17:44:52 +0100
Subject: [PATCH v4 19/22] phy: cadence-torrent: track current DP link bit
 rate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-phy-cadence-torrent-ng-v4-19-5319a401a2e0@bootlin.com>
References: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
In-Reply-To: <20261222-phy-cadence-torrent-ng-v4-0-5319a401a2e0@bootlin.com>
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
X-CRM114-CacheID: sfid-20261222_164705_430763_D8508228 
X-CRM114-Status: GOOD (  22.30  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The DP link rate and SSC mode configured through phy_configure() were
lost when the reference clock was not initialized: tp_phy_configure()
discarded the rate request, and on resume the PHY was re-initialized at
the maximum link rate without SSC. The link could therefore not come
back at its previous configuration after a suspend/resume cycle.

Track the configured DP link rate in the link structure instead of only
its maximum. max_bit_rate is renamed to bit_rate: it is still
initialized from the cdns,max-bit-rate property at probe time, but now
records every rate programmed through tp_dp_configure_rate(). The SSC
mode requested by the caller is likewise recorded, unless the link uses
an external SSC, in which case internal SSC is never enabled.

The new tp_dp_save_rate_cfg() helper stores this bit rate and SSC
configuration so it is kept even when the PHY cannot be programmed yet
because the reference clock frequency is unknown. tp_phy_configure()
now calls it instead of ignoring the rate request in that case, and the
configuration is applied later by tp_configure_links(), which runs both
at probe and on resume once the reference clock is initialized, and now
restores DP links with the stored bit rate and SSC mode instead of the
maximum bit rate without SSC.

tp_dp_update_pll_freq() is simplified accordingly: it now derives the
bit rate and SSC flag from the link structure instead of taking them as
parameters.

Since bit_rate no longer caps the configuration, tp_dp_verify_config()
now rejects link rates above gphy->attrs.max_link_rate (the value of
the cdns,max-bit-rate property), on top of the existing validity check.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 58 ++++++++++++++++++++-----------
 1 file changed, 37 insertions(+), 21 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index eb60ab99a678..9785c453524a 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -348,7 +348,7 @@ struct tp_link {
 	u8 mlane;
 	u8 num_lanes;
 	u8 max_lanes;
-	u16 max_bit_rate; /* Maximum link bit rate to use (in Mbps) */
+	u16 bit_rate; /* in Mb/s */
 	enum cdns_torrent_ssc_mode ssc_mode;
 };
 
@@ -1239,9 +1239,11 @@ static void cdns_torrent_dp_pma_cmn_rate(struct tp_data *tp_data,
 			     XCVR_DIAG_HSCLK_DIV, hsclk_div_val);
 }
 
-static void tp_dp_update_pll_freq(struct tp_data *tp_data, struct tp_link *link,
-				  u32 bit_rate, bool ssc)
+static void tp_dp_update_pll_freq(struct tp_data *tp_data, struct tp_link *link)
 {
+	bool ssc = link->ssc_mode == INTERNAL_SSC;
+	u16 bit_rate = link->bit_rate;
+
 	/* DP Rate Change - VCO Output settings. */
 	if (tp_data->ref_clk_rate == CLK_19_2_MHZ)
 		/* PMA common configuration 19.2MHz */
@@ -1256,6 +1258,16 @@ static void tp_dp_update_pll_freq(struct tp_data *tp_data, struct tp_link *link,
 	cdns_torrent_dp_pma_cmn_rate(tp_data, link, bit_rate, link->max_lanes);
 }
 
+static void tp_dp_save_rate_cfg(struct tp_link *link, const struct phy_configure_opts_dp *dp)
+{
+	/* If spread spectrum clock (SSC) is external, do not enable internal SSC */
+	if (link->ssc_mode != EXTERNAL_SSC)
+		link->ssc_mode = dp->ssc ? INTERNAL_SSC : NO_SSC;
+
+	/* Save new link rate */
+	link->bit_rate = dp->link_rate;
+}
+
 /*
  * Perform register operations related to setting link rate, once powerstate is
  * set and PLL disable request was processed.
@@ -1296,12 +1308,9 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 	}
 	ndelay(200);
 
-	/* If spread spectrum clock (SSC) is external, do not enable internal SSC */
-	if (link->ssc_mode != EXTERNAL_SSC)
-		link->ssc_mode = dp->ssc ? INTERNAL_SSC : NO_SSC;
-
 	/* Reconfigure registers associated with link rate */
-	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, link->ssc_mode == INTERNAL_SSC);
+	tp_dp_save_rate_cfg(link, dp);
+	tp_dp_update_pll_freq(tp_data, link);
 	return 0;
 }
 
@@ -1311,6 +1320,9 @@ static int tp_dp_verify_config(const struct tp_link *link,
 {
 	/* If changing link rate was required, verify it's supported. */
 	if (dp->set_rate) {
+		if (dp->link_rate > link->phy->attrs.max_link_rate)
+			return -EINVAL;
+
 		if (!tp_dp_is_valid_bit_rate(dp->link_rate))
 			return -EINVAL;
 	}
@@ -1539,17 +1551,22 @@ static int tp_phy_configure(struct phy *phy, union phy_configure_opts *opts)
 		run_needed = true;
 	}
 
-	/*
-	 * ignore rate configuration if the reference clock frequency is unknown
-	 * since the clock was not initialized
-	 */
-	if (opts->dp.set_rate && tp_data->ref_clks_initialized) {
-		ret = tp_dp_set_rate(tp_data, link, &opts->dp);
-		if (ret) {
-			dev_err(&phy->dev, "Set rate failed\n");
-			return ret;
+	if (opts->dp.set_rate) {
+		/*
+		 * Ignore rate configuration if the reference clock frequency is unknown
+		 * since the clock was not initialized
+		 */
+		if (tp_data->ref_clks_initialized) {
+			ret = tp_dp_set_rate(tp_data, link, &opts->dp);
+			if (ret) {
+				dev_err(&phy->dev, "Set rate failed\n");
+				return ret;
+			}
+			run_needed = true;
+		} else {
+			/* Save configuration to be able to restore it on resume */
+			tp_dp_save_rate_cfg(link, &opts->dp);
 		}
-		run_needed = true;
 	}
 
 	if (opts->dp.set_voltages)
@@ -2409,8 +2426,7 @@ static int tp_configure_links(struct tp_data *tp_data)
 		struct tp_link *link = &tp_data->links[i];
 
 		if (link->phy_type == TYPE_DP)
-			tp_dp_update_pll_freq(tp_data, link, link->max_bit_rate,
-					      link->ssc_mode == INTERNAL_SSC);
+			tp_dp_update_pll_freq(tp_data, link);
 	}
 
 	return 0;
@@ -2716,7 +2732,7 @@ static int tp_add_phy_from_of_subnode(struct tp_data *tp_data, struct device_nod
 			return -EINVAL;
 		}
 
-		link->max_bit_rate = max_bit_rate;
+		link->bit_rate = max_bit_rate;
 		gphy->attrs.bus_width = num_lanes;
 		gphy->attrs.max_link_rate = max_bit_rate;
 		gphy->attrs.mode = PHY_MODE_DP;

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
