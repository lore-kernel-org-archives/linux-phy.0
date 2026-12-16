Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CF52606A337
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 12:34:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=d3tpgJda;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ajdvJIn8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:Message-Id:MIME-Version
	:Subject:Date:From:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=VdaYEIMZKh8nVX3g9aCg45zMEIYPZn1nDfcJb5DnbJg=; b=d3tpgJdaP6/B/tyXHiUmRSKSF/
	fM37dw5Oca+TZfRaWfmx3oFqJ4ginYzWduqeBWA2AeY2fUd3aCsrhdUVqfdT9lshet+r4laJ13AQP
	6I2Wqd8GtaNoWhNuAyhDsAnY+uJkZfGZMahL7+bKHuX3LIdwxey7PlLr8WRPE/hPHlr/fpFjXYvUM
	PTA41SdjP3p0U5qKpSLuL00b0nqIBcT8qZBTzBwyAPBs6Mlj68e6IxozuXQ3hk/vey26ySJMU0Ehr
	Ls/ZAQ2UED+8Scm8bxmWlrxZGX8i5eRgxoaYh1oNueFlt15vuwN+Y3lkUg4d8peLJ7cIIqnpN8pNI
	HdBv4yOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoCv-0000000Djld-0WTN;
	Wed, 16 Dec 2026 12:34:09 +0000
Received: from tor.source.kernel.org ([2600:3c04:e001:324:0:1991:8:25])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdoCt-0000000Djku-3yWG
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 12:34:08 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by tor.source.kernel.org (Postfix) with ESMTP id 30F3C62796;
	Wed, 16 Dec 2026 12:34:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797424446;
	b=khW36PgRxzrjWRBVWxm/JenVBAj8reMrhFPBO4pNbXxAYvAE0RmBZ0ovgYe5VAKVHr0m
	 saFbrAz4Yt/6KyaTCcMPF7uXKja7jUyVxfAkzb11O5x5BggZW3q069lacdvNzl3V19Fgr
	 O0xgVWZLSGznQGNiPLj043q2XHM2N/B37HFSmTvLfhm+bTL+sVJGtQpB0hp7WDFIHwHQz
	 9hMi2IMPFFLsfZhs0Cf2bXKGIGJQtKFT+yUgE/Gvscf1rk+nTwB4+tLBUhUYKgxBPsW4Z
	 ES3QYzum5Ep9jOC7FjqibjApUWAUVkhlEGhsQUvN0mTQjDqTbLxgoMD7epfTCM9QQfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797424446;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=sRer26iFYqtW2FAmtm7LX8w7gKV2MpPY1c8vR70adYM=;
	b=RYBUuCiK2JWTwHuMTPeXH8TVmIxnxh0F6i7cCbywuFKfDB0nOe7M/fY9nLaNfFV1kvER
	 UMwbH+T59Ism0wR04SrmS5ZVwrSVYFGL7t2ap5cMwvZ/X1GQtnx0J0tTwgbAtTCHjnpAX
	 DF0k+8ZH+vGhpaUTnammeUSgV4LNHAxw2QVqKS+gf+r+rZsOrTptiGhlf0bWmVuJ7dgqj
	 aqC8L3Gaomw8DbbmTM9CB4Q5EWtxBh4O7Oea0CQWsgD+aTTeFKulu4CmS+Ns3NWtE1xrU
	 4MSoGlu/67T60h4DZeZC10tNlwOSv+y6B+vXQaEFgslgXIegoZAYzbDti+aWPVuRUqQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 464161F00936;
	Wed, 16 Dec 2026 12:34:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797424446;
	bh=sRer26iFYqtW2FAmtm7LX8w7gKV2MpPY1c8vR70adYM=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=ajdvJIn8yPVeTEVcBEBrHFSdax5NTUJ/7nQsquTlb+tbGw1HdAX5vg3jswNtdsSwh
	 /vZDGucnZB0IcxoDn+RuPeoRPFbyeGKZmttvsmIKZAhdzl1/2T8tk31lmHH6ELhNbW
	 YUyyM+ypGgocG7aTAa5SVpxV7ELnhVLJG3DBTqCMYtR/xvMAaX9M5zD6C6O7jvrfet
	 pe89V6mJhsn+hcAhpve1Ujp+OKi9qF6qVihr0vRnPJb1XuPA3VwhBc9LkbPCUKp1Ji
	 CV+3PLTOYJ4RP7Jm7GK5mN+WxQClYu0SSwJqTKkBnnjKkQqaCV4MJ53nWLAddrmrqA
	 7BPrVFfGorFQg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9BA5154698;
	Wed, 16 Dec 2026 12:34:05 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 12:34:04 +0000
Subject: [PATCH v2] phy: broadcom: brcm-usb: unwind clocks on probe failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-brcm-usb-v2-1-5ae4b867b758@gmail.com>
X-B4-Tracking: v=1; b=H4sIADuFImsC/yXM3QpAQBCG4VvZ5tiWHdriVuTArsEoP+0gJfduc
 fjU+30XCAUmgVJdEOhg4WWOwESBH5q5J81tNGCK1qCx2gU/6V2czgvnscia1NoOYr4G6vj8rqr
 6t+xuJL+9e7jvB27uGXBsAAAA
X-Change-ID: 20261216-brcm-usb-49bc293a066f
To: vkoul@kernel.org, justin.chen@broadcom.com, alcooperx@gmail.com
Cc: linux-phy@lists.infradead.org, stable@vger.kernel.org, 
 vulab@iscas.ac.cn, mani@kernel.org, ae878000@gmail.com, 
 neil.armstrong@linaro.org, mhun512@gmail.com, 
 bcm-kernel-feedback-list@broadcom.com, linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797424444; l=6080;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=20fCok1n0JPsDtTEit+CP4dDqRyWswjID5gGrFQHl4I=;
 b=ESFt2gz7AhzOb3VAJAPR0jaRbavFHDxL22K4LPOEtrquW/KsHNdEHtY/sojxaUDldzyLlZ+Bs
 O2Up+jy8x6AA823kfE58PCV5ljj3gITxP3/8fYKp74Mv3AFrzTLMpYl
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: shyckless@gmail.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Myeonghun Pak <mhun512@gmail.com>

brcm_usb_phy_dvr_init() enables the optional USB2 and USB3 clocks before
creating all PHYs and acquiring the remaining probe resources.  Several
later failures return without disabling clocks that were already enabled,
and deferred probe retries can keep increasing their enable counts.

The clock references taken with of_clk_get_by_name() and clk_get() are
also never put, neither on probe failure nor on removal.

Get the clocks with devm_clk_get(), and disable the clocks that were
enabled, in reverse order, when initialization fails.  Keep the existing
clock enable and disable sequence on successful probe.

This issue was identified during our ongoing static-analysis research while
reviewing kernel code. OpenAI GPT-5.6 assisted with the analysis.

[Suyuan Wang: use two error labels instead of tracking each enable, as
 suggested by Manivannan, and use devm_clk_get() so that the clock
 references are put as well]

Fixes: 49859e55e364 ("phy: usb: phy-brcm-usb: Add Broadcom STB USB phy driver")
Cc: stable@vger.kernel.org
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Manivannan asked for a simpler error path on 12 October. I have not
seen a v2, so I am sending one. Myeonghun is still the author.

The clock reference leak was also reported by Wentao Liang, and Mani
asked there for all the leaks to be fixed in one patch:
https://lore.kernel.org/all/20261103104240.1373792-1-vulab@iscas.ac.cn/

I dropped Justin's Reviewed-by because the code changed.

The handling of clock lookup errors is unchanged: as before, anything
other than -EPROBE_DEFER is treated as a missing clock. Switching to
devm_clk_get_optional() would make such errors fail the probe, which I
think is better done separately.

Changes in v2:
- Use two error labels instead of the per-clock "enabled" flags. The
  first label is not used when the USB3 clock failed to enable (Mani).
- Get the clocks with devm_clk_get(), so the references are also put on
  probe failure and on removal. dvr_init() no longer needs the
  device_node argument.
- Rebase on next-20261211.

v1: https://lore.kernel.org/all/20260913012956.16443-1-mhun512@gmail.com/

Compile tested on arm64 (W=1). I don't have the hardware.
---
 drivers/phy/broadcom/phy-brcm-usb.c | 39 ++++++++++++++++++++++++-------------
 1 file changed, 25 insertions(+), 14 deletions(-)

diff --git a/drivers/phy/broadcom/phy-brcm-usb.c b/drivers/phy/broadcom/phy-brcm-usb.c
index 0662ff450628..966f6f5eabf3 100644
--- a/drivers/phy/broadcom/phy-brcm-usb.c
+++ b/drivers/phy/broadcom/phy-brcm-usb.c
@@ -401,14 +401,13 @@ static int brcm_usb_get_regs(struct platform_device *pdev,
 }
 
 static int brcm_usb_phy_dvr_init(struct platform_device *pdev,
-				 struct brcm_usb_phy_data *priv,
-				 struct device_node *dn)
+				 struct brcm_usb_phy_data *priv)
 {
 	struct device *dev = &pdev->dev;
 	struct phy *gphy = NULL;
 	int err;
 
-	priv->usb_20_clk = of_clk_get_by_name(dn, "sw_usb");
+	priv->usb_20_clk = devm_clk_get(dev, "sw_usb");
 	if (IS_ERR(priv->usb_20_clk)) {
 		if (PTR_ERR(priv->usb_20_clk) == -EPROBE_DEFER)
 			return -EPROBE_DEFER;
@@ -423,7 +422,8 @@ static int brcm_usb_phy_dvr_init(struct platform_device *pdev,
 		gphy = devm_phy_create(dev, NULL, &brcm_usb_phy_ops);
 		if (IS_ERR(gphy)) {
 			dev_err(dev, "failed to create EHCI/OHCI PHY\n");
-			return PTR_ERR(gphy);
+			err = PTR_ERR(gphy);
+			goto err_disable_usb_20_clk;
 		}
 		priv->phys[BRCM_USB_PHY_2_0].phy = gphy;
 		priv->phys[BRCM_USB_PHY_2_0].id = BRCM_USB_PHY_2_0;
@@ -434,29 +434,34 @@ static int brcm_usb_phy_dvr_init(struct platform_device *pdev,
 		gphy = devm_phy_create(dev, NULL, &brcm_usb_phy_ops);
 		if (IS_ERR(gphy)) {
 			dev_err(dev, "failed to create XHCI PHY\n");
-			return PTR_ERR(gphy);
+			err = PTR_ERR(gphy);
+			goto err_disable_usb_20_clk;
 		}
 		priv->phys[BRCM_USB_PHY_3_0].phy = gphy;
 		priv->phys[BRCM_USB_PHY_3_0].id = BRCM_USB_PHY_3_0;
 		phy_set_drvdata(gphy, &priv->phys[BRCM_USB_PHY_3_0]);
 
-		priv->usb_30_clk = of_clk_get_by_name(dn, "sw_usb3");
+		priv->usb_30_clk = devm_clk_get(dev, "sw_usb3");
 		if (IS_ERR(priv->usb_30_clk)) {
-			if (PTR_ERR(priv->usb_30_clk) == -EPROBE_DEFER)
-				return -EPROBE_DEFER;
+			if (PTR_ERR(priv->usb_30_clk) == -EPROBE_DEFER) {
+				err = -EPROBE_DEFER;
+				goto err_disable_usb_20_clk;
+			}
 			dev_info(dev,
 				 "USB3.0 clock not found in Device Tree\n");
 			priv->usb_30_clk = NULL;
 		}
 		err = clk_prepare_enable(priv->usb_30_clk);
 		if (err)
-			return err;
+			goto err_disable_usb_20_clk;
 	}
 
-	priv->suspend_clk = clk_get(dev, "usb0_freerun");
+	priv->suspend_clk = devm_clk_get(dev, "usb0_freerun");
 	if (IS_ERR(priv->suspend_clk)) {
-		if (PTR_ERR(priv->suspend_clk) == -EPROBE_DEFER)
-			return -EPROBE_DEFER;
+		if (PTR_ERR(priv->suspend_clk) == -EPROBE_DEFER) {
+			err = -EPROBE_DEFER;
+			goto err_disable_usb_30_clk;
+		}
 		dev_err(dev, "Suspend Clock not found in Device Tree\n");
 		priv->suspend_clk = NULL;
 	}
@@ -469,7 +474,7 @@ static int brcm_usb_phy_dvr_init(struct platform_device *pdev,
 				       brcm_usb_phy_wake_isr, 0,
 				       dev_name(dev), dev);
 		if (err < 0)
-			return err;
+			goto err_disable_usb_30_clk;
 		device_set_wakeup_capable(dev, 1);
 	} else {
 		dev_info(dev,
@@ -477,6 +482,12 @@ static int brcm_usb_phy_dvr_init(struct platform_device *pdev,
 	}
 
 	return 0;
+
+err_disable_usb_30_clk:
+	clk_disable_unprepare(priv->usb_30_clk);
+err_disable_usb_20_clk:
+	clk_disable_unprepare(priv->usb_20_clk);
+	return err;
 }
 
 static int brcm_usb_phy_probe(struct platform_device *pdev)
@@ -542,7 +553,7 @@ static int brcm_usb_phy_probe(struct platform_device *pdev)
 			return -EINVAL;
 	}
 
-	err = brcm_usb_phy_dvr_init(pdev, priv, dn);
+	err = brcm_usb_phy_dvr_init(pdev, priv);
 	if (err)
 		return err;
 





-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
