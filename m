Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4F3D606A32A
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 11:04:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=WTtiJlRc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FmffY5wZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=TP/Cm4zYKO1e5FMXg3/rr7j+YEszA1rilpeESSH+jJ4=; b=WTtiJlRcrxuZAwI1XUopkrSAzN
	z1e9wIZJKK99xMRMpJCkiqfPzgLZswrEKGG8qzjdZ6zTLNQJ5hvAE1WcJGOPIp368Yy0bvly6lPuZ
	aCXkMkNVz3vr+tT/r2eMUGoG7l3ZLF0Wfo1k+YF5GEugRs+L5XfkK0WK+cDj7LudMKtCcZJTIO/5l
	OSIOY9dtLDeeDTmcoob5QhpHYkCbfW7Wo20OkURzPPWzlyWjNr+qJTcO8dQ6v3gVEjc8RsMCIQlV6
	avCnqk/JfnIky8zMQAV93GYrK1tVRLdI94BuBJKHfHurQu8tYlzZAXKlxqK1/0FCtmZxkKS4sDv/T
	/oTefi4A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzBa-00000004GQh-1wr8;
	Mon, 30 Nov 2026 11:04:42 +0000
Received: from mail-vk1-xa2a.google.com ([2607:f8b0:4864:20::a2a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzBX-00000004GPA-24zW
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 11:04:41 +0000
Received: by mail-vk1-xa2a.google.com with SMTP id 71dfb90a1353d-5ee3e658c70so3276281e0c.0
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 03:04:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036678; x=1796641478; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B+g57B9+QG6D/l4+vxc7lfaHcaHjhUSvyQ9jkxBipgc=;
        b=FmffY5wZunGr4vENm3bRENC7vfwbVGi6KG/zpB2tKxfVF0M2NmsOmRWeYovtT24o9Q
         6oMYOnEj4PH45UhvGy1xUlGMxtAZm2uzGpc9+1QSGOLHGvaWovkLQthU0kPi3LOKLEuC
         MUp8AcsJG3Xp/x5S9aRDTP5+wrpD0/4dWrhrunkkUbD8u6/0rCLZmWw9F1+d2QrtIWx6
         y0OMhXtStbF4iLF4JUqfmuMLKt3p82hSu5H3G3V3YF6W3utSFZox80eLCIL6SdrAQinB
         eOp0EAdYmkvQBQVWOWI7amYyemgJwfbe45He6MBkLlAJSdbR0fH2pbkbWoWJV/QbLvil
         Q+Rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036678; x=1796641478;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B+g57B9+QG6D/l4+vxc7lfaHcaHjhUSvyQ9jkxBipgc=;
        b=lLRngqH+zOIso64By8MAmFWtAdMKsG4TCNc8FjuoUmWc548II05MXZj+x8Yyal28vC
         mHPLRrH0dxcWCSCnTRpWE76+YIS0zDJX9k4q1mu4mxldGj2gptk/ggxwtC4f5xIQ0Z95
         rU4H/QKmQlHShGCb+ZkzV3uWmQfsWYxo9Yk6Wmodb6raMxCKllbfcvg5/Z7cfr+ajCZE
         qHlGSkFcRsgjoDn5gaRrVzIj+j7WVHcEh8UG4/7Ux+FJh3UbrB+yUL3lMD6aNUvcMWdF
         zdkelIzByMQfNFzMx/bT+Xq4RhNOdy5eJs7Doh+iyzwlu51tNQS4dFAvbLwjjOvzFFK5
         iV3g==
X-Forwarded-Encrypted: i=1; AL+hErFEO4l9GidLLyurabxUU84wEJlhTT4vcifw8Rs11x8YyOTsVdVsVd0M8lpsWpZ384Qep4WAcQOYgKY=@lists.infradead.org
X-Gm-Message-State: APuU4Z/2kDv6ESa2xlKaz5FddK+2SY0yq+XgH4HpIycuGxmaQYk2J/LR
	7v64SXBvWEo+Azz4WZw8xEEZl2Ve2UKvPEzvsCsi6JLw8RE/o0fbsTYQ
X-Gm-Gg: AZFdTZfpUaNPpHfvTre5sAOCTcd6EtZPk593SE8BhQkGaV2V7BbcpC5DbZounr4o+8d
	VJ0K+5Vu4jXodfX1SehF77/GETD2UvuyA6w4Yy1vs5JI+xT3OvYaSzuAVmtW7i2XjzO1vUVQBB6
	OJkLcCqck4SL/xgLEX/d/IBHeIj2YxRXxjIhxPcDvweaNMjgBsJhVKOMTLVLYxzcVLbsYlHe7/1
	mH0P9eEha1d+Yl+4zs69D64g9J02l6KJpIUKq6og4rWxtnFqCf91XpS/sWieAdhdVAiZq9jJpA7
	jtlLWYvsIW8xa9ZqNoVwb7jnODi0nW3gNt7tjInrvCzliAOCb1TpgkCrbiJoU/SwBB5C8/BuRnY
	Gg2jHTtNU3QtZY0Y2UZ6gXVBEa5tZEZabGsGmgaky8WzZDnRiTIhnUoEynZiELsv+n7J6aVZ6dQ
	4k2l1/O5lzwiZoRbeXFC2TW7PSHHrTOdqllMT4Av5EowtUysZQjnfTOW48LWeudjmMp/i8D7Ibg
	xXCQ8NKHg4V5sComtDRMFhPL7riNQwVO3sdBLmE4hswuWNaIVaASm6bVxFbmbC5/GXsQAlrLp4j
	W0eDeuPPkRG6AmuQ+GS6YlA4A3SVxHrNtnE=
X-Received: by 2002:a05:6122:7ca:b0:5ea:fae8:e69e with SMTP id 71dfb90a1353d-5ee8aefbc08mr21024469e0c.11.1796036677913;
        Mon, 30 Nov 2026 03:04:37 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:37 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:47 -0300
Subject: [PATCH net-next 5/5] net: ethernet: ti: am65-cpsw: Enable
 10GBASE-R/XFI mode for J784S4 CPSW9G
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-5-d2a3ca4f284f@toradex.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=986;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=sfXiKMjJDPdO4rCnQ3Fzcb5U9yDy/J53gE5uaK4BNiw=;
 b=UDpkI6F2guUg5b1YZfE34qSnOfv14J69cgq82Nz08QbyJa9H/EhvdIVoSkiJ286/Ol/ylxlNE
 QLaDjsKey5EDRs5e9ErKUSHmaX/TRdPeI7QKqh25/VJJc6xeOMth3pw
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_030439_597205_32E5A51D 
X-CRM114-Status: GOOD (  10.41  )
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

The J784S4 9-port Gigabit Ethernet Switch (CPSW9G) supports 10GBASE-R
(XFI). Add 10GBASE-R to the extra modes of J784S4.

Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---
 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index c49e3db7f5852..6adf4c6a8ab72 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -3566,7 +3566,7 @@ static const struct am65_cpsw_pdata j784s4_cpswxg_pdata = {
 	.ale_dev_id = "am64-cpswxg",
 	.fdqring_mode = K3_RINGACC_RING_MODE_MESSAGE,
 	.extra_modes = BIT(PHY_INTERFACE_MODE_QSGMII) | BIT(PHY_INTERFACE_MODE_SGMII) |
-		       BIT(PHY_INTERFACE_MODE_USXGMII),
+		       BIT(PHY_INTERFACE_MODE_USXGMII) | BIT(PHY_INTERFACE_MODE_10GBASER),
 };
 
 static const struct of_device_id am65_cpsw_nuss_of_mtable[] = {

-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
