Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 015B3606A31A
	for <linux-phy@archiver.kernel.org>; Thu, 24 Dec 2026 09:26:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l6sQiAZk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=alPe/UB2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WLsea8/lJNNO9m0ZByLC6r13IyjiCkBfYe7WeApw06g=; b=l6sQiAZkVO7oqzw19m+CaJsXt+
	ycRGBFfnp51eOugJ65INuOLL7KGXkiNTN7E8XsETxf4NVW6KQU0IKir8geO5PR1OK5CQixMvCdebt
	4n0Eymy2ZUPj5GFaB1O9BJCFDoKIZaWePLFLYzqHzsbwlTegoyIGSYUcfq5pXboto39JoTlgVnQa+
	uNzE8J+qkohCy1y7KAae7Ji/j6hJI+z1JhQ7H3FWH9lGqbbhkP2UJyn0W90zD/ytgHl60jWNLY/Dm
	joY9dFWRgdGQ5mS01yN5dAaRgOOFqrXAEifepq9GLTudo9VoTnhnXCzsK+f16J1eV6niP/8g58mGw
	bprUkqmA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf5G-0000000ElIo-2h4t;
	Thu, 24 Dec 2026 09:26:02 +0000
Received: from mail-pj1-x102a.google.com ([2607:f8b0:4864:20::102a])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xgf58-0000000ElBC-3Pv9
	for linux-phy@lists.infradead.org;
	Thu, 24 Dec 2026 09:25:56 +0000
Received: by mail-pj1-x102a.google.com with SMTP id 98e67ed59e1d1-3b9c7878cc4so355864a91.1
        for <linux-phy@lists.infradead.org>; Thu, 24 Dec 2026 01:25:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798104354; x=1798709154; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wglKX7iRcKspTTbupDZiL3VY7i1F2C/R4NWqrZAyQtY=;
        b=alPe/UB2QKM4PGmBbbPDOxXQaQEDAvGPvVw7LCJbHS77sUXcWkgtAMBEXQjLlRIc0n
         BWdG3jBFeBa7QwTh10C3W0i+9FFJgMQDuPNiQ9ECSz7iCaiVhUpZMmkDbF7jwLfIXG9S
         rzBlLLLmg4EStV4PKiM17SCQncC5Rur3jKDRJFVN+1LSi7GogaB2QYjvAcIB2QlvGW9H
         Rkyg8cXh/OMvq7ZY3x/gMUexHF4VUrgTZ1SUDfgo2WoXgye2duFz0IblqbXvCGBbMhxv
         c3AXEHS/Y7k9Cd8CmKCad8jCxi5gGLbJZiXyH0oLlqhSnsH8D5Ruaj/ONoqKrW3vBLOb
         LVqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798104354; x=1798709154;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wglKX7iRcKspTTbupDZiL3VY7i1F2C/R4NWqrZAyQtY=;
        b=0H9FAVyN/bWcLjvBYtgvS+PcfaNmGsN13U2xW85hDBxTYiZbjd2zSgwTQVO0Vhl41k
         wrlKB4ZjfU0wkvb3nseXpfxS/6ivpLPAI7Qbw91KZO03A5t22zIXshBWC2n5ig/9Ay1S
         qVj2ZC++c4oBV7goNREqMvHRl1KNc3XC4Z53YIPORKBEB+UwK93JK1zboO3Qdu9KKOHx
         ZwOeaTTWwH67j3j321blj6hxnVKsxVQD4Actao+ug+uacMlGG78CI3TGEo+6MTSHaJ8b
         0sDBOWxB9Qm/7Q9C3BkBoFQDiR6Zt8AqgUuPBND42E6fKMCsnAPHjTfixq/Bxu+9vFur
         ULDA==
X-Forwarded-Encrypted: i=1; AL+hErHcNR8/7g2y2HF1P2QO1O2DWrRPEwooV8BFOkCuAkHPhuUGQGhiGfo4hboprIM8glhXKwgeuuUfYDI=@lists.infradead.org
X-Gm-Message-State: AB4q+uFfdiw5knRXiziVLnOLgr9Jie//yY9VOPEpD0vWIjjunkKp1Yk0
	hKYEetbkoWJkl8LDw6AFI/HGveC4uZgLsCocSUnrPwwrvmXNMlu1iJ3D
X-Gm-Gg: AZFdTZfKT/oGiNXxlInK4pyLusoBaV2pLwDTXFBOSbiFS3vkJdVSSXiRmkUgYFNHZsM
	GwXUN8DLTJYHqTOB0dwuybR9gInjtp6xM2zXVgL+4rlUKr0QETg5Zw4UhvAq355omf+PVyTaU6p
	Ijsoz/UXIu/VEcP1YWWzoE4wIEgkX0auI3Sq5DUMfw9ZXZVOqo2hv6Qxy517hJgJqamgfDVzWEy
	nKgLeN7V9NdUcuMt+cAhU64iBuvsLi85MC0ip9AcQRiLENptvv8i7dcVnsXlON+PW5n+SGwCTqr
	cf22H23OCaFtJDtNq2XVhgIIIG5DbFnbeIg4c3l4tUG79JGb+bRY1XtCQwzTNTll+N3tNeO20pg
	jgeGX97UpNhtIc4zSpZViaCUmlwxH/6l1NP5J5Ig3syBjtUyXL3ImVzaqGXukXyIuxXgR9iOkgV
	JV+JK1tYwbNsUYPe55bq0hQknhXWBcM6HkGCzEyFz5NHXthLkplunRHrTJKuFbCbMsq5KGpUEzt
	Vg1PfjFhGaIzl9fMzHSKBTE/TSeBCbPE7FTeEUNsDXDVOFbmqF8QZXXa1SM9oQHXSuC6lf/8x7+
	z3PmVFnJ2lhAiw+nWYcr6shr6AaB9OHsY94rf13NeGFO8pbTnEUvlSvRrUh/gL6Fk7posl3hUr9
	ItyEyVimNXV0u70egcTYgMpnFJhuWV7b0nZ3Z6OjLUzqV55nyfl1egc/M6lByFYA=
X-Received: by 2002:a17:90b:3b8e:b0:3b0:9a3e:bf8b with SMTP id 98e67ed59e1d1-3bbbc0e1267mr11133666a91.6.1798104353638;
        Thu, 24 Dec 2026 01:25:53 -0800 (PST)
Received: from [127.0.1.1] (211-23-39-77.hinet-ip.hinet.net. [211.23.39.77])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm25381716a91.10.2026.12.24.01.25.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 01:25:53 -0800 (PST)
From: Jason Yang <jason98166@gmail.com>
Date: Thu, 24 Dec 2026 17:25:07 +0800
Subject: [PATCH v10 02/10] dt-bindings: phy: rockchip,rk3588-mipi-dcphy:
 Select TX or RX, add phy-type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261224-dcphy-rx-v1-v10-2-cbec238464e8@gmail.com>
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
 Jason Yang <jason98166@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798104342; l=3039;
 i=jason98166@gmail.com; s=20260721; h=from:subject:message-id;
 bh=8Mi4P9JJXLUJAEgR7ZTdWEcAR6kbykg8D2v58g98cbo=;
 b=8eJIqyq8LCBxdukxyxFovwmLSjBdmkbfxkv3cmYxpNwz+XAmkPm2Mh3Se/KQbT2oAI5r7TvHR
 9/Yx1CfElLzAdj4fW7tvDoQxpCXeqaudmN1epQA3Fl+2P9VHpbxfyzc
X-Developer-Key: i=jason98166@gmail.com; a=ed25519;
 pk=xQmD001Q/ooHl39PxyQtusbUQmgbOsSfpFryRVWZ/k4=
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261224_012554_884629_7E13B230 
X-CRM114-Status: GOOD (  11.06  )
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
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
