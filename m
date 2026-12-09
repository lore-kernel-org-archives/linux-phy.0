Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB58A606A336
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 10:41:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HpPqGVzI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=s0n9eqSJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6WSO9zwdy4DO23TG7ocinEeIwwBOcnxPM5MXgJGrx8o=; b=HpPqGVzIoGnPMW4bLI5wtNWA5w
	tpVHTKyaToYWVRIbYCZE/joIAmK+7Wks+ebXTo3RGblWIxVsJws0Lmng9BvPqObGufw66JvQdasKj
	GtDExGyltk1Tjjug8smzJ+QrfEYhNvyom5L6CmX7mWapuz3yMBqblZrhhKhK5ns96//KqYpw6A3ZN
	Pub48PVzVjyPF0nW5iXBi9XBErrNk2z/h2zmhyKnsToPyAFOyiL7Xlie9iY+87KIyY70bPMaE2KQS
	O6M/4ufS7UwHyGhY5lsTlYmwFNjOMXYn0TOI8qWcV441JFEbnKadGZybB9ZKkgDDkLjKi0CwuXZRn
	taOnd4lg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF73-0000000BcGb-2KOr;
	Wed, 09 Dec 2026 10:41:29 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbF6y-0000000BcBg-1iPp
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 10:41:26 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-385d8a00598so989383eec.1
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 02:41:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796812883; x=1797417683; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=s0n9eqSJX++dUXkZx5sVHBst29UiQpSm/UYDX5VViPSAiO2XUM/Z7WBPvyLBl0cdxX
         uCTSKYc9PP7i7ws/8czhQVSdUnPfn8EY80CfhYy1CJ+Eqk35dlY3KAoWS/PXxpYxC0wZ
         gKfbfJFBwgLhXqRYz1dYsJHk6PfqehQwYV3D6HchnIia5dkhcEaoIgYVj/1vYWsyF9Ik
         ++7X54rGsuiUOP+uIhIaxKfODDtIV/kJKdqEVvsnmjHmIj91pWzYsezq8HfMKNw1IaBe
         eqM8nQDdxLGEGb044aYsC40nEizmhfGS8vE4xRlXgmz9AI4Aw/AoWmAHprbQR69qIHOV
         cjOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796812883; x=1797417683;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=ekCMraLj0C6QeZcVN1YxNWmmzQRJXVd4Tl/qQKl32VvnLN6f530orQtevSS2O6GvVc
         EcU7TB0UmQkxEX7ZcUTwivEyy4M3bEnv+g0a4UlVL0xYpLVyfXkTzIJ0ciw7Ck2LlTvi
         nxvTNMQfHq63blNNso6ldxe7BOeCN3ielQiWPXwpy8/6F3lSyvZ1JZr1Arf5CKtb9MVP
         1GRVBbP+6Bli4GTO8McNL5p+w/1HKZ23tv+IoK927GGKt/QCnJLaBn6tay5X3EiMVaT/
         XpPVBBmbCYG4M+XvbLrj0qjsgyljh/MddnL2eJI2fZ1GyFDqOS7D7gSpF35VsK5HsurG
         gsDQ==
X-Forwarded-Encrypted: i=1; AL+hErFJ3EUEMCZ+R7SntE5IMzcv1/rHT/r0BtOsfucZqix2aGqcIONGK5fX9pwPCer9KNTZf38q0Xgznjw=@lists.infradead.org
X-Gm-Message-State: APuU4Z+QCk4Z1eMr8vMTafchYlJpqk6ePbV3wEzGKpsBtenQe9fhywlw
	lFA+ihAxIGuVIZPaKW0RHuTG3DnEATbHrX2lhSr58C3pnpr+JQDD7Bjr
X-Gm-Gg: AZFdTZdl9cqxpHx64TcrYY37ljk7mnDAauubPd3pPqPJiqHs38OK5BRb4RzIXfFdIrE
	4XSAPjWs9IK300df+fiH0ofbT5SczALEohdf9jd+57lX7UiC6oyBQUbcD2O5e1tYDILzoIFsr87
	nPQ6/gNjfYcEDUAJGxTNlk/njU8WcZluEZC6JaKcTUc8711/KVjz95ile0ixS8P83Qt2/1999ax
	TmJj/dRQTI8V72rK6y35KseiwLQzMHUcBKQO92/PpHfLJnYe2QV0ZUdpuCpibz7oPZmO060HbtQ
	gVedTk1LP239L+YP3M5Szo6tVK8GniBqv1KbRjWrNzN5cG9bHj2/NJgcG9Urr88c+rttxAPVZH2
	NXJczEimxzXlw/sAtR5YwZwZ6BF4gqNu5c4A9JoNMQtesiq018w1tsOjrqJOibWkTQr9kB3ktTN
	KFt3PIA7QZwOliUuhNRFaFFPGIdItnMYfC4hEGb+9N275RbDlXR2T5A5CpRM6MSul4qlM7XNzE2
	MHjh8Sn0REfr5dhD2+Is1IoY/rf2EBZPrELSujnUbko7ZBcT4QYMPFKCSoINmiFGXXfixtExuNq
	qq34LnJfEAWoKz7IzPg+pGTplqlRwEFWDTR8KokJMBrz7YLJLZNAXYNwrjkdgE1g2u2IoikoYQa
	nJRHTly9X34Jqe9EQrJ+QNcR7ET6GmsgKXMRecbi8Ds0CY9M=
X-Received: by 2002:a05:7022:e80e:b0:1a0:b8f5:872d with SMTP id a92af1059eb24-1b5fe75fd7emr1866345c88.4.1796812883436;
        Wed, 09 Dec 2026 02:41:23 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:423a:731:7698:85bf])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe6b4e7bsm6933158c88.15.2026.12.09.02.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 02:41:23 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Vinod Koul <vkoul@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Alastair D'Silva <alastair@d-silva.org>,
	devicetree@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-kernel@vger.kernel.org
Subject: [PATCH v3 3/3] phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733
Date: Wed,  9 Dec 2026 07:40:25 -0300
Message-ID: <20261209104025.84201-4-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261209104025.84201-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_024124_845302_C8D429EC 
X-CRM114-Status: GOOD (  15.92  )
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

On the A733 the PHY0 control registers (ISCR, PHYCTL and OTGCTL) sit
behind the OTG bus gate. On the D1 and the A523 the MUSB controller
holds that gate, but a host-only USB0 port has no MUSB, so nothing
would open it.

Take the required "bus" clock as PHY0's extra clock for the A733. Init
enables it before the first PHY0 register access, and exit disables it
once phy_exit() has finished its own register writes. That doesn't
cover other code that touches PHY0 after phy_exit(), such as the detect
work, which is a separate issue. PHY1 never uses phy_ctrl and doesn't
take the clock. The other SoCs are not changed.

Signed-off-by: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
---
 drivers/phy/allwinner/phy-sun4i-usb.c | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/drivers/phy/allwinner/phy-sun4i-usb.c b/drivers/phy/allwinner/phy-sun4i-usb.c
index c918085a9281..cc3c9732e36d 100644
--- a/drivers/phy/allwinner/phy-sun4i-usb.c
+++ b/drivers/phy/allwinner/phy-sun4i-usb.c
@@ -106,6 +106,7 @@ struct sun4i_usb_phy_cfg {
 	bool needs_phy2_siddq;
 	bool siddq_in_base;
 	bool siddq_before_reset;
+	bool needs_otg_bus_clk;
 	bool poll_vbusen;
 	int missing_phys;
 };
@@ -843,6 +844,15 @@ static int sun4i_usb_phy_probe(struct platform_device *pdev)
 				dev_err(dev, "failed to get clock %s\n", name);
 				return PTR_ERR(phy->clk2);
 			}
+		} else if (i == 0 && data->cfg->needs_otg_bus_clk) {
+			/*
+			 * The PHY0 control registers are behind the OTG bus
+			 * gate: hold it as PHY0's extra clock, from init to exit.
+			 */
+			phy->clk2 = devm_clk_get(dev, "bus");
+			if (IS_ERR(phy->clk2))
+				return dev_err_probe(dev, PTR_ERR(phy->clk2),
+						     "failed to get clock bus\n");
 		} else {
 			snprintf(name, sizeof(name), "pmu%d_clk", i);
 			phy->clk2 = devm_clk_get_optional(dev, name);
@@ -1035,6 +1045,7 @@ static const struct sun4i_usb_phy_cfg sun60i_a733_cfg = {
 	.phy0_dual_route = true,
 	.siddq_in_base = true,
 	.siddq_before_reset = true,
+	.needs_otg_bus_clk = true,
 };
 
 static const struct of_device_id sun4i_usb_phy_of_match[] = {
-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
