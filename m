Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61EF060A383B
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 15:00:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=PVCJxlOk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iraa/jZF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=v6kd9ruo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qS1QCz9ezxHsDnNm8LKCCkUQXjkRx8SvwRXJcSiXTZY=; b=PVCJxlOk64p3VQvo8vHh9Xzaa/
	m/4srAqfRQl3izdQ1bXUPC7p2gOPHcNsVQ2U1SqSpJ59XRD/+3bHbP6O6ggV3nVEhvcuVwdK7mKi6
	yo1bkTM/Ut4tchBWrNeayLVJ7srQQdzc1/f3NPB5CqFoKSboqgZejTBlZXAYAR6iuoPG6T8u4ajfP
	lrdIx8ZiPjZTTZr4wQyLlvDBDbY8oEv5EefObwXEhv23fk1NFxjWb8Mv18dQHjzJcXCmmZSe3/5lm
	xsXbXQ3UKf0sizwfvmEyOZSiIwXIlPpm+lTjBgG2yEuLLkgCieb7Zz3De3pKI7RI1GZwAv0EMuYkJ
	dbU36Neg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfd0-0000000Fewk-0PRQ;
	Thu, 10 Dec 2026 15:00:14 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfcy-0000000Feuq-39Qz;
	Thu, 10 Dec 2026 15:00:12 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=l4Bn2uPqq7VP0SDyrb25gOKQw6Ath76c+7toxC2VQ9o=; b=iraa/jZFpJcEKeLNjkaYATrGtS
	bGMMX8kIqLo8xqiFBUhv4F1U20u7CZzK/6NzjY+8fILvjh+IWghPqHQeCbxD6F9W5doUzR6rckSkQ
	l+jXss1sRNt9z4de32fd3kGYY9l1O71gJnq6MFSr7Z9fwMz+s+DMtDm+nmk9RI3BiEakkCLYocsvL
	0e87ZO5Mwch1jtFwi33YsHs5W/DKpchhtwNeQgPrSDaEviQfXsexCFjyQSirVPuFzKJy/oKedkq5F
	bQdJlbAhW8kr7R9POLgJ82waO7RjriZqJS5V2lyaeh7Ig/m+qnc6I3CMhXzNJ2A0GXNNhfSlManKv
	2PV21NbA==;
Received: from smtpout-03.galae.net ([185.246.85.4])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbfcv-00000001mwn-2p6w;
	Thu, 10 Dec 2026 15:00:11 +0000
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id ABA6C4E4194F;
	Thu, 10 Dec 2026 15:00:08 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 759DF604ED;
	Thu, 10 Dec 2026 15:00:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 2025C11ED12C4;
	Thu, 10 Dec 2026 16:00:02 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1796914805; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=l4Bn2uPqq7VP0SDyrb25gOKQw6Ath76c+7toxC2VQ9o=;
	b=v6kd9ruoXXsOiVtzgz3z2VIDNi0NAn9TtW4OqXK54sZRfb5N1DtcNzo1tQMDD36lJl4wyW
	/gD8iTGW9egx0EQru+Z/vl4xN650/bjMkuujgFR5K9U/Vq3QRFzrKHrYTJ5q0BIwphG3Un
	KHFgvPgkxLJha5mn0Zenutuc4KEaKDTadjPR6+hWaklVTAc9l5b1lcIAA6Km9n2FTPifJG
	0VF7oH8EP529WPCU0yZCqwcjfNAY0rAHYdkft+pRlqg/scGcnTnDAtQQSQFPJgLyXXWwC1
	K0dbE4y6tf0jWSyNqhdM1BahvV6ESW5FD1ZQJOoK6yLQ5kFj97c8qgC9vMYkEw==
From: Benjamin Robin <benjamin.robin@bootlin.com>
Date: Thu, 10 Dec 2026 15:57:29 +0100
Subject: [PATCH v3 21/21] phy: cadence-torrent: allow forcing a PHY
 re-configuration
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-phy-cadence-torrent-ng-v3-21-2ccdd4be45dd@bootlin.com>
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
X-CRM114-CacheID: sfid-20261210_150009_824263_0F5D0ED3 
X-CRM114-Status: GOOD (  16.44  )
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

In case the Torrent PHY was configured by the bootloader, the driver
currently detects it as "already configured" and skips configuring it at
probe, relying on the bootloader's programming. While this is usually
desired, it can be useful to be able to reconfigure the PHY completely.

Add a module parameter that, when set, ignores the "already configured"
state at probe and always re-configures the PHY from scratch, by first
putting it in reset. This is convenient for debugging and for platforms
where the bootloader configuration cannot be trusted.

Signed-off-by: Benjamin Robin <benjamin.robin@bootlin.com>
---
 drivers/phy/cadence/phy-cadence-torrent.c | 12 +++++++++++-
 1 file changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/cadence/phy-cadence-torrent.c b/drivers/phy/cadence/phy-cadence-torrent.c
index fb5bacdda3af..984d89b34df5 100644
--- a/drivers/phy/cadence/phy-cadence-torrent.c
+++ b/drivers/phy/cadence/phy-cadence-torrent.c
@@ -21,6 +21,11 @@
 #include <linux/platform_device.h>
 #include <linux/reset.h>
 
+static bool tp_force_reconfigure;
+module_param_named(force_reconfigure, tp_force_reconfigure, bool, 0444);
+MODULE_PARM_DESC(force_reconfigure,
+		 "Always re-configure the Torrent PHY at probe, even if already configured.");
+
 #define DEFAULT_NUM_LANES	4
 #define MAX_NUM_LANES		8
 #define DEFAULT_MAX_BIT_RATE	8100 /* in Mbps */
@@ -5132,7 +5137,12 @@ static int cdns_torrent_phy_probe(struct platform_device *pdev)
 	if (ret)
 		goto cleanup;
 
-	tp_data->already_configured = tp_is_already_configured(tp_data);
+	/* When forced, ignore a configuration left by the bootloader and always
+	 * re-configure the PHY from scratch.
+	 */
+	if (!tp_force_reconfigure)
+		tp_data->already_configured = tp_is_already_configured(tp_data);
+
 	if (!tp_data->already_configured) {
 		bool ref_clk_changed = false;
 

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
