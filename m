Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1796B606A31C
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 13:12:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iqf17mcR;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=EiwI0/g7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=blO2PCPqc4b6u3Bvx0aqq3clvw0jrbgQgBgVQA44Fas=; b=iqf17mcRRdtsfYOc7laFLSPw1m
	DpffQ8/UoNydFirEnFKpmElId/nZCRPetZzX7oo1DcKFOJsD8LwT1nVXoMr4qPW1zOlkTclrFiLRp
	shWJCBaSKD8x+3halLpSZR7TX1ygxtnKkJNnfCkwusbqocO/qCOcZfQHx91bq6Ngb82WZJqE2OHLO
	1AtvZXdDq0HqqGEbQgPHiQJ72IwdUvy7HeKtot8dRawogOtWGn4ot0iP7LrWsYlj/JOUP0qIDNHV/
	kqjZSaonUgdkFoOlms3kRKs3DwRTxF3V0k3YZNF6Nc9ieRbRQ5shPWC9EAz6iWoMLxE60dH46Wpte
	OG/6Wk+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1B3-00000004dox-3MLf;
	Mon, 30 Nov 2026 13:12:17 +0000
Received: from m16.mail.163.com ([220.197.31.5])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xY1B1-00000004dny-0pWC
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 13:12:16 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version; bh=k2
	GOicCbqIHamc3regA0Mcmzic/zX4CP8yrmxbgUw+s=; b=EiwI0/g7DPIijkNIoL
	zxMEjVHQKypfWHbbhQozmQHi9M3Whofc5SQIRYgXOzIPaJuj9lJ78j6+oHoYW7sU
	F0V+BV9M/shxJJoLboEOg3FeK9tc27oLi7epZNorNkVi4OPZwMzyav1WwpnM5UgZ
	0GvlM3eTXJgqhCPQmuO9BK8T8=
Received: from localhost.localdomain (unknown [])
	by gzsmtp4 (Coremail) with SMTP id PygvCgBXAXIYdg1rARVgJA--.42722S2;
	Mon, 30 Nov 2026 21:11:52 +0800 (CST)
From: Pengpeng Hou <hppiscas@163.com>
To: vkoul@kernel.org
Cc: neil.armstrong@linaro.org,
	mani@kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	hppiscas@163.com
Subject: [PATCH] phy: qcom: sgmii: select REGMAP_MMIO
Date: Mon, 30 Nov 2026 21:11:50 +0800
Message-ID: <20261130131150.80498-1-hppiscas@163.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CM-TRANSID: PygvCgBXAXIYdg1rARVgJA--.42722S2
X-Coremail-Antispam: 1Uf129KBjvJXoWrKw4DZFyxXr43Cw4xWw18uFg_yoW8Jr4kpr
	Z3Ka48JF1xt3yrAF47JryxWFyrG3ZaqrW2krnYk3yYgFyDAFyS9wnYq3y7Za4Yvrs7Cr43
	t34kWayfCa45AwUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDUYxBIdaVFxhVjvjDU0xZFpf9x0pRwvtPUUUUU=
X-CM-SenderInfo: 5kssx2xfdvqiywtou0bp/xtbC7hnBimsNdhmEygAA37
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_051215_785812_FF3F4068 
X-CRM114-Status: UNSURE (   6.99  )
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

phy-qcom-sgmii-eth.c initializes an MMIO regmap using
devm_regmap_init_mmio(), but PHY_QCOM_SGMII_ETH does not select
REGMAP_MMIO. The driver can therefore be enabled without the
required register-transport implementation and fail to build.

Select REGMAP_MMIO so the backend is enabled at the linkage level
required by this consumer, rather than relying on another driver to
pull it in.

The issue was found by our static-analysis tool and manually reviewed.

Fixes: 601d06277007 ("phy: qcom: add the SGMII SerDes PHY driver")
Signed-off-by: Pengpeng Hou <hppiscas@163.com>
---
AI assistance: gpt 5 (patch preparation and review).

 drivers/phy/qualcomm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/phy/qualcomm/Kconfig b/drivers/phy/qualcomm/Kconfig
index 44a8053..3731dae 100644
--- a/drivers/phy/qualcomm/Kconfig
+++ b/drivers/phy/qualcomm/Kconfig
@@ -257,6 +257,7 @@ config PHY_QCOM_SGMII_ETH
 	depends on OF && (ARCH_QCOM || COMPILE_TEST)
 	depends on HAS_IOMEM
 	select GENERIC_PHY
+	select REGMAP_MMIO
 	help
 	  Enable this to support the internal SerDes/SGMII PHY on various
 	  Qualcomm chipsets.

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
