Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54556606A321
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 23:01:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fKF1aSa+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Ph/imHvMdRnvJiSOYnaSFTLH8JF9MoPPpBLlFOab2bc=; b=fKF1aSa+eWyu4rd4ayR8W5HK9c
	0F9muGMJAbCM0OmHb91Z9EGZjM6vv+4l/rHFib7i66UNclMifCLSA6AYOTLb9ws5/VL4yLzSiM3ns
	b3Uuqab39aHhQO/pr1Ki3ihra/Pk52UI+cvLDJxiQyw+RBlwW50eYzBwVVB8FdkN3MVn+BA0VZr0A
	d6hRjYTiu1MDNaJcUWYfDNBsqyjtRfWH++7ZbwI+KBUKAvWfecgVBCSrzD4RWE/GJs6sW7JqvT4si
	QLcrZ8oMBzhmdC/I5XBesR9r/dggBexeSlU1eBnpm/pjxOIPu+QS/eAiU1Kx+fLbVmVCaAbXlsHg3
	QZpV+r4Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbWU-0000000Bngo-0Blb;
	Tue, 15 Dec 2026 23:01:30 +0000
Received: from mail-wm1-f47.google.com ([209.85.128.47])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVr-0000000Bn6D-3i5J
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:54 +0000
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd85564de9so10667035e9.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 15:00:51 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375650; x=1797980450;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4SXNv4M4VQoX7mdg1ZOsSS8EKUw3jk1oqMolYQMcpxI=;
        b=EBBU4Bnjvc8F2PFm5E62H1uOr5LLzBrCZVNDhr+Njca0N0Dm/51dF9qIPWsXLHoMv6
         iDFDR/2UlQkVvgVBfDOVgnM7u39KGg+D80FpJKLO83aa/9m9pSTmTPdcbaaZsZYMrOUM
         q1KWn4IX1OBs13cXXDP+96lByXXgl+l7hl3B7fz8RKNDe1gxI/Tdj66SV3AXLi5a7J0O
         X7sR7OfkFJRcFZhiyFwVqE0XljPcy+F4RGUOJTRgaCXynQDfpppVDLUgUYF38yY6NYh2
         eskJfX7EY1nXphxzn6BdxAwiNJEAc5K6bnp2QmYm+KSXmK7xJojsN2Zytuk/tK++KcDI
         LRMQ==
X-Forwarded-Encrypted: i=1; AL+hErFjxbJc1XVSN4MrAofQH+m/fAQtM6pDxPlYe3BG/JRBrHk6+E5OssHr8W/W1roWRtMbwNozZbIRpjE=@lists.infradead.org
X-Gm-Message-State: AB4q+uGVwRc/8agxVA/rGIunwk0uMghHvG4fXWp6qjInyPQ2UlMQ/QT5
	MLrM/mT7MPk6V/81jbVdBxv0sdvRjTCRC2Pkxyp0RgV6xZgV97fzFqMP
X-Gm-Gg: AZFdTZfptOtXT4XfVMnU0L0oiXAUl6dz4CxRtrg1wBOG8HcO6NAT+7xPyCUCkwaPAtI
	TsZSTdLy5UvcLWlXCCy/IN9lAH6mbYed2Bs+n9ICKCGc/YRkgTHgesJLLLzXt/X6/pgmxDDYSBk
	YbGGmKCPCATFcP7TLHvpxu7ewI+dYXj6A4WIRq13ESWEHCry00qrAGWlrgsl7Frl1wOpCAeMYI7
	0KRsuKJa0ThMg/YlXfLgvb+kXeFXAG+GSkjKGQnBTahDhKv6QxGUewUqzpSzkAJCN+hcHUqYvL7
	/9tsHo/FP0SEZ1ZU8He4rDyjOQDK1H2VUeC/lxC7pj1dXzRoZk7fAFVH3jEMkGgdzB1myLuqpRG
	R/UGqKRs1W++aEn1jisePw+4I5H5ztl5tYmSq/cxwobrhY2XwTTl9cSjy1qFNAUmOerHFMe2MVv
	cbRGSgd88UuH7iWZ2xqAZofVpQQq5IqKV/VyRz146cKDGkFQQCfvPWndxyVaMF2z+AvdQw4NMVr
	HbWCOim0R0E5F3vqsd+BlG3AYI1zleZ0OuqjqWneepw5+84owVrFlulTodZ0UdXLoQBXoi54TsB
	NtUoxItSviydCckWeCZRX12C41KOFWejQ6rw4UxRhCMqvInT64QJM32wIhLirECZxs0cFL2lLYi
	GOjd10Jeo1qQfDMoAi8De+oZP
X-Received: by 2002:a05:600c:4e12:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bd92d2f8c9mr12003985e9.19.1797375650037;
        Tue, 15 Dec 2026 15:00:50 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:49 -0800 (PST)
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
Subject: [PATCH 7/7] arm64: dts: amlogic: t7: khadas-vim4: enable the M.2 slot
Date: Tue, 15 Dec 2026 23:00:37 +0000
Message-ID: <20261215230037.460215-8-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150052_802108_964D37A0 
X-CRM114-Status: UNSURE (   8.66  )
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

The M.2 M-key slot of the VIM4 is wired to PCIe A, with PERST# on
GPIOH_3. Enable it with a 64 MiB DMA pool below 4 GiB, the range that
the firmware call can open.

Tested with a Samsung SM951 NVMe SSD on the Khadas M2X board.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts   | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
index 91f81f7949bf..99f442599737 100644
--- a/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
+++ b/arch/arm64/boot/dts/amlogic/amlogic-t7-a311d2-khadas-vim4.dts
@@ -43,6 +43,13 @@ secmon_reserved_bl32: secmon@5300000 {
 			reg = <0x0 0x05300000 0x0 0x2000000>;
 			no-map;
 		};
+
+		pcie_dma_pool: pcie-dma-pool {
+			compatible = "restricted-dma-pool";
+			size = <0x0 0x4000000>;
+			alignment = <0x0 0x400000>;
+			alloc-ranges = <0x0 0x0 0x0 0xe0000000>;
+		};
 	};
 
 	dc_in: regulator-dc-in {
@@ -354,6 +361,16 @@ map {
 	};
 };
 
+&pcie_a {
+	memory-region = <&pcie_dma_pool>;
+	reset-gpios = <&gpio GPIOH_3 GPIO_ACTIVE_LOW>;
+	status = "okay";
+};
+
+&pcie_a_phy {
+	status = "okay";
+};
+
 &pwm_ab {
 	status = "okay";
 	pinctrl-0 = <&pwm_a_pins>;
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
