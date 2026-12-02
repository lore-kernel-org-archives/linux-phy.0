Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52616606A32E
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 01:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=GOniqphK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=m3023yz3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1hBYSNsd56flziT+Al8UeQejPa44HDVYkfMsrXFRcKQ=; b=GOniqphKOylcmL5PNFLssCNeKS
	pIDTjVytbGzgYRqizsq2o6NTNDjBPOBbAkhUaJfvGflZBIz8va55G6X8Xu9GK1tlGR5F1R12ZPyrs
	GpWdLkbpGIQ2VfjWuGXAaZR6pcGkKg3pvxUWvwpku6CxTLRRKoG98oCigSs4CrG/4GjVPFzIq/Reb
	fUD75gl30DcuGr+dJM+1EpY9OMWMIsgbxoHov7Gl7TPlAKrcrXTtA4ZGtdENoEkr94itFsYgib07Z
	WtcSHtf2KQXIZ12H4Ot4C8zcDIfuwl1Y4slzMuPOKR7v04siXnjB+iTpL8fszRGCgjFJiMqTmwCVc
	LwBE0XPA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZKc-00000009tTP-4AzN;
	Wed, 02 Dec 2026 01:40:27 +0000
Received: from mail-pg1-x535.google.com ([2607:f8b0:4864:20::535])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYZKX-00000009tPL-3wQV
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 01:40:23 +0000
Received: by mail-pg1-x535.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so6218206a12.0
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 17:40:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796175621; x=1796780421; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hYS2l/f+TYiuEKSOsWdzeEWDtLM+NeFWTBBo4xpnf08=;
        b=m3023yz3Y26COgCtNFVHbx5zMeelo8QcTuWqnzOlypKYoqx7OqkVxcESLZIfwIUQ0e
         VAf3I2+Rbo0QZFKmgI2rD/sLhokFrPEhLu+44Nfpx8zEGyOHDl0LDMb7p+OpHq5fAKYf
         Cm64mKOF1HAQxNyzqPgM2bXyehp8s5KwlS34Pr+V8UFQfSwxKcL3mPwMMSMX9e+QQxHo
         Ycvw1dAp6hJ6y+aZJDxR+neMFWokAYqLP5lqxG1B7FErovyHLNUKGJMtH8Noz7uYMGIw
         0zZ3lIKIn1la+VrVsuHmqsh7WWvZ71A+wiCQXS5eGAlKbhVt5niOQQT8eOClmlxKF3Z/
         S3Gw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796175621; x=1796780421;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=hYS2l/f+TYiuEKSOsWdzeEWDtLM+NeFWTBBo4xpnf08=;
        b=LRRRsqCdkfjkEeT6HbMRXiVKhEyTwAZ+zCmlVR4f0xCwrtMwx3uqnNSmmMKFBYVCRy
         hu/R3gb+Mq7cBNAmaFc+TcLyaspvcsLSdg1rMfTRQUefs7QR/oSq+cPXccBVe39wH+BJ
         HlOJPbeFzzK45bBGCknMzpPWN8sUGK9claiXXLZ5aLga8LugarZOkthctFy3Mab/PUnK
         qxMU9NVY2GjLUAUFMww3zC6AQFZK/+fYh1gWtRaxV+7eAWmROmHnINppX5iIzZlQ9BTy
         nZt278q4EzVzumE98IAi3ZI3Jkm03OtLUN2qt7XtWigyY4ZVUFmk+pp+PFxXKvIuR3E/
         x0Fw==
X-Forwarded-Encrypted: i=1; AL+hErGv2vsEZK6J/tjAJBqk9pyL0m457vDW8ZVfyMRZEnyuE8Y5VOSwEezk/fQphE+VRIhFBnLeqwEsMzM=@lists.infradead.org
X-Gm-Message-State: APuU4Z9mDEubB25G14+/yfXM8jjPZEWb4KP7bWW3GoQpW988gao0ZEto
	ne2g2/hR24WLZZkVxlA/tMg6AUOmpTcPJZyf34d0jP6pyR8UAGo8WYLN
X-Gm-Gg: AZFdTZcr+5oF9OJTNOm1s0yur7HTw0vR8WTmKle/i93wDfqLNNEfv+kVCXldZDslqiB
	wXc5oJvAQ6XZBU49KyC96nbW2VcKPspJwMPd6bMAtblLrc11cDt6StjBP/FPcxOgfoB8IzPNwtX
	d1WmSo9TezhJ5RQp6kodCu6y3cAALbfgcdZ9smo40nGn/r0QdKWEm6JZSgboz9WuWY+P+sPWy0m
	5OUOHDa1fRHiPh6o8kRRxYH9EG2Xe9s10PQQnq/RG0/r87Nw9tShwgOeQmDrdvaEH5j0tj8ZrY+
	Phk4SMVaYUvS+tuJBhm/64xzN5iERWODbHqJx492NeruopUdwrpfNtUC//yXkife2yomvqj9NRZ
	HK7WJfChYfpBkWC+mCfQYVp75C6dKLKkb2bOJuOW1teJXt6Dvig1jborUUsPI/r63kQJOjMGZEY
	UB0/4gdOLDOe7dXME4/kxrK/sbuZGvQhFHPrktJZJq4hp08HYI0dTfe8cYxFOfQ2Vqr+xKvDMlD
	m5SSYF40FnBZQvzBEMv/sMl0zTQxV8u1gOdbfB1XN4fRlT319YGnXnXbpmv6ZEChwUVCGCjC5fQ
	k9pBFHxjeAW9RpNyC/9dUQrwrVODfDvHMzQw+Z3wojx7lzVlDpldz4sVaHApcE1igEujoL/vU1S
	xhs73rDdKC/qCpeEDLQ==
X-Received: by 2002:a17:90b:240f:b0:3b4:a923:a4e1 with SMTP id 98e67ed59e1d1-3b4a923a59bmr18677084a91.54.1796175620987;
        Tue, 01 Dec 2026 17:40:20 -0800 (PST)
Received: from localhost.localdomain (60-250-196-139.hinet-ip.hinet.net. [60.250.196.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b4b0f482bdsm44652325a91.14.2026.12.01.17.40.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 17:40:20 -0800 (PST)
From: Joey Lu <a0987203069@gmail.com>
To: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Jacky Huang <ychuang3@nuvoton.com>,
	Shan-Chun Hung <schung@nuvoton.com>,
	Hui-Ping Chen <hpchen0nvt@gmail.com>,
	Joey Lu <yclu4@nuvoton.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Joey Lu <a0987203069@gmail.com>,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v10 1/4] dt-bindings: phy: nuvoton,ma35d1-usb2-phy: extend for dual-port and OTG
Date: Wed,  2 Dec 2026 09:39:58 +0800
Message-ID: <20261202014001.424366-2-a0987203069@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261202014001.424366-1-a0987203069@gmail.com>
References: <20261202014001.424366-1-a0987203069@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_174022_503173_58518AC1 
X-CRM114-Status: GOOD (  15.36  )
X-Spam-Score: -1.8 (-)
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
	FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,FROM_LOCAL_HEX,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The MA35D1 exposes two USB PHY ports (PHY0 and PHY1) managed by the
same hardware block (USBPMISCR register in the system-management syscon).
PHY0 is shared between the DWC2 gadget controller and EHCI0/OHCI0
through an automatic hardware mux that follows the USB ID pin; PHY1 is
dedicated to EHCI1/OHCI1.  Because both ports share the same register
topology a single binding and driver should cover both.

Changing '#phy-cells' from const: 0 to enum: [0, 1] lets consumers name
the port they need while preserving backward compatibility: boards already
using '#phy-cells = <0>' continue to validate and function unchanged.

The two new optional properties:
  - nuvoton,rcalcode: the resistor calibration trim code is determined at
    board design time to match the PCB trace impedance.  Both PHY0 and
    PHY1 values must be supplied together when the property is present.
  - nuvoton,oc-active-high: the over-current detect polarity depends on
    the choice of VBUS power switch.

Signed-off-by: Joey Lu <a0987203069@gmail.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 .../bindings/phy/nuvoton,ma35d1-usb2-phy.yaml | 44 ++++++++++++++++++-
 1 file changed, 42 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/nuvoton,ma35d1-usb2-phy.yaml b/Documentation/devicetree/bindings/phy/nuvoton,ma35d1-usb2-phy.yaml
index fff858c909a06..1bd22dd0e5fc5 100644
--- a/Documentation/devicetree/bindings/phy/nuvoton,ma35d1-usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/nuvoton,ma35d1-usb2-phy.yaml
@@ -8,6 +8,18 @@ title: Nuvoton MA35D1 USB2 phy
 
 maintainers:
   - Hui-Ping Chen <hpchen0nvt@gmail.com>
+  - Joey Lu <yclu4@nuvoton.com>
+
+description:
+  USB 2.0 PHY for the Nuvoton MA35D1 SoC. The PHY node is a standalone
+  platform device that accesses the USB PHY control registers inside the
+  system-management syscon block via the nuvoton,sys phandle.
+
+  PHY0 is the OTG port whose signals are routed to either the DWC2 gadget
+  controller or the EHCI0/OHCI0 host controller by a hardware mux that
+  follows the USB ID pin automatically.
+
+  PHY1 is a dedicated host-only port used by EHCI1/OHCI1.
 
 properties:
   compatible:
@@ -15,7 +27,12 @@ properties:
       - nuvoton,ma35d1-usb2-phy
 
   "#phy-cells":
-    const: 0
+    enum: [0, 1]
+    description:
+      When 0, the node exposes PHY0 only and consumers reference it
+      with no cell argument. When 1, the single cell selects the port,
+      with 0 for the OTG port (USB0, shared with DWC2 gadget controller)
+      and 1 for the host-only port (USB1).
 
   clocks:
     maxItems: 1
@@ -23,7 +40,29 @@ properties:
   nuvoton,sys:
     $ref: /schemas/types.yaml#/definitions/phandle
     description:
-      phandle to syscon for checking the PHY clock status.
+      Phandle to the system-management syscon node providing access to the
+      USB PHY control registers.
+
+  nuvoton,rcalcode:
+    $ref: /schemas/types.yaml#/definitions/uint32-array
+    minItems: 2
+    maxItems: 2
+    items:
+      minimum: 0
+      maximum: 15
+    description:
+      Resistor calibration trim codes for PHY0 and PHY1 respectively.
+      Each 4-bit value is written to the RCALCODE field in USBPMISCR and
+      adjusts the PHY's internal termination resistance. Both entries must
+      be supplied when this property is present; when absent the hardware
+      reset default is used for each port.
+
+  nuvoton,oc-active-high:
+    type: boolean
+    description:
+      When present, the over-current detect input from the VBUS power switch
+      is treated as active-high. The default (property absent) is active-low.
+      This setting is shared by both USB host ports.
 
 required:
   - compatible
@@ -42,4 +81,5 @@ examples:
         clocks = <&clk USBD_GATE>;
         nuvoton,sys = <&sys>;
         #phy-cells = <0>;
+        nuvoton,rcalcode = <7 7>;
     };
-- 
2.43.0


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
