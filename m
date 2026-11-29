Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EF32606A323
	for <linux-phy@archiver.kernel.org>; Sun, 29 Nov 2026 09:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=MX0Dn1on
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/KYMpKo6X/BzI439XZ3rwPeSapUD5OiX9sCzqlFKwEU=; b=MX0Dn1onIukHiaWq8H9qgJvON3
	6BDScMWVNA1URHu0ylugV3CEm25Y9gB3knrNUn84EQn7ZDrxS2TCrPF0NtpO6BIb6jnxILK52SAo0
	nqtL5h1hsOesSZRyrBTmZafMrOgZkYFYItSquO2UPS9doCqCiHxfNhgNwkPoTnEy286k9UCM3EDUp
	rqzvWsjUUGuViXRrJOlT6hkeucu2PvGFzm35VFiMaa7Y6Ro1YnvkGyfyF882hhhblJIDGyc4/zIdK
	DF1phL9RyLNuEhsOcWrHYCeayitSxD91cY1PkGGEylAVpDY6fxngYbGW2Hmd5h7g3++ZmtKhYo0VM
	lkpqzL8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbDC-00000001k3Z-0GJo;
	Sun, 29 Nov 2026 09:28:46 +0000
Received: from mail-wr1-f47.google.com ([209.85.221.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXbCi-00000001jdL-2wiR
	for linux-phy@lists.infradead.org;
	Sun, 29 Nov 2026 09:28:19 +0000
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-49412eb1474so6236768f8f.3
        for <linux-phy@lists.infradead.org>; Sun, 29 Nov 2026 01:28:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795944495; x=1796549295;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xWWDOKwjwPvqtSv0ajLiTTO0FJTx2jDQoDaGg8bKVEw=;
        b=nQ/FHt8e6lBLvUwvyqYwOXnabtHLoC49m6IcMe8Vs5dgB953AbTtWf3bsZHBJmxY0f
         Ywb5i5RgiELZdrdtNAaxTHsxP3r2Gp/eYuWvjaWnV87SlLpmEGNfT8SdHpUOzcqPGRN2
         FOOAGzwa0jp5i45ULl2loGZ6wXThujNuL2dZzpBdGNfOF81BjFEpTtAf8pqjFQd0ELIx
         AyM+nzDmbNy/Mvp7Tb4fDfCHHWBr87t/GOrGGjWws59NXB7hUjjsQR0EQhULsr7zvQJ5
         mpvUopbzjmoRjD2fXpSioHA9iiMKGV7k+PXo3cGRBKCsgt2LqQQrlyuI2F/NOWbb6Qoa
         x4vA==
X-Forwarded-Encrypted: i=1; AL+hErEYppHZbCK3fJFTjqmWADphI7ayLn2J5vAhZmrSW4dzEgZHpADs2J7jot7KXVjOinZ71zRmTP1ClBY=@lists.infradead.org
X-Gm-Message-State: APuU4Z8KdwCgZd8n1X6/ddY9m5IgpG8fObhZII7C2OHlAl/qqS8zy8Iz
	k25utwCZrire1rRbTf9B5asf4DY5uP7qcDcd1AMjiFMcH/sd6xqWi/9U
X-Gm-Gg: AZFdTZfjnSdLyfWyWwCQTYEXSVGHZZALNjoO3jrvyJVoioATcr8dOQHwm3oFkCpbIgN
	8SjaOQPnPkXxlaoy4j8sE8BZ/qkP+cFdBO9WZpDg4kvfXODhMJdaSpUVZIQgAi6BRB0Lp63OBwM
	GcxSfdsRJz6qZYjsharl6kv5LbOuLMCWm1hhkzDPkavkXyKFvjq3D+p3K43kmL9mMK2audKiUyw
	JgXF4rLRcPGV3dDieHE8qKVeopfB97jJuK2609EztBevafVCApwa0Z1UB0S+XZH35spbDX9aLUA
	5K3jzG36UcLwslvGqL/0uHL5LrOVxs/XV2w0uQkztFIHi38b8j2xAYOtLRtZGi4GO3zo2/03wGJ
	QRChiVsL18QqHwjt1nce6p/an7mR/4+5Kcsye5/8w3xSS14IFRSdtCi606u1bTA+QpFh7U7mazX
	MzygfipYSEFc2UwqeLbxDclpvO0RUQGPuzBSvvIxQbpBNLy+Vq80coLPX6iHCQ+Phy6y0tK0FtM
	0ThYJjlGBJq97BRVcYdnZJn6W0YLitD8lna72gXtJufLeF4nHe18EVIFlOCzM4qtTTtAdYx3YJR
	c6Tr3lHMkZoY70LulM6/r5aXTsYuLptCpUeRa0Q25m4nIh+oEqBg06zE2uUI45mq0abHo32o9Zb
	+eT/jwyYZrdLhUGId4v/uRBDS
X-Received: by 2002:a05:600c:530f:b0:4a2:677:ad8e with SMTP id 5b1f17b1804b1-4bb8892a21amr551581225e9.34.1795944494648;
        Sun, 29 Nov 2026 01:28:14 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf61e8sm60210765f8f.11.2026.11.29.01.28.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 01:28:14 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 4/9] usb: host: xhci-plat: add Amlogic T7 support
Date: Sun, 29 Nov 2026 09:28:05 +0000
Message-ID: <20261129092810.146043-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261129092810.146043-1-tanure@linux.com>
References: <20261129092810.146043-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_012816_931858_D8CE25FA 
X-CRM114-Status: GOOD (  10.70  )
X-Spam-Score: -0.8 (/)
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

The USB controller of the Amlogic T7 reports 64-bit addressing but uses
only the lower 32 bits of each address. On a board with more than 4GB
of RAM the command and event rings can be placed above 4GB. The
controller then reads from the wrong place and never answers. A plugged
device is not detected, and the only message is "Error while assigning
device slot ID: Command Aborted".

Only the host role of the controller is supported.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/usb/host/xhci-plat.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/usb/host/xhci-plat.c b/drivers/usb/host/xhci-plat.c
index 6fd595f81a30..327b0ea389e7 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -120,6 +120,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT,
+};
+
 static const struct xhci_plat_priv xhci_plat_brcm = {
 	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
 };
@@ -147,6 +151,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
 	}, {
 		.compatible = "brcm,bcm7445-xhci",
 		.data = &xhci_plat_brcm,
+	}, {
+		.compatible = "amlogic,t7-usb",
+		.data = &xhci_plat_amlogic_t7,
 	},
 	{},
 };
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
