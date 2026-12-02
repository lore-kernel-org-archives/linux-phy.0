Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CC25606A32D
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 17:59:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xVUkHfTG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kHBacH3O
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zQGUpfPz6zT2j5EU9UIQeqj3FSCzudh96Xbox2C1qbc=; b=xVUkHfTGCGNAkEVJATsZDXYxcM
	26r+sRrvncggVdpaJGoVLAbbvtRZEng6fyKvOCgQErLgSR6QW4tJMscRiVS6H+k9wqeqFKCCgXU5V
	mrtEm02R8T3CwapQmucR+Fz8EGace9bgi/++5RcVRxChxkAqJe4TnxYVga2968qy7//TPUlXAWZLc
	PLIt9uDAflG6BWb7zvfRKRlyZWe9f9AAlMQsPOZjoRZwQdUZ0OP7mmiiB6VsvOUbljurXOqnb95Yf
	k8grUSxoZ5QlpoW3O/TganA1fN5ByImfFs1d5REWHMrUrBUXg36VLlilhnJGIY1Sj6wGbyUKo5/8C
	/K+cFJ4w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlzb-0000000BtAL-0LTP;
	Wed, 02 Dec 2026 15:11:35 +0000
Received: from smtpout-03.galae.net ([185.246.85.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYlzT-0000000BszO-0A6R
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 15:11:34 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 6B2AD4E4184B;
	Wed,  2 Dec 2026 15:11:25 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 3626F6075F;
	Wed,  2 Dec 2026 15:11:25 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id AADA211EA1C05;
	Wed, 02 Dec 2026 16:11:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796224278; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=T8I7NuN3glRQpNdVAWXc8dhIV3lvKnR9fEih298AUrY=;
	b=kHBacH3O74pUdzDEiwObmc48ubDpOIQ55ZHnTyILcgB51Tjim00WiV/kb21pwMAN3p9Y7t
	1U5Sn6+fHmrw/d2tFsOH7w6LlB0quzw/GlBMcTjQMT+CgRHkbEudYLREytGG3FYz3A6zFQ
	4V0DVkSniSj6EGGt/LCf+EUeGURj4k4RkmgV+kJTLIaFChrLxvQM0r3xL0RkRnN35MNfkl
	Srs/Uqej6kwNV0gc9873cGjIVJxChwdkOu0KmXlWGW8Fr2EhkrT/m2+MEFQp3X7nR0QRvW
	sZJL+aWkbhQCl9YWMe6EkONFNkQKbbPHJBo6KxuEiqu4Wi7GdtsbmjmHlxei5g==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Wed, 02 Dec 2026 16:09:04 +0100
Subject: [PATCH v2 19/22] phy: cadence-torrent: track current DP link bit
 rate
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-phy-cadence-torrent-ng-v2-19-0b493387347b@bootlin.com>
References: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
In-Reply-To: <20261202-phy-cadence-torrent-ng-v2-0-0b493387347b@bootlin.com>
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
 Swapnil Jakhade <sjakhade@cadence.com>, Yuti Amonkar <yamonkar@cadence.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: thomas.petazzoni@bootlin.com, Chintan Vankar <c-vankar@ti.com>, 
 Abhash Kumar Jha <a-kumar2@ti.com>, 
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
X-CRM114-CacheID: sfid-20261202_071128_484901_F9F857B2 
X-CRM114-Status: GOOD (  13.69  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Track the configured DisplayPort link bit rate in the link structure
instead of only its maximum, so that the PHY can be restored at the
running rate rather than always at the maximum.

max_bit_rate is renamed to bit_rate: it is still initialized from the
cdns,max-bit-rate property at probe time, but tp_dp_configure_rate() now
records every programmed rate in link->bit_rate. tp_configure_links()
then re-initializes the PHY with that stored rate, so after a
suspend/resume cycle the link comes back at the rate it was running at
before suspend, instead of falling back to the maximum supported one.

Since bit_rate no longer caps configuration, tp_dp_verify_config() now
rejects link rates above gphy->attrs.max_link_rate (the value of the
cdns,max-bit-rate property), on top of the existing validity check.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index 0cbbedeefd87..02e3c91316d5 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -347,7 +347,7 @@ struct tp_link {
 	u8 mlane;
 	u8 num_lanes;
 	u8 max_lanes;
-	u16 max_bit_rate; /* Maximum link bit rate to use (in Mbps) */
+	u16 bit_rate; /* in Mb/s */
 	enum cdns_torrent_ssc_mode ssc_mode;
 };
 
@@ -1256,6 +1256,8 @@ static int tp_dp_configure_rate(struct tp_data *tp_data, struct tp_link *link,
 
 	/* Reconfigure registers associated with link rate */
 	tp_dp_update_pll_freq(tp_data, link, dp->link_rate, dp->ssc);
+
+	link->bit_rate = dp->link_rate;
 	return 0;
 }
 
@@ -1269,6 +1271,9 @@ static int tp_dp_verify_config(const struct tp_link *link,
 
 	/* If changing link rate was required, verify it's supported. */
 	if (dp->set_rate) {
+		if (dp->link_rate > link->phy->attrs.max_link_rate)
+			return -EINVAL;
+
 		if (!tp_dp_is_valid_bit_rate(dp->link_rate))
 			return -EINVAL;
 	}
@@ -2353,7 +2358,7 @@ static int tp_configure_links(struct tp_data *tp_data)
 		struct tp_link *link = &tp_data->links[i];
 
 		if (link->phy_type == TYPE_DP)
-			tp_dp_update_pll_freq(tp_data, link, link->max_bit_rate, false);
+			tp_dp_update_pll_freq(tp_data, link, link->bit_rate, false);
 	}
 }
 
@@ -2649,7 +2654,7 @@ static int tp_add_phy_from_of_subnode(struct tp_data *tp_data, struct device_nod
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
