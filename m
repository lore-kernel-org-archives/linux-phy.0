Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE474606A322
	for <linux-phy@archiver.kernel.org>; Fri,  4 Dec 2026 03:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Kq4NLBGE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sEvGjPol
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OtjJFK09J7kLl7SCmO/D1bH5/8tvOtJPhkrUfr37Jdo=; b=Kq4NLBGER96NuzLvTnd6CTda2L
	OSqkv0yGfoeohyFtiqac+c//P2BoypV1xshnX5IuHclQQ4U/CCSB+yGH2V7yfuyeadY0sENR7gGGt
	N6hKoSKomGTzlmAiSZLVUzjJio/+T+XHdSJjTfGJROP/fYxfy3C2WRNX1FWaqJl2waliNh6Cv8/TO
	1bhuA+W+hfCKAfTKYTLJCzySUlfuI0cobx17jy9bcMimqOJoP33bdKxnBxm3ma8NbPcB8HGGWbjd0
	tbNZdsXGsOTI/L6AmbcG3eyjSOpU33hS2ckeIBAeP6PMrtMO9dXCOmE//4pyvA19+6d2OF1QuDI0W
	XhnUYWZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJq4-0000000GUuH-2lu7;
	Fri, 04 Dec 2026 03:20:01 +0000
Received: from mail-pg1-x52a.google.com ([2607:f8b0:4864:20::52a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZJpH-0000000GUOJ-2Weg
	for linux-phy@lists.infradead.org;
	Fri, 04 Dec 2026 03:19:31 +0000
Received: by mail-pg1-x52a.google.com with SMTP id 41be03b00d2f7-cdec1c95fa2so60024a12.3
        for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 19:19:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796354351; x=1796959151; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GdqQ/1stdbLe7LW/q2pTltSdWQOOet/MTXZ5U6MTyic=;
        b=sEvGjPoll7Nkbs85iTazqS3j8ZYCAZreKV/l49zmdJQgBkN/fBAZN8yGC52ea0/yi0
         dBHoiIDSeSuzSZycULesdSAzajXP6K5iwC7x/UjQxdyfyxx/QV4FN1NGEbJXkFcCdR+J
         MxhVOU6KACd1zxRIJa5XoKq5MAZc9MzyadnvSo7DoUNcEqmFMnsuxU4hu2F4UDDBiNDX
         Qyok3d9+x8yJzQ/16/l56FlZTfvO8001vPhydD0iBTRQ/yGtvSOtektsjveZj/n5XgVd
         0ZgwHLb0kpYmdsovdrBn/x/5fYkbh/gM1gW8r6qVOEW1W/NYBg2u480NScwmSisKeLJX
         IhBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796354351; x=1796959151;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GdqQ/1stdbLe7LW/q2pTltSdWQOOet/MTXZ5U6MTyic=;
        b=IvcBZrg+lnwfZ32Cu2ieUY2+Ji3vwYhutqTsXTe4ppP7CACNlmDcvhGZLxiHbW5gRR
         X7Yqr5t0sjeWC2FH1VE4TdeIOB2YMzI0j7o/RdS/LBw3YioMt5xO/MDhsnOcyQ5HadUA
         ZBfQkrwKsUXq8sptPYZvCthtioVJ5Qhw7Ekm5Tx64RqnKCREjpvjeVWLZ6uA3NttRBs4
         elIXGbOoKvfWEgjJ1jgAnsFV5klM7s1aEDEP7g5yrrZh+z77iJgMe0KBdgSlnQ+yoE9p
         v4yTJmsvOvdhkXMENXM+PEeGRNNlDOdrhuLNaqaTGTn+eoIRatUDBTjnttMniaTE0ei+
         TuEw==
X-Forwarded-Encrypted: i=1; AL+hErEYkpKa68wKKyxiOkMqldpUm8UaVFIOUfv1aioCwFiF5C76SfhuIfAX6nohcULmAquxT4JPuBnNDB8=@lists.infradead.org
X-Gm-Message-State: APuU4Z+UMc975j4yYhLQSRif2sWY3rLCcs7jvtBPDP81KO7Zgfwa5Lz7
	TK4fpwws0O40gDSivyWlSJh5xvBh/7qtp+HAiVeAxjRzylqAGltxhdMQ7JyRCgBtFSw=
X-Gm-Gg: AZFdTZegL4kc/nmux5wVob95rIyR0GnS8ATPSdFGDUCmmZg4A3r9AdjteJdG/E6XOPg
	FUsJlKe9i0qX09rrljWojuN1MRCEXyzG45jmKjY4NW759tx68cpQmzgL2vCkj+WB6pAU6O2nFyv
	3DhS6MJ3aEXNK/kpqD+NkNUZ2U0wamxqKOApukmaaKtGuWs42gsLbJ+84ehgA9er2FkB60A1Hkv
	i31s4M3VTPPTRatfG8tL++wAAdoTzFyKpWMuuQkFVQqIOJbD1ysJocq6UPHtGTDxS3CtRpG6x4S
	wMeMcSO+j4yad+usLLqvI+YbQWWY0xUenXkO3OYKt0yqe35Rh0ziLoA1SvRAOmWjw0+wsZR+jnR
	7rfNYlLPVbRcv6+V4VRO6wJp0jQcn0phD9qPudIz3c7tWLV9NHzUDamuw9mwz9Zd7SCi5lgFU3f
	/OoUBHn1e2G5W4eW2OTIWJkMPvUtOWu8qu7kjy1kFVEYnFNVFdtj7glNpSnkEuDSR/+uQzru/Uk
	vUlNgQ54GJIwlXiuSEmgWzX1bI33qHIP3etIx8vb4+kzEt5llLmnRfB9e/YCrC4Zm+3PUFQqaYy
	3dwHE5a0fVrV6L5JmMgKO5es8a9fnB20BZYjxASoiID/PPqtl/xflyrjmJPGg7QjrDdxDByWDHR
	2a5plVSRXvz4D51bUnBge
X-Received: by 2002:a17:903:2a8b:b0:2e9:5c29:9955 with SMTP id d9443c01a7336-2f1ba157394mr9708265ad.4.1796354350051;
        Thu, 03 Dec 2026 19:19:10 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791a308sm3316285ad.28.2026.12.03.19.19.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 19:19:09 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Fri, 04 Dec 2026 11:18:52 +0800
Subject: [PATCH v9 02/10] dt-bindings: phy: rockchip,rk3588-mipi-dcphy:
 Select TX or RX, add phy-type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261204-dcphy-rx-v1-v9-2-fad1cfe7f536@gmail.com>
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
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796354337; l=3039;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=7rrdQlfrdWzd6vh0XG1BVzWjWRFX5AHNt9d46Qfby9k=;
 b=qJMxhU7xjrnEl8ERXl8bmKHYrSDLB2KwDlv+Ad8yh36E2EIv55g3s8nvzjAGwm16IkscriVz8
 0js47H6JzbfDuIJN66n8dgWZreM0bX7kYveiTjXtd2la8DqNe+4igXI
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_191928_159514_8A1416CF 
X-CRM114-Status: GOOD (  11.50  )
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

The Samsung MIPI D-/C-PHY block on RK3588 and RK3576 has a transmitter
for DSI and a receiver for CSI-2, and the DSI host and the CSI-2 host
can use the transmitter and the receiver at the same time. The single
cell of this binding selects the mode and refers to the transmitter, so
the receiver cannot be described.

Change the cell to select the transmitter or the receiver. The
transmitter and the receiver cannot operate in different modes [1], so
the optional phy-type property of the PHY node sets the mode for the
whole block, D-PHY by default:

	/* the MIPI DSI host, driving the transmitter */
	phys = <&mipidcphy0 PHY_DIRECTION_TX>;

	/* the MIPI CSI-2 host, driving the receiver */
	phys = <&mipidcphy0 PHY_DIRECTION_RX>;

For C-PHY the consumers stay the same and the PHY node gets:

	phy-type = <PHY_TYPE_CPHY>;

Existing DTs on a newer kernel: PHY_TYPE_DPHY and PHY_TYPE_CPHY remain
valid as deprecated values. They select the transmitter and imply
phy-type = <PHY_TYPE_DPHY> or <PHY_TYPE_CPHY> respectively, so nothing
changes for them.

New DTs on an older kernel: an ABI break. The older kernel ignores
phy-type and takes any cell value as the mode of the block. A DSI node
with PHY_DIRECTION_TX therefore gets no display, and a CSI-2 node with
PHY_DIRECTION_RX gets no camera.

[1] RK3588 TRM: section 22.1 (overview): "The TX and RX only support
    operate in the same PHY mode."

Suggested-by: Michael Riesch <michael.riesch@collabora.com>
Link: https://lore.kernel.org/r/94d47cab-10c6-4ec3-84a0-3bddc9d67f5f@collabora.com
Signed-off-by: Jason Yang <jason98166@gmail.com>
Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Michael Riesch <michael.riesch@collabora.com>
---
 .../bindings/phy/rockchip,rk3588-mipi-dcphy.yaml       | 18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml b/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml
index c8ff5ba22a86..1ea21ab203ba 100644
--- a/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml
+++ b/Documentation/devicetree/bindings/phy/rockchip,rk3588-mipi-dcphy.yaml
@@ -22,11 +22,23 @@ properties:
   "#phy-cells":
     const: 1
     description: |
-      Argument is mode to operate in. Supported modes are:
-        - PHY_TYPE_DPHY
-        - PHY_TYPE_CPHY
+      Argument defines whether receiver or transmitter PHY is used.
+        - PHY_DIRECTION_TX
+        - PHY_DIRECTION_RX
+
+      PHY_TYPE_DPHY and PHY_TYPE_CPHY are deprecated. They select the
+      transmitter and imply phy-type = <PHY_TYPE_DPHY> or <PHY_TYPE_CPHY>
+      respectively. Use PHY_DIRECTION_TX and phy-type instead.
+
       See include/dt-bindings/phy/phy.h for constants.
 
+  phy-type:
+    description: D-PHY (default) or C-PHY mode
+    enum:
+      - 10 # PHY_TYPE_DPHY
+      - 11 # PHY_TYPE_CPHY
+    default: 10
+
   clocks:
     maxItems: 2
 

-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
