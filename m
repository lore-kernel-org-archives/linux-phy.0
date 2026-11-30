Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34156606A320
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 13:13:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=z6O7u8yz;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=WF4MDOcR
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=K1w3NWe8asDKnElE9vziovbBcD6GOgz0qb75iqRWpRs=; b=z6O7u8yzXjwPAkFXU6Io0RrLQW
	bP2XhOmbA6SGWbzn9SopKWUKsuS+pRLjLFDVyQgNp0B4/zGvhe70mTZ5ZLrIQdyXnjV9+flkh0VcT
	1ANIIuO0rNQoq83jvtAMbY3rLAw9J4c4boCiYmPidAx+B9LTPKtZDcqbfDv5tW7TgKg7NSQsa8egP
	jQNOkyNoDEonqNLRY/ZF1OSnutZjFr7SSV7oLh1CRia8SJgajj1QpSgoEJJZZsy7QrLGscXTe8nn0
	fhFMVactXqhd0jKPqReI0IyCu175fi2br5EANxFRMNU/YlNK2/sDupD6hLvlYT0qZyq48lijORmcd
	p389fFiw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1CZ-00000004eKF-3iBJ;
	Mon, 30 Nov 2026 13:13:51 +0000
Received: from m16.mail.163.com ([117.135.210.4])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1CR-00000004eAy-2fvs;
	Mon, 30 Nov 2026 13:13:46 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=4b
	aTcUJ2MLZ1othXnYsAMFelh2PzwO+Y5CWnuxSR+xI=; b=WF4MDOcRK+ZGemIkfh
	X3X9KexPTiq0ToWDK5MHEQRkZeBxio1qUjyPaGnJpLGZ1ewRDqDkN+Lt/jJ6qdAw
	LDts6tL4+CqIBpFgwjqc7lvL+PqtqUTDVMwgYmut00TOBeAJo74lW5tGxYELA64S
	TxUMH0A22WIvDMA4eYAto9YPA=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g1-0 (Coremail) with SMTP id _____wCHjpdkdg1ruHF3Kg--.58003S2;
	Mon, 30 Nov 2026 21:13:09 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: vkoul@kernel.org
Cc: neil.armstrong@linaro.org,
	mani@kernel.org,
	heiko@sntech.de,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-rockchip@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] phy: rockchip: inno-hdmi: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:13:07 +0800
Message-ID: <20261130131307.80770-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: _____wCHjpdkdg1ruHF3Kg--.58003S2
X-Coremail-Antispam: 1Uf129KBjvdXoWrKw4DZFyfGF1kWrWUZFy7KFg_yoWktFgE9a
	1vqr1UXa1v9ry3Gw1UZFyxurWvk3Z8WF17Ga1DtF93Aw1xZ39aqFZ5W3WrZr9rGa17GFyv
	g392vF17ury7tjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUvcSsGvfC2KfnxnUUI43ZEXa7sRR3kZDUUUUU==
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7QXUnWsNdmXE9gAA3m
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_051344_898505_E88CC22E 
X-CRM114-Status: UNSURE (   7.62  )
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

phy-rockchip-inno-hdmi.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but PHY_ROCKCHIP_INNO_HDMI does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 53706a116863 ("phy: add Rockchip Innosilicon hdmi phy")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/phy/rockchip/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/rockchip/Kconfig b/drivers/phy/rockchip/Kconfig
index 39759bb..c849c04 100644
--- a/drivers/phy/rockchip/Kconfig
+++ b/drivers/phy/rockchip/Kconfig
@@ -34,6 +34,7 @@ config PHY_ROCKCHIP_INNO_HDMI
 	depends on COMMON_CLK
 	depends on HAS_IOMEM
 	select GENERIC_PHY
+	select REGMAP_MMIO
 	help
 	  Enable this to support the Rockchip Innosilicon HDMI PHY.
 

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
