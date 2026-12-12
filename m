Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51EFA606A327
	for <linux-phy@archiver.kernel.org>; Sat, 12 Dec 2026 10:31:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dNB/0OYP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mGqUytvEiYsmQhQYVlgduVfBrI2AoAqXFtlzrFGwgGU=; b=dNB/0OYPToZrfAXxWMQrcn8SGY
	5iFQRuZmIuaQbrLJpxUr4VJ/PUQrYBxXiA4iBaKNNUJdNMEdTtSn363FVj4It8GHqzILf108LPgAf
	GRUa/Iuf2fwWyQyNfZZ+5fOmpjI2hWidIdzUTu3Ru7c5fiQLWRNK7NGgPaADn/dkH3omNqosExAQQ
	BUIllE4NsKbArlyE04PnqN87+6EQcQ3K5XtTxoBIbTCbqXM/b9YvQjI4GByV0eY+nyyDRvrqjc/+t
	RABD+9uL4SOussHbmK339taHs71m8n/YoOtTrRdXBn/4tzRGEExOlbUn1C36hLpkw2YjDZGvn6Eha
	z+gRrS1w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKO1-00000002qbI-09LC;
	Sat, 12 Dec 2026 10:31:29 +0000
Received: from mail-wm1-f44.google.com ([209.85.128.44])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcKNd-00000002q8q-33EN
	for linux-phy@lists.infradead.org;
	Sat, 12 Dec 2026 10:31:09 +0000
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bc1ec9e134so9681355e9.3
        for <linux-phy@lists.infradead.org>; Sat, 12 Dec 2026 02:31:05 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797071464; x=1797676264;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/QzhzPYlLlNssTXUz0cBrA+X0gklny6r2NflbWHvlx4=;
        b=mHpW5T/SpmVu8gGP3F+QNB/gOiU97C3kkEObprocDFfQJ1RDMpyw7ab/KOQ9U0nGK1
         l80UUkIOKT4h8BgN7lfBOdv34CvkBrqdWqxEGO8a8/LXrUWl4+NX81BOZA9+Fjg+XwT6
         L5EkJs0EZIYG4OOqNrVCmvW8n9EZ5/wgnBmF4sIOxU3yZyjCkrTRy4Lyn5xl5KItfKPI
         +LwSD9juldR/Pmx5NPc8A+S3WFdRKVWMN17SL/4s6v45bEDPQ3QZohEr5hQmLRphJt6O
         aORcDrwZL7l9w0+lu14mhaiLgh7xCJtxdm1p/HlbJlRYr/yQUDiQCC7pGHDHtke4ehb8
         sxFw==
X-Forwarded-Encrypted: i=1; AL+hErEcJTRJlE+uaW/LnuyGA05FR16w37YulozMyK1AVR6LU2T/38jshlbSVdV+am/llbK3AdlErB7mVE0=@lists.infradead.org
X-Gm-Message-State: APuU4Z8xKQOePl+fGSOmWDPhUkShyBMsMfmx6Kf6KuSX7cdM4XbEbJeY
	8V7mm00P8jo/Cpuu6v6zzCGIOZSTt2av3Dg2GP30xpM5q0d9oeeQFkJ+
X-Gm-Gg: AZFdTZdGwav34tdB2qk1XxVekKpiGVY+8mF4RI+UwYmQxkbYqgONS/O+cjaLYyTk8LE
	D7oTS1Z3l28+7fbvz1A04BwZE/igDFOJDKjefiUzbp1wNvvaBO12x8zYd8c6NuWl/eBS3EaABpl
	29Txjk4R7UYxslZocxm0bWCY6amo85NOzjnKKwcPyCim599C6cSQCliLGTPXvgJpa5nroGRE/x9
	9ECbbZEcTOTccn3osr5whNIzxg1c8T0mI9d92bP2xBfuABImHUG5VGPiX4oQboPIoKtBtUnsKqy
	WyxCuI+TMAhcGwqvaVYswBiddcc8NngPxWB2YdT8Ar/UJFQaj8ze4xiKnWScNldVWnV48qu4h6a
	XoeO1Wncisgj+5h91vBpiM5G7IHy5dTcacqnKm27FAbCVP8TAO2VVi9mjtyNAdIKmsuWrfFr931
	imQKFl3vwSokNpBaV0We5R6xXdB/bVLqlz5vtS1FyBfUem8X1FxkYczJ+CYt59MKlRFixz7hRy9
	TCL+DTiOcWiFbDgjhoOeKeRm6oHdl5+uVF8IMrwCO5fafz43XeeyHcKMoquWHv/dLl7meBfBZpd
	M9wvS0fNmIXQrrdvzF8V4NZ2hqS1yHuGafOE0t22PHgPfezklnVUhjvEU/xh6N/5nb1TyjNMAhB
	gnZjFK7DNcDm4Llero+ACTjW0
X-Received: by 2002:a05:600c:4e56:b0:4bc:3188:e24f with SMTP id 5b1f17b1804b1-4bc3688fc0fmr12167515e9.7.1797071464025;
        Sat, 12 Dec 2026 02:31:04 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc30be4985sm26842455e9.4.2026.12.12.02.31.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 02:31:03 -0800 (PST)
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
Subject: [PATCH v2 5/9] arm64: dts: amlogic: t7: add the USB controllers
Date: Sat, 12 Dec 2026 10:30:51 +0000
Message-ID: <20261212103055.170862-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261212103055.170862-1-tanure@linux.com>
References: <20261212103055.170862-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261212_023107_123591_433E1682 
X-CRM114-Status: GOOD (  10.16  )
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

The two USB controllers of the Amlogic T7 and the USB 2 PHYs of their
ports are not described, so no T7 board can use USB.

The USB 3 PHY of usb0 is not described yet, so it runs at USB 2.0
speed; usb1 has no USB 3 port. USB 2 link power management stays off,
as in the vendor kernel. The nodes stay disabled because the board
decides which ports are wired and how they are powered.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..28c98ce13526 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_EDGE_RISING>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U2DRD>;
+			phys = <&usb2_phy1>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
+		usb0: usb@fde00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfde00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 130 IRQ_TYPE_EDGE_RISING>;
+			power-domains = <&pwrc PWRC_T7_USB_COMB_ID>;
+			resets = <&reset RESET_USB>, <&reset RESET_U3DRD>;
+			phys = <&usb2_phy0>;
+			phy-names = "usb2-phy";
+			usb2-lpm-disable;
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +650,28 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			usb2_phy0: phy@3c000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3c000 0x0 0x2000>,
+				      <0x0 0x3a000 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY20>;
+				reset-names = "phy";
+				#phy-cells = <0>;
+			};
+
+			usb2_phy1: phy@3e000 {
+				compatible = "amlogic,t7-usb2-phy";
+				reg = <0x0 0x3e000 0x0 0x2000>,
+				      <0x0 0x3a020 0x0 0x20>;
+				clocks = <&xtal>;
+				clock-names = "xtal";
+				resets = <&reset RESET_U2PHY21>;
+				reset-names = "phy";
+				#phy-cells = <0>;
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
