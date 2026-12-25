Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5D41606A32A
	for <linux-phy@archiver.kernel.org>; Fri, 25 Dec 2026 16:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=IKkEjo0m;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HCd0wZh9
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=qpDvuj0n9kag7zCQbv3CyUqsM5Qu5LcS0EKwhGvgnOo=; b=IKkEjo0mhXNmJeGKLIpDhdNBuC
	7f2CkCvljg2mL1aA7etIHtE6T0i2ue1BDyZd/Jzg/sAKyyOM++EHqFGegJOYDxinjkTSWGRi17zhq
	95jUJ9GacbIN3s+37oZXkBdnrwUB2//4D5wxAcGdZSfG+bpqY0zcBh0y3eRGIlc8ju0yb0xPp1H3D
	q7n/RbXxPuvSzHkL1XArogljUS5y80XY2dRFWD+a5RWXo5Jd621bMou6zkDkjgiPIewrOIRjidcdc
	YuL0uHMDxRTcMIIowHX3JAkIc0xOa8R2ITLZO/VDjTg/jIuACK68KBW08MU6JdztzQ1TiqWPoX2Rb
	uLXLbbMg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh87e-0000000GXZP-10AV;
	Fri, 25 Dec 2026 16:26:26 +0000
Received: from mail-dy1-x1331.google.com ([2607:f8b0:4864:20::1331])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh87a-0000000GXYC-3JI9
	for linux-phy@lists.infradead.org;
	Fri, 25 Dec 2026 16:26:24 +0000
Received: by mail-dy1-x1331.google.com with SMTP id 5a478bee46e88-38acbc73b74so3608606eec.0
        for <linux-phy@lists.infradead.org>; Fri, 25 Dec 2026 08:26:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798215982; x=1798820782; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=dwYMkhhuW75T9BsITUWJAkyKvR2mwS2k3C7K80EAJaQ=;
        b=HCd0wZh9wWCBmWrA+S51HDhK+2hhHWvm1yVmLHjN7WXcVxA8fm2gTDj4IKbZwcKvvp
         iJBSfEl99Zgrfgzb3dOobLhqhdEuWZ6FFboVWsFpflDFzbNDGMGYJ+omCzoUeRFyHzsp
         14KAgHqaJHA6ECA77UyF3s0P4p6BabvoMlCx1meDD/lDx8CuIeh5QSs6ed+PZnbpffV9
         pc1X0RlQYqCBvB7y3KAYNsY7XhYYLuyzyoeriJsEWrHVk3C+BrDjqxZemJLCYCZAgCyq
         zD5/U9YLy38hbDczjB3+giXhgf+rPjGnbjeE71YA1qlu84h2MmOC/k8CpL5FP4tK82XA
         O/dw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798215982; x=1798820782;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dwYMkhhuW75T9BsITUWJAkyKvR2mwS2k3C7K80EAJaQ=;
        b=lNFWrkLwJ/s3S3amfvsfD1mtRfFDf1oG4cCanDupzjqvVDUwA+LsgzFG2VObdRgKBz
         8PRjlpJIUxfkQ+7viMYkg3XYA3YvyFjhhvUM+C2c4yGh26U+p0nkmlegDjdXsRP+N66E
         wM8c/abf+VhhABpUzRU0nQONiJI1LJOxdpPrfMDk7VW6zMUqOqswUIsR5hPZF0aDb7Uw
         hK837u86BTMltOHp1T9a7tY0DBqto/j6Kc2/jYYPw+QDwcX2wPvE321KMkIZHIcs1z5h
         P70hKKRMd1YmVzY04W74lX07YOv2bNU760eEMmi0XWY3drhmSXBDXL05rPoZk+sMghXy
         dXNQ==
X-Forwarded-Encrypted: i=1; AL+hErHqP5Q3hvgaSDA1Jaw01P6wZFgrVR2CL9EhMEFEZGDmWsZbdlE5yyNriAyXW8LvAjB2x2XDs4eh34c=@lists.infradead.org
X-Gm-Message-State: AB4q+uEQ8uUJYD9vUmtxmbsUtjymso9k9hCMW/tlhMl0Xjm1Trx0iW4X
	mFrMGFtSgOJT/BSqWQkLff8OcJj+5ncF8mFvPavnY+2r2BuFgenX83Yl
X-Gm-Gg: AZFdTZfa4MAMKPHcc/wgM6LFAp5FU9ywYQOdkmQqyQF4mPCulO/Ypbu9aA6OpmFodbX
	plNGw0MqcGlKOdz48Jm7eMBmc9eYrgo/PcgfUWksDpe3Bx9ut0wiXs0ubkGxxir2dc3P9njw1W8
	Rv8wws76WtkM//gKcnEUn2TaefW/cOB4Ck9o8xs0aPjK3YlpuXZALTOOF4QbARxajbBBCCjshjn
	0YjghjCGxr+qR0BKkUBg8/1kLlyBQVuicLx7B31IAfd48sdHgMQAsUj+9SLZL2eZraOFGx+mQP6
	QCrnuxknodhXWS70C06Bvi9+b+BCUUSN5T79Jj7wJQi1GGhwZ+ut/lBjHpgO/kUYz9CHuB91eBO
	p3IWAGXKaGmwrWcL0RkDM+g7uPIC34KQW3hs5ElkatiS/Yw42Q98LXVlI91m6qaJ4xVtKu41Mx8
	CC3B4ZW63Wp2HJNakMCUHgDGoAV1eOGDyaKwKfqyIM6a6CSqVqLDtR5XVQYj6tq44xGH/UgRlLF
	0uVjYnYUrPvDEN+lloOxMdPIQGZLCI4Zvstytz5MpOQektBcndQZcv6r9c5ASnmac47EnB6DPKc
	4VsQ21cWyuI/fsLifbCMH5JBp+RqTTklEHYihkzHyN3wd3QamlW7Qyui2rohn1WMrcz/8/NIkWJ
	JOVuipXckXM9BjNQQr5MAgZHZEMPCzNeptelGbW11sWDVgeNj1w==
X-Received: by 2002:a05:7300:d51a:b0:385:5ea7:73f with SMTP id 5a478bee46e88-38b278dc714mr19752875eec.7.1798215981731;
        Fri, 25 Dec 2026 08:26:21 -0800 (PST)
Received: from nixos ([2804:3868:f3db:cf00:1146:1047:8735:34f])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d11f40658sm25519090eec.28.2026.12.25.08.26.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 08:26:21 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 RESEND] phy: sun4i-usb: don't touch PHY0 from the detect work after phy_exit()
Date: Fri, 25 Dec 2026 13:26:06 -0300
Message-ID: <20261225162606.2759897-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_082623_393821_80F12992 
X-CRM114-Status: GOOD (  15.36  )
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

sun4i_usb_phy0_id_vbus_det_scan() drops the PHY0 mutex before it
forces the session end, sets the PMU passby bits and re-routes PHY0,
and doesn't check phy0_init again. phy_exit() takes the same mutex and
can finish in that window: the work then writes PMU and OTG routing
registers of a PHY that was already shut down, and sets the passby bits
sun4i_usb_phy_exit() has just cleared.

Do those accesses under the mutex and only while phy0_init is still
set. The extcon notifications stay outside the lock as before. A
work that was already running when PHY0 is exited and initialised
again may still apply one sample taken before the exit, as it did
before. The run that init queues samples again and corrects it.

This race was found by code inspection while reviewing the PHY0
clock lifetime. It has not been reproduced on hardware. The change
was checked with an interleaving model and a W=1 build.

Fixes: 1aedf3a7a47b ("phy-sun4i-usb: Add support for boards with broken Vusb-detection")
Fixes: 3ecc25e12f0e ("phy: sun4i-usb: support automatically switch PHY0 route to MUSB/HCI")
Fixes: e6f32efb1b12 ("phy: sun4i-usb: Make sure to disable PHY0 passby for peripheral mode")
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
Resending as my mail client mangled the patch. Sorry for the noise.

v2: add the three Fixes tags. The diff is unchanged.
    v1: https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com/

 drivers/phy/allwinner/phy-sun4i-usb.c | 34 +++++++++++++++++----------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..097dcd3e9e75 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -633,21 +633,29 @@ static void sun4i_usb_phy0_id_vbus_det_scan(struct work_struct *work)
 	if (id_notify) {
 		extcon_set_state_sync(data->extcon, EXTCON_USB_HOST,
 					!id_det);
-		/* When leaving host mode force end the session here */
-		if (force_session_end && id_det == 1) {
-			mutex_lock(&phy0->mutex);
-			sun4i_usb_phy0_set_vbus_detect(phy0, 0);
-			msleep(1000);
-			sun4i_usb_phy0_set_vbus_detect(phy0, 1);
-			mutex_unlock(&phy0->mutex);
-		}
 
-		/* Enable PHY0 passby for host mode only. */
-		sun4i_usb_phy_passby(phy, !id_det);
+		/*
+		 * phy_exit() may have run since the unlock above, and it
+		 * holds the same mutex: only touch PHY0 while it is still
+		 * initialised.
+		 */
+		mutex_lock(&phy0->mutex);
+		if (data->phy0_init) {
+			/* When leaving host mode force end the session here */
+			if (force_session_end && id_det == 1) {
+				sun4i_usb_phy0_set_vbus_detect(phy0, 0);
+				msleep(1000);
+				sun4i_usb_phy0_set_vbus_detect(phy0, 1);
+			}
+
+			/* Enable PHY0 passby for host mode only. */
+			sun4i_usb_phy_passby(phy, !id_det);
 
-		/* Re-route PHY0 if necessary */
-		if (data->cfg->phy0_dual_route)
-			sun4i_usb_phy0_reroute(data, id_det);
+			/* Re-route PHY0 if necessary */
+			if (data->cfg->phy0_dual_route)
+				sun4i_usb_phy0_reroute(data, id_det);
+		}
+		mutex_unlock(&phy0->mutex);
 	}
 
 	if (vbus_notify)

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
