Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39576606A331
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 06:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n0pwiUzR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=Z/9qlVKT;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=NAsYXOYn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=sQsrl8DcsiY0fAbec5fejgKtsQ3wFBeJFouVA1j3QhY=; b=n0pwiUzREnKe/p/v3VEpc4OUwz
	rq1ZfJ+Z/vx8Bi+NvHkFBjTQ5zb7IAJtv39xZ12FIzl7Hd+lRNGvnZgHw1mDKPYkw70VJ7eDn4gbK
	5bp7Ezz+uFmajENPOt7nG74qjSv8soTUmfE06okiHF14ULYtoXa0u1lsEFnwCO8Gymb00ZGA8mquc
	728jdgQHZn+ExnVSpfEOM+6FXtKnLT144z2L/0Tpf4DeB2dtxZaGoK96rVESk+q9gH1R3Fzq1BjNj
	Fq2cPqFLs9ggxTLncZHY062if3XB/E5jp8N19ajJgq/ZGY5iM4kHFJ96AuddN0TXOYO38drIy4+qI
	wy6uRwug==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenqK-00000004Cwj-3wzt;
	Sat, 19 Dec 2026 06:23:00 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenpL-00000004CZn-3z4U
	for linux-phy@bombadil.infradead.org;
	Sat, 19 Dec 2026 06:21:57 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Content-Type:Cc:To:From:Subject:
	Message-ID:References:Mime-Version:In-Reply-To:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=yjzYigh1Ffbq3iHqts0jkLCZ96l59Fmmo3jk1KMKkpg=; b=Z/9qlVKTpRID0IggmPf05eAE7p
	ZYZblDMlHNUNWFVBFhLsLI61T+xH7kdFRO4AMd33PNka9rVmFAeDV9ooiwFwmvpmNrbvD2YB/hA4g
	aMSsSCxgYN0mMNxhtrfr7pDj5qdubCCZ9ATeRoGh+7aSUmjo3Q2JicfAX3PdW+k+5EQB8G7zDRmy7
	eihU2Ki08kY6Ei5YgNZvo5ckCo/lW4mDrRUNFxn5Q/7xV6JL2tJNRwyx+/vwC8cQn+4K3wXOa/x0D
	FObgbRrfWG41qDGFOegqzkSo5pkwoErKd94d1FZQm1T4zDszjhRwGM1+HYG/s9WWrnxSUicESueI0
	ogC0j8pw==;
Received: from mail-pl1-x646.google.com ([2607:f8b0:4864:20::646])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenp9-00000009HNz-1yuZ
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 06:21:52 +0000
Received: by mail-pl1-x646.google.com with SMTP id d9443c01a7336-2f0717e54b0so22704445ad.0
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 22:21:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661294; x=1798266094; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yjzYigh1Ffbq3iHqts0jkLCZ96l59Fmmo3jk1KMKkpg=;
        b=NAsYXOYn0CAVAntmFtxPblegzhJvH8v3iJ2cMjfvgcF986u0lfZzI79r99HQmrgH9r
         n3Uv9kabmSIU+FGodLloMtnuXlDXMTwTjMDewn8gavLm9otI0hrTyZldO4yd7noIScxz
         2M3g8oG6agv6w2SUF28Z1IA5VaZtLJ0mGmYkoVQMFz0hzbz4137Zq2MAXZoAmN7DTnEG
         WbhmmILU86CRhbk54cSDQE0w+YULbeNSRBnWWi6RBxcOWlXeAv1jX6C/YBFusIWPJkc7
         VxG78D402ZyJ6kOljhdEodGh52lBZ6YiYWkRLkCjzWJgUppFXhevGvGBliSZsVRvBTrX
         FK3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661294; x=1798266094;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yjzYigh1Ffbq3iHqts0jkLCZ96l59Fmmo3jk1KMKkpg=;
        b=UG7PIw7IEt4Kd4NBg6dHDEx0kll1rOniPBD9opHp/0qW2viLdyXbzFJGN6/kEopA4M
         3NhW4A/b3KAgb9+cuuaNjgDTPDTtPvGhTL6d+JBBiI1vpEiVvugXSZ6DRiqf/MpKzBsS
         OLxjGW3zTDTxHAj3hxMic3E1OsuI3cvkT+FtjH9goQrvfL/67qYedZCCwnrlnyHCicAg
         EKDUEFW5+ED+e57TC8YoyEno35eAlQs0LRJPgl2kDDhIm1V4QSB9JsPNwcV+xPBONECv
         QwcLWP+Z/81fw864hAjiX4n++hm87uy0bh1GZkMwhMckl97GdmQPPY66pJO4uX4H5iU1
         1CLg==
X-Forwarded-Encrypted: i=1; AL+hErGj3vTk0R75QuMBWNNm28XURrvVbFWLbh1COIIsaTSeFqVKchjyHXvl4g7bW45mHWIzPPjUazw2STY=@lists.infradead.org
X-Gm-Message-State: AB4q+uFv479E7YtHLsW49eZH0BCMWRT7FvuPmbJ0CdGGQ4/x0STTUwnZ
	exo8R/4b5iENnfIiDcMzRlx1W/5Gcxt4Z1NRqoj8Z6T/d8m+oPNotNTb+9ollXyisUaX83KSN/W
	OD0RSOkYg5G8x57mXQQ==
X-Received: from plhd15.prod.google.com ([2002:a17:903:230f:b0:2f1:2f1e:a8b4])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:903:3888:b0:2f0:a8b5:4330 with SMTP id d9443c01a7336-2f58cca1d3amr7201685ad.18.1797661293510;
 Fri, 18 Dec 2026 22:21:33 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:23 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=5121; i=rdbabiera@google.com;
 h=from:subject; bh=VO9Cbu/8YywPkbfCe+98YVmiqUYPgk4yxNPPFP3nfzY=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlOJMNrE035nszTYlb9p7N9/vho4uDk46nz+oZWuX+
 eUUekV3lLIwiHExyIopsnCXXJI+Fb7XgcOqeAHMHFYmkCEMXJwCMJFT3YwMvUkGH85rHumPedo8
 O/3JRbtzTlr5BX5FZiuEd7u5/pXrZvif9ujCarvPOttuWjYxaL3cM2nnvhMn9+t3TxPLNHK5yRz IAAA=
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-16-rdbabiera@google.com>
Subject: [PATCH 7/7] usb: dwc3: google: Add STAR 6887553 soft reset workaround
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261219_062150_640778_2B65DDF2 
X-CRM114-Status: GOOD (  16.91  )
X-Spam-Score: -7.6 (-------)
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On DWC_usb31 2.10a and earlier, a controller soft reset can break the
controller's handshake with the ComboPHY Type-C Assist (TCA) block,
causing TCA mode switches to fail (Synopsys STAR 6887553).

Work around it in the soft reset glue ops: force the ComboPHY MPLLA off
to stop pipe_pclk until the reset is asserted, and mask the TCA request
with the ss_rxdet_disable override until the reset completes. Keep the
usb3 phy out of suspend during the sequence, as its registers cannot be
accessed in P3/P4.

Co-developed-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/Kconfig       |  1 +
 drivers/usb/dwc3/core.h        |  1 +
 drivers/usb/dwc3/dwc3-google.c | 64 ++++++++++++++++++++++++++++++++++
 3 files changed, 66 insertions(+)

diff --git a/drivers/usb/dwc3/Kconfig b/drivers/usb/dwc3/Kconfig
index c86c1ac293bf..093fed1e16fd 100644
--- a/drivers/usb/dwc3/Kconfig
+++ b/drivers/usb/dwc3/Kconfig
@@ -237,6 +237,7 @@ config USB_DWC3_APPLE
 
 config USB_DWC3_GOOGLE
 	tristate "Google Platform"
+	depends on PHY_GOOGLE_USB || !PHY_GOOGLE_USB
 	help
 	  Support the DesignWare Core USB3 IP found on Google Tensor SoCs,
 	  starting with the G5 generation (Laguna). This driver includes
diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index 3632323cbf08..33dd52734c8f 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1345,6 +1345,7 @@ struct dwc3 {
 #define DWC31_REVISION_180A	0x3138302a
 #define DWC31_REVISION_190A	0x3139302a
 #define DWC31_REVISION_200A	0x3230302a
+#define DWC31_REVISION_210A	0x3231302a
 
 #define DWC32_REVISION_ANY	0x0
 #define DWC32_REVISION_100A	0x3130302a
diff --git a/drivers/usb/dwc3/dwc3-google.c b/drivers/usb/dwc3/dwc3-google.c
index 213c03048aa0..c4dcb88746c2 100644
--- a/drivers/usb/dwc3/dwc3-google.c
+++ b/drivers/usb/dwc3/dwc3-google.c
@@ -8,18 +8,21 @@
 
 #include <linux/bitfield.h>
 #include <linux/clk.h>
+#include <linux/delay.h>
 #include <linux/iopoll.h>
 #include <linux/irq.h>
 #include <linux/kernel.h>
 #include <linux/mfd/syscon.h>
 #include <linux/module.h>
 #include <linux/of.h>
+#include <linux/phy/phy-google-usb.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
 #include <linux/regmap.h>
 #include <linux/reset.h>
 #include "core.h"
 #include "glue.h"
+#include "io.h"
 
 /* HOST CFG registers */
 #define HC_STATUS_OFFSET 0x0
@@ -69,6 +72,7 @@ struct dwc3_google {
 	int			hs_pme_irq;
 	int			ss_pme_irq;
 	bool			is_usb2only;
+	bool			usb3_susphy;
 	bool			is_hibernation;
 };
 
@@ -358,6 +362,64 @@ static void dwc3_google_program_usb2only(struct dwc3_google *google)
 		     google->usbint_cfg_offset + USBCS_TOP_CTRL_CFG1_OFFSET, reg);
 }
 
+static bool dwc3_google_needs_reset_wa(struct dwc3 *dwc)
+{
+	struct dwc3_google *google = to_dwc3_google(dwc);
+
+	return !google->is_usb2only && DWC3_VER_IS_WITHIN(DWC31, ANY, 210A);
+}
+
+static void dwc3_google_soft_reset_prepare(struct dwc3 *dwc)
+{
+	struct dwc3_google *google = to_dwc3_google(dwc);
+	struct phy *usb3_phy = dwc->usb3_generic_phy[0];
+	int ret;
+
+	if (!dwc3_google_needs_reset_wa(dwc))
+		return;
+
+	google->usb3_susphy = dwc3_readl(dwc, DWC3_GUSB3PIPECTL(0)) &
+			      DWC3_GUSB3PIPECTL_SUSPHY;
+	dwc3_enable_usb3_susphy(dwc, false);
+	google_usb3_phy_set_ss_rxdet_disable_override(usb3_phy, true);
+
+	/* Give the usb3 phy time to exit P3/P4 before accessing its registers */
+	mdelay(2);
+
+	ret = google_usb3_phy_mplla_force_off(usb3_phy);
+	if (ret)
+		dev_err(google->dev, "failed to force the MPLLA off: %d\n", ret);
+}
+
+static void dwc3_google_soft_reset_asserted(struct dwc3 *dwc)
+{
+	if (!dwc3_google_needs_reset_wa(dwc))
+		return;
+
+	/* Wait 2ms to ensure the controller completes an internal handshake */
+	mdelay(2);
+
+	google_usb3_phy_mplla_override_release(dwc->usb3_generic_phy[0]);
+}
+
+static void dwc3_google_soft_reset_done(struct dwc3 *dwc)
+{
+	struct dwc3_google *google = to_dwc3_google(dwc);
+
+	if (!dwc3_google_needs_reset_wa(dwc))
+		return;
+
+	google_usb3_phy_set_ss_rxdet_disable_override(dwc->usb3_generic_phy[0],
+						      false);
+	dwc3_enable_usb3_susphy(dwc, google->usb3_susphy);
+}
+
+static const struct dwc3_glue_ops dwc3_google_glue_ops = {
+	.soft_reset_prepare = dwc3_google_soft_reset_prepare,
+	.soft_reset_asserted = dwc3_google_soft_reset_asserted,
+	.soft_reset_done = dwc3_google_soft_reset_done,
+};
+
 static int dwc3_google_probe(struct platform_device *pdev)
 {
 	struct dwc3_probe_data	probe_data = {};
@@ -440,6 +502,8 @@ static int dwc3_google_probe(struct platform_device *pdev)
 	probe_data.dwc = &google->dwc;
 	probe_data.res = res;
 	probe_data.ignore_clocks_and_resets = true;
+	google->dwc.glue_ops = &dwc3_google_glue_ops;
+
 	ret = dwc3_core_probe(&probe_data);
 	if (ret)  {
 		ret = dev_err_probe(dev, ret, "failed to register DWC3 Core\n");
-- 
2.98.0.rc1.299.g237ac43ce3-goog


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
