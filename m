Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2F8C606A680
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 23:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=UI+BNA68
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=91BLmEZH2G4gFH8ePEoJrJyr4UD8YpfFMDKJUjT5e8Q=; b=UI+BNA68LWzjg/44+eLtL20rN+
	a1l33FpIOjhj25h8DWpLKyu2/fRhE1DiK8BqYzuCwoFKRLit59SauHFGe2W7S4Axa3D+eE35pt7rV
	BQJ2ZF1UO/5ciD1hpcnAxZH77iBIkTdS9wVsxRdI7pET4uB8+rq8qE5gDYntQSR+MftrbDYpo1Og7
	ozQ8+94F9c8pOL3+NZ/pRjZ5nO7AFECZQf9hhg8BUyAZo27B9cw5npj1pUGl/oVjNBmO0SdKnbNjN
	ez0+WGUktqobhET0XO+EizFtUBFA5ISgkjN73AmAjmjbizwxtZYyTZp3TBTZwYlFhq56ZA4/S9b6/
	t/LfkJFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVn-0000000Bn1P-1DPD;
	Tue, 15 Dec 2026 23:00:47 +0000
Received: from mail-wm1-f52.google.com ([209.85.128.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVl-0000000Bmy5-0tyB
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:46 +0000
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so9827515e9.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 15:00:44 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375643; x=1797980443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0H3bACtMkLRgFPlcOi/cMxnTD1/eHJ/sZ+tYZseQRE=;
        b=uS64o5RIO6/1eMk4DVjgYrZ0unwBlYidpUPFwJgjsJMRk3HnEOzAWctURmWfqczE+V
         vlNQqAPCXw4cYklQM+uAUgwNGjMcVT8KUcyGNvYwfauBeGpKj1pDm0ptHa8p9PBplsh7
         aHzUHv1PFOV1mABCdAf0z++r3bZKvfggxafpD89xcHJiHrggMw6SAYbE8rT4pupbgTZR
         4szrggBv2Q1/ygtrew1Yg8krjR8yiIiVXhs53rpk+CZwxZB2tt8DMyce7wHXmV21FH1J
         +Mq5DQZQ3u5TvTKnqVPt5ERDb2xH2kKG3kaHWOQBLQM0XzapakHqjM8UXm+SdU/dzzIZ
         i0jA==
X-Forwarded-Encrypted: i=1; AL+hErEcJ2r2viGyprFoVUh4EmmugpAhMt3+nAU9NwuWhlO+/ZxCHmR3wSpioa/LkeF7TtlpLISXhOhjPM8=@lists.infradead.org
X-Gm-Message-State: AB4q+uHNuFmeXyeaFfhEH7e9Fbe7lDhEjX05PZRQzCTK972mguSRNHng
	l/3NqFASIUFupFO0NCcKRFffaWicq6peOwPed1SDuFsEtZ9Tp4g5BjT4
X-Gm-Gg: AZFdTZepBppWJCtmd9R+N9GJE/rAtsolXETqrCuB+L0xqn0ud4Py3EQR2jm1q0CzWSa
	MOthwcfEB0CtMj9y4mqpSD5fhFuXVxs23xy+Lv7K5xyeu33D1x0K6hg6Y2ZoQyj14MzMprIamRc
	DVppk7Xujf+aPyY2vwU5wKv+9sKKPsKuuUBJLoQdslfFQV+bAx+IXEWfHWjGdgvVpZ9iWmXr6gj
	/39JfT22FgfXnJ6S5EvLx5KqYxXH15n3aLF4qmPPoC/UiVj0KNPv/KS+2q3D+bjHdoQygC2B9AL
	d7sW0aq5djUa12z0zgvIlZl2zqNzc3948Zi0d8rOLSn8GedkswFlsw/+GDPcgls5o+Zidd8DUNW
	tCRUePU4eCYN4FYsG4KbLwUGyiatDnyAfYyV6qIcwcigU5kwBLRCbpI80G/+X7ZlPOlJTB7RgYt
	NvbMfD/ISGwALzgJoO/KBuPoOg8gdXRwMwrnl2HBkuKEtuXADgUDkTzEqSeQ9O2w1JZCQQUf/Qt
	tOkjTlp3jenit0YDk4QICRwwJdTVWlkccU/1ZlUAwJjCcXbSsVsaCSYr6Li2oPo9cEt9kMVU6R2
	EGRG/tEz2YkBm/jwA6p86fIBnRz4v8PxLEBa7brKuwvbmwX8tRLRrZCr2DLLOgD3AcZkFvSC/xA
	7QUN4TCt70TFiDn4hp7aIyx+a
X-Received: by 2002:a05:600c:c4a7:b0:4bb:6c71:b269 with SMTP id 5b1f17b1804b1-4bd936d1796mr8378385e9.28.1797375643299;
        Tue, 15 Dec 2026 15:00:43 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:42 -0800 (PST)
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
Subject: [PATCH 1/7] clk: meson: t7: keep the memory controller APB clock running
Date: Tue, 15 Dec 2026 23:00:31 +0000
Message-ID: <20261215230037.460215-2-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215230037.460215-1-tanure@linux.com>
References: <20261215230037.460215-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150045_269667_5617BB40 
X-CRM114-Status: GOOD (  11.83  )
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

The secure firmware accesses the memory controller registers through
this clock, for example when it opens a DMA window for PCIe.

No Linux driver claims the clock, so it is switched off at the end of
boot. The next firmware call that touches the memory controller then
hangs the whole board.

Make the gate read-only, as the S7 driver already does.

Fixes: fab4d651b592 ("clk: meson: t7: add t7 clock peripherals controller driver")
Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/clk/meson/t7-peripherals.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/meson/t7-peripherals.c b/drivers/clk/meson/t7-peripherals.c
index 2f429ea86796..eccda4e188f8 100644
--- a/drivers/clk/meson/t7-peripherals.c
+++ b/drivers/clk/meson/t7-peripherals.c
@@ -934,6 +934,9 @@ static const struct clk_parent_data t7_sys_pclk_parents = { .fw_name = "sys" };
 #define T7_SYS_PCLK(_name, _reg, _bit, _flags) \
 	MESON_PCLK(t7_##_name, _reg, _bit, &t7_sys_pclk_parents, _flags)
 
+#define T7_SYS_PCLK_RO(_name, _reg, _bit) \
+	MESON_PCLK_RO(t7_##_name, _reg, _bit, &t7_sys_pclk_parents, 0)
+
 static T7_SYS_PCLK(sys_ddr,		SYS_CLK_EN0_REG0, 0,	0);
 static T7_SYS_PCLK(sys_dos,		SYS_CLK_EN0_REG0, 1,	0);
 static T7_SYS_PCLK(sys_mipi_dsi_a,	SYS_CLK_EN0_REG0, 2,	0);
@@ -995,7 +998,7 @@ static T7_SYS_PCLK(sys_i2c_m_f,		SYS_CLK_EN0_REG2, 3,	0);
 static T7_SYS_PCLK(sys_hdmitx_apb,	SYS_CLK_EN0_REG2, 4,	0);
 static T7_SYS_PCLK(sys_i2c_s_a,		SYS_CLK_EN0_REG2, 5,	0);
 static T7_SYS_PCLK(sys_hdmirx_pclk,	SYS_CLK_EN0_REG2, 8,	0);
-static T7_SYS_PCLK(sys_mmc_apb,		SYS_CLK_EN0_REG2, 11,	0);
+static T7_SYS_PCLK_RO(sys_mmc_apb,	SYS_CLK_EN0_REG2, 11);
 static T7_SYS_PCLK(sys_mipi_isp_pclk,	SYS_CLK_EN0_REG2, 17,	0);
 static T7_SYS_PCLK(sys_rsa,		SYS_CLK_EN0_REG2, 18,	0);
 static T7_SYS_PCLK(sys_pclk_sys_apb,	SYS_CLK_EN0_REG2, 19,	0);
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
