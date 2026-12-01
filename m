Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E61B5606A31A
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 01:25:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=P7+dohgF;
	dkim=pass (1024-bit key) header.d=cmss.chinamobile.com header.i=@cmss.chinamobile.com header.a=rsa-sha256 header.s=default header.b=fSr/UswU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=LvdvfnuILtvwbNtji/T1SUdi887Os/+gFrnkuAC2M5c=; b=P7+dohgFOc6mNKSR3mHE354v5X
	g2LtNTWP7UYcHNuXCQC4PjD27hx+p9ZAGI+J4EEozLj6DIiuBMVU6Q3wGbytpbV/8rLDYnD4aNrS6
	MA3jr0TwUl6NUTk5lQSeHiA4ec7mbjies4pDvTfY0Xlw4PBUDdRdJ7E9MQOmZ7OkjaDK/yE0ilgD2
	8e6XZWJ++BoFUywAN9tRBN4hpaugUkbL9cGbtml+tr/DEArQ9rs7IWIXIbSdNnmMrDs0CEzaXUREQ
	fFCTBuEqUawXpvG4L4uq1RIlk398SUJjXOVoKrHppdYkMFByzWEsRFumxUCy0f9BduqC55R4sd8cX
	Cgw9rbAg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCcr-00000006Apl-2o1a;
	Tue, 01 Dec 2026 01:25:45 +0000
Received: from cmccmta4.chinamobile.com ([111.22.67.137])
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYCci-00000006Aog-26uH
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 01:25:45 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=cmss.chinamobile.com; s=default; l=0;
	h=from:subject:message-id:to:cc:mime-version;
	bh=47DEQpj8HBSa+/TImW+5JCeuQeRkm5NMpJWZG3hSuFU=;
	b=fSr/UswUp9TngxRjtDfbQ5ZjR4J763CpOarTaykZ6Bkj1jIk9qJyyfe/LTCeFqy6Lq6GEQBIO1gQn
	 87ayVPwJKMjCg9qa+M2ApNaY02zqv4tl1VqsYD23pChfHDo3CrNlvVlHTQZ7WPNILoP/w9wJ64afDP
	 N4JXSuN9kFAN2aQs=
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from spf.mail.chinamobile.com (unknown[10.188.0.87])
	by rmmx-syy-dmz-app08-12008 (RichMail) with SMTP id 2ee86b0e220510d-1fe1b;
	Tue, 01 Dec 2026 09:25:25 +0800 (CST)
X-RM-TRANSID: 2ee86b0e220510d-1fe1b
X-RM-TagInfo: emlType=0                                       
X-RM-SPAM-FLAG: 00000000
Received: from [198.18.0.31] (unknown[223.108.79.103])
	by rmsmtp-syy-appsvr07-12007 (RichMail) with SMTP id 2ee76b0e220432b-08a52;
	Tue, 01 Dec 2026 09:25:25 +0800 (CST)
X-RM-TRANSID: 2ee76b0e220432b-08a52
From: Xia Yan <yanxia@cmss.chinamobile.com>
To: vkoul@kernel.org,
	linux-phy@lists.infradead.org
Cc: neil.armstrong@linaro.org,
	mani@kernel.org,
	p.zabel@pengutronix.de,
	lpc.li@hisilicon.com,
	xuejiancheng@hisilicon.com,
	shawn.guo@linaro.org,
	shawnguo@kernel.org,
	kishon@kernel.org,
	linux-kernel@vger.kernel.org,
	yana06070@163.com
Subject: [PATCH v2] phy: hisilicon: fix UTMI reset leaks in INNO USB2 PHY
Date: Tue,  1 Dec 2026 09:18:59 +0800
Message-ID: <20261201011859.16873-1-yanxia@cmss.chinamobile.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_172540_047501_D07D8D90 
X-CRM114-Status: GOOD (  10.48  )
X-Spam-Score: -2.4 (--)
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

hisi_inno_phy_probe() acquires an exclusive UTMI reset control for each
child node but never releases it on probe failure or driver detach.
The leaked controls remain acquired, so a later probe can fail with
-EBUSY when requesting the same resets.

Register a devres action after each successful lookup to release the
control on probe failure and detach.

Found during source review of reset-control lifetimes.

Build-tested the driver object on x86_64 with W=1 and reset support
enabled. No hardware testing.

Fixes: ba8b0ee81fbb ("phy: add inno-usb2-phy driver for hi3798cv200 SoC")
Reviewed-by: Philipp Zabel <p.zabel@pengutronix.de>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Xia Yan <yanxia@cmss.chinamobile.com>
---

Notes (hisi-inno-v2-20261201):
    Changes in v2:
    - Drop the stable Cc as requested by Manivannan Sadhasivam.
    - Wrap the devm_add_action_or_reset() call to stay within 80 columns.
    - Add the Reviewed-by tags from Philipp Zabel and Manivannan Sadhasivam.
    
    v1: https://lore.kernel.org/linux-phy/20261111085942.159625-1-yanxia@cmss.chinamobile.com/
    Review: https://lore.kernel.org/linux-phy/179578227492.13164.6236523920077624562.b4-reply@b4/

 drivers/phy/hisilicon/phy-hisi-inno-usb2.c | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/drivers/phy/hisilicon/phy-hisi-inno-usb2.c b/drivers/phy/hisilicon/phy-hisi-inno-usb2.c
index c843923252aace2afeb41e5082cd8e4a16625966..353d15c76ad260bc8786f09d8300b39f27ebeb24 100644
--- a/drivers/phy/hisilicon/phy-hisi-inno-usb2.c
+++ b/drivers/phy/hisilicon/phy-hisi-inno-usb2.c
@@ -132,6 +132,11 @@ static const struct phy_ops hisi_inno_phy_ops = {
 	.owner = THIS_MODULE,
 };
 
+static void hisi_inno_phy_reset_put(void *data)
+{
+	reset_control_put(data);
+}
+
 static int hisi_inno_phy_probe(struct platform_device *pdev)
 {
 	struct device *dev = &pdev->dev;
@@ -169,6 +174,11 @@ static int hisi_inno_phy_probe(struct platform_device *pdev)
 		if (IS_ERR(rst))
 			return PTR_ERR(rst);
 
+		ret = devm_add_action_or_reset(dev, hisi_inno_phy_reset_put,
+					       rst);
+		if (ret)
+			return ret;
+
 		priv->ports[i].utmi_rst = rst;
 		priv->ports[i].priv = priv;
 

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
