Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDD54606A31D
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 11:26:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=k6WuHbUe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Fjc2upBP1dUeEBIXiSsnc2oXzPCJ87QGjhhMbg1xc6s=; b=k6WuHbUe4VWO9Cp5Mnruyg9x8R
	L7JHD53/aRi2QyK52KQyc07iwplVrYrrvJoMpMPeYZyIytbWY6QT2BuOUtW06MGXDji7x6Bgz/x78
	kXwqj0KmQoavfKMQDCfFo6qR0R4dya0Epgx7bqZa5BSx+ebAhx8XzlQLO9AbXwzCm9QVetUzrXAGw
	g8WwS+D7pf/hFXD8mLSKYdaphVDxIORa/9DLxHjIArck0xDZr3Tzp62rcWvb3A9OUC2FSZMOioT6S
	2JRp5fW/nLCmlKEyTbcVXYWjfaAMapY/VdWVw+y/evMXWIxYp2fKFts8Uo/ttQxqPI8vdMuG0ZVYh
	0tA8jVaA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchiX-00000004hg6-1rhI;
	Sun, 13 Dec 2026 11:26:13 +0000
Received: from mail-wm1-f43.google.com ([209.85.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhi-00000004gf7-1eT1
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:24 +0000
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso12524755e9.0
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 03:25:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161120; x=1797765920;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aHbE1qEEDOEl0UDcDlz095XZ5fVnAN95pJMqZ28fl+U=;
        b=o9YxqlxdASyjwCWdcPu0Q+ucp0wPSrKo6R5q47rVwnSR9nbEU1yxx3fDZzG4Cub1Ta
         wDqhILNedaR5fHk2RLcg6+b1sUB5Rwq+OGbntTh5IMsnx/f4QzMWz3O+1RqL1rjrHSHD
         vDH6wWydw6Jf0Y0J4WPxQb92NFa4m231F1DYOCh9uMJG470QUvrfYLk+6IAUE1ixH0lr
         7YflTEySEBiXi1ULuD0A/cVwn6qLGaC7udjHT1leN9IgB4oFR4Xa0KFc6XkiqUlTTG+q
         f6/1eCOI3OVCIFPBrrL5F7kdAO8hELro2/mbw/zjO2ux0d/HLa8ZQCAbRodWgva/UeRB
         zSgQ==
X-Forwarded-Encrypted: i=1; AL+hErHWl3Zu3fZV2g6i/GrU7WC6SFNz4jxsZZ1a8i/81M1gKCt1j3xKSXJxvVUhjNL2s4I7/QdnoH5SVQ0=@lists.infradead.org
X-Gm-Message-State: APuU4Z+JzIZc2DTSMYZv6cIO4lGggv/WM9zGIa7Wm4WDrtK/X29XGird
	qehjB9cq6fE6rRNwOybLPyp8nuVb9J4vR9mXemvImSiTpQ5kP/CpltSr
X-Gm-Gg: AZFdTZf/2T8JUW6QEd26YQFAyUiHNXnrcyvgioMTFEHXM+rF6iTf6W8T7ypH5zOtiv/
	N/jGaZ7D9IOP4gz41f+6EqU4104aSRKVbmHGxy4OoOifBd2fZo39dPs2eWd8NE/IRYemK6XEps1
	GfooWF45l/LWYDTO3skesDUimTsipiVp37WXBuTLTAo7jBlWiyhl7pYO5cOyeBMPUWTWXcEvKrE
	hu5ed1a0EpSW3siZ4x+gAbJtsoSifBB7HiLfcqmerXwsTqHiOLWndZhO5QoHZapG3YtQjowpjj0
	Vs1IP8YsDKy0Ssy8v38xEOEbvg9oqvZpkPwTX+vCljBFDfgqVpWDbeCjCZ5oZl9cKalYL0xi104
	QtEilqAcnq7lhAYE0SQxQGWu5j7GU9KuJFkn8A75+AyavJMjNwlR+g/ZUEWv7zJNAwRL6A/fMpj
	1VDVdJKm+vKeYBUTtvPSPmRzoxAPHqMZhWaBmk5AHSPi9j5BSDSd+vsuttOdtn8u3zMQ9Fbce44
	GrFd20T5QXYTy6FgOvXo2t/9B51UirKoPc5FcVQ49yP57nHyuVa6K/bGm3TqHrcZB9Gp6ONizTA
	If5WsXXgIBzuyXj9KhuIJ66ZJ6Jloq0ROU0PcDNUC+0TVLbk5/CzDP/WYnjT+ZeRU1snM/Hcvyl
	J0Ai7M1c10PPLSSqZZWb0O6yc
X-Received: by 2002:a05:600c:294c:b0:4bc:283b:f4ab with SMTP id 5b1f17b1804b1-4bc3199afc5mr66405825e9.18.1797161120394;
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:20 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Mathias Nyman <mathias.nyman@intel.com>,
	Stephen Boyd <sboyd@kernel.org>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 10/10] arm64: dts: amlogic: t7: add the USB3 PHY
Date: Sun, 13 Dec 2026 11:25:09 +0000
Message-ID: <20261213112510.961141-11-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032522_480526_8720DD77 
X-CRM114-Status: GOOD (  10.28  )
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

The first USB controller of the Amlogic T7 has a USB 3 port, but its
PHY is not described. USB 3 devices on that port connect only at high
speed, and the SuperSpeed root hub stays empty.

The PHY is the USB3 + PCIe combo PHY, used here in USB 3 mode. It runs
from the 100MHz PCIe reference clock.

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 19 +++++++++++++++++--
 1 file changed, 17 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 5e82e736db5c..32e41c14b3ae 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -4,6 +4,7 @@
  */
 
 #include <dt-bindings/interrupt-controller/arm-gic.h>
+#include <dt-bindings/phy/phy.h>
 #include <dt-bindings/power/amlogic,t7-pwrc.h>
 #include "amlogic-t7-reset.h"
 #include <dt-bindings/clock/amlogic,t7-scmi.h>
@@ -267,8 +268,8 @@ usb0: usb@fde00000 {
 			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
 			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
 			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
-			phys = <&usb2_phy0>;
-			phy-names = "usb2-phy";
+			phys = <&usb2_phy0>, <&usb3_pcie_phy PHY_TYPE_USB3>;
+			phy-names = "usb2-phy", "usb3-phy";
 			usb2-lpm-disable;
 			status = "disabled";
 		};
@@ -672,6 +673,20 @@ usb2_phy1: phy@3e000 {
 				#phy-cells = <0>;
 			};
 
+			usb3_pcie_phy: phy@62000 {
+				compatible = "amlogic,t7-usb3-pcie-phy";
+				reg = <0x0 0x62000 0x0 0x2000>,
+				      <0x0 0x3a080 0x0 0x20>;
+				clocks = <&pcie CLKID_PCIE_PLL>;
+				clock-names = "ref_clk";
+				resets = <&reset RESET_PCIE1_PHY>,
+					 <&reset RESET_PCIE1_APB>;
+				reset-names = "phy", "apb";
+				assigned-clocks = <&pcie CLKID_PCIE_PLL>;
+				assigned-clock-rates = <100000000>;
+				#phy-cells = <1>;
+			};
+
 			uart_a: serial@78000 {
 				compatible = "amlogic,t7-uart", "amlogic,meson-s4-uart";
 				reg = <0x0 0x78000 0x0 0x18>;
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
