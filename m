Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37B03606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 11:27:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b72ZMp3k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MvR4aKXT
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6WSO9zwdy4DO23TG7ocinEeIwwBOcnxPM5MXgJGrx8o=; b=b72ZMp3kkGyAwIwgbBdiJ9hqiB
	vzSeZ6KiG9jji5/r608LwmdWn0/CeagOS7URaU4s6KjvQGSDGIBGZIuYCYGmKdcCMQATRHuePsFe/
	3lJ5b0d8QKO9wKJY991zEYj9lbMAs/+TAYBr0tB6U/YahSkcshdF9Xy49qEAFFrnsC2ARxXUmn+Qv
	P584q4L/nQCnGDE+GZQcK9dKBUuUFSQ3yZ9AANi8SMHcoB+XAZQIdpWo4Z5D3wze9Li9UKdZr07wN
	SBFydd1PxHfgL4oKGWIApUJPkzwuZ/UXmHZerMTTUC3glTiyFk1zD4qz3rKej1ir++eLNGrLU9pGn
	hXeSgjDQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcIj-0000000ElNK-0KhB;
	Thu, 10 Dec 2026 11:27:05 +0000
Received: from mail-dy1-x132f.google.com ([2607:f8b0:4864:20::132f])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbcIL-0000000EkQj-0iwj
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 11:26:51 +0000
Received: by mail-dy1-x132f.google.com with SMTP id 5a478bee46e88-38699cf08dfso679696eec.1
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 03:26:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796902000; x=1797506800; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=MvR4aKXTgqcymsyLXSvizAvJ60vbmuzuRqTuCtix6L2s7D1iAPUsU2GE0zobGOgZSl
         CXfH6DYtOxHtEWySMTkVhRvcJRsLnuQ8oIyCZEn6LNCCyVyWE5qMNDcfGERGiceQJo04
         OFH63dlyFSFQJ6Oun+GjCBHHNlfHsC4ypnE/jGnZPTgHhujm/f7V3bZDwrRmXP/1ezAt
         EETFw38CDWFMNwX1swbBvoZN16BKCxFemwgaPdY52Q00LdKSRXUhtypZMN3y3cjHThxl
         el+8GeDyz3OUdc+I+9kBsZbWtt7/6xTa/FONR6OBcijkrSvOtYeAtOIaxbI8kBr0+jBV
         WyWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796902000; x=1797506800;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=FWzlAxzd5D+W111d/wYcCm4i1lSQ3liPdmNc1+qeN7E=;
        b=ZnE8HnkZqzvFOSyjW5MCw1X3/iZOU5VA87M9jNVOVKdhf7pTYRLvhYqsCvrl1Ca+zK
         TMVYrORA8sN4a9n25XZZtEMHB7DGshwkhtovxSyeiuCFX8cr4VQ9V30S2II54OrASf+W
         BfGA8cZpHAK9wFPZW8fckmvEHJbv+82ybQ46y9Su/FMzVYAFm/E+R+CqvTTm547dbReA
         zxxjPVTNngFSmgOCPdvtc8Oqvz9JOBB1BJZco+7xpQ87LbsDzzWh1Gkt5nCUDDZNu9DJ
         +5eUilYcmZdmy8EqIQ6D4jTfJ9mDoF8ij1Xce9RWYLi9ama62TwDHRPoyxrba+zHRQ8V
         E9GQ==
X-Forwarded-Encrypted: i=1; AL+hErHhF+rq3lAW9u2M2s53yir3OnNNxNYrrbFmZ8UdejDriSH0DojlgXXrXWzgvf7/o2wa/9nyv93IP4k=@lists.infradead.org
X-Gm-Message-State: AB4q+uFyLE+IjY3rUpH8iW2de6b77NfNVdAGtKjEbCuH+BDZpWxtB7SS
	0W7Cz7vwM9a8o5MAzEy56nBa4YSkgNUVwv7mhfxC0KApFcN7RiopeJfxCa2MjzZG
X-Gm-Gg: AZFdTZcQwxQeAU+nNg0Z6hbWXSlLfeOP0i9NYaO2kaYALP/1Yx7ezhBPkPmu0JSXmTA
	Q6vDfvTccMAljY0ARV8Icqh9tXrk6/xOf4m2mcavbwuC1sEnWRvQ6Fht2RN61rd9yiQt47eh2gz
	VOgSNmQnbp1AYdcLOT/1YcNXiEzoDJwZMBVH2JSzHITt0QyU6OutEcDEB5TuQaRUpCnOx9fjDvn
	B6uf9NFuH/hjIa5UduDTqTEbe3w62DxumLIGDr5ltbEz85yOh9rfu6WbLrjduv2KVT7xGHVGQZk
	reed++O9a++lT2IS4abfrjIxtWPdLEhBZZAiARemNmu0bW1vApgUvAP/PqG25QCPyUnAAvNmvgR
	9jKXu7Fg6uhnTYPvMVnrxO2BOFLUYk9wdwd61BJ06StOPXWKs3gAXPK+c5ZG7XsmjuXEYa/v6Rw
	QnvqjGIl4hXbnygcWVxLiuReOmujKWom3Kr+QNOHrmqWESHEt0APVYnym1+MG1l6VhM4ScZezEd
	0lwr1gpUEt5nas3rYg+UwOwbcAc1NSjiIocAQJy/p+4kR3b8OuWCTLEwiC6Xr25DNeASg555fl5
	vKJ/8/EIOqCOhj10iEU2uflsVr+VUG7OzLc5WMW/4RMAFQnUYDWlM+1WweeMeAlSMiqXVo0z/cT
	3hil0HAdCDMdv2fA7Hl7Td1MWyU600926pUtNyqYs6c9N4okSFHLJ4wPMrUc3kZYCtAHk4g==
X-Received: by 2002:a05:7301:5510:b0:386:d0f0:5f75 with SMTP id 5a478bee46e88-389bc362599mr4911165eec.6.1796901999933;
        Thu, 10 Dec 2026 03:26:39 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:61d0:b481:740e:d1ea])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389be5382fcsm16600683eec.0.2026.12.10.03.26.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 03:26:39 -0800 (PST)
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
Subject: [PATCH v4 3/3] phy: sun4i-usb: hold the OTG bus clock for PHY0 on A733
Date: Thu, 10 Dec 2026 08:25:57 -0300
Message-ID: <20261210112557.36960-4-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
References: <20261210112557.36960-1-vinicius.eduardo.pedrosa@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_032641_235753_98294760 
X-CRM114-Status: GOOD (  15.84  )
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
