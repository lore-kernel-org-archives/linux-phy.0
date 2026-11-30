Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A119D606A31C
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 13:10:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Fp+RRu6Q;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=X6IheAe2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=+15msmTgChmzEY3rrRd43c0AakxywYMi9oKufwN3sew=; b=Fp+RRu6QLTXQu3yoOgqi4w+dnB
	c5rR732IcYE02V6q4jdI8A6g4iDeHq9sgXbP+OF1xL3OR1Nyxivp8oIXRHCDWk6Fhv0MMSr49EPYL
	ycNFHHoTDMYQ5GL2Zw4aBQxfB2zPOtll+QUHNwrh6ABuPPsUoBNMXK0Y7LACUJ32o7GtMLqcZZIy9
	ekoLzRSA1QxkLvK8zb1qo35hid2Q8rCtTNTCQvJmsWGB0JM0dcwvjj34TX/yfAjYQqo3ZqFgCChQ/
	/5q0s5FnFpQf8+XHOG81iswAKDs+2i26Zr2kqHtRrznrgc7kMNovrHIrlwh3DD+IX+BzCNkv8JSrI
	qpQxKYIQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY18p-00000004db9-39ox;
	Mon, 30 Nov 2026 13:10:00 +0000
Received: from m16.mail.163.com ([220.197.31.2])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY18l-00000004dZg-1wHg
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 13:09:58 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=ps
	kixPq36HpF2KYlrkCkht1irgRh7XtwIxtMm2N+piE=; b=X6IheAe2Ace7vwQ74n
	omhwqgH5A1aunjBYmV7q1wfFzp1XVZIx9Cp8C8mcsOe+shNqVDx/NkrOKlLyYOpa
	AcF600aDk0UxUYuAQWqiNilDsJE8iVztyRbY2A/A6kxbIPO2BntuXR9RZzzZ7n9T
	ysfEOb1b8j9lholzHs9EL0Xb8=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-2 (Coremail) with SMTP id _____wDnL4WRdQ1ryboPLg--.20679S2;
	Mon, 30 Nov 2026 21:09:38 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: vkoul@kernel.org
Cc: neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] phy: eswin: eic7700-sata: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:09:35 +0800
Message-ID: <20261130130935.80028-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wDnL4WRdQ1ryboPLg--.20679S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4DZFy3ZF47Wr18Gw47XFb_yoW8JryUpr
	ZrKa4UAr1kt3y2ka1UtFyI9Fy5Jan2gFWakFWkGwn8uF98Za4S9w4FqanxXa4vyrs7Ar4a
	qr9Yga43A3WUArDanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRyGQ3UUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hKfaGsNdZJszgAA3o
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_050956_167416_A0F5B9A5 
X-CRM114-Status: UNSURE (   7.59  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: -2.1 (--)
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,UNPARSEABLE_RELAY,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

phy-eic7700-sata.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but PHY_EIC7700_SATA does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 67ee9ccaa34a ("phy: eswin: Create eswin directory and add EIC7700 SATA PHY driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/phy/eswin/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/eswin/Kconfig b/drivers/phy/eswin/Kconfig
index cf2bf2e..973e908 100644
--- a/drivers/phy/eswin/Kconfig
+++ b/drivers/phy/eswin/Kconfig
@@ -7,6 +7,7 @@ config PHY_EIC7700_SATA
 	depends on ARCH_ESWIN || COMPILE_TEST
 	depends on HAS_IOMEM
 	select GENERIC_PHY
+	select REGMAP_MMIO
 	help
 	  Enable this to support SerDes/Phy found on ESWIN's
 	  EIC7700 SoC. This Phy supports SATA 1.5 Gb/s,

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
