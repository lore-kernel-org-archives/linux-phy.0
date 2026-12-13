Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733796086904
	for <linux-phy@archiver.kernel.org>; Sun, 13 Dec 2026 10:04:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Bpbw71hL
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=AVOpgnqW8dWrrtVE6PrF8lhhRbceIOJR2uk7rMQVeAw=; b=Bpbw71hL45Dng+G+yUihzyaBMI
	V+tGVcjl5LED1i+/1QyXYCHBYYbRuGuOJUHh167MoWiDEF5D8Y11yNTL/1QELP63PbZhKh8bwMO07
	RTJMV4CZdUS/fTWXrZ80lXZrSzkGK3fHglRHXWtbQruSFppZ+Ne9yehs2K23xeQAvNIFR0MsDzYjP
	oHWatQ47NoymnIh8bmyMvU/o1MEwHlW4nvJjad4MSTizAI7hWnkC0sqhIh0JhsUungb1zBvszsUxR
	T46uTSY2RY+AokdXaERw7xYXd3x63UL5bSKu9KLj7NVDBOS/IimWcAE0bJMBBc5qU+x+hZJTLkXZC
	eWC5+eQg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRh-00000004VbW-0QPz;
	Sun, 13 Dec 2026 10:04:45 +0000
Received: from mail-wm1-f41.google.com ([209.85.128.41])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xcgRT-00000004VDB-2daB
	for linux-phy@lists.infradead.org;
	Sun, 13 Dec 2026 10:04:32 +0000
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bc368896a1so7771915e9.0
        for <linux-phy@lists.infradead.org>; Sun, 13 Dec 2026 02:04:31 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797156270; x=1797761070;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cCUwxkC02Ed4kN0cm/sNMB6B6wdTpWLWk8/XjorOvDQ=;
        b=lX3KLeuHPX3717bOxloR+1+toTGwJ923ujBGfmsi5X7jPbM8S7lUciElq4rKDSQlUi
         AbPH3UTUF2iHvM+MiJ3fulAyrbqxydeyYxMiyKNz2iw1z3Zy8xkDqwh7CoWYJ04WDzhW
         l1Ft2/a6z6Xbg8nDP6OVGFKfSZNaDDH3FmHP/bLROwVKn8tSZQ9mMll14A7rIYELSPyZ
         INN4S1x3mCR4PjH9bJ1L4tTvYOouk89zA9xgQDxhyNNwM1SKetYHAgE6VF+olIUpRc8R
         x12QBVdar8Xk1C2Aboo/Tsas6eZRmbdFVsvZdEqGGrw5N6aZH9nUnQId1IqIuisOwG6O
         W21w==
X-Forwarded-Encrypted: i=1; AL+hErHWdP5Oky/yDlf/hyRKl49yUFQdjiP3cFYfFaSm6NGoL2wI5FsExLBxhlGNtQqgHR2RuQTzAiD5gKc=@lists.infradead.org
X-Gm-Message-State: APuU4Z+89dgEeMY8QOE0FD3gcV1XufrPenrDdAuduGDj2NAQCf/lKu6Z
	8uPC9ImiBY8MRd6cN6kMNXWvrAz5YynATGtB+++VIbG/GXVFvSWVusne
X-Gm-Gg: AZFdTZe/QCann6Y33sVXv0IE53GKADEJgrs3lAQT4me85pH+7R60Que2CtLrJZqaAC+
	xUDkU3izs26tPAZiEx+wOUlObxAMrCwLChgr3TQ2/GGmcgeusGGTRau4oXD2imaCUEtAH5wj9i+
	fzFpkEZvafS5nAB7ViqNv5BTZRptakG/JuRey7AveEJhpc/78gaDjI8BcamEdNyyW8J6KTUjLD0
	swfS76VqvqPDC2yRnzxMOZBv+dHFf0/zFKpmII6zlJ+rEca//9U4+DujaECFYF3EsFE/9zNhT5S
	FBPcwUE/OTkHqrbYN/F+I5BZElWG4zRTEs+6z7tk+ZIKIPJUnFumqLYG7Ww6ihpQOoaWANSHTRK
	oPm8AbQnYuyGmTY/erJ05Jf8A4G1mFQ9p+sV4AxT0tRdV5uoyIQoM2ksmUKUqdP7dNwtQm5JO2Z
	uCO97WeuAoRNF8kO7i7pt0loAmxRcwmTYRKjwr8SJYUx51KcYD/sQGa51NEA3aMNfHr6jFRfPCO
	+4LS1K6CIdUm5bEKX3WAdtf/JYZpmdhUKpLhpJfutVY5dOR6X/QugUNztShktmlDZEQaOy5bas+
	cgAj1dpjNhlfRQ5P/XfqgBlvOJ2eAt+sZn06VMmqc4BxFntkZiEMR0EYyGbQ0PtcRMFSRdBAO1q
	55X1RvL859L0pUuKz9cLwA23D
X-Received: by 2002:a05:600c:3508:b0:4bc:7c4:2348 with SMTP id 5b1f17b1804b1-4bc34d23d5cmr68279695e9.15.1797156269768;
        Sun, 13 Dec 2026 02:04:29 -0800 (PST)
Received: from threads.localdomain ([84.68.176.78])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7ba3e4sm195143905e9.15.2026.12.13.02.04.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 02:04:29 -0800 (PST)
From: Lucas Tanure <tanure@linux.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Jerome Brunet <jbrunet@baylibre.com>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Lee Jones <lee@kernel.org>,
	Kevin Hilman <khilman@baylibre.com>,
	Vinod Koul <vkoul@kernel.org>,
	Ulf Hansson <ulfh@kernel.org>
Cc: Martin Blumenstingl <martin.blumenstingl@googlemail.com>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>,
	Jian Hu <jian.hu@amlogic.com>,
	Jianxin Pan <jianxin.pan@amlogic.com>,
	linux-amlogic@lists.infradead.org,
	linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	mfd@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-phy@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: [RFC PATCH 04/22] pmdomain: amlogic: t7: power the HDMI transmitter memories with their domain
Date: Sun, 13 Dec 2026 10:04:03 +0000
Message-ID: <20261213100421.907799-5-tanure@linux.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261213100421.907799-1-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261213_020431_722773_D5978F1F 
X-CRM114-Status: GOOD (  21.15  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The secure firmware switches the T7 VPU and HDMI power domain, but it
leaves the memory power-down bits of the HDMI transmitter set. With the
bits set, the transmitter memories stay off, and the HDMI output cannot
work even with the domain on.

Clear the bits after the domain is on, and set them again before it goes
off, when the device tree gives the power controller.

Signed-off-by: Lucas Tanure <tanure@linux.com>
---
 drivers/pmdomain/amlogic/Kconfig             |  1 +
 drivers/pmdomain/amlogic/meson-secure-pwrc.c | 72 ++++++++++++++++++--
 2 files changed, 68 insertions(+), 5 deletions(-)

diff --git a/drivers/pmdomain/amlogic/Kconfig b/drivers/pmdomain/amlogic/Kconfig
index e72b664174af..a5a13d2721cf 100644
--- a/drivers/pmdomain/amlogic/Kconfig
+++ b/drivers/pmdomain/amlogic/Kconfig
@@ -19,6 +19,7 @@ config MESON_SECURE_PM_DOMAINS
 	depends on HAVE_ARM_SMCCC
 	default ARCH_MESON
 	select PM_GENERIC_DOMAINS
+	select MFD_SYSCON
 	select PM_GENERIC_DOMAINS_OF
 	help
 	  Support for the power controller on Amlogic A1/C1 series.
diff --git a/drivers/pmdomain/amlogic/meson-secure-pwrc.c b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
index 53e3fa10328e..e26c6e64235b 100644
--- a/drivers/pmdomain/amlogic/meson-secure-pwrc.c
+++ b/drivers/pmdomain/amlogic/meson-secure-pwrc.c
@@ -6,10 +6,13 @@
 
 #define pr_fmt(fmt) KBUILD_MODNAME ": " fmt
 
+#include <linux/bits.h>
 #include <linux/io.h>
+#include <linux/mfd/syscon.h>
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_domain.h>
+#include <linux/regmap.h>
 #include <dt-bindings/power/meson-a1-power.h>
 #include <dt-bindings/power/amlogic,c3-pwrc.h>
 #include <dt-bindings/power/meson-s4-power.h>
@@ -28,10 +31,16 @@
 #define PWRC_OFF	0
 #define PWRC_NO_PARENT	UINT_MAX
 
+struct meson_secure_pwrc_mem_pd {
+	unsigned int reg;
+	unsigned int mask;
+};
+
 struct meson_secure_pwrc_domain {
 	struct generic_pm_domain base;
 	unsigned int index;
 	unsigned int parent;
+	const struct meson_secure_pwrc_mem_pd *mem_pd;
 	struct meson_secure_pwrc *pwrc;
 };
 
@@ -39,6 +48,7 @@ struct meson_secure_pwrc {
 	struct meson_secure_pwrc_domain *domains;
 	struct genpd_onecell_data xlate;
 	struct meson_sm_firmware *fw;
+	struct regmap *pwrctrl;
 };
 
 struct meson_secure_pwrc_domain_desc {
@@ -47,6 +57,7 @@ struct meson_secure_pwrc_domain_desc {
 	unsigned int flags;
 	char *name;
 	bool (*is_off)(struct meson_secure_pwrc_domain *pwrc_domain);
+	const struct meson_secure_pwrc_mem_pd *mem_pd;
 };
 
 struct meson_secure_pwrc_domain_data {
@@ -65,15 +76,32 @@ static bool pwrc_secure_is_off(struct meson_secure_pwrc_domain *pwrc_domain)
 	return is_off;
 }
 
+/* Power the memories of a domain up or down, if it has any. */
+static int meson_secure_pwrc_mem_power(struct meson_secure_pwrc_domain *pwrc_domain,
+				       bool on)
+{
+	const struct meson_secure_pwrc_mem_pd *mem_pd = pwrc_domain->mem_pd;
+	struct regmap *pwrctrl = pwrc_domain->pwrc->pwrctrl;
+
+	if (!mem_pd || !pwrctrl)
+		return 0;
+
+	return regmap_update_bits(pwrctrl, mem_pd->reg, mem_pd->mask, on ? 0 : mem_pd->mask);
+}
+
 static int meson_secure_pwrc_off(struct generic_pm_domain *domain)
 {
 	int ret = 0;
 	struct meson_secure_pwrc_domain *pwrc_domain =
 		container_of(domain, struct meson_secure_pwrc_domain, base);
 
+	meson_secure_pwrc_mem_power(pwrc_domain, false);
+
 	if (meson_sm_call(pwrc_domain->pwrc->fw, SM_A1_PWRC_SET, NULL,
 			  pwrc_domain->index, PWRC_OFF, 0, 0, 0) < 0) {
 		pr_err("failed to set power domain off\n");
+		/* The domain stays on, so must its memories. */
+		meson_secure_pwrc_mem_power(pwrc_domain, true);
 		ret = -EINVAL;
 	}
 
@@ -82,17 +110,16 @@ static int meson_secure_pwrc_off(struct generic_pm_domain *domain)
 
 static int meson_secure_pwrc_on(struct generic_pm_domain *domain)
 {
-	int ret = 0;
 	struct meson_secure_pwrc_domain *pwrc_domain =
 		container_of(domain, struct meson_secure_pwrc_domain, base);
 
 	if (meson_sm_call(pwrc_domain->pwrc->fw, SM_A1_PWRC_SET, NULL,
 			  pwrc_domain->index, PWRC_ON, 0, 0, 0) < 0) {
 		pr_err("failed to set power domain on\n");
-		ret = -EINVAL;
+		return -EINVAL;
 	}
 
-	return ret;
+	return meson_secure_pwrc_mem_power(pwrc_domain, true);
 }
 
 #define SEC_PD(__name, __flag)			\
@@ -329,6 +356,24 @@ static const struct meson_secure_pwrc_domain_desc s7d_pwrc_domains[] = {
 	SEC_PD(S7D_DDR,		GENPD_FLAG_ALWAYS_ON),
 };
 
+#define SEC_PD_MEM(__name, __flag, __mem_pd)	\
+[PWRC_##__name##_ID] =				\
+{						\
+	.name = #__name,			\
+	.index = PWRC_##__name##_ID,		\
+	.is_off = pwrc_secure_is_off,		\
+	.flags = __flag,			\
+	.parent = PWRC_NO_PARENT,		\
+	.mem_pd = __mem_pd,			\
+}
+
+#define T7_PWRCTRL_MEM_PD11		0x6c
+
+static const struct meson_secure_pwrc_mem_pd t7_vpu_hdmi_mem_pd = {
+	.reg = T7_PWRCTRL_MEM_PD11,
+	.mask = GENMASK(15, 8),
+};
+
 static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	SEC_PD(T7_DSPA,		0),
 	SEC_PD(T7_DSPB,		0),
@@ -336,7 +381,7 @@ static const struct meson_secure_pwrc_domain_desc t7_pwrc_domains[] = {
 	TOP_PD(T7_DOS_HEVC,	0, PWRC_T7_NIC3_ID),
 	TOP_PD(T7_DOS_VDEC,	0, PWRC_T7_NIC3_ID),
 	TOP_PD(T7_DOS_WAVE,	0, PWRC_T7_NIC3_ID),
-	SEC_PD(T7_VPU_HDMI,	0),
+	SEC_PD_MEM(T7_VPU_HDMI,	0, &t7_vpu_hdmi_mem_pd),
 	SEC_PD(T7_USB_COMB,	0),
 	SEC_PD(T7_PCIE,		0),
 	TOP_PD(T7_GE2D,		0, PWRC_T7_NIC3_ID),
@@ -450,11 +495,18 @@ static int meson_secure_pwrc_probe(struct platform_device *pdev)
 	if (!pwrc->domains)
 		return -ENOMEM;
 
+	pwrc->pwrctrl = syscon_regmap_lookup_by_phandle_optional(pdev->dev.of_node,
+								 "amlogic,pwrctrl");
+	if (IS_ERR(pwrc->pwrctrl))
+		return dev_err_probe(&pdev->dev, PTR_ERR(pwrc->pwrctrl),
+				     "failed to get the power controller\n");
+
 	pwrc->xlate.num_domains = match->count;
 	platform_set_drvdata(pdev, pwrc);
 
 	for (i = 0 ; i < match->count ; ++i) {
 		struct meson_secure_pwrc_domain *dom = &pwrc->domains[i];
+		bool is_off;
 
 		if (!match->domains[i].name)
 			continue;
@@ -462,6 +514,7 @@ static int meson_secure_pwrc_probe(struct platform_device *pdev)
 		dom->pwrc = pwrc;
 		dom->index = match->domains[i].index;
 		dom->parent = match->domains[i].parent;
+		dom->mem_pd = match->domains[i].mem_pd;
 		dom->base.name = match->domains[i].name;
 		dom->base.flags = match->domains[i].flags;
 		dom->base.power_on = meson_secure_pwrc_on;
@@ -470,7 +523,16 @@ static int meson_secure_pwrc_probe(struct platform_device *pdev)
 		if (match->domains[i].is_off(dom) && (dom->base.flags & GENPD_FLAG_ALWAYS_ON))
 			meson_secure_pwrc_on(&dom->base);
 
-		ret = pm_genpd_init(&dom->base, NULL, match->domains[i].is_off(dom));
+		is_off = match->domains[i].is_off(dom);
+		/*
+		 * The bootloader can leave a domain on with its memories
+		 * powered down, and genpd does not power on a domain that is
+		 * already on.
+		 */
+		if (!is_off)
+			meson_secure_pwrc_mem_power(dom, true);
+
+		ret = pm_genpd_init(&dom->base, NULL, is_off);
 		if (ret)
 			return ret;
 		ret = devm_add_action_or_reset(&pdev->dev, meson_secure_pwrc_remove_domain,
-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
