Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78792606A682
	for <linux-phy@archiver.kernel.org>; Mon, 28 Dec 2026 15:47:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Lxf7qOQD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DoVcbSIv
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=BAHE1ESbPuX/UBGfT8zUWVLT22S8FkMNFjej70zXyPg=; b=Lxf7qOQD/ohrPexgpLknN6xuCu
	k7gAcz5NZW5e2JJ8hMFdlD9ZMznoLgiNiNspOuV1C34nz0aB/ZMTEukoCehgmJjhydmLNm0CP4A5g
	3jjkgOpCmMo1yv6cy9vrxfMEaoYPcBoV9BGfAEGVKFYPPWklZIJ2YEnQ1dw3ng8h8li6PRRbHtvUG
	7PoMhaCGdSvcS7IM3+22VGAv3lUc/4+BmTdDUNbj4TswlNgeydZcnu4DEtrJ1o07WQ6krdX0qEPjc
	1dsdmoY085oOf+JLkUont2eFpf+bVx7ZwL2FTOsCkCHQ/6ZntavAifFOFAF7t6XonxlzOPqOXOTRt
	Y0Xq8kjg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiCwP-00000002Wpb-44yw;
	Mon, 28 Dec 2026 15:47:17 +0000
Received: from sea.source.kernel.org ([2600:3c0a:e001:78e:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xiCwP-00000002WpT-2UwP
	for linux-phy@lists.infradead.org;
	Mon, 28 Dec 2026 15:47:17 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id 006304249B;
	Mon, 28 Dec 2026 15:47:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798472836;
	b=W8Kj1hxApfI8kWvfXH7FTImVOxuDQRbr6sxfOVYIRGMraqw7H+dVUrG44JB1oxdQ5lQk
	 1OLsjiKW/oSy/7eej38fOP+rR+HQ/Nf54HuV0lsnu82VLpBCkrA9687u7SKOy2Mu5m8xO
	 F3j6FbsfhaJg1LoFlqQKMIJazaTGNnNjQMI9B52VGtEbtGGrfkKtLS+vlJu/8IvNuYVBV
	 qsstXG0MEq8LunnuJUEX5He9vT0TTFaO2j978l5CO8tlvmg04eVG8NzdQeldzUfRfpIsP
	 5kUtLdo2dDRAB9zU++u6PI2zrj3KRj+c6b0pUTsiB+L6MhLKVmVDz3m2+U3S5Q7y6bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798472836;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=eNIqXqs21mEXz/ZMMgaU18VosKeZUWv9dcs5qdU2jxA=;
	b=ur/nkx3INJu3c97QB/0BaFLaFKdQmTCNN4lquqFQIAqb9HifnTZ4Xt3WDHgHfutVTSS2
	 qCbUeTlIomLoYe8kjwx8l3uq2Xsw/HLQ7wVLcC/9icKsq1SYDEFggbtZRXQ27cPVx2R0Y
	 daWu3UxiNK1JCmML1rDhorFOK/buILEPWn4uDEAG2oblKl5Pkq0g7AKOGhOE+LL4ufikV
	 EwcN38FaaMHU9/ukrEKk6CVjcze3TP61cN4Z2DmjIz28I9Y+z2jaIcnCgSAG8EodeF7vE
	 2BbX5FMusw5zn2tIDQhuYy1ACvO/aoYB1n9pyVfp7/+oIsTJZb0q37quudnMvJDyo3w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5F6161F000DB;
	Mon, 28 Dec 2026 15:47:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798472836;
	bh=eNIqXqs21mEXz/ZMMgaU18VosKeZUWv9dcs5qdU2jxA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=DoVcbSIvjdX+T9K/31ZeguoTFnj/Ke+qBbOFKknpdA+8DyHwVbRLSKw5rfY/EAzMc
	 fIeTaSdyGLSzZ02xuD7tvM1oc/7D3e73APdA4FGoryTHnahuT3cbFQ2kxvMuGTNx/M
	 D9LyR427HUnPqmu6v6w/duhzCdA1iDGKGjiBGNbX7b8VnMbZRoUXaMPq+V9GsBBmYv
	 ah7DtVv4bK0OZLzzgtQ9FSvGy4/h+Ls6yZqr8LCyRDsJ01HNPkL3zoZjTucNAy5TG9
	 eVpxp9zEEJhTMqO42BoxuA04TSiVbjHUBFKtOCXCa8X48lmwWL6yK2N8LHc1Gsgmaw
	 iuMjrHs/q5Oag==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E6F75583A8;
	Mon, 28 Dec 2026 15:47:15 +0000 (UTC)
From: Christopher Griffin via B4 Relay <devnull+christophergriffin05.gmail.com@kernel.org>
Date: Mon, 28 Dec 2026 09:47:16 -0600
Subject: [PATCH] phy: qcom: qmp-pcie: Fix init of PHYs with serdes tables
 per mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261228-qmp-pcie-mode-serdes-v1-1-79a8e4cc834c@gmail.com>
X-B4-Tracking: v=1; b=H4sIAIOEMmsC/yXMQQ6CQAxG4auQrm3CNIGIVzEuYPqjNQHGqRoTw
 t0Zdfkt3lvJkQ1Op2qljLe5LXNBOFQUb/18BZsWk9TSBpEjP6bEKRp4WhRcaoWzNj0ktGPodKC
 SpozRPr/t+fK3v4Y74vP7om3bAetYpdp4AAAA
X-Change-ID: 20261228-qmp-pcie-mode-serdes-d5ae216f19db
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, linux-arm-msm@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, 
 Christopher Griffin <christophergriffin05@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798472835; l=2750;
 i=christophergriffin05@gmail.com; s=20261024; h=from:subject:message-id;
 bh=8ctq6zQvX2q4dnnPHOv3imkaGepoRQ5ncMKsHI0my3I=;
 b=d0s0s3o/RTDnoHmhoi82F7Xw8dVr7fvuCF3O4JVSbzlLwTK+3tI7DZVmXMn0OkwyWa4LkwAND
 jfgvOH8UVFFBLXgMAW2rPWxD1lIwk1s4L7asOh4Wd6VDWX42RKKwQZL
X-Developer-Key: i=christophergriffin05@gmail.com; a=ed25519;
 pk=oa9tkTNpiGoFWdGvpDHXLSobApmsh9BfrJRJrRJAvWA=
X-Endpoint-Received: by B4 Relay for
 christophergriffin05@gmail.com/20261024 with auth_id=1309
X-Original-From: Christopher Griffin <christophergriffin05@gmail.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: christophergriffin05@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Christopher Griffin <christophergriffin05@gmail.com>

qmp_pcie_init() returns -ENODATA with "Init sequence not available" when
cfg->tbls has no serdes table. The gen3x2 PHY of the SAR2130P has none
there: its serdes tables differ between Root Complex and Endpoint mode,
so they are in cfg->tbls_rc and cfg->tbls_ep.

The check is skipped only for a PHY that has a "phy_nocsr" reset and was
started by the boot loader. sar2130p.dtsi describes no such reset, so
since the check was added the init of this PHY fails every time, before
it touches the hardware.

Accept a serdes table in the tables of the mode in use as well.

Fixes: 0cc22f5a861c ("phy: qcom: qmp-pcie: Add PHY register retention support")
Cc: stable@vger.kernel.org
Signed-off-by: Christopher Griffin <christophergriffin05@gmail.com>
---
Found on a router with an SDX72, of the SDX75 family. Its gen3x2 PHY has
its serdes tables per mode too; the patch that adds it is not merged yet.

This version is only compile tested. A backport to 6.18 ran on that
router: without the fix the init of the gen3x2 PHY fails with the message
above, with it the PHY brings up a link at 2.5 GT/s. Not tested on a
SAR2130P; that part comes from reading the driver and sar2130p.dtsi.

This work was written with Claude, an AI coding assistant, from the
analysis to the text.
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
index 85c04c506..8a7b9a6a9 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie.c
@@ -5714,9 +5714,15 @@ static int qmp_pcie_init(struct phy *phy)
 {
 	struct qmp_pcie *qmp = phy_get_drvdata(phy);
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	const struct qmp_phy_cfg_tbls *mode_tbls;
 	void __iomem *pcs = qmp->pcs;
 	int ret;
 
+	if (qmp->mode == PHY_MODE_PCIE_RC)
+		mode_tbls = cfg->tbls_rc;
+	else
+		mode_tbls = cfg->tbls_ep;
+
 	/*
 	 * We can skip PHY initialization if all of the following conditions
 	 * are met:
@@ -5730,7 +5736,8 @@ static int qmp_pcie_init(struct phy *phy)
 		qphy_checkbits(pcs, cfg->regs[QPHY_START_CTRL], SERDES_START | PCS_START) &&
 		qphy_checkbits(pcs, cfg->regs[QPHY_PCS_POWER_DOWN_CONTROL], cfg->pwrdn_ctrl);
 
-	if (!qmp->skip_init && !cfg->tbls.serdes_num) {
+	if (!qmp->skip_init && !cfg->tbls.serdes_num &&
+	    !(mode_tbls && mode_tbls->serdes_num)) {
 		dev_err(qmp->dev, "Init sequence not available\n");
 		return -ENODATA;
 	}

---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261228-qmp-pcie-mode-serdes-d5ae216f19db

Best regards,
--  
Christopher Griffin <christophergriffin05@gmail.com>



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
