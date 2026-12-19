Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F7B8606A6A1
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 06:21:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=KgZ0EAUh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=L4IgM4qB
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:From:Subject:Message-ID:
	References:Mime-Version:In-Reply-To:Date:Reply-To:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Unsubscribe-Post:List-Owner;
	bh=1en13MdNI4ohjWjzjdOK8jQfoonI/Dmz9DYMujoRQNk=; b=KgZ0EAUhORYLPbZ9j1VJ6+GEfm
	3p0KLRutoNVqthQryuaFq6B7B+fEBW1V/4JsVeoYL6POCa8e7bXW9cvaNfm4zA9Ah8ZXavfRpaYth
	zR/cRJN1KOEmnLWcXL3fredNkf6DP4nTvMfp7X4AdPtV2M25pn4VCcL52Jm6AlHPbEk1cxsNx7Dgn
	8rgQ+Hscw+Phl5Rsi19bdgbzpKLL/OYkBDWeuPXEw77QdMLDJXT/3Kk2kuA/M8mQ3CZB6vM5cPZhV
	VP9CzHNBkndERLDurD5UecajgjEdxdRJmBPNl/EVjJMaY7PrSTe13+wePntqe1vJzw7c1gtCf2e/Y
	V18nxENQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenp2-00000004CV1-2Qc3;
	Sat, 19 Dec 2026 06:21:36 +0000
Received: from mail-pg1-x546.google.com ([2607:f8b0:4864:20::546])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xenov-00000004CQx-2b3S
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 06:21:35 +0000
Received: by mail-pg1-x546.google.com with SMTP id 41be03b00d2f7-cd5ca3840c5so3539511a12.2
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 22:21:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797661287; x=1798266087; darn=lists.infradead.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ztSbBbmLvp2PtPNDb6Nn+5oTGL1Os06CVVvpEz4D/GU=;
        b=L4IgM4qBhXTfTCxxE2C7BRiQqhL+N7ZnZLIHmLHbcc+eUc62Qm7hfiqI5ynytPX26U
         6p+9plgBQZg7Z3jZjm5H7bdJkNnatKRCh55+4c13/1GSLuCXWyAqmqasXg19b+sywDGe
         MLzEAhuSkPUvLSaJjIUrg9nfZdcWmQW4RBa1nOH1XmUXN90IRRz9LS7+ZGu0giEW4n2Z
         p+ZMq0CVdxkfRn3woZr5mQ8Fu8qdVaBExwEV2QgzvjXymvxf7oHOIO8VukNSQ162vGsw
         zZ3bGj0pHxrmVBzmAomLp5icOltfNeIhsACxvrSSKUiBFs20GHha8JcRyE7rwX2olVtH
         Mw0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797661287; x=1798266087;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ztSbBbmLvp2PtPNDb6Nn+5oTGL1Os06CVVvpEz4D/GU=;
        b=Ik85WJ4BJhnb3WTVobOnDSYAMLNrUhe9nltw/xmBSmtBmHy1H7+j1nnf57Km0tNHhy
         00R2A8PENiAE5u2VvOzLZlC/52rvy6U62JImfxHXT3p36lgO4n7u8Gk3wPa9b6/K22oG
         SfVj6amkwN5qmq1YMAtYUtIdErDL7MqTIjrmisPGggtIpTAb40I6yR5b5LHChE487SDZ
         5UdHr20Z0jrLjItWVOEoChbY00QDTwvIH5Y2HGQ6IjfNDask2QmtLFfRKxWVlRXPWYsy
         5jcCzGv2PWd0kwsxjYbk10wA1oGg3xsawoMKKqaA8MswH78MqARZSGMjK5+s8aVosKqV
         705A==
X-Forwarded-Encrypted: i=1; AL+hErHmbA5AIXV8mlgFxuPxCBKph7J3DLJjwwZ/hw7/5eSoiWtAA/v+BloDgZaBjhRCn4DEQQJDPUbsDc4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFfHxBj2AD5Gn6SmdbFCpyNaCQdG9jLr0ECLNtrDE9eStKRr7eS
	hkhds5NdfUbNJN+POx9qqKYZpOlDU7V8Rq5k6gEVCqs4tsS65uc3F2nHiQLL5E5fppf13H1jmxr
	g49ugLsvh7mW14QhlkA==
X-Received: from pgbbq21.prod.google.com ([2002:a05:6a02:455:b0:ce3:cbb8:cb85])
 (user=rdbabiera job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:2583:b0:423:b622:c7d4 with SMTP id adf61e73a8af0-42cb61b12c3mr933283637.17.1797661286696;
 Fri, 18 Dec 2026 22:21:26 -0800 (PST)
Date: Sat, 19 Dec 2026 06:21:18 +0000
In-Reply-To: <20261219062115.3928958-9-rdbabiera@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261219062115.3928958-9-rdbabiera@google.com>
X-Developer-Key: i=rdbabiera@google.com; a=openpgp; fpr=0B74D21BCA57BD40083A73A0DB00FC8CD80B20A1
X-Developer-Signature: v=1; a=openpgp-sha256; l=4367; i=rdbabiera@google.com;
 h=from:subject; bh=kkNeVa+hsf+HYeP6zqkdFgFhedT9FP86c4WiuMcxuX8=;
 b=owGbwMvMwCV2m+FPzw1uhYWMp9WSGLLVlGKedf3bPi9kj9a/pNgz2XG3NscXdzMcMfnxMLfTP
 v3KddvUjlIWBjEuBlkxRRbukkvSp8L3OnBYFS+AmcPKBDKEgYtTACZy9w3D/wrZjPRG661pk95X
 LT1+43RO9am6c6+Omk6MP5Sy92W3dAXDP6N2tfuBqQ51axTEbAL+WCX0Zp46ZVrx++fXtmez5kc oMAEA
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
Message-ID: <20261219062115.3928958-11-rdbabiera@google.com>
Subject: [PATCH 2/7] usb: dwc3: Add glue hooks around the core soft reset
From: RD Babiera <rdbabiera@google.com>
To: gregkh@linuxfoundation.org, Thinh.Nguyen@synopsys.com, 
	mathias.nyman@intel.com, vkoul@kernel.org, peter.griffin@linaro.org
Cc: andre.draszik@linaro.org, tudor.ambarus@linaro.org, 
	neil.armstrong@linaro.org, mani@kernel.org, badhri@google.com, 
	linux-usb@vger.kernel.org, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	linux-kernel@vger.kernel.org, RD Babiera <rdbabiera@google.com>
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_222131_684779_1BD3EAD2 
X-CRM114-Status: GOOD (  14.43  )
X-Spam-Score: -9.5 (---------)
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

From: Thinh Nguyen <Thinh.Nguyen@synopsys.com>

A workaround for DWC_usb31 2.10a and earlier must drive the phy around
DCTL.CSFTRST, which only the glue knows how to do.

Add soft_reset_prepare, soft_reset_asserted and soft_reset_done glue
ops and call them from dwc3_core_soft_reset(). On timeout, finish the
sequence before returning -ETIMEDOUT, so that soft_reset_done can undo
what soft_reset_prepare did.

Signed-off-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Signed-off-by: RD Babiera <rdbabiera@google.com>
---
 drivers/usb/dwc3/core.c | 18 +++++++++++++-----
 drivers/usb/dwc3/core.h | 27 +++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 5 deletions(-)

diff --git a/drivers/usb/dwc3/core.c b/drivers/usb/dwc3/core.c
index 46d793d20576..504f266f1af4 100644
--- a/drivers/usb/dwc3/core.c
+++ b/drivers/usb/dwc3/core.c
@@ -372,6 +372,7 @@ int dwc3_core_soft_reset(struct dwc3 *dwc)
 {
 	u32		reg;
 	int		retries = 1000;
+	int		ret = 0;
 
 	/*
 	 * We're resetting only the device side because, if we're in host mode,
@@ -381,11 +382,15 @@ int dwc3_core_soft_reset(struct dwc3 *dwc)
 	if (dwc->current_dr_role == DWC3_GCTL_PRTCAP_HOST)
 		return 0;
 
+	dwc3_soft_reset_prepare(dwc);
+
 	reg = dwc3_readl(dwc, DWC3_DCTL);
 	reg |= DWC3_DCTL_CSFTRST;
 	reg &= ~DWC3_DCTL_RUN_STOP;
 	dwc3_gadget_dctl_write_safe(dwc, reg);
 
+	dwc3_soft_reset_asserted(dwc);
+
 	/*
 	 * For DWC_usb31 controller 1.90a and later, the DCTL.CSFRST bit
 	 * is cleared only after all the clocks are synchronized. This can
@@ -398,7 +403,7 @@ int dwc3_core_soft_reset(struct dwc3 *dwc)
 	do {
 		reg = dwc3_readl(dwc, DWC3_DCTL);
 		if (!(reg & DWC3_DCTL_CSFTRST))
-			goto done;
+			break;
 
 		if (DWC3_VER_IS_WITHIN(DWC31, 190A, ANY) || DWC3_IP_IS(DWC32))
 			msleep(20);
@@ -406,10 +411,11 @@ int dwc3_core_soft_reset(struct dwc3 *dwc)
 			udelay(1);
 	} while (--retries);
 
-	dev_warn(dwc->dev, "DWC3 controller soft reset failed.\n");
-	return -ETIMEDOUT;
+	if (!retries) {
+		dev_warn(dwc->dev, "DWC3 controller soft reset failed.\n");
+		ret = -ETIMEDOUT;
+	}
 
-done:
 	/*
 	 * For DWC_usb31 controller 1.80a and prior, once DCTL.CSFRST bit
 	 * is cleared, we must wait at least 50ms before accessing the PHY
@@ -418,7 +424,9 @@ int dwc3_core_soft_reset(struct dwc3 *dwc)
 	if (DWC3_VER_IS_WITHIN(DWC31, ANY, 180A))
 		msleep(50);
 
-	return 0;
+	dwc3_soft_reset_done(dwc);
+
+	return ret;
 }
 
 /*
diff --git a/drivers/usb/dwc3/core.h b/drivers/usb/dwc3/core.h
index d552d86d4e2e..3632323cbf08 100644
--- a/drivers/usb/dwc3/core.h
+++ b/drivers/usb/dwc3/core.h
@@ -1005,11 +1005,20 @@ struct dwc3_scratchpad_array {
  *		  drd_work so that it does not run during system sleep
  * @pre_run_stop: Notify run stop enable/disable information to glue
  * @post_phy_registration: Called directly after PHY got registered
+ * @soft_reset_prepare: Called before DCTL.CSFTRST or USBCMD.HCRST is set
+ * @soft_reset_asserted: Called right after the reset is asserted
+ * @soft_reset_done: Called once the reset has completed or timed out
+ *
+ * The soft reset ops must not sleep and may be called before the PHYs are
+ * powered on.
  */
 struct dwc3_glue_ops {
 	void	(*pre_set_role)(struct dwc3 *dwc, enum usb_role role);
 	void	(*pre_run_stop)(struct dwc3 *dwc, bool is_on);
 	int	(*post_phy_registration)(struct dwc3 *dwc);
+	void	(*soft_reset_prepare)(struct dwc3 *dwc);
+	void	(*soft_reset_asserted)(struct dwc3 *dwc);
+	void	(*soft_reset_done)(struct dwc3 *dwc);
 };
 
 /**
@@ -1698,6 +1707,24 @@ static inline int dwc3_post_phy_registration(struct dwc3 *dwc)
 	return 0;
 }
 
+static inline void dwc3_soft_reset_prepare(struct dwc3 *dwc)
+{
+	if (dwc->glue_ops && dwc->glue_ops->soft_reset_prepare)
+		dwc->glue_ops->soft_reset_prepare(dwc);
+}
+
+static inline void dwc3_soft_reset_asserted(struct dwc3 *dwc)
+{
+	if (dwc->glue_ops && dwc->glue_ops->soft_reset_asserted)
+		dwc->glue_ops->soft_reset_asserted(dwc);
+}
+
+static inline void dwc3_soft_reset_done(struct dwc3 *dwc)
+{
+	if (dwc->glue_ops && dwc->glue_ops->soft_reset_done)
+		dwc->glue_ops->soft_reset_done(dwc);
+}
+
 #if IS_ENABLED(CONFIG_USB_DWC3_HOST) || IS_ENABLED(CONFIG_USB_DWC3_DUAL_ROLE)
 int dwc3_host_init(struct dwc3 *dwc);
 void dwc3_host_exit(struct dwc3 *dwc);
-- 
2.98.0.rc1.299.g237ac43ce3-goog


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
