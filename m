Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7369C606A32D
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 01:17:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KlJ1lewq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=d-silva.org header.i=@d-silva.org header.a=rsa-sha256 header.s=2025a header.b=heFFrEt5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=L+qahQQPq2uVqNE8QNBLfWse+3E1RUoPSo/ndC2rwrk=; b=KlJ1lewqns+YzWcxsPZ7b3GyAs
	9gb3NMYza3xfC5H5WaO2rBKntKcK774ERGlHpvMw0kW9AL8R0P9ruz0HmczDlUSkaN+maPaDXauqy
	1uSfmTctVyOE1Nk/wtAjW3Umminp9wSD2UzgWTn/LG+Er/zIjMJueUmRtwMdHZLbuF5L+qTOplP3r
	3vgDIX/s/h7IS1JLSqwlvKgLvkPvfE54NvE8qfMApTP7Sr/qEJCJPdm3GgOW/SSMmzVOKjg2RdSo2
	JEtwXxt1wG42iLyRdmK6tzLr0Mq6xUHDCBv0o/YopbUvLFH5rGQ8XmStriGytetA6zz7x3yY5oBgT
	WfMQS1Og==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXq1E-00000002nI0-0s09;
	Mon, 30 Nov 2026 01:17:24 +0000
Received: from watt.d-silva.org ([119.15.109.137] helo=www.nmnhosting.com)
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXq0l-00000002n34-0vS5;
	Mon, 30 Nov 2026 01:16:56 +0000
Received: from Hawking.lan (hawking.lan [10.0.1.4])
	by www.nmnhosting.com (Postfix) with ESMTP id 1A3AA45861;
	Mon, 30 Nov 2026 12:16:47 +1100 (AEDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=d-silva.org; s=2025a;
	t=1796001407;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=+gnemFabxPi+E2F8l9PM8xebHJFgLWfmZ/835Kdgwfk=;
	b=heFFrEt5sLVDEe3O/ddqRWYtkK8YwTGDRWY3Ls9uoP79peSbUAi+cYxkq3jIs7awLji+cO
	MtiA1CYMG5Aul3DIHRy92EHOaAoXTu/EPGWI5r4FsdlUj/uE4igat9PXWWRA9AtFrFODyZ
	ZcEORyb8dm3mi+ydSEGz1R+6b1LZB26ZYE6me6YHc5xp/EV4c3nkhD30MJR443w4C+LILT
	MqWBrf4hPk46G0A6s8MF6d6w/khr6n0OekU41wJM72II70N4A/uanThdNIBj2adTa70Iro
	W7e4FgZD9ces2nWGaVGHVICslog19MgY6HUzoOVno8VGuU5JtYGyrOh7E/Vzxw==
X-GPT-Reason: This email is classified as legitimate personal/professional
	communication. The message content is a technical software patch
	(Linux kernel style) that aligns perfectly with the sender's identity
	(Alastair D'Silva) and the recipient's mailbox (alastair@d-silva.org),
	showing a clear personal/professional relationship. There are
	no phishing indicators, no urgency or scare tactics, no suspicious
	links, and the From/Return-Path domains are consistent with a
	personal/professional domain.
From: Alastair D'Silva <alastair@d-silva.org>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>
Cc: Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Alastair D'Silva <alastair@d-silva.org>
Subject: [PATCH v2 3/9] usb: ehci-platform: Increase EHCI_MAX_CLKS to 5
Date: Mon, 30 Nov 2026 12:16:17 +1100
Message-ID: <20261130011623.3475209-4-alastair@d-silva.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130011623.3475209-1-alastair@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_171655_421347_5ED415F7 
X-CRM114-Status: GOOD (  10.36  )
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

The Allwinner A733 EHCI controllers require 5 clocks (bus EHCI, bus
OHCI, OHCI module, AHB USB SYS, and MBUS MSI-Lite2).

Increase EHCI_MAX_CLKS from 4 to 5 so ehci-platform enables all five
clocks.

Signed-off-by: Alastair D'Silva <alastair@d-silva.org>
---
 drivers/usb/host/ehci-platform.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/usb/host/ehci-platform.c b/drivers/usb/host/ehci-platform.c
index f61f095cedab..cf40b7b8d1c1 100644
--- a/drivers/usb/host/ehci-platform.c
+++ b/drivers/usb/host/ehci-platform.c
@@ -40,7 +40,7 @@
 #include "ehci.h"
 
 #define DRIVER_DESC "EHCI generic platform driver"
-#define EHCI_MAX_CLKS 4
+#define EHCI_MAX_CLKS 5
 #define hcd_to_ehci_priv(h) ((struct ehci_platform_priv *)hcd_to_ehci(h)->priv)
 
 #define BCM_USB_FIFO_THRESHOLD	0x00800040
-- 
2.53.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
