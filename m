Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 628A6606A31C
	for <linux-phy@archiver.kernel.org>; Sun, 29 Nov 2026 19:32:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5GbTLK5N;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lXveZX7p
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=4w0HaSPyZWMAGPA+zeeRy7COI1LWPcPZITc6H2Bdz8E=; b=5GbTLK5NX9mAJYauOSBo2Xsdbe
	SrtGvGtukCmws991XVSmoHpnqT2vtKiOEfif5TT5Fgua6yI8KWtFysLy7S0zTMzn6jMeEPljxuDi/
	TNOha+LFnPA8qErYuxEBqaoe1bgRzQaUPEB+rrUzqRPvnEzrnPmhfhwqnnIyg01xE+/wUZno7e7ly
	pi+XN6NSMvHTLuVjvC8waANd+VBA7UhAe07gdOrpoOhxYPL99DkYGPd5WMZv3Ie1jVLTgb8n4rf8P
	0UtMMiPBhEuLTaMCsoeL13T+Bvf0nyhwxGtvKTRuHnQ7PntJYoWzp6ilKX2lUfXzQzo7/FpCwYaCu
	FtUS6CZg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkdI-00000002OYA-0a4U;
	Sun, 29 Nov 2026 19:32:20 +0000
Received: from mail-lf1-x135.google.com ([2a00:1450:4864:20::135])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkdE-00000002OXk-3P7k
	for linux-phy@lists.infradead.org;
	Sun, 29 Nov 2026 19:32:19 +0000
Received: by mail-lf1-x135.google.com with SMTP id 2adb3069b0e04-5be4b61fd3dso8880141e87.3
        for <linux-phy@lists.infradead.org>; Sun, 29 Nov 2026 11:32:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980735; x=1796585535; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kS62E+ArbZyyqEDkzvDi1AzMjNC1jsPL2RPKRN1Eob4=;
        b=lXveZX7pchl1Nw0mI4YPVK8KlrPlGqyDi2ESNpGbVUYTTDjJOPLrxqBa0jibAL7BTh
         pZ/xzo4EIQVYWSAlGpOOz7Vspmp2KDPq1bMSN0Xk5R1aGOHXvi6A/hq/2LBzjMv+xiwA
         Ws49FHvl60umT4vlpA90fPqHEY2eTTeZueZKjW9ZsvW82D1vSeRqPXYw1tbs6hdy+P21
         4dSut/Qo+VMdBZy+Gjrq1ktU4rrqC9WyovkLfGw16JFMA1bD6qkQE090EVxMyeakAzaV
         R+onthwQEuCUITWcPGB9rrE56SI/vJzeK1bP0OZMwbIl5DOG5q4SY9GNxXm2o2Gv9L/G
         64gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980735; x=1796585535;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kS62E+ArbZyyqEDkzvDi1AzMjNC1jsPL2RPKRN1Eob4=;
        b=vHV7XDhKWhx3O43RwMf2tmq/Uw2G4wZceNEn2K5kNkHJAVi5ASx6WRoLG8abrH+zD7
         tfzKY/JvX74iEHW8b84dYlArLq1GIjYWk3cHNHOhfaiQz9Q0GLyjKkYId45cR5glk5N6
         2/Irssf78J5yo6p41Od2P1oRKyQzwmZW2HVza8UGF3wmn9ThHj3cOWV74WuQU3k2+SWH
         MBbll8wZTTwWkLJ7oXmsUJN3TRy7qVMV1GmyNwHSaf9aEEKhF95VIqS2Dtqpy2IyhGBf
         iLOCk3+kBA2fJkA0JuPBFSWufQctKooFJaZN1Klk/Yuxr+F+mEG1VL9vX2qWGjJFOY/M
         LCaw==
X-Forwarded-Encrypted: i=1; AL+hErHx7yJoTeQ3sLJkxn3ZTNiRK+x/ZtVJimnSS68/qMkvHLsNTPr8Ud/CL/sTGNqLM019prW9xljWyUo=@lists.infradead.org
X-Gm-Message-State: APuU4Z9vW3IBLdKv5eJt56N7CZRGpTDr05AGE8eMhZ5dxdV8pT3+wxHN
	cbvEjZK+A4FBU664FrrwZal+EyCCwGKnB4rhrFkvf0jDOl7geAxYWLk0
X-Gm-Gg: AZFdTZeZe4WJYN3mW0UbbvlYmI5FdPAEkIybbJhPIzgvIlEnA0fWf3E243yN8mF3vEs
	BVJTePSmGEIN3m7ptTNAEbJlTlohLb3NGj24ThjAxGgySD61qkHUXCh/iGDabTdfXvJImcuuwXf
	c558B92rLrfW82gV7fFrnd/nn0BpGjPDnB6ZibD+jCYt8mfk/BwZVYP2sy48Wu/gudQVOdrvXaA
	BiU4A35e+oWynDUmxz8qMiEVIfsySvoJuy/y4re8KXeRUPXLNKhRALBRJFVE0WAkUXjcIjOebm7
	PAAVDiRylLg4fpdF32onZ/xMDpPAULmSQ7u4iyl2pqUhze3ArMs1pqxRTFbHArDv6qDEJ8D09NG
	7FUZ4Dp5CQQQaA4gPqFxiA3OiHy7m37wRTDEXWcMaz/zxYmr/z8OfpE8Ow3Hyd4EuiQ7nFxrkx0
	Clh4DvmNL2pO7lxNxyRDC3LXadugI8JLhQd0OCaDkTeZUgDg6GOjU/N96j1PB3Cb6W8jLY0ykw1
	OV7UZCLY5hOW1iKDB7YUWJO0u3HHIRYkj5KuLB44QLdW2tadICimVPiXxz9oJs/xk0r8QLzjudW
	7locKHxxrEt6yyDHbWszin9niyi/uQ==
X-Received: by 2002:a05:6512:3e1a:b0:5c1:45a9:c295 with SMTP id 2adb3069b0e04-5c1bc872728mr7965767e87.45.1795980734688;
        Sun, 29 Nov 2026 11:32:14 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.32.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:32:14 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Magnus Damm <magnus.damm@gmail.com>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, linux-phy@lists.infradead.org,
 linux-renesas-soc@vger.kernel.org
Subject: [PATCH] phy: renesas: rcar-gen2: Propagate clock enable errors
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033817.2.15012984859573277634.pattern-ext-090.11@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113216_868975_D7FB16B1 
X-CRM114-Status: GOOD (  10.84  )
X-Spam-Score: -1.9 (-)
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On R8A7790 Lager, xHCI bring-up initializes the R-Car Gen2 USB PHY.
If the USBHS clock has no existing enable reference, the CPG/MSSR
provider can time out waiting for the gate to report enabled.

rcar_gen2_phy_init() ignores the clock error and accesses the PHY mux.
If those accesses complete, the PHY core records a successful init and
a later exit can disable and unprepare a reference it never acquired.

Check clk_prepare_enable() before accessing the mux. On failure, release
the channel reservation with WRITE_ONCE() so init can be retried, and
return the original error. The clock helper unwinds its own references.

Static call-path review, an ARM shmobile
object build, git diff --check, and checkpatch passed. No runtime or
hardware reproduction was performed.

Fixes: 1233f59f745b ("phy: Renesas R-Car Gen2 PHY driver")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/phy/renesas/phy-rcar-gen2.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/renesas/phy-rcar-gen2.c b/drivers/phy/renesas/phy-rcar-gen2.c
index 414c6814ef995..e6cb834843cb3 100644
--- a/drivers/phy/renesas/phy-rcar-gen2.c
+++ b/drivers/phy/renesas/phy-rcar-gen2.c
@@ -8,6 +8,7 @@
  */
 
 #include <linux/clk.h>
+#include <linux/compiler.h>
 #include <linux/delay.h>
 #include <linux/io.h>
 #include <linux/module.h>
@@ -80,6 +81,7 @@ static int rcar_gen2_phy_init(struct phy *p)
 	struct rcar_gen2_phy_driver *drv = channel->drv;
 	unsigned long flags;
 	u32 ugctrl2;
+	int error;
 
 	/*
 	 * Try to acquire exclusive access to PHY.  The first driver calling
@@ -90,7 +92,11 @@ static int rcar_gen2_phy_init(struct phy *p)
 	if (cmpxchg(&channel->selected_phy, -1, phy->number) != -1)
 		return -EBUSY;
 
-	clk_prepare_enable(drv->clk);
+	error = clk_prepare_enable(drv->clk);
+	if (error) {
+		WRITE_ONCE(channel->selected_phy, -1);
+		return error;
+	}
 
 	spin_lock_irqsave(&drv->lock, flags);
 	ugctrl2 = readl(drv->base + USBHS_UGCTRL2);
-- 
2.34.1

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
