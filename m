Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C82C606A32C
	for <linux-phy@archiver.kernel.org>; Mon, 30 Nov 2026 11:04:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=zi6VOOD9;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k2BpLYg7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XiWFePCceGVVX80gWJYnyKKWoWm+Lv6RIUsYaF4vkp8=; b=zi6VOOD9aqI+tbBzAfxnXGfDCq
	k8uxlf+4+tovMr8J1f03fung7ot1EI6fSZL/QU8EF95uuGw4OXd81Ua054iNNZojj1PGNofMS3Fyb
	XF3HX1DyJ8kwCyKdQz5NU7gQlCn5F7oEcS6GZtlXuUciBxGmGUlMLDcd5P4313X0tRuwDkwWjcA8l
	Cqb6hcDhyABTquJw6sfFKRe5xJZQvwOrYJea8ZzOs6w3lVPdrr9tll4jVPlaqZeMJTi8F/d8W/ctS
	flPtdK68hDfJMHn0ltlSb/TcUhsCfFS5kTMa8lJXT8p86mvhGuUouoTqsruQYyQaP2HRpy6CX6aNl
	PfORUZmw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzBL-00000004GJa-0x9b;
	Mon, 30 Nov 2026 11:04:27 +0000
Received: from mail-ua1-x933.google.com ([2607:f8b0:4864:20::933])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xXzBG-00000004GHX-39IL
	for linux-phy@lists.infradead.org;
	Mon, 30 Nov 2026 11:04:25 +0000
Received: by mail-ua1-x933.google.com with SMTP id a1e0cc1a2514c-99e145569c6so2285219241.2
        for <linux-phy@lists.infradead.org>; Mon, 30 Nov 2026 03:04:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796036661; x=1796641461; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=f/EdAbcovZAHsCrqyuKiSb0YfxIwWB1KNkoUUhyXsPM=;
        b=k2BpLYg7L7uR48atY+sRQSB5+x+ner2I2QhEbolg1OE6sALW6FTlo6Ruj8BJXBgbAd
         /W/PYY07Qn09iM3kvvaMVKehiIZ+BiXqUyFi62yXYOgJ5Hcje/4Gt1E58DGHxDRUCooA
         0xffmUfKVkoMXdGcwY/FukTzCwuPsdCam0hpecyxGsoZW5Gfo+Od0tPruz+nc4tmlnXJ
         K4YfuFgFQAaiX2yOhLlpBpc6rZec/OKx4z2BmRnIu1v4GjKYY+2prOoUOry6fgDP4jHz
         fqkSeq9x7c6JyWNRVij2YQxEulVeDDBRwJSCO/bduRU4DwVG1Xyqg7JhrObmSxVFiWGz
         PxIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796036661; x=1796641461;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/EdAbcovZAHsCrqyuKiSb0YfxIwWB1KNkoUUhyXsPM=;
        b=YvxX+3+p2jzVGFkwF/nuXHKF+nDXQ0y7kzNSECcf6w96d7hlPgEdmKUsRkILRFvp6Q
         eTjpw2Cc/2vsE0OIqP9LTCgT9dSLPJjUx7GqlcoCFg5MLHzXk90fttB9efvahuOIJVTe
         ehoR8eyFLcuUNIKNvih53OnldkeCAedse9Z50C8GlWD4hRt8SWfrMT3CCGfOaUqzQNpJ
         pqrmUulyddqwLhajTxlbg6IrmvF0T19/jORdGZRW6W+2Dz5lGKIxvJh4AnjBAcKr0MRP
         lbsyIvt1k4ir4ADDXpvT7i9kW0ID77MVB9NMogzKIC4nfe5o/rUFKM15tIcyJ9jk/Hj7
         8LFg==
X-Forwarded-Encrypted: i=1; AL+hErETigBjYWE4q+ZLJTtuGr53Hg7/iCR7+K0kDe4BJ1YO4YtDNzydBJ8gdIg7AgdOVAblWP0fogB22PU=@lists.infradead.org
X-Gm-Message-State: APuU4Z8bQ5v87NxKskcdU2X7ET8dlmyWiFD+OQr94tSx8GeG3NFGK9vo
	Uz/uepoq90IIiJIlidNVX7QFo7Yr/87hdErVoSjGE/KVkVN+g4G6csWl
X-Gm-Gg: AZFdTZfzU7Y8VQlCu8g0e0eI1wFbIvs+8HO/Q9fCjy75DuUwjOYTjnH4aDghtR2ps6G
	SN7wfO6VUYJT6J7CfHHNV6vZgAvxGz99qmDMIL5VtcfnCgEktfeC6g9oc0XdEVHtZ9NsbORbiWI
	dvw68CYCAMaCbMOeRFijh+7yBNpZjxnIwAKbbEugQRm6+THNTekKKN95+w9Pqz+B1+vBa2DWhLb
	CXmFqA77Y8go3INGZWPAfB4mcMYPKFw6Q2wMmm4x478yaTkNmJB7KLRNZNrPECHkX7nEQVvW0+8
	K3V4nXlr4YZ3QrekhAE2YJSCI7rIklNdqdEmtFwnGawUv64A7DA2CJXNB/Npc4yvIg6dx/Fk/dw
	MD+G0u5E+5PQEdVjl7HBcCW/G8EUKw4tj0LRXUyRkGBygW9HxCR+FKvuMoJINF/JEAivJoQUiF5
	e5v0mUQsjeQ1R17FbXfCJcSiOWjKDWt6bvOSeP4q+b5cr7zuVCwchmzDOmlZg8hTK+YyMqtZHnX
	sh/SbXibYWwk1Vn01PzD45jZLwudwvOtBfzlKqn4IWceZSdejzW1qywXh6688D3FMtgn9eBIrW8
	DXdoRasX1MP8hLfkWkZ8SUkBY8LqCQMuSjM=
X-Received: by 2002:a05:6122:1d4a:b0:5bd:aba5:3830 with SMTP id 71dfb90a1353d-5ee8ad0f5dfmr19007610e0c.0.1796036661089;
        Mon, 30 Nov 2026 03:04:21 -0800 (PST)
Received: from [127.0.1.1] ([2804:1b3:a700:1033:3e5f:a53d:1122:b984])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-99e6e0686b1sm34636961241.10.2026.11.30.03.04.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:04:20 -0800 (PST)
From: Leonardo Costa <leoreis.costa@gmail.com>
Date: Mon, 30 Nov 2026 08:02:44 -0300
Subject: [PATCH net-next 2/5] net: ethernet: ti: am65-cpsw: advertise
 asymmetric pause support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261130-v1-aquila-am69-add-xfi-support-v1-2-d2a3ca4f284f@toradex.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796036644; l=2117;
 i=leonardo.costa@toradex.com; s=20261001; h=from:subject:message-id;
 bh=VKG32AqVvspbkFZxoE5OW/EkQ38f46ZwWbaUf4Sdwks=;
 b=ZASMJnNfnX5vctDpUS1Fce+OhhL9TQzgKCEYyJJLtA3zvy5btXWK9menj1Pq5Qgnx0vqBkU8c
 hPU0EKGcGkyBzolef7SifUVpf4HhjpEK8/xMk6ONCncWJgN5Ujm/0ss
X-Developer-Key: i=leonardo.costa@toradex.com; a=ed25519;
 pk=4xvoVLDt+NxIz9D8BJHhT0fD43Ig6XgSDw4jRN/gHzk=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261130_030424_001075_ACEDF37B 
X-CRM114-Status: GOOD (  15.51  )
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

From: Matheus Barbosa <matheus.barbosa@toradex.com>

The CPSW MAC enables RX and TX flow control independently, but only
MAC_SYM_PAUSE is declared. phylink allows pause-based rate matching only
when the MAC supports both symmetric and asymmetric pause, so a 10G
copper SFP+ module on a 10GBASE-R port does not link with a lower-speed
partner. Add MAC_ASYM_PAUSE for all CPSW ports.

Signed-off-by: Matheus Barbosa <matheus.barbosa@toradex.com>
Signed-off-by: Leonardo Costa <leonardo.costa@toradex.com>
---

This was tested with a 10G copper SFP+ module (SFP-10G-T) plugged into
the SFP+ cage on the Lotus Carrier Board (which connects to the J784S4
CPSW9G port 2, on SERDES2 lane 3). The module was connected to a 1G link
partner. With this patch left out of the series, no link comes up. With
the patch, a link comes up and communication works successfully.

I also tested the Ethernet port of a Verdin AM62 (CPSW3G port 1) after
the patch to check for regressions. Connecting it to a PC and testing
asymmetric flow control (RX off and TX on), the link comes up, and
throughput is the same as in symmetric mode. However, I could not
produce a situation where pause frames are sent or received (either in
the symmetric or asymmetric case).
---
 drivers/net/ethernet/ti/am65-cpsw-nuss.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/net/ethernet/ti/am65-cpsw-nuss.c b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
index 0ad6145822445..30e054dc57985 100644
--- a/drivers/net/ethernet/ti/am65-cpsw-nuss.c
+++ b/drivers/net/ethernet/ti/am65-cpsw-nuss.c
@@ -2809,7 +2809,8 @@ am65_cpsw_nuss_init_port_ndev(struct am65_cpsw_common *common, u32 port_idx)
 	/* Configuring Phylink */
 	port->slave.phylink_config.dev = &port->ndev->dev;
 	port->slave.phylink_config.type = PHYLINK_NETDEV;
-	port->slave.phylink_config.mac_capabilities = MAC_SYM_PAUSE | MAC_10 | MAC_100 |
+	port->slave.phylink_config.mac_capabilities = MAC_SYM_PAUSE | MAC_ASYM_PAUSE |
+						      MAC_10 | MAC_100 |
 						      MAC_1000FD | MAC_5000FD;
 	port->slave.phylink_config.mac_managed_pm = true; /* MAC does PM */
 

-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
