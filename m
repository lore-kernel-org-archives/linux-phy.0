Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59927606A32D
	for <linux-phy@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=krYCgXcc
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Tta0p0K5LAD08D8ioRBBYw4nFOzyM0CHIK6sdpdSYrk=; b=krYCgXcclUw14CDMlP1/6bmsdB
	MGYZvNWNVqwosEjQv6giIkYo7XFvc1b/YA0Cx3VAor/nG5Gsm9vyYvI6qWAOfMiyOHi+VPcJZHKsf
	1OrM/uq58jvvCwT/GLAMZV42KSsG4rs6ixGBCA5cctRUJO/O2Pk7ZPo+FRiTo9SSc+cF/vBW9oz/D
	I3ge8diymIABseYAuC3OAWvxE9LOIDp5vDbl1dOSs9HyQjKOhDLMs+WzN0vqBrU6RKUdojKaWjpOu
	CAPfTOFciCfgGnBDh3CLaI/EgY7NjgIQ6GyDOTdN/tX8NrIUleMxKPSmfMfjhuOCrvasOX4e/MAS9
	NBrm3VAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNx-00000002qVe-3leM;
	Sat, 12 Dec 2026 10:31:26 +0000
Received: from mail-wm1-f43.google.com ([209.85.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNc-00000002q8K-3FS5
	for linux-phy@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:08 +0000
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so16515145e9.2
        for <linux-phy@lists.infradead.org>; Sat, 12 Dec 2026 02:31:04 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071463; x=1797676263;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=M7qxPzVu1zrp/2sspyTESo+rNeCNs30Yg9jUYVOzt3U=;
        b=gdSHO+oR9AEu4h2AxY7QU+s1Yj32jcCCZoSBx4vNzwDmHA1mJRBY5OHMS4srpnM1fV
         qf2vSjgqYGh6uV32+vvt5tf3SiVsa0UBiEqC+JcGb30HSxMm2KAVZgfXdBl9v4tfbpGf
         Ox2u/LPvFhTKV0RkhSdX3pZbOiyAhoHdU6DtFRzqKTgOEEg1H5/Ht3T9PT+9cAylVfT2
         jtQKOCWUcAJacZF36WqwovRp9RNuwR2R68NtKePbMaMZ0/07BVjtSQU+XS4NhjPGuuw1
         JRmQ3V54+gxzz6y/bFEDx95/p245E+uxNHsJauB6MhgWgml1hKHPyXXtqHol3QewxgIG
         N49Q==
X-Forwarded-Encrypted: i=1; AL+hErHlpK+QQrbcopngHgDnPCiJhOPlnSuDOjVFw2L7OSd7TS7iT7KSWpPC6i9A0Z5yEIpvQiSSnpWXuyI=@lists.infradead.org
X-Gm-Message-State: APuU4Z8Fqkvq1kMAL8er9qzpucmk5yuuXvuvOOlVKVAbDW0rNGrIy8Lk
	WsKJXf0Ykxm2+8iRLhn2a6VjJ+BAPs7hvP9RCzRnY7nVmcQbCvkMyXj+4X25yDyr
X-Gm-Gg: AZFdTZd/rz9gWatZzeseZn8TEtjrrE2Wr7ZGqn/qaB6+YMm+SGeAfeGTO6Y+YrcVLtu
	I7cvTNl6yjlbH1jDg+PS9z0oePgy4nJChJx7SrwlwkErm6DZGxSIuqLsqO3urmVO0WslXBDJfEu
	DJSwBWGDD0FkbyqJoyntd7F0Bu5W4B032djIVx06hVKkJQoae6CtGEa2bcMZRZqu9QgWtqxR+px
	cleHJDJ8LsEHU8M8BwRt0BtMEJyDyRYg/38abGB27SXsawaHNbbkkI2tyBAEXkicCSfbbDGkeFu
	sCbs8xRIuYob/vVFrzp3b25shcgLTLLcC9M52Q5UsbuirMpmw4ET+v8/K/gRqECLt8u9X9K+EIB
	Rs6TWP+qcOnJclB5QNc9b9+Sxw7elcI7BugmhK/TBxUv58JXvCXiv9vB3V0lslIW4AWAaRRWBx8
	irHDj8XlZsk9wRus8NIdNee6CGJcZ8n4Fcqy6cmUxSbYa95m85lJGtppeX0SaPonYajXJcIvaS0
	EgSvkEFTlsgpnHON+F0FsFPiVvgfzKUb1hMuDhqP0LdR/5+WMHXJOaV0t5X3VB3QKquR8OKWoOB
	yeZdwuquaXB4F1bm+oeBv6q/2XNbX/aQ4MHRuGiNJgpgQVv9zRNwrtnNpNbEFSqQnhp8VBCvc3j
	8TYctDI/y6LbAcyhqLFsIJC2B
X-Received: by 2002:a05:600c:678a:b0:4b6:5dac:b61e with SMTP id 5b1f17b1804b1-4bc368c9085mr12681795e9.32.1797071463079;
        Sat, 12 Dec 2026 02:31:03 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:02 -0800 (PST)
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
Subject: [PATCH v2 4/9] usb: host: xhci-plat: add Amlogic T7 support
Date: Sat, 12 Dec 2026 10:30:50 +0000
Message-ID: <20261212103055.170862-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023107_001880_92FEDD40 
X-CRM114-Status: GOOD (  10.70  )
X-Spam-Score: -1.0 (-)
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
index 94ab45c10c16..4a5065193e39 100644
--- a/drivers/usb/host/xhci-plat.c
+++ b/drivers/usb/host/xhci-plat.c
@@ -121,6 +121,10 @@ static const struct xhci_plat_priv xhci_plat_marvell_armada3700 = {
 	.quirks = XHCI_RESET_ON_RESUME,
 };
 
+static const struct xhci_plat_priv xhci_plat_amlogic_t7 = {
+	.quirks = XHCI_NO_64BIT_SUPPORT,
+};
+
 static const struct xhci_plat_priv xhci_plat_brcm = {
 	.quirks = XHCI_RESET_ON_RESUME | XHCI_SUSPEND_RESUME_CLKS,
 };
@@ -148,6 +152,9 @@ static const struct of_device_id usb_xhci_of_match[] = {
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
