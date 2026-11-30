Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63F7D606A33D
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 11:04:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=co+Iy+e6;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uN+WyvWI
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/IvoeVDETa2bFWuWu1UbXJ9KP0f2aUlLtyDDvqNnO7A=; b=co+Iy+e6E4q8UX7kTV9XfylAfG
	lnx6d9EcbN4nq0q9V8OUICwgT9IwZ0HtlI9eni5FP1OUw2vUlIdnp/xrnnsoYTUQ4a8wtk8RyMM30
	ZT9KFQYGEycRqiJQ2G+7/tRBEp7TBP1Oe6N0cJsJzjF7+JK9oMUYKZNAfuXoZWAIz4D+38rxfKUj6
	cg+Mzb2+n2TdHssxWwOMxbTl0bJLfWQFsZMm1GPW+BJslFIr5KjL9PYraDSX/kc/+3wp5vxPxS02g
	RzcHrKMrur76DdARcTEiR88Sjg5z/b1bKsTtOXhsiZO6kvolDHp4l0o/ai4Y8cxFl4x0jRAWitRS+
	7U7vMSkw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzBF-00000004GH0-0bfT;
	Mon, 30 Nov 2026 11:04:21 +0000
Received: from mail-vk1-xa32.google.com ([2607:f8b0:4864:20::a32])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzBB-00000004GCs-0Lly
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 11:04:19 +0000
Received: by mail-vk1-xa32.google.com with SMTP id 71dfb90a1353d-5ee27c9eec0so3267272e0c.2
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 03:04:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036655; x=1796641455; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AW6+OoT63HwPI6x9kmcPvSCijudaoUAMs/oNuA63vxY=;
        b=uN+WyvWIusxyMkM8Tlwc/0cRwSf34Ysi9U3zwIZrtulrHNxTFuVbk8utAEKQZYqb3j
         2QfyUTAxeF2/0SFP3i1n6riLQuNbH71tOQrYnHJP8zin0QcpR6mhtYauVQi/t5jpdkzL
         5y05bzeMxnLxorNE2lo/aWQyHFeOrVv7EwlOd5X5mykjHXkQnKO/uBvmVnJfgV68qqC5
         2vkIbPa2nPexvLhqIsfiAJzrTv9UoZbEuj/UvwKA+S+JU1sRGHxN5FpuUHVcyNaGbsSb
         0pHU7jcBTxiestSVwBYNLYF9sU7xhihP7a2q6BpL1BpreoNDhm/GX3//M9HPAJHxdUFR
         9JNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036655; x=1796641455;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AW6+OoT63HwPI6x9kmcPvSCijudaoUAMs/oNuA63vxY=;
        b=vtFAJqjPOI4lLeAlakSQftrcHqcz3Nia90v1HFFmcCW3gtOTxKt/uRhk5B/3HdF1zc
         IZjy1k2dL+EeM8VIZ2Vgn50Lf7mJLOfqqx+b38Udw2FlrDEz2fg1P5WNgIp+ganrWuAU
         UorjjaexHpMGAGlYEoWgqaTvCC4sAYl9BFlVguHHWztnniB5ILdl43c2Md/qIXsHX4b4
         CXXoSg2WVP855EDc32xro3bAmCCTFGYtrtuZQbR+L8CA9pjXG34k6ldbinSopNNPK7df
         IqJnZH0IkA+Q5KohjxMYLbSXCt8cRbjH2yu6mpw4TUCE1PMKJACMBTe3/dnoK697Xz54
         fRug==
X-Forwarded-Encrypted: i=1; AL+hErEbLGs/nPUJbmoavvIug6vfBHS2iMARKT9Bve01X7ZCaSsBE5o3Q757YAEg+2oRU9hq4/G12EhP2Ls=@lists.infradead.org
X-Gm-Message-State: APuU4Z+BYg1nkKNaQXO6P7QmEMsM/3zcpQ7B3tfaU48NtHHZ+0IFcg2V
	QM01LKojsehm/3KWVg7iawnwDzY0xYKXu2hu8eSPSwtggG2lhjNmm2Ni
X-Gm-Gg: AZFdTZf5g+0XXTLsTznjp2PU20brWi+uj5LFLMQXiI/19j5joTRbToz5K9L6SQG4x2C
	2zzHU0B7ftFHIGeVElmRqAdNGDtIMOTB2pt4ZXBTYrOQPUqiEDIQaNmrEA6sDBSLBuG/Pnskpxw
	j95rVfDUtoxiiurqJ6kd/7GOkI4xkppAkzpaOcoqsBH8OFjjVNp5r+qrpzxnQb8KW+Qsc9b3uF9
	j0OT5U7L8S+N0tuRBR8ifu7dPx3r/YihUAFThVT0aMe7iiqD0jatzQBDqfvrRoouhwE/FIHshpB
	YosOR4duY3Ds4K/V7UVc45qb8rb3eyK4oVqzdApI3EI77rXhGnZ45F0x9M+0LlzXI/pEOQlubJR
	BdcbL/HtQp8hqQVA9WRAvstCudOviqimop5qtivEAUJ5NwdjGAyE0EMlI8ZREAapTGm7Gf9yFZm
	Pwsfp/wWWdfF1EdFJgIPXSRHEZdgsmgcllCJ7ffpwawJN5Hq1QoKZiyQythyntLYZdJPw8H52xb
	bHdmP9LMz4Mh4PR1ixLD/rpEWje5mWggkA4PlrDAjh/Lo2qHS4Mo/6h4AgyLEq19fC13QeiWr9z
	6PyKSserzml8OxOzc7LRy94UkC9AeEv1BrGSbvk6P027nW/Hy/wKoais
X-Received: by 2002:a05:6122:3116:b0:5ec:4a13:8aae with SMTP id 71dfb90a1353d-5ee8af3116bmr19855133e0c.17.1796036655386;
        Mon, 30 Nov 2026 03:04:15 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:15 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:43 -0300
Subject: [PATCH net-next 1/5] phy: ti: gmii-sel: Add 10GBASE-R mode for
 J784S4
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-1-d2a3ca4f284f@toradex.com>
References: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
In-Reply-To: <20261130-v1-aquila-am69-add-xfi-support-v1-0-d2a3ca4f284f@toradex.com>
To: Vinod Koul <vkoul@kernel.org>, Roger Quadros <rogerq@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Russell King <linux@armlinux.org.uk>, Chintan Vankar <c-vankar@ti.com>, 
 Siddharth Vadapalli <s-vadapalli@ti.com>, 
 Nora Schiffer <nora.schiffer@ew.tq-group.com>
Cc: Matheus Barbosa <matheus.barbosa@toradex.com>, 
 linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org, 
 netdev@vger.kernel.org, Leonardo Costa <leonardo.costa@toradex.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=1425;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=j5fYEHLKrzQEeV3VUCyBVJ6qLBfNiJVYprGvPrZXULE=;
 b=Zvn7TT6TT3HSvriNV96mhoZTdBzMrZdKNpIW1Xc/hEY0UQnxhMfNxI0Dx6IAo/OlKZisVaQ5P
 4+lQ9H19MTCCE8NNHOUkRKPWuSsWHYQfTqprQkb9LDz2oshKNnNV+HX
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_030418_568920_07ECC489 
X-CRM114-Status: GOOD (  11.71  )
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,
	DKIM_ADSP_CUSTOM_MED,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Leonardo Costa <leonardo.costa@toradex.com>

The CPSW9G on J784S4 supports 10GBASE-R (XFI), which the TRM encodes in
CTRLMMR_ENETn_CTRL.PORT_MODE_SEL with the same value as USXGMII (0x5,
"USXGMII/XFI"). Accept 10GBASE-R with the same encoding as USXGMII and
enable it for J784S4.

Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---
 drivers/phy/ti/phy-gmii-sel.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/phy/ti/phy-gmii-sel.c b/drivers/phy/ti/phy-gmii-sel.c
index 3649dc75c2889..e3a167e45b7c1 100644
--- a/drivers/phy/ti/phy-gmii-sel.c
+++ b/drivers/phy/ti/phy-gmii-sel.c
@@ -118,7 +118,8 @@ static int phy_gmii_sel_mode(struct phy *phy, enum phy_mode mode, int submode)
 		break;
 
 	case PHY_INTERFACE_MODE_USXGMII:
-		if (!(soc_data->extra_modes & BIT(PHY_INTERFACE_MODE_USXGMII)))
+	case PHY_INTERFACE_MODE_10GBASER:
+		if (!(soc_data->extra_modes & BIT(submode)))
 			goto unsupported;
 		else
 			gmii_sel_mode = J72XX_GMII_SEL_MODE_USXGMII;
@@ -290,7 +291,7 @@ struct phy_gmii_sel_soc_data phy_gmii_sel_cpsw9g_soc_j784s4 = {
 		    BIT(PHY_GMII_SEL_FIXED_TX_DELAY),
 	.regfields = phy_gmii_sel_fields_am654,
 	.extra_modes = BIT(PHY_INTERFACE_MODE_QSGMII) | BIT(PHY_INTERFACE_MODE_SGMII) |
-		       BIT(PHY_INTERFACE_MODE_USXGMII),
+		       BIT(PHY_INTERFACE_MODE_USXGMII) | BIT(PHY_INTERFACE_MODE_10GBASER),
 	.num_ports = 8,
 	.num_qsgmii_main_ports = 2,
 };

-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
