Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CB0A606A327
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 11:25:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=bGb2Ky6H
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=pRR5hsm825ICH3QqOk6S9/corIVklh2sthPOSsQnEHw=; b=bGb2Ky6H0oXB2Euffe29R1I44N
	XlByQM2Ib8jwRcH2vgNXLTJzUiNeDij5y073hWdb5397MuBvMIrOg4AJ2HddsxxGFO5Sb8VK8JRyO
	OTR3Fu+m1zgXSVcF2BMN3Tw+0G5ztWbuMfs+UnOzFvk/ee5s3D1o99d0iZSDQ3+FiUJ2Pt9Z5YdkW
	bOzxnaJ7Z+VnqAwN/mo1R3YxZEnuwaQVg2Ywcwe24K8eI9MQYbraEN8O6y0HTFXnMlJf8bdJbT5cd
	LhOSpa4wif3PugPmIuJH3MXvCTm/yLmT2Ee8Ryf4VKCKqNxDAq6yjX7pnt3GB/gHwCxJKAmIYbtA7
	0fVpuJ9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchiF-00000004hNa-3rBc;
	Sun, 13 Dec 2026 11:25:55 +0000
Received: from mail-wr1-f53.google.com ([209.85.221.53])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xchhg-00000004gbe-3XSc
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 11:25:23 +0000
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-491846221ffso1570395f8f.3
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 03:25:20 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797161119; x=1797765919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QejjYcu5OHLFF9Kd3g5XtIaMErZGUBVF7h/gqY0ikCE=;
        b=v1cb3JRQJkNdaa6LtDhCkEhUDJOIKdhu3KO7AwFfDVkok2vF8W9zIcaNw0KnP59STR
         +2qcFNHAM0qCormjiBUBSvp3FaJZ5pEOGiCZ6xMLB5XS+rOaq5nYN2/ab1ZgZP2JfdHL
         DbsR99VpGGprdZQiCLTKgoEV5qJJ1tN0NQpL+DcrZaTXX8Wh/VzkE0undeEgOyDCpcPv
         kLXQvNWRzPI55nxgI65jKhbM1FDJkl4+ZsMmkIHydqmN0PrwFpD88vfJIxvUuytbRxbV
         0RusgLZIpc1758fvuQj6mS7zrtj+i4lEc/XEvUF+MnRPD4oIlOv1zqvMjAmRbAwYlUsQ
         S2aQ==
X-Forwarded-Encrypted: i=1; AL+hErGgfWfq0wAp4xUBx/pbEX2a+3XSVhRyJp0Fr1TxvJf3iA8rK1gynpC9oNYDVJMvAf/TR5gKTpPWqNk=@lists.infradead.org
X-Gm-Message-State: AB4q+uGcGe/MMhIoaNGEWY9B+ttWdAxB6zl4lsI5+GD8xNI0gDeYCbo0
	j//YzyqpucOPtqFegYCcZ2C8+o0dhp+gqNzpecus43WHlwSps90fyF+I
X-Gm-Gg: AZFdTZcnSyWGjxHed7MmMVj/IcfJQvg+UIqGMbFKC9YXR5Ql2bbNgQJ2Oy02F30tneh
	7WXA9UK2ToamNfGbPlruDyKIgj6wM3DyzB1pHBupN9rnmIp+d2l7EmMO+kf4rdFU74aNWpgyU59
	mbNXBTjQv+ru/h0K9SdinEyxU13nOoJYXcAejSzrILKymQ+lGwIL0Kf0IkwAmfJj5a36XO/ZmYV
	xMxR7paPFKdkcqfhzY/BTNjPyK9ClvEoaQxPX/czlYPapa23pf1pOHGKp+nqYdgjSmnRQBpYoQ1
	wCh7r0vD0LvmXdG1r1qv+QTv24enub/9I/tPR51hHnbRj1bA753ntKQDmCyJqt979Stnaju3a/A
	Tf24h2DlRFW8qoYmUnoMcur8l4Ryy2MPazVepco/09atFsqu0yTGrK/ETr2Zd9EJvTxbokZHFka
	YBUV27Xm7sDWyhkjFG0HyhxbR+OM9nVH9u5dajTnWlvSHPn1lmuDIsMwWzJ7tQ0+KRvOhZlgwxI
	Xarvi6Krqp+bdEsgvzx3nrrFWWROd1SI/IA7/MKesntxKBHN5BZE5bT9t9vjjwCugBQB+lKYglC
	sf6dJwV9MyOFlUz1d6/u4q7Kh2UeUOl10tqHBfwkssdH7sIewyG7mepoJI5fiDT4UHGXl6KYvGE
	4J8Rn2PqT3mulROrF/WQ0lJOB
X-Received: by 2002:a05:6000:2506:b0:48d:ff71:dd87 with SMTP id ffacd0b85a97d-4e4e54927a9mr7485079f8f.17.1797161118869;
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e64c2093d2sm3651464f8f.14.2026.12.13.03.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 03:25:18 -0800 (PST)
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
Subject: [PATCH v3 09/10] clk: meson: t7: add a rate table to the PCIe PLL
Date: Sun, 13 Dec 2026 11:25:08 +0000
Message-ID: <20261213112510.961141-10-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213112510.961141-1-tanure@linux.com>
References: <20261213112510.961141-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_032520_984403_5C383DAF 
X-CRM114-Status: GOOD (  13.10  )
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

The PCIe PLL of the Amlogic T7 has no list of the rates it supports,
so every request to set its rate, or the rate of a clock below it,
fails. A device tree that asks for the 100MHz PCIe reference clock
with assigned-clock-rates gets an error in the boot log when the
bootloader left the PLL at another rate. When the PLL is off at boot,
the request is ignored without a message.

The PLL runs at a single setting, written when it is enabled.
Describe that setting, as the G12A PCIe PLL does.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-pll.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/clk/meson/t7-pll.c b/drivers/clk/meson/t7-pll.c
index 0a622f45fa36..029bde5d13ee 100644
--- a/drivers/clk/meson/t7-pll.c
+++ b/drivers/clk/meson/t7-pll.c
@@ -312,6 +312,12 @@ static const struct reg_sequence t7_pcie_pll_init_regs[] = {
 	{ .reg = PCIEPLL_CTRL2,	.def = 0x00001000 }
 };
 
+/* Keep a single entry table for recalc/round_rate() ops */
+static const struct pll_params_table t7_pcie_pll_table[] = {
+	PLL_PARAMS(200, 1),
+	{0, 0},
+};
+
 static struct clk_regmap t7_pcie_pll_dco = {
 	.data = &(struct meson_clk_pll_data){
 		.en = {
@@ -339,6 +345,7 @@ static struct clk_regmap t7_pcie_pll_dco = {
 			.shift   = 29,
 			.width   = 1,
 		},
+		.table = t7_pcie_pll_table,
 		.init_regs = t7_pcie_pll_init_regs,
 		.init_count = ARRAY_SIZE(t7_pcie_pll_init_regs),
 	},
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
