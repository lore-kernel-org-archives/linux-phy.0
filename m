Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8878B606A688
	for <linux-phy@archiver.kernel.org>; Sun, 29 Nov 2026 19:31:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=n/SsHzGp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SedifRZJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=3w2dMj2ECCu3P3TxGVu77JzjNfwKnVm088J7ot6AYeI=; b=n/SsHzGpx9tUMz5UVQ6blZIlZw
	WJJs2VRucW9tDgmxOFh3Q8RkoEVOwdLFT/dP+2+ws5gNTqtuHm/cPIZj9aDijf1MjIrVy2jk88m3o
	Ikc4xPAzAjjyVpwY86mNDLBAe3lbTjCJBfbOel5jSF8KBvlBh0Bq1h+iP4q0sEiszt/tJ2TPwm8cX
	7JKzdkKXgkJBg3xJ2rCnvQzVOauKFCSz7qCFl+tCy/AMtByZUdn9/jYcPavDxJ3dlsFjy0I0MERxJ
	A8JDgb1i/xx/qebP/jsdQZPmpcN4+7qHn8PIcRvzZTxB2Dq0qJgYhEgJzXC6roTyywCyYoWnlKnA7
	hCxRK6bA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkcm-00000002OV7-0HxP;
	Sun, 29 Nov 2026 19:31:48 +0000
Received: from mail-lf1-x12c.google.com ([2a00:1450:4864:20::12c])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXkci-00000002OUk-2vp1
	for linux-phy@lists.infradead.org;
	Sun, 29 Nov 2026 19:31:47 +0000
Received: by mail-lf1-x12c.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso6759295e87.0
        for <linux-phy@lists.infradead.org>; Sun, 29 Nov 2026 11:31:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795980702; x=1796585502; darn=lists.infradead.org;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ukNjeDEE9OQVYoYPa4JQi+a8h35pR1snxA5dtIaz2gY=;
        b=SedifRZJ2Qm1gFBIYLur9cElB0o5iSfAa5hochteJn8/IMT0rnNBMM7zrRiyAGFYgi
         8AEU0Ue+fnhTAO6eax05Xm5KP1MZQ/59BuHGfT6Fo+pkxjbc30KwaAit6sYuIk+qXqWS
         xdQkfdqjRDN3rJkxD9cCdGscwkigyQYM/P0wpQENyPxwNuuPnlrSnTZN7c2lumYMzx87
         hMEExbmtJn346hXym8F5UyHfcQ3cvubKwilT2edZhF5FnEJxNbIb5bDGyKBm2R832faA
         WVX2G4wiBJKxy1OiHr5r7ThvWmWcp0nBertQMPRmgWGLX/D9pW+UWeVP0OUvKEgWzqM4
         8i1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795980702; x=1796585502;
        h=mime-version:content-transfer-encoding:content-type:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ukNjeDEE9OQVYoYPa4JQi+a8h35pR1snxA5dtIaz2gY=;
        b=xwb0q728cVqdDgkOoaXSzYZgg5SLnHQXj++G9Ks2vnzvHUleh0JxKpIhiDYeTgYBh5
         lhyQguT+bscjx92DJIakFzuREaDli6oE6Sv4DMl0b0/XkXn1gypft1U9K3RkMo5foiVO
         iy3Ydap/UmtbkeKdrlnZk8pHeDvUz8MILjh5p3vJ0iTHLw+MMfj4XoXjeBT2RJZrw7GS
         loH4rmd3YWoQDQTmirTlyS1/CMjOa5JFfEjw9aEzlo6+AZwOAjrdwcZ9pWpoePYPs4yG
         hJtP4Oh5d5cCAdf0Ah65g5TeF+F348dq7pnGRWMxFJSNQmGrzJjM00jDfMsQhu64ZXvl
         whiA==
X-Forwarded-Encrypted: i=1; AL+hErEbFMAdTy/bHfZ7Ood8J2bsqFB0evr3FGDXWMo1xZGjkSEFObkmDkRMM4ch4Fa2oq5uzFX/e14jDvQ=@lists.infradead.org
X-Gm-Message-State: APuU4Z+DUmNe2QwY2SNz99Z4wHbqLfLP+VUAcmyX8e+tZ86xkWLX3wwN
	bH2C9j3IaW6Q0o7ezg8BGGkAgqsJR9DDDmQqZecd/tFpiWYncQOATTPn
X-Gm-Gg: AZFdTZcuKvNpWHmbH0786xO+IerxaBPDJ6YdpCLenEN3jhMZBshLijQPkr8yCb1sX87
	vzgBDYA9Krdyfz0EPhE3FrwVjJ6m/6wtQAi2BYRKjM+fyJXlmsy2I/oTASf20775gVDy05/wST4
	lS5DHD2CNPL+BROHrKkg8MkszeXWmpWq4ryMTONomu01cNnJgmc5qp05nprHatUiq4bQVY/g4kn
	c5vfafnGj8K0oGK2DuIW5tHR0z9yA2Xx3ftltPSymeYCjzniewS39masdNYpojvetIbMMUOCyIe
	8PkCVYRxo29BHdpYfmLdNfnMreJVO8d0BA1rqfPVuotTqL06nsvXiD3oA5WcasqTU1O8wa/buYG
	JAL14LPsZsE7xfNjzU6P3d96t5n9Ek4NNT2U4aZgMYGCPMDXOdLLC7HAuyPO7ybc/zY76O62F5t
	WTe/XK5b0m15iv5XW3+9DZrSsYEXT+wsY49Feetp8BgYb3FkBlf7WlwrWYCZ6zsm1oofcP7UjIw
	22pM8NP1AEW79q8sOt3VC41pLhSL8AdWf9CMxIA8J6twsqTDZYCbnFtRMh6R+W+fWwDJPkdFIug
	4PHAx+LTpvIXssw3FO5uwzGJt55OiN3I0hiwE5DIUfOUhnYHin4=
X-Received: by 2002:a05:6512:138f:b0:5c0:cb8:cd61 with SMTP id 2adb3069b0e04-5c1bc575bd0mr10363300e87.0.1795980702463;
        Sun, 29 Nov 2026 11:31:42 -0800 (PST)
Received: from [127.0.1.1] ([5.195.0.150])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bd043420sm7561895e87.57.2026.11.29.11.31.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 11:31:41 -0800 (PST)
From: Jiawen Liu <liu1298662399@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
 Manivannan Sadhasivam <mani@kernel.org>, linux-phy@lists.infradead.org
Subject: [PATCH] phy: cadence: cdns-dphy: Handle TX clock enable failures
Date: Sun, 29 Nov 2026 19:25:33 +0000
Message-ID: <179598033780.2.12207855005478822008.pattern-ext-083.10@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261129_113144_753639_89AD0EFA 
X-CRM114-Status: GOOD (  11.63  )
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

On TI K3, the Cadence DSI bridge calls phy_power_on() during display
bring-up. Either D-PHY clock can fail to prepare if its TI SCI firmware
request fails.

cdns_dphy_power_on() ignores both clk_prepare_enable() return values.
This loses the original error and can lead to PHY register access
without a required clock. Cleanup may then release a clock reference
that was never acquired, triggering common clock framework warnings.

Return the original error before programming the PHY. If enabling the
PLL reference clock fails, release only the PSM clock. Later failures
after both clocks are enabled release them in reverse order.

Verification included static review
of the clock and PHY core paths, git diff --check, checkpatch.pl on the
diff, and a warning-free W=1 arm64 driver object build with the TI SCI
clock provider enabled. No runtime or hardware reproduction was performed.

Fixes: 7a343c8bf4b5 ("phy: Add Cadence D-PHY support")
Signed-off-by: Jiawen Liu <liu1298662399@gmail.com>
---
 drivers/phy/cadence/cdns-dphy.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/cadence/cdns-dphy.c b/drivers/phy/cadence/cdns-dphy.c
index 483e35c82a113..ceba1154f8f24 100644
--- a/drivers/phy/cadence/cdns-dphy.c
+++ b/drivers/phy/cadence/cdns-dphy.c
@@ -374,8 +374,13 @@ static int cdns_dphy_power_on(struct phy *phy)
 	if (!dphy->is_configured || dphy->is_powered)
 		return -EINVAL;
 
-	clk_prepare_enable(dphy->psm_clk);
-	clk_prepare_enable(dphy->pll_ref_clk);
+	ret = clk_prepare_enable(dphy->psm_clk);
+	if (ret)
+		return ret;
+
+	ret = clk_prepare_enable(dphy->pll_ref_clk);
+	if (ret)
+		goto err_disable_psm_clk;
 
 	/*
 	 * Configure the internal PSM clk divider so that the DPHY has a
@@ -436,6 +441,7 @@ static int cdns_dphy_power_on(struct phy *phy)
 
 err_power_on:
 	clk_disable_unprepare(dphy->pll_ref_clk);
+err_disable_psm_clk:
 	clk_disable_unprepare(dphy->psm_clk);
 
 	return ret;
-- 
2.34.1

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
