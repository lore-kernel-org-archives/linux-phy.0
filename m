Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F67B606A686
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 23:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=yMeA1DHR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=D1OF2VKDAiUrtJP3W49/hbMRfeAegAkcTzwCuFk/+s8=; b=yMeA1DHRlGLW+86XGRSCcTMERR
	RoNDwAqK7FLilihAMkVKz59UCgzeWp4gjW6abYHfT+EAEvvdKGFVHHO2H1rxhw9ZHyMLzciQS9E44
	ftN4qoUJlMjP/bZYcYuGkENHtZyx5EEMbVZkoEcsjRuB9E9t1IWmwjJ6D2yTwiPnXjx9pV1WOJ1KU
	So7/qk20AMvzieSXMFyEPaez9bKqTCsEVkzGex2W3vqEFYsIAdX3m8ePjbEsfdxd3sbnlISGYJXI1
	AIFRkegBDDz0EsnYqmHkuQJB4xlbgFbkCGhTi8DSMy+e+muOyjrlgUF41b0Y/jwc1VwlM52UEkM1K
	fqj6h6Ew==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVn-0000000Bn0q-0Ksm;
	Tue, 15 Dec 2026 23:00:47 +0000
Received: from mail-wm1-f43.google.com ([209.85.128.43])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdbVi-0000000BmxJ-3a4Z
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 23:00:45 +0000
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso11790405e9.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 15:00:42 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797375641; x=1797980441;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B7rpA7njQKURl44FQQwpfathblfyZgfxFzYH4IMuW3Q=;
        b=h5u8Cs6J9ujn3EABMW3cIxbJzCYv4i4gG7hsa1BmiF/XeJP2f4IB+RpeXpMApIYsU2
         Nn7F99J+I1nvWaP88xbjeOOgaShygRx+ojAogz3DX5TG0Cpc03cZxagStFlgknVI8u6F
         /V6VFRHSYTG5WN4SsBqG8/vXlJHvwZDQ8u0f/Uj/+/O0K3XGeHbiYW0pdQvCx1XX6gUW
         6BmgUC2FjvhWgCrDYXQXbzBAJAclutjF5pupKFVLj1tqDCzDW/Tk6swc1bQ5hlc4YO/O
         6RyE2Dw6fCk03OGyPHr1Za+FzSOb/uNPuyZq7CzNDrIqKQXEzqNpRn+dArtNmfXtTHhM
         5skw==
X-Forwarded-Encrypted: i=1; AL+hErEeaXntTRxyKE7IxHthrSbcYYiybWpoT8NjyEEAIKAfN0wFwl8HY364Ya0dhb1fwXok0R11IwJ7yGg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGqGb6ThN8WfmY4dVVENQ9IsGZmVUIG077ps6nUkQxMFaOlOwBN
	/78KUe2LAZqynFInHvQBU9dMMOOCQL0g/lRxqKBz+q1GdMg9qnNRqfkS
X-Gm-Gg: AZFdTZc2TQhtgVW+H7j5FbbRYM8ugwyFvAEecY+8lbjLVkKI7m6ak7iTAEAE060utT8
	NXyc5djDtFyp6vABuYf4KLGAdixhnIpO6/+hYuWoAkZj8pKnGzvKavcVi+Rd69beM7hKGa0gTbd
	WI1WS3oOf6cKY/6KHyxnCox8k19WtlgQj7rZRFuF2q2e5163GCic8YMSfKkY/jUPHb9BiBURV3H
	6rU4EUJNeOD3XUOa78wb5lwQYElrt6POczkL/E3sTsMZuyGLSsm9NgzDghsPS8hDITZWwSebWXD
	WQ9mCw64DSFQaS3k+jgkIMKn359VL34DP2une5d+CkHosUTm8QI3OSqs3CWFfdRqeBVPLYJzLcI
	rFDWS/doVFB3xrB9JLCNaM8EVLbgKyNFBwWqIsKNoei7V/eylgtqtIr1P/dvi4OuXn85Y0mCiYs
	P1bEMUXAA3/8HduWE7AbdC1TKz+Abj9Uh6iogvn5TY9f7hCagWEOUH6FwM57JixqQxlioq6LheP
	xu5VfhvOpmP5eabNGFTfOZ3ieVpT+DBVHPPTnrxuplOAvePPmPjFML1HFteDp/x4jNU3I6e0rAS
	SI35E3XUoKRs8bo6CfhKzeKCg8HYREM8wNCOsSgIJxQsm1AGcO23AP43jkbq3SQttvab53XV27W
	pS0SNAY+hmEeQHWK8uIs29vZs
X-Received: by 2002:a05:600c:628c:b0:4b7:6942:39bf with SMTP id 5b1f17b1804b1-4bd936c957dmr7782205e9.28.1797375640813;
        Tue, 15 Dec 2026 15:00:40 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec04sm8638465e9.4.2026.12.15.15.00.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 15:00:40 -0800 (PST)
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
Subject: [PATCH 0/7] PCI: meson: add PCIe support for the Amlogic T7
Date: Tue, 15 Dec 2026 23:00:30 +0000
Message-ID: <20261215230037.460215-1-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_150043_541580_5642E9CC 
X-CRM114-Status: GOOD (  18.89  )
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
X-Spam-Status: No, score=-13.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This adds the PCIe 2.0 x1 controller A of the Amlogic T7 and its PHY,
and enables the M.2 M-key slot of the Khadas VIM4.

The T7 PHY has the AXG registers but no separate analog PHY, so the
AXG PHY driver now treats the analog PHY as optional. The controller
is the AXG one, with one T7 difference: the memory controller drops
all DMA from PCIe devices by default. An NVMe drive enumerates, but
its first command times out, because the data it writes never
reaches memory. The secure firmware can open a window for PCIe DMA
over one region below 4 GiB. The driver opens it over a restricted
DMA pool from the device tree at probe and closes it on remove, so
all device DMA is bounced through that pool.

Patch 1 is needed for this: the firmware reaches the memory controller
through its APB clock, which no Linux driver claims. Once it is
switched off at the end of boot, the firmware call hangs the board.

Open questions:
 - The window is opened with raw SMC calls (0xb200e023 and
   0xb200e024), not through the meson_sm firmware driver. I am not
   sure which way is preferred.
 - Legacy INTx interrupts get lost, so the driver relies on MSI.

Patch 5 conflicts with Igor Velkov's "PCI: meson: Add system
suspend/resume support" v2 [1], which moves the PHY power-on and reset
from probe into the host .init callback and removes the err_phy label.
On top of that series the resolution is to keep both new includes and
return directly when opening the DMA window fails:

	if (device_get_match_data(dev)) {
		ret = meson_pcie_t7_open_dma_window(dev);
		if (ret)
			return ret;
	}

I can rebase on that series if it lands first.

Tested on the Khadas VIM4 with a Samsung SM951 NVMe SSD on the Khadas
M2X board, at Gen2 x1: the drive and its partitions show up at boot.
With Igor's v2 on top, system suspend with pm_test=platform also works:
genpd switches the T7 PCIE domain off, and after resume the link trains
again and the first 64 MiB of the drive read back with the same SHA-1.
The DMA window survives the domain power cycle, so no T7 resume step is
needed. Suspend prints "Timeout waiting for L2 entry! LTSSM: 0x14"
(the link stays in L1); I reported that on Igor's thread.

linux-next does not boot on the T7 as is: since 5b07c36129e7
("firmware: arm: scmi: Add centralized detection of truncated
replies") every SCMI clock fails, and the SD and eMMC hosts then fail
to probe. The tests above ran with that check reduced to a warning.
This is unrelated to the series; reported here:
https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/

Patches by tree: clk 1, phy 2-3, PCI 4-5, Amlogic 6-7.

[1] https://lore.kernel.org/r/20261211-b4-pci-meson-suspend-v2-0-cd4fa0495430@iav.lv

Lucas Tanure (7):
  clk: meson: t7: keep the memory controller APB clock running
  dt-bindings: phy: amlogic,meson-axg-pcie: add T7
  phy: amlogic: phy-meson-axg-pcie: add T7 support
  dt-bindings: PCI: amlogic,axg-pcie: add T7
  PCI: meson: add T7 support
  arm64: dts: amlogic: t7: add the PCIe A controller
  arm64: dts: amlogic: t7: khadas-vim4: enable the M.2 slot

 .../bindings/pci/amlogic,axg-pcie.yaml        | 19 +++++++
 .../bindings/phy/amlogic,meson-axg-pcie.yaml  | 21 ++++++--
 .../amlogic/amlogic-t7-a311d2-khadas-vim4.dts | 17 +++++++
 arch/arm64/boot/dts/amlogic/amlogic-t7.dtsi   | 39 +++++++++++++++
 drivers/clk/meson/t7-peripherals.c            |  5 +-
 drivers/pci/controller/dwc/pci-meson.c        | 50 +++++++++++++++++++
 drivers/phy/amlogic/phy-meson-axg-pcie.c      |  5 +-
 7 files changed, 151 insertions(+), 5 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
