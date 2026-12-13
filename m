Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CEA05606A68A
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:05:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2ikn6nQ0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=HZDr7n2W
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6ufyIf2AzysXDNdGDkhyuM1gH2VPvheorFw/KinXMIg=; b=2ikn6nQ0vn7s8HmOPuW+GT+pg5
	fMvx6X1XB6nC5cw/aYPC3PHfeTi1RoiFxyeWggior3l79hNiqODetAFm3g75EJ6Kx+cOjE4dDQ7zY
	Vpj8TucnwQwxHO1XAEV6L50oPCSezfBexwKAEVt8832FgcNwFh5hPpgQhZCU4DRJVTSjwhzTG/1me
	VZwvNvVvP1lLjIWu1jUNcAxpqlJWEO93lBfJTIzS8fuSmuUO1TTaLU+03UQ6KgXnch85P6ZqAAx6+
	Begi+2Ii1ufuEKINUTrluwpzve22S2DJr3mcRVXOVbgIDYmM2nrFjAm+QzfDw+zkmPAUypIs5Z5ys
	17yZvfRw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgSr-00000004XXl-1odq;
	Sun, 13 Dec 2026 10:05:57 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRq-00000004Vq9-18YV
	for linux-phy@bombadil.infradead.org;
	Sun, 13 Dec 2026 10:04:55 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=; b=HZDr7n2W7DCLv4GG+Y9HLOuMLu
	4AvyIZhSWEWD+ugkDpStLZr4OjGJZp4+lXWSrx1zYdh9YAqBDgT/mJNoGcBelJ/B1FjfqT3sbDI2y
	euLqeucVkeBC/TmGd9jZ3WNw9ynEX74KpJLlLc1kkN5air4Gwg0KTAKnQPfzunLhcXtjX3cEpn9AN
	+tJLAiawbbUo/IJ5aYY0Bq9ztsS2zcRAhV2IRNXSpyZkGkU8SB/2J9H82hXQT0oSTLAFO66CaIU94
	QpNtmEJSYyVmK24H03JvPh41vy0TbpsM6jPO46G/em9/kZBfuChSbzWhl7OX/8wqq1niChBsADtbr
	+1EkfnIg==;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRl-00000001VOP-0DBf
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:51 +0000
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so23298725e9.2
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 02:04:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156288; x=1797761088;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=beXxR+TeVVpqhj0mFjzs1hzEovZ+wbnD4xpD7KIAeoE=;
        b=aa8eL8iaAOvq6TCXBUbiBhOuX6Hyojbu3rCG3Zl9xUbHgqjOX+Ni9ow9aWeizvXS3d
         Ak7qtOvqrJidXd8rocwR9+WlhjQng6V1W1ov9h1Rmrc1POF7z7v37FbjX/vurR9UDO6S
         hR56DwVDkGpfylBJO6pQieDARkprSWlT52jn2/8xAbmJbCLoDjanqZnDacTCFhaL2Cxy
         JwqmVv6ySrN/cwsBzEUGpewPfD12atwwVa7bCp3Dg3VAhtIe8jiElXk1JyhCLI8diRhr
         GpBVy4HRt+qSMl5DNqnG3Heus/gZsvpDUZ0B4FGgAgBBS5+nNvc5+PavK/cKHqbKjDON
         jM2A==
X-Forwarded-Encrypted: i=1; AL+hErHusyZsp50IRfDyxOhrTVh4vyvzMaGJ5aQQaruhBFiRyXrYd8LUdfwgWDYic8Xu2ZrT2WHPPvewv2A=@lists.infradead.org
X-Gm-Message-State: APuU4Z94BSQ2fpyp1qgNSYJtUp2rv7SLWZcjYIg1Emh7wRf2jLJXcU6b
	tD0ak+Nrc1G5njKndWwH0nbXa9NFgOw1jMyrBwYHw51BwK1H7+rPhqr3
X-Gm-Gg: AZFdTZd09jiYsrChS7uY7HVRWKk9hAadb1W+VrcW6ethTtfMo3uQ5GAZ2y7C5Wthach
	m/14/7tYrpZgBxjofuQCWP+dXR8gK2/Tri0IoI2fGWrIied6HTbWlxreUc23AmozQMoP8iIqDBv
	q4F/yKcTuHSl9bDyzzsMJJmy/PUcBm8czb5TqYTaUu1bzIvZR/k8OiRrugr29Lwo3lcxOKHluat
	RVfV3DGbJKKXutoL0ZWzkI5Bpp0sprTkF5aH2OlmqqNbQsE2jJ2IHM9y6PZx1AYcqXCtRj2HVuN
	X/3hXDLgKKhjZDme/ur/DiEVyaRGXKJphS9pXrcmc6U0Bv9VZFtJIktBo7yRFZ0K0M8U/o89BkD
	0kb2yF5gRA42kwN44pHtiDIbdXc8sEnQN9Oi7c1ZG/RVZ/pGq+KISGMsbi1D89VuMYqlIv6Sftz
	WJO2+nqvCeMf9CAhy0XDN6RvIHiuiEN1q0SycNogMyyNXsFMEAP+cGUqRlLU1lhkKCh0wrHTixO
	tTy7rAKfGLWYTePnaRPg1SsCik5DPIAXTl1iPQ52/ov5+wnJFZbut96T3bLHOD+4kDWGaXigIam
	AIDPDj8fiF1xSluBa7S4qOsvHpdU3VPltjGh1DLQR8nyBcb5+20Elf37UWkHXBYnMtNkUKQw9hP
	ZhQtUm7ozhXwISBSodFmiVGitpLwU2vyOdQUX2cDgvbJpUw==
X-Received: by 2002:a05:600c:a07:b0:4b6:267a:dd6e with SMTP id 5b1f17b1804b1-4bc368bb958mr58561895e9.28.1797156287958;
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:47 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 21/22] arm64: dts: amlogic: t7: add the Mali GPU
Date: Sun, 13 Dec 2026 10:04:20 +0000
Message-ID: <20261213100421.907799-22-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_100449_140017_E5595BEE 
X-CRM114-Status: UNSURE (   9.06  )
X-CRM114-Notice: Please train this message.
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

Add the Mali-G52 GPU, its OPP table and a GPU cooling map.

As on the G12B, the GPU is cache coherent. Without dma-coherent, it
reads stale data and its jobs fault.

All OPPs keep the 860 mV set by the bootloader, as the vendor kernel
never changes this supply. 285 MHz is left out, because switching to
its fclk_div7 parent caused an SError.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 64 +++++++++++++++++++++
 1 file changed, 64 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index 43c4a2f5ab94..89561a07616f 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -242,6 +242,35 @@ scmi_clk: protocol@14 {
 		};
 	};
 
+	gpu_opp_table: opp-table-gpu {
+		compatible = "operating-points-v2";
+
+		opp-249999996 {
+			opp-hz = /bits/ 64 <249999996>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-399999994 {
+			opp-hz = /bits/ 64 <399999994>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-499999992 {
+			opp-hz = /bits/ 64 <499999992>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-666666656 {
+			opp-hz = /bits/ 64 <666666656>;
+			opp-microvolt = <860000>;
+		};
+
+		opp-799999987 {
+			opp-hz = /bits/ 64 <799999987>;
+			opp-microvolt = <860000>;
+		};
+	};
+
 	soc {
 		compatible = "simple-bus";
 		#address-cells = <2>;
@@ -921,6 +950,33 @@ hevc_tsensor: temperature-sensor@9a000 {
 				#thermal-sensor-cells = <0>;
 				amlogic,secure-monitor = <&sm 5>;
 			};
+
+			mali: gpu@400000 {
+				compatible = "amlogic,t7-mali",
+					     "amlogic,meson-g12a-mali",
+					     "arm,mali-bifrost";
+				reg = <0x0 0x400000 0x0 0x40000>;
+				interrupts = <GIC_SPI 146 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 145 IRQ_TYPE_LEVEL_HIGH>,
+					     <GIC_SPI 144 IRQ_TYPE_LEVEL_HIGH>;
+				interrupt-names = "job", "mmu", "gpu";
+				clocks = <&clkc_periphs CLKID_MALI>,
+					 <&clkc_periphs CLKID_SYS_MALI>;
+				clock-names = "gpu", "bus";
+				assigned-clocks = <&clkc_periphs CLKID_MALI_0_SEL>,
+						  <&clkc_periphs CLKID_MALI_0>,
+						  <&clkc_periphs CLKID_MALI>;
+				assigned-clock-parents = <&scmi_clk CLKID_FCLK_DIV2P5>,
+							 <0>,
+							 <&clkc_periphs CLKID_MALI_0>;
+				assigned-clock-rates = <0>, <800000000>, <0>;
+				resets = <&reset RESET_MALI_CAPB3>, <&reset RESET_MALI>;
+				power-domains = <&pwrc PWRC_T7_MALI_TOP_ID>;
+				operating-points-v2 = <&gpu_opp_table>;
+				#cooling-cells = <2>;
+				dma-coherent;
+				status = "disabled";
+			};
 		};
 
 		vpu_hdmi: display@ff000000 {
@@ -1135,6 +1191,14 @@ gpu_critical: gpu-critical {
 					type = "critical";
 				};
 			};
+
+			cooling-maps {
+				map-gpu {
+					trip = <&gpu_passive>;
+					cooling-device =
+						<&mali THERMAL_NO_LIMIT THERMAL_NO_LIMIT>;
+				};
+			};
 		};
 
 		hevc_thermal: hevc-thermal {
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
