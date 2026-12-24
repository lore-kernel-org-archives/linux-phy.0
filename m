Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8C95606A327
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 09:25:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Osv9o8mK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qJnWSuIn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=2+cD4fcKtbyXmRrIZLS49ClTvlEwy+5OLOY6ZlL2wwk=; b=Osv9o8mK/2veiyJOnlraRghZ/l
	WrvRgWLWPNejktltRI6Wws1iSdkA2nYxyAmLQxy9GA+LTaHbAibtcQ7J4dmVRGI2DKHDEgdoWDLFE
	sywjsW0NZ4OQ+mPikRTIins1pVOl1wyW52wBxpW3gm7/eEl4g0LuRFURAJe2Hcsqfd4L9q5kIIJ0y
	4vVQd46nUclyPK58WVU0+kP0KaSt4EqTlms/Yu0H0+rT3c/iZukCKaZHZaILtNLM/TdNf4prxgmW0
	g1RnZYZHaCLzvQw+vVH5hqFDgn0dYWlivTYHGv2gJcoQWpzIv96fbLx6U48aAj9YZ6cR/MInPLxAH
	JeeViTIw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf58-0000000ElAw-1r0Q;
	Thu, 24 Dec 2026 09:25:54 +0000
Received: from mail-pj1-x1035.google.com ([2607:f8b0:4864:20::1035])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf55-0000000El7f-2GTV
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 09:25:52 +0000
Received: by mail-pj1-x1035.google.com with SMTP id 98e67ed59e1d1-3bc1dff4e12so14516a91.0
        for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 01:25:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104351; x=1798709151; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8HH6Px94wzJ4nzqefvUzBEcjoXQS9HRyXZSDwLfzyzA=;
        b=qJnWSuInjriF0tz3yp9VVNZNU3hRTSa5NhlTeVuwZFHPFs8LYDtkWuLD/v6RDraBZc
         l5fJmR4nU6FeQeQrhY97YmBzHsGUA1MldRKKpr7k1x4WeLA2viv11ZSZDckLzR+usq5f
         ac6JWcKoFTPfqD2JvQ+s+cT4xrP13KNB1FzGcwudI712luHPSv3g2hyRrdbs3E10mS6v
         Y7KeQg+Ad6wkqgJ3IJ+AUA2LEVRF/9TGK1QF0ybT6l8bkWCsPOU0IfS1NGjk8KsfiU8s
         Rss/JS4DR8EGkv/CSeJTKHqP8j7li643UGDlH4e602wg0OWkRy4zDnmFcCph36tMU4KB
         gCHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104351; x=1798709151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8HH6Px94wzJ4nzqefvUzBEcjoXQS9HRyXZSDwLfzyzA=;
        b=lJvwaGX3NJxEc3stKIVZs2/9fr3F0GGlHYO22sOGG5vfb801XVnlgu0tTP7lF2070E
         vpl/MkoAx3uiey0g5mEpNAAoIyE7udHo3ZAW+iJGeHcjEjKbL7huKIo7hnQhAuhr0Yst
         3E6lEiQpeSunaGxMktk4FL3WHANtY2zXEx0lXFFgk5Zacm412feS64sajl70TUKnhJ3X
         LvPZWQGwaW0JnZaz3xX9pZrtnwpl0uS4uC7FYAKjO/Jny1CN1nNaqrguEvg5BY7j0aD+
         y0HfpntjXTKzN75ynv7M0BYHuyo5ezBFsb8L0zWSbuLNglkL4C8EoPLqQ1Lt7qES5jXx
         KvSw==
X-Forwarded-Encrypted: i=1; AL+hErEvINuLogdB8Ky5+ys1cK6i2T2QlpN5ubr+JnWBGDnpa6V2ZyVToR68JuJbMQw47JZ8E19Pr8IXd+k=@lists.infradead.org
X-Gm-Message-State: AB4q+uFjjL2zoPDnzTtktXIDJrv6vxr97gDkkApLilO7WMFymhwyaVPz
	wCsfdihBQ3sZDhaHirQWLPo7zldlPQhY43EdLnCK70Af5HwdCOwOk5ND
X-Gm-Gg: AZFdTZcUxmzPYSt1H+/6yjYeT1jpL50W4WOvYyUtFR1UNpYfud1Yz5qts+JQ4wDJPhG
	Wmqy0k9+/5uQrfzfvbGXUK/OAD7ZOnys9MJaNuOEey4x/1zRx7x5cfTpA9NEZGjTFrMtM/vV9/A
	t0BV3MdJd48j60pcbL+LMXwDgHUqo1yLpsLRzXyf/H3+5APKZjtWRsPqt5sYYYFp6fmFSXuL552
	Ueyti5V2G8/p06zrAQDib2IBOYgE5gxHZIFK5d5YiqSUnZaXEkmiNQ95Ozelhr+nxZGLMWznpkQ
	UCAB+oI4UjuHLOVWTLqvbnwsGlR4RPxzPWiZQtwHflq233gaSI+Qvybdik50YXZJhZdpbMrdKOo
	BFPAQEn09rEiQoPTPY27y7xtH6c4n5o3YkspyFDLAeEhWcOagJM987j3uU3jOJdCz5pfwfRSnnT
	oAoiGIqyQ6+TRN1wXM/VhR0RxFNJwuYpS4BkQUDfTeMlT/dF7mHuJwGg99OlrdKvAKsNgtaMpPW
	ynXn1C8R4GPyqzEXnldo023kwIV13JPOLmH8cstPCskYgo9PPI4GDFM9u7Sslk1oIk7Sh9NsmWH
	LkCuQu6HSDJDbSJHjEm4B5tEKe8DAJiCpslR3zhrwAYCxTwUdzfujjeyqPQoCuhc5fysfCJRlYK
	rDiEl45jcXKCqMqD+otFAORBPkVX8YJCaiEo1Rgeio0QQREBXuqH80ycNxI1YCVI=
X-Received: by 2002:a17:90b:5844:b0:3bc:33f:648a with SMTP id 98e67ed59e1d1-3bc033f6891mr3733392a91.1.1798104350180;
        Thu, 24 Dec 2026 01:25:50 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:49 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:06 +0800
Subject: [PATCH v10 01/10] dt-bindings: phy: Add PHY_DIRECTION_TX/RX
 definitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-dcphy-rx-v1-v10-1-cbec238464e8@gmail.com>
References: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
In-Reply-To: <20261224-dcphy-rx-v1-v10-0-cbec238464e8@gmail.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Heiko Stuebner <heiko@sntech.de>, 
 Guochun Huang <hero.huang@rock-chips.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Michael Riesch <michael.riesch@collabora.com>, 
 Sebastian Reichel <sebastian.reichel@collabora.com>, 
 Bryan O'Donoghue <bryan.odonoghue@linaro.org>, 
 Quentin Schulz <quentin.schulz@cherry.de>, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Jason Yang <jason98166@gmail.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=1350;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=V9Jl4j/8wH/cPL16mM4lDIZcf3D7roBRf/wZlCPTwMk=;
 b=0JIS1q9VYh0jtCxRpzeMREU4pY6s1pA1OdpUWSA95D9ogmVlgfMTXOKg4FgESMCrb9Fg9o4PA
 kgDyDx8SU3tDHpYb7RTaKbOkpZ+pllfQ+on0kaMcYCka3bISAaYozhY
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012551_588923_1E587181 
X-CRM114-Status: UNSURE (   9.75  )
X-CRM114-Notice: Please train this message.
X-Spam-Score: 1.5 (+)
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

A MIPI D-PHY or C-PHY can be a transmitter or a receiver. Some PHY
blocks have one of each and can use them at the same time, so one PHY
node offers two PHYs. The existing cell, PHY_TYPE_DPHY or
PHY_TYPE_CPHY, selects the mode of the whole block, not one of the two
PHYs.

Add PHY_DIRECTION_TX and PHY_DIRECTION_RX for a cell that selects the
transmitter or the receiver. The first user is the Rockchip RK3588 MIPI
DC-PHY, where the transmitter serves a DSI host and the receiver a CSI-2
host.

Suggested-by: Michael Riesch <michael.riesch@collabora.com>
Link: https://lore.kernel.org/r/7425ac83-f6d8-4443-a26e-a47f9306aa24@collabora.com
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
---
 include/dt-bindings/phy/phy.h | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/include/dt-bindings/phy/phy.h b/include/dt-bindings/phy/phy.h
index 979b5dfd8353..9ead74d9a172 100644
--- a/include/dt-bindings/phy/phy.h
+++ b/include/dt-bindings/phy/phy.h
@@ -29,4 +29,7 @@
 #define PHY_POL_INVERT		1
 #define PHY_POL_AUTO		2
 
+#define PHY_DIRECTION_TX	0
+#define PHY_DIRECTION_RX	1
+
 #endif /* _DT_BINDINGS_PHY */

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
