Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14812606A334
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 03:19:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=U950u9Xl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uXiE1Amu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NTeFZAuCJ5g1WNA7Ib6q0KFKtcTWx1whBUv/JoQWMEA=; b=U950u9Xl7biZ3cec7OrrvrUM7V
	Px8nrvehSMdKoS41DUFhgu1eonj1h53F/TIj//vp7bvQwJRLKBERqz2XDISgWaI+Or5XgLpWlXngw
	w1i6HDqTfUG//mIfGb/AGviSNqsw7tanS7sGwT8srE025wwGS3RdzzwjD26ENe+xnkE9SryRjEBwl
	5Kr6Au1HseRwNb3711ra3poNVO1Aao+O+BECxn8EDVoJW71EbhZ/lHVQL3lURyuXYhprCYtvVjFXY
	SNFdfT0Jjvzv1dlEPgTsxYpNzy/r2C9dUUxgpYazCaGlN7dGol/leDhVquwXTsdMwA/BEpYyUz6FP
	30PULi+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpZ-0000000GUUW-39Cl;
	Fri, 04 Dec 2026 03:19:29 +0000
Received: from mail-pg1-x533.google.com ([2607:f8b0:4864:20::533])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpD-0000000GUMM-2Mds
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:10 +0000
Received: by mail-pg1-x533.google.com with SMTP id 41be03b00d2f7-ce1280d1c5eso13908a12.2
        for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 19:19:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354346; x=1796959146; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MOB3aNMg6zK5EGl8etrn5gy8OwqRUvQQTVeOILv9hbo=;
        b=uXiE1Amuv3ZUR0hUgKpO+TTcxK0vHe35YzlbGaThUUmVOiNvY+wvO/GxDDNiQhU8q3
         dmAzBL5+U5fY+QmcM+pJ1mJ9gbM4CcsR1PoNEogNvhhiCWqMUAjClZq8vw7xx4nE32cv
         cm2yFo0T9xhCoCsLrPRATsh4fw+d6fWhQYPNJ6Kp8NgZukhCZEfbQSZZSKuQUx/jFPuC
         nHiq+g56G2fpTsBu/mV0Eu4B0jd7PXp6bHX08ToBR1SXAAAQLODIjLIMc2wU87gpVApC
         paTbCpVpsyv4i1Jzt5KZMs1yXbrteSranv5AqwvBcnhLQ5p1SBQLBNfp4z+ProMZK94I
         EXjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354346; x=1796959146;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MOB3aNMg6zK5EGl8etrn5gy8OwqRUvQQTVeOILv9hbo=;
        b=NlLdMFmiyg2AtDsY36ijtCG1iTREdFw48NwK6XW3tjGIYK3A8LtFqZmKYP9Gtpj8Ea
         ACWPMMZCi9kXLfjaKayA0XzloN3hlC3v4l4c3Nlj9gVR22dQLc2JOxg1UqMaJZSrLzYy
         kDPY0qBMsYdBL1K74xc5wHNWKSuSbTFD/6L3yjGK7om9jqy9ZjaZtt1YGgKbGaxaSHQe
         yLMgtMhuzEwJWJAHL53F40B7pjMY23gB/wMNjFA3SVBGdLdeG/9Jf2OdCQnAL3CurDjp
         Rvh0RGAgj9fg6v4AhpQDvl6JM8zfznUjh5f44A94qvRB6AsJsxeCipJbzKqPExRl8jZr
         I4cA==
X-Forwarded-Encrypted: i=1; AL+hErHjbNw9rdJGNddaMiHWN5VM459NoJG+8TrAOlCLsRN4LGyLie/xvIF8KrEeJB7D9oBvVIjAYBLpAKM=@lists.infradead.org
X-Gm-Message-State: APuU4Z+A2yDgbISosy3Zr07lQJbDlyCNFQXIxixa5fUSg0YsgylGZ1Bs
	nMjFks/Na9rmGC3l/+d1Ze5bxpPBz6GMn1BbgApZ/A3GW1RymFtSD5SXFqSrxVoe8CI=
X-Gm-Gg: AZFdTZdQon4zvQS0D5GSzg0W6B3CSE7fl3NMc+Jb5AuRooq2gPlRMVUVCVw+iA6l8tb
	6R8an9td1qG9MhCGqM9RUb49nFDmaVuSC9FuzALfy9a7CP5rUQ1F2ByKKZ9LEe595uhTueivsOv
	vxe++hCPjRJPlZR1BapDI1eNMG1WxbZY0Z8sm6KN/dRUX4EtA0d/OfqG2P4wu//8x26wrB280NA
	JdbA9aLUcXuJAluTmWpoDvhdxXVZf+MZTT8Lzhm1oxHwmRv3LLj88sBfdt3m2KnLl+zmGm6Zq2T
	Mr2GL+gPGZZLZw+BrlxG+XN1U2Vbdzaorn0VOtivboNPEw/q6Dn3hj2y9wKGbyB50v+HRRSWtLG
	ZBL0Th4g2DYX1Yu6sDwTfrsg+ypFQtGU21McZ9+FdRqguYDODIhcVwZwR9kV7U61jAG0iaAjElf
	HRx+p+cRi8tkdHffGZ69lwZR/DlPQgYeDiNYzU0EKGmNC5CA86uCwZ6GSwE3WG2YUupFQABv9MR
	f0m7PU3wP6Jo40TmNO0Z+pAAPdX3LDTQAlrStyyv/wP6Vk4OhPMv2zEyyUNqwAoN71fGm2m2nG0
	v7ho26C1c14rCJsUh45VHhQr44/BG7njLw7fWEoSWvqvYAhHVVPvwTsAg8r9haPZaUriW9LyJbW
	1Jb2OOMgegCGapd6PUCVl
X-Received: by 2002:a17:902:e5c2:b0:2ef:eadc:5c98 with SMTP id d9443c01a7336-2f1b9d16373mr10236065ad.0.1796354346016;
        Thu, 03 Dec 2026 19:19:06 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:05 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:51 +0800
Subject: [PATCH v9 01/10] dt-bindings: phy: Add PHY_DIRECTION_TX/RX
 definitions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-dcphy-rx-v1-v9-1-fad1cfe7f536@gmail.com>
References: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
In-Reply-To: <20261204-dcphy-rx-v1-v9-0-fad1cfe7f536@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=1350;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=aNt6jFbb1EluDVRLQW8cmmY5lEvfVnKHFjZpwctNRG4=;
 b=p03oA5/Yq0AH63pOd9TSos5m2zo7F0ff3XYIPN6Hn5s48cHN/Ulb55a+kJMNjvNPMV11RMRIh
 wBWIHMQqTLEBwXMAonqLudcP4Dz6PpJX9cplf7gwYNUoBdbqrBp9aw0
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191907_666399_EBB19DB6 
X-CRM114-Status: GOOD (  10.19  )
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
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
