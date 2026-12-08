Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A105C606A31D
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 13:54:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rbLcb9NQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iS5CWEkF
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:Message-ID:Date:Subject:Cc
	:To:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=lJ8qpmmYYsD/TnME9ym2T/3GDgWo8D+1ZTl2kzZ/AZA=; b=rbLcb9NQHARE6QEbOPDhaQAIpq
	EXa9krkwcAbxLh4FRNoVmpgkflJ2aHrmll1y5PrGk3taTmiME+MBsaOuJ6Uw8x5DumuZmrVDOSZis
	0SyWYJhMyTVe9fvvHonMrOzRx00oV4PZa2QU3aF+J1EdB/SP2cWKigiad0c4Yq1Xik4HJkiecItoo
	UA6Gbpmk3/T3m7V/xUhITKll0R8GYqu52/f30GDu8Q9Bda8VCvTO6/RK5k9wicXGx9ksfihArgsYB
	lf4fnYQLSjMi8SsMIMtvLh3xPP6s2cQoOtwgGrxVb2fFlvVh5KL9HrGhguu/ZRnwhCl3W/5k9ZlTC
	QHasMjCA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xave0-000000099W1-0z12;
	Tue, 08 Dec 2026 13:54:12 +0000
Received: from mail-dy1-x132d.google.com ([2607:f8b0:4864:20::132d])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xavda-000000099Fs-21Ip
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 13:54:03 +0000
Received: by mail-dy1-x132d.google.com with SMTP id 5a478bee46e88-386bd881d39so8297224eec.1
        for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 05:53:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738025; x=1797342825; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ikGTaCSzTJAcyYA0eFjWB/T7nd1wSuUwbaVY+csosjo=;
        b=iS5CWEkFCMCPWqrpaLfZrOiuVcIA90J1h6K3rdMK7TVLY+pY/Y6tVjMIjjj5BV1Sq1
         xut+4vGBfL9lZgheyoI52ntz/4bpImkYzeBzJQBLFgWU4yC4bcI9PNY9ZbFCadPeTcmB
         G2atapG5M5/MId/GBDGmq8E8hJ6ujkTVMwdXpMP6oXgHi5Dw4kcbVynbPL2JXgo6QLQt
         mpn6m7KMmKO3Ho30WOkb2joMJJOhYQ6Ob54rt15RTiDwLu6Agfyb+6syzXzh0z8EmMHC
         VZUrmgCjExfl3nMAViSPBf+sGexUVm15902NmJVP/ag9MMIzg4Hr9jESp0MD0CbBn2Oj
         h9Lg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738025; x=1797342825;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ikGTaCSzTJAcyYA0eFjWB/T7nd1wSuUwbaVY+csosjo=;
        b=YtdFuwzrFNAwZOBgYqnAJu3BPLUa9LNsOeN+oX8ss7M87gsE8/KJ9kpiWafA6bgkFC
         hsBgdii8yBr/GuE0ETyKHTDXm7lCsKIg+8MV5WQ/tyNIigr7bjbcAntmhfRcHAngM/wm
         6hSI/liRRH+vdpkhujbOH1QNWlmOc7bYG7N0Eglp+0z4N+rEZInFRI7L+xhUqy51Jx7F
         asn6/Nl6/8Ta7n1ZwJKc8niStacNs/p79/dknHqR5Yz0frMOcXKf/WdkfRZqZwhHPILe
         tPqucyUAj6LX5EO7huR6O4YEnUHHR6s5RiEPRH7A871sHf5mL2xe/aGNZcJmhUHUX0Cb
         sR6w==
X-Forwarded-Encrypted: i=1; AL+hErFD1uYORziI8hRgot8izgo116qPTOyaB1bkF89EOxS+jOln6Mu9RhKiu/rqU/hVKaa9jfQONv32Q9E=@lists.infradead.org
X-Gm-Message-State: AB4q+uEy3+wQXBDRJ64nCsVLhnwF7lMcyxRuZn5totD5CjX77FrCqqz/
	u0eyNX3oXXlkKbNhrXk45aN0ZTXAfdYCdeAq/YmQ0bOJSaRt2hS/MeAt
X-Gm-Gg: AZFdTZetkirEHUsPg4Sz0GZ1+S/92EWLe//Zp4381mezwCSIf58EZsXJVNHKjI1U9oZ
	g8VatpaZqXk2scfvIn/rggHNmeA6KEyHTD80sjvQPn62+0mZwph9jcm/orz2ATNpqKq8Dt48zZS
	SyNjYA+QTijrkRQuhMLYL/+BFRiMM3hSBtG5xVq+su4wsEEkhbcNkoOjfypUuTjrnI+3+YV3P+3
	ZbeDLtXBSolYiS0K0kBCsQp6Hl64pOscpgcFl68GshSxZ55uYA3b4WqxksDqo5NerW7DIATOf7x
	Yi6HZi8ODa7d1tbpTRiFjA8OzOjbXqNtuiiUDV112yQDo2ifBaFafEcCTPFkIHlVUGxscTQ3V2+
	EQ9mowHzgf0odqE39zg1IRZW/xIlQOTE6qkwIjsIwCKsLjkgSUX1JtXHcLAPeHqjFvDIB0BOWT+
	Ge8XQjOZrhPynZsETqJRTQeAHpFnlFIvf9S6IoDELA9Bf7aCL3z6XauEFaTAuDGV4bHe35q+dPM
	CqSKBjZfA39RJy9LiwTsYuC0IJ5FSJmu/u+EKtC0U36qARq02QQuiQTqTDkEvoyN2SOYuuidoeH
	aDmD9MjXDfeXGMkGZn9IhDBZGQTiLSMrZj8g/818wPXeioINgsk9tdQWiDXIGmD4ynrIwB/d6/I
	6LCDjyrlRtw9KlMK2qtFM/bc6zQoijg6t1l7olkEFlYLzltyO
X-Received: by 2002:a05:7300:f40a:b0:387:4409:ad1 with SMTP id 5a478bee46e88-3875217363fmr13009315eec.32.1796738025297;
        Tue, 08 Dec 2026 05:53:45 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:414c:837c:494c:f447])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875218bd23sm55566540eec.8.2026.12.08.05.53.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:53:44 -0800 (PST)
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
Subject: [PATCH] phy: sun4i-usb: don't touch PHY0 from the detect work after phy_exit()
Date: Tue,  8 Dec 2026 10:53:32 -0300
Message-ID: <20261208135332.2032644-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261208_055346_797341_3719984A 
X-CRM114-Status: GOOD (  14.38  )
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

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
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
