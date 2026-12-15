Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F6F606A33D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hj3M9/fP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=PNDzJ/WPC92f1cbAb9YDH0DRwsP2h3wO7SyTl/uotBk=; b=hj3M9/fPoJs5pRQ4NvqkbEiGDa
	uGVISRJxB88qyCEzRwTahBQtoeXWbd0aDbqFeDKI2DGX4afJpNzPiScGRIqGplMaTgTiT8RAbThlT
	VKUO0nwFUhBoaa0+Xo3QEmUDeCrd/MXKlQfin8UGyAySH5H28UgV13xWcltkyj2xt45xJVoQJ8An0
	UOlpcrIMX+ZP81WPDWYTHA5kESk57VOjskTC2XJ5CPKg7aK+Ai8aH1ap9zZpelxHxCLSbY4mBlySb
	VaQ/JlXu/3o1cSKj2Re+QzudmWY0eyXMHXHS7gTBh9TPxaxmT+aria5H+Fsdq4RG5JPbt1J5v5wfm
	XFDv0uXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbWH-0000000BnXJ-237M;
	Tue, 15 Dec 2026 23:01:17 +0000
Received: from mail-wm1-f48.google.com ([209.85.128.48])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVq-0000000Bn5l-30AK
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:52 +0000
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bc39f8eb98so9964875e9.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 15:00:50 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375649; x=1797980449;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=7CaMIe1+32O9X27r3lfjHcAbHiKSVCfzCa7mHfQvd2U=;
        b=N6iU4f8frW2Pmn6KL0HpxE8FV6On55gZY6YBLEvqVJkBitdE8daqzQIgFTWfFwsBf6
         TlqhbPuX9kZ8sb/tNdo0jpnmmUIcsrSFxiw6FDGzTEMqu2k+l4HXnZtM31Iexk8Dw4As
         55tTH8q5HsiI9jz+pBmhG8wcpfvC4KtKaL6g2LvWPOZ6oLSWxeubJ5316jlJS6eVYTjY
         WeX8dI/zwzR9bLb75xvwOzcKprpkI/iaRtPCXwKJLw1En0I/eeZiWZP+1+8fTxflPh1R
         tjWlsVDrS5gpYQMHdTlbO1uK1+uCGgSF16d9YK7EwsIEVL9x3UqxyPvoz5oqOrBKnug7
         Z4BQ==
X-Forwarded-Encrypted: i=1; AL+hErEGlo4BLwN8aTEWRplXQGK3XyTGBQVg9RNc5n4j8jJDzvj04DnWjZn1PmxiiPDaLyr3oMuBV7tlYfs=@lists.infradead.org
X-Gm-Message-State: AB4q+uFr1Bg2jafNxkMpkWl2VUi+X/prKh5nU8K7qxZYpcEiNsVCLRuh
	mF5IUAlrL6O7+A9MsR6K32WMmdhPRV/shmpg4TCIZpB2BLtL1jBELGaE
X-Gm-Gg: AZFdTZfyu8UWA8FyKErzLh/9AwnHlxtZkUacgi06XysCp7GjamzlbvsgB5HzBI1GFEI
	UQ4jdzgx3xopUy23G4qnXCijLyMSqFXUd9YxW2OnyNxjg5i44YF9Q0Nrbl+RWt07XkPh+Br4fTJ
	OvHbUUSX/U224yDqSWCfZk22850OW2IQagZwAanMCuSFwOECOEFyPygUjzJ7s9A2X9D3LLPbcM8
	fNTsosxqeclYJEIZUjsz9RkT75SPalrfz4nj5TBibaOIuJHS4kQ9zihBANDtWEb+joRZ0UlRvWt
	zS95Vz48oRTAkWpufIuSNSl6jX2ukdeQSnTW1h/N5TmO/uJmjpxiOSUQ2zZRRaUcPouoWEVq0XF
	uRVOo5oIE5Ap0oWvS5u6f+UpHV31xHIm/U9Mup3nqiOgdiv11pi8kR6raJvQvhKuQ/nZujG6n+7
	x4VqazLp7nh2lNAIzRaAubnxZJQxLdpO4hHJtYBbPiafGYpe1BXLBvpzNIXJAnZhUTKB9iFNCkb
	TlGl2AeD7mCDlSz20hDZjWsfDIkCwHo5U7xORFTQjC03WARP0lTEOpzDdRl6zi2dP+ezgsx9TBS
	SHlunRoeVeItow6Up29zg2VEueT/eMDb35hsoY9E7LbTBxZabJPpwoeckSxuWFoL8BGdynDiIOj
	JZPLznUOJ/SjsqXfWYl+UTg1j
X-Received: by 2002:a05:600c:698d:b0:4bc:9068:fc57 with SMTP id 5b1f17b1804b1-4bd92d1f41amr11884855e9.14.1797375649005;
        Tue, 15 Dec 2026 15:00:49 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:47 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Lorenzo Pieralisi <lpieralisi@kernel.org>,
	=?UTF-8?q?Krzysztof=20Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Yue Wang <yue.wang@Amlogic.com>
Cc: Jerome Brunet <jbrunet@baylibre.com>,
	Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Igor Velkov <iav@iav.lv>,
	linux-pci@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org
Subject: [PATCH 6/7] arm64: dts: amlogic: t7: add the PCIe A controller
Date: Tue, 15 Dec 2026 23:00:36 +0000
Message-ID: <20261215230037.460215-7-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150051_260689_6C8A47B7 
X-CRM114-Status: UNSURE (   8.35  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Describe the PCIe 2.0 x1 controller of T7 and its PHY. Both stay
disabled; a board that enables them must also give a DMA pool.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi | 39 +++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
index aacdd0db1ca2..bfae79fd4bf7 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi
@@ -247,6 +247,37 @@ soc {
 		#size-cells = <2>;
 		ranges;
 
+		pcie_a: pcie@f5000000 {
+			compatible = "amlogic,t7-pcie", "snps,dw-pcie";
+			reg = <0x0 0xf5000000 0x0 0x400000>,
+			      <0x0 0xfe02c000 0x0 0x2000>,
+			      <0x0 0xf5400000 0x0 0x200000>;
+			reg-names = "dbi", "cfg", "config";
+			interrupts = <GIC_SPI 141 IRQ_TYPE_LEVEL_HIGH>;
+			#interrupt-cells = <1>;
+			interrupt-map-mask = <0 0 0 0>;
+			interrupt-map = <0 0 0 0 &gic GIC_SPI 143 IRQ_TYPE_EDGE_RISING>;
+			bus-range = <0x0 0xff>;
+			#address-cells = <3>;
+			#size-cells = <2>;
+			device_type = "pci";
+			ranges = <0x81000000 0x0 0x0 0x0 0xf5600000 0x0 0x100000>,
+				 <0x82000000 0x0 0xf5700000 0x0 0xf5700000 0x0 0x1900000>;
+			clocks = <&clkc_periphs CLKID_SYS_PCIE_PHY>,
+				 <&clkc_periphs CLKID_SYS_PCIE>,
+				 <&pcie CLKID_PCIE_PLL>;
+			clock-names = "general", "pclk", "port";
+			resets = <&reset RESET_PCIE_A>,
+				 <&reset RESET_PCIE_APB>;
+			reset-names = "port", "apb";
+			power-domains = <&pwrc PWRC_T7_PCIE_ID>;
+			num-lanes = <1>;
+			max-link-speed = <2>;
+			phys = <&pcie_a_phy>;
+			phy-names = "pcie";
+			status = "disabled";
+		};
+
 		gic: interrupt-controller@fff01000 {
 			compatible = "arm,gic-400";
 			#interrupt-cells = <3>;
@@ -624,6 +655,14 @@ gpio_intc: interrupt-controller@4080 {
 					<10 11 12 13 14 15 16 17 18 19 20 21>;
 			};
 
+			pcie_a_phy: phy@2a000 {
+				compatible = "amlogic,t7-pcie-phy";
+				reg = <0x0 0x2a000 0x0 0x2000>;
+				resets = <&reset RESET_PCIE_PHY>;
+				#phy-cells = <0>;
+				status = "disabled";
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
