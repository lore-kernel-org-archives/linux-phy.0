Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CA3B606A32E
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yYVR04ab
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A7MawQZSImXl0dGx3iwj2GmJgVA6ITnwSHABprwAAOI=; b=yYVR04abVpAouDHYeZUck07gY0
	zcPJlXDDnvfEQmiN8bLpDm4A7skdbUrIrTnCOxG1J/F5ujXgq0gpa39bctlsfA8ie5b1iXFHIx3f5
	TRHsM3dpfIQw4G07B6NKV1mCFH2/cikDqoyY9Q5u+RbC7oN5EZZ7diFiMhbCMhwZx/TOpRo3BnioD
	3UMPAqZ8u4YJKYo7SUNdr3HoOgfRwxryAL6STk0/c6ukf0Jn5klMOqK7S9YG0ZtCsW3QwNuyMznr7
	nNCuJ3pHpoCwdM3baxMFimSseK//Oy9k/+4vEklYCNcWlK8YpMg//6nk+9S6PGXBapO40EL8JImLI
	eNTea1wA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchht-00000004gz2-2Cbe;
	Sun, 13 Dec 2026 11:25:33 +0000
Received: from mail-wr1-f47.google.com ([209.85.221.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhd-00000004gUy-1lGz
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:20 +0000
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4acb44dcd7bso1826831f8f.0
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 03:25:16 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161115; x=1797765915;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aeiWt67KCHaUurb6f+ON85q/VdcBMSjUOfZKu4u0K6Y=;
        b=nLHT+yMSMxCLDuloY1YrfEsBE8blLb/ZzyAYNQZoKdC5hIL+GIX9l2bdFEJqNZiB9D
         34ic/nsGB933ZS70KbEIYKZFNOE9YRPNKyAeZ6hP8mFKv9VjYDjBnuNsKGcwFEMsvADf
         t3t2XooijBvDw2NDuwQQQlGjPPZWP76NhaxRtZPPVcWjVCJhA42iUvw5ZfBlTPVwOq19
         yYp1VfEgpEybiix0OR5A/GtLdW1JOo7GEHRXNkaVEGvCxufnm2TjusnZLrG3i2TsAccn
         q0qRng1n+7Qj9Ac8vcFl59yMVmx8gS0fKx3vUMtG0b9P4/LjVlz3EQ2rcVAGhawMbdrf
         HPlA==
X-Forwarded-Encrypted: i=1; AL+hErEZY2L6BE6LQoM4EH5Ab/YswpsDNHVVTQUrFzlhUwmwhMvmeX/8Oh/GRC3rhTzuDH8lu9rONYwAK2M=@lists.infradead.org
X-Gm-Message-State: AB4q+uGXYFIpsLDFZ4JcF33x6FOeGkTxjv+2q1CtndWwdQ2mKWq+Mn6j
	iJLdGPFqwOvaFxhJQuzFYT6cOxRBqm6KSQTQqRaur5yJuEmPKcMj27uE
X-Gm-Gg: AZFdTZfiTauUBXHfvodovyMrNW/BMaqJ95KyCcAuh/uj8RPhwqxX4rl3LNPZnYYOXpf
	N6kqaRFKBTBjnKQWAOVyOw+4NFhPg4UyKM3CGBMkBb2pOP9NfoGaWaE1xDE+pQl03vmm1Qup3zF
	puHSZ3rNVhTZCHitJ5OVl2kyrEjTmqav6Hrj6D/AP4Sv91ip8geim/SKSHD1cxOVy5BqeUWyGf1
	+Vwd81kIjntDZxw/RqOVjOxPwSsMS3hr0X/+8wIKqyUBRVdwGOIk0sFAxacK0nxurXq5ffqAftk
	uugOX3KBIK4x3bmnEgoJqx4Q9T4fjRTK299aC8YpZ/Cjmn68RaJDf+MhzrWidVEIDmtMT89Fkk3
	yZFvikUgZk23pm2PQsdFT6y0ixJEnL7NPJ9y6zQKidqrdoN0lnppYzPr3fGRtLGMbMvWoVlAsd6
	mkTdOAlma1ZiTeLD8RIZ2ANBrTiQQTk+aIRmvwtcJtQixZxCWMPWaWLU/1h49ZSuI2mInGMq8w9
	NuH+Po/JV3Q5JVJlkPWitzXmS8IYcU5veORyPE9j7x2qFNAkRgBZRivhYeRQcCfFBWvAw4+vhmK
	1f8wgKeWBX+NCBDKtRQktHlEd+VwMjHsDujXQVCL1QZVOYGH1WUxf2uzWzk6MVp/og6RM6eJqD/
	Tst3quXAHOizYGMG5v+fQiUv+
X-Received: by 2002:a05:6000:288c:b0:48e:2bdc:5e5e with SMTP id ffacd0b85a97d-4e5587fe349mr5543175f8f.29.1797161115413;
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:15 -0800 (PST)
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
Subject: [PATCH v3 05/10] arm64: dts: amlogic: t7: add the USB controllers
Date: Sun, 13 Dec 2026 11:25:04 +0000
Message-ID: <20261213112510.961141-6-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032517_563060_70BD0161 
X-CRM114-Status: GOOD (  10.09  )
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

Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 48 +++++++++++++++++++++
 1 file changed, 48 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..5e82e736db5c 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,32 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		usb1: usb@fdd00000 {
+			compatible = "amlogic,t7-usb";
+			reg = <0x0 0xfdd00000 0x0 0x8000>;
+			clocks = <&clkc_periphs CLKID_SYS_USB>;
+			interrupts = <GIC_SPI 131 IRQ_TYPE_LEVEL_HIGH>;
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
+			interrupts = <GIC_SPI 130 IRQ_TYPE_LEVEL_HIGH>;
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
