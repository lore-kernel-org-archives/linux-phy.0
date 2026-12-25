Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA757606A31F
	for <linux-phy@archiver.kernel.org>; Fri, 25 Dec 2026 16:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=RegqQUSt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kY6anJWu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:Subject:Message-ID:Date:From:
	MIME-Version:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9Esl4rGCtaWzMqfmScqm8VeIfOVatzDbF9WRgist0Sc=; b=RegqQUStmDVwUIkvlWFRLkNGK0
	OosZ1hIsHZiBOhxqlO69WEQFtF+BSM9PG41zu12wjdDU+JPkuSRg8kJmQ8kYzLmo8jvZjhXPzuycm
	Vj5OU0ZWDvuavTovupKxoATOw8QCpS5QamTcegbZrq75JrkBoRIthaDgOfWhKKtRUnRR6hVCYNFPD
	JdiQ4HILmQQedZVrIzuwatIi2yp3B4xPy23bz+ZdeUFKOiYSp2e4EztqECzzaKicqiqXdVFj864Vv
	GXMqY7N5LxEpPncXjyPl7WlF7Z00oZED5Z1xusa5cQtJAnZen2aHOrhlpprlro9bHf+yfjPpveQA2
	7IdViuVA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh82s-0000000GXBD-1vTd;
	Fri, 25 Dec 2026 16:21:30 +0000
Received: from mail-ed1-x531.google.com ([2a00:1450:4864:20::531])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xh82p-0000000GXAT-00O9
	for linux-phy@lists.infradead.org;
	Fri, 25 Dec 2026 16:21:28 +0000
Received: by mail-ed1-x531.google.com with SMTP id 4fb4d7f45d1cf-6ceed510723so3886861a12.0
        for <linux-phy@lists.infradead.org>; Fri, 25 Dec 2026 08:21:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798215685; cv=none;
        d=google.com; s=arc-20260327;
        b=rhmeDF0i/KzMeoqgoytYezr2aQ+6RZORNhORCPhrlBO+cAtODriSSp9+Bc+30uOt7n
         jVk/AhsBsKaH44O3S4E6r25pZOd5hPPp+wpysd61XxtPHsqkMk1v+zteYJZ2lu0AYOOE
         GX+SEJ1cyoIowNQ2X2W/16M2Kk6gh/hBb1sLX2IMjXLTdMCvef9nDJ3wXLYKtKbOt++w
         +6YymaBrG4MehC3nJbsanCiXakPXoukWSDtie21DSVI2Exd0Z/3ZZneRf1RIqCNJ04Cy
         oj9/hJyMqOfKE6lT65Jf1yBs5ZgLEz22sQQfRDpdPXbJvKGoXemB0c8hjJC5OSxHuSU4
         jqkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
        fh=90rchsxuvuIng8k51+la6B13qGcv1d2ugoQ+/rF+lm4=;
        b=jc1AvkYNQGCrt6kmRoviovmqhThimLKS2cXk8GxJU0AT46RRc4d/+RgHd+Xpz5ZO8Z
         Grpd0ylhAO1YXzjN9Tahc7oLGtt8pITgOwyW7IuFeDCZtG4KBPjX+sPD8GXG0YiYRDqu
         A46mrm7Zczo/XOL8jIqsqWEe3Y2vXGuvSsbVJQ+0TpPDwKo7dg7zXBlWyyH7hkLqv/Rt
         BYKovJ/Krl+19DKc8+qH3Y6fPI8r4iAGo78HY+P7TybK/IczVqv3sMV0y0iYgm2tHm3z
         G42bH58EHHvrGmaRub1S54vhfp6pNnXAjLatI4vk/WIsTqYMlAN3N2IQm0sh2hdCCF7K
         WQ6w==;
        darn=lists.infradead.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798215685; x=1798820485; darn=lists.infradead.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
        b=kY6anJWu6jz9FEPUST24eXDm6NiLQpDWKxPwlPonaNyYMrc+WBa45YKtYamWxX24DX
         flkmUzsopMeit7Gofhs5haVOvMlALaF/eLb8n3vwSsH25gXXslyZrggBL+mNtwt/8gNY
         zOM4LNN/K2lp96Wx+rP/I+shUFnRZPGaSeFa2mE+hq1jkPDhlbRLmg48V92vXS9pA/BV
         +9nJBXxk8D7BzbnpPvKHChRBcDgntwNYBu8K62PbyomOA/KwGz7Wc8GaX2scx4eFOTBe
         raaumt4UMBDQw5OWRGwBzbwyAI/c9o6SAdv35OVNaPFVcNFrPh85rNlwMYKUeHv22e+X
         YjHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798215685; x=1798820485;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=W0vMmI1clLMzwGO5Pa6geNf71DsOSE8wRsgWLgxvRpY=;
        b=nA0mWnKKWQvRN/hxU4pJZskmcsws7+ef2dzm8wvVpWhl4Dahgfkq4HywrY4fXkb9Cm
         s1t5pF2fsMDgrVzAsa6+FBVEgQ2p4zrrmwZ+dfR+ooAKBI1K/nl1HEVZX8JJe4qmN5q9
         4BL6+KrZj2yNxEONLg1WNXl769IfzvlYripaEkT768aeOyXQx1rskfwamOIZmp7osK+b
         dtNUTcZaL2crFyoYM6MthtcMzuB3OlAB/4X/Dk3K30O1m+ux6y6+2W8V6HTKiydgtJmv
         7jueziCCIeakk+2tBf/vHyomlxRFDzXQvPNcVU+Fp11Pn7haAF6GsaRxvdUMOCDXQZ6h
         jmLQ==
X-Forwarded-Encrypted: i=1; AL+hErHFeUTvdKY3MHCDclxuGowejCt1kMwwnv4wRinc98CnsMFKYi/E/xnwRMn9jdNM5TxqRJH/u21Eb90=@lists.infradead.org
X-Gm-Message-State: AB4q+uE69a3VwbB94FvTmDwH44qj775Nre1GoPPblk6uxhCgPmnCQDoF
	4KIMTJVSA127M2R6QtkjNPsLg64mpDG3OqJe22fgUHU93iZc+/MAsKPtIMjQmy2wc2Hd10q890K
	q2dv8WNa54cM1VOwNU+1RQzYbyYsm06I=
X-Gm-Gg: AZFdTZcLz+wkOUGzYttyehcNjkUWTX3o14IEhWcyYzflwfMuD6Mo3ZV2C/JtFbDDkkU
	BWVyYYJkOq+8nPgFhyV0ZX2tItj2G3idBj/j1L74c9cjhcqiefSAFK7k8RBnUPPFQ39Qr/hdF0j
	Swgz3ZJBVNc7dzlF5GasNQ4s0n3bTVKU4yzLcfr2T6Ve5Is9CyuxalS/TmVQbylunkx2evIn05u
	MTBNY510fYueKXkYlcYRwYf82dpatztQdFnuBZ2Ax+cXhKVu6FRB0T7TvHU8Zlp4gXsA0R7qHWd
	pEVBOqkFpojN0Ujdjcw6pYeJHG+w6DxT/3qglg11G/7D8gvHAuk803AaaUTuBqaYJcuEU4RVhkn
	gOlpyzm6m8BAKyzDOgwsRXQlkSQ18ZenxybVx5yqeWOvQt3bADVVn2/ncYLXT11o5NtN+ZUVp6X
	DrKwzNV2/eJ467vAimQUKphIFMjhXcAE6FcmozgcEK6rUY7PNsTbCblm6Fq7PzOftD1X0+xy4CW
	xal
X-Received: by 2002:a05:6402:3554:b0:6c5:54d3:abee with SMTP id
 4fb4d7f45d1cf-6d2ff01b7a5mr5741894a12.10.1798215684653; Fri, 25 Dec 2026
 08:21:24 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
Date: Fri, 25 Dec 2026 13:21:11 -0300
X-Gm-Features: Aa3M54rQ6x3jOWQIGoyl3o3PHpxQmjkYVrbkq36CepZXFim4P4AmCyY7o892QCQ
Message-ID: <CAAc-3vKjH8vBuLmgP1KV_MLTa9yGXVyeTsN0RXVi-ciM+Jv9Lg@mail.gmail.com>
Subject: [PATCH v2] phy: sun4i-usb: don't touch PHY0 from the detect work
 after phy_exit()
To: Vinod Koul <vkoul@kernel.org>
Cc: Neil Armstrong <neil.armstrong@linaro.org>, Manivannan Sadhasivam <mani@kernel.org>, 
	Chen-Yu Tsai <wens@kernel.org>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
	Samuel Holland <samuel@sholland.org>, linux-phy@lists.infradead.org, 
	linux-arm-kernel@lists.infradead.org, linux-sunxi@lists.linux.dev, 
	linux-kernel@vger.kernel.org
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261225_082127_058221_681D17B7 
X-CRM114-Status: GOOD (  14.93  )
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
X-Spam-Status: No, score=-11.1 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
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

Fixes: 1aedf3a7a47b ("phy-sun4i-usb: Add support for boards with
broken Vusb-detection")
Fixes: 3ecc25e12f0e ("phy: sun4i-usb: support automatically switch
PHY0 route to MUSB/HCI")
Fixes: e6f32efb1b12 ("phy: sun4i-usb: Make sure to disable PHY0 passby
for peripheral mode")
Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
v2: add the three Fixes tags. The diff is unchanged.
    v1: https://lore.kernel.org/r/20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com/

 drivers/phy/allwinner/phy-sun4i-usb.c | 34 +++++++++++++++++----------
 1 file changed, 21 insertions(+), 13 deletions(-)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c
b/drivers/phy/allwinner/phy-sun4i-usb.c
index e2fbf8ccf99e..097dcd3e9e75 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -633,21 +633,29 @@ static void
sun4i_usb_phy0_id_vbus_det_scan(struct work_struct *work)
        if (id_notify) {
                extcon_set_state_sync(data->extcon, EXTCON_USB_HOST,
                                        !id_det);
-               /* When leaving host mode force end the session here */
-               if (force_session_end && id_det == 1) {
-                       mutex_lock(&phy0->mutex);
-                       sun4i_usb_phy0_set_vbus_detect(phy0, 0);
-                       msleep(1000);
-                       sun4i_usb_phy0_set_vbus_detect(phy0, 1);
-                       mutex_unlock(&phy0->mutex);
-               }

-               /* Enable PHY0 passby for host mode only. */
-               sun4i_usb_phy_passby(phy, !id_det);
+               /*
+                * phy_exit() may have run since the unlock above, and it
+                * holds the same mutex: only touch PHY0 while it is still
+                * initialised.
+                */
+               mutex_lock(&phy0->mutex);
+               if (data->phy0_init) {
+                       /* When leaving host mode force end the session here */
+                       if (force_session_end && id_det == 1) {
+                               sun4i_usb_phy0_set_vbus_detect(phy0, 0);
+                               msleep(1000);
+                               sun4i_usb_phy0_set_vbus_detect(phy0, 1);
+                       }
+
+                       /* Enable PHY0 passby for host mode only. */
+                       sun4i_usb_phy_passby(phy, !id_det);

-               /* Re-route PHY0 if necessary */
-               if (data->cfg->phy0_dual_route)
-                       sun4i_usb_phy0_reroute(data, id_det);
+                       /* Re-route PHY0 if necessary */
+                       if (data->cfg->phy0_dual_route)
+                               sun4i_usb_phy0_reroute(data, id_det);
+               }
+               mutex_unlock(&phy0->mutex);
        }

        if (vbus_notify)

base-commit: 6bdfbe223ed4735073c299a6645ebd3faac3f51f
--
2.43.0

-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
