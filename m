Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9980B606A6A1
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 09:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Vgty2Wcw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BetpHNWn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:Reply-To:List-Subscribe:List-Help:
	List-Post:List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:
	Message-Id:MIME-Version:Subject:Date:From:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=mzsPgc0P3+Ar+VuUBz2FUbg0G2u0g5Nqv8QpsTTQ+L4=; b=Vgty2Wcwbjm0zi+pdgzrNqAUA3
	reI+f85oSuU5V0kwaU9BZBDlrx61uiA24PCPvuSyVhM9TfaXfOFCdcPXVbcGE0R2hz2HBK+izlEFt
	P1Y2Zpnu7qr3EbUz9bAC6brsIo+UXT9YJ/14aj2ohCFfcr1KfIOfJnBJT6s/8X1e7FKWRAe6Dmp6m
	Hu2XEUtDBZi+cLeYnZl3oj4vXm7PmvHfI8MixtDmvmTvUa066drrvNrSy9jMuTcvErMJM+Zcxrdyz
	3wvwRBc9QbstbKQX6TzntOodo088juxWjLl//CTTVo7xaeh4z32kUaos926qjrlOZBMrbW/vmZsOC
	GGAXQ/Rg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgV-000000078BZ-0w5k;
	Thu, 31 Dec 2026 09:42:59 +0000
Received: from sea.source.kernel.org ([172.234.252.31])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xjCgQ-0000000789X-491H
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 09:42:55 +0000
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	by sea.source.kernel.org (Postfix) with ESMTP id BD19144458;
	Thu, 31 Dec 2026 09:42:54 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798710174;
	b=h+0j6Kh+0uRcJ2l+1az9f+fEbDur9aiinQV11toMRKdBqLBkrEjCMTOjEOuhBco3VH/6
	 UtZHZpoS4BBecetQf9Go9tJ6uYFFoV4ye/qmtazZB/BxnCfbs28ct8jmLna07qzPpv5JV
	 S9W2ma26hU4Ziyjls3vHKSPNYlB2BSmnNlS1G4WACldbA1Ntw5ZAV53IGL3z18FBmQcxy
	 ofphGFa9vskgawTYBAkLYvqWZNnFvOjijCI2HU5bYFRCKVSQgP3+4kvcIXQ2N/5vrB2ta
	 4fiUN55uY2gmau9YF2r7YU+q310avkbSWzAKPuGA5/fNYTTZqhZkgn4Gc6f6s/3QiIg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798710174;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ratrO/hI+pQPe0nzNraM+timhS5EAyE3I3bubDS6ahQ=;
	b=LTCM4C2gge8x05ebGfntcCKQyyBFmKGRxrx0/J0dcNeyHVmJ0tGpey8Q0rC2gO6ffXNJ
	 lWaxz8/cHC0deHa4ulcfG/8cMTKngaleuwxXtXYNONDvR7mnpes4UMz+MNe3oPReX1rL4
	 QPbaXExJQwRFbG4foL92xnAS7MYw4d8hhWYQu0IFAFRkMPAlhyUjoccmQUmm1I6B37OCx
	 Rlku5RxiidHwOPuZ3KzYJzfXQKRERV6y+CFRVA3ImUDS7hcJiAdzIaUxbVnw1XP8T27oc
	 3pHkjv0cmk3lR3+HRDytqXHMctSYPpye+oW2addGz2ss8mukqzhGDprKz2R37GlAFZQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6AE201F008B5;
	Thu, 31 Dec 2026 09:42:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798710174;
	bh=ratrO/hI+pQPe0nzNraM+timhS5EAyE3I3bubDS6ahQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BetpHNWntXdJ9Shy6ouF45yVFIDVFuHTaPizVhXE1EJekY8Xsw0OP6ZPHg6Ybd979
	 jULoM1D0IVNStHp7Z/weyG0QoY6il1OCDnogei5G2Mr3h8tow6Xa73aGkdi432UOGj
	 LLCAXvkaaTHN6gIlRgVHaY3roJRxtD9pVU3oNN5bNK6TZWDYDB1m6JFg7+EYZXgOjf
	 bb1qTQcvL+tzWvwuOHalhoVS+JTJ9AZYnriVcexkdsKOXdL9LMUgUoR1JtWgXDroFn
	 n//w2mDX1qz1rGv1TFumKQUmHxJ6b3NrtOiv2Zul4FgT+VGyIF5q4R+GLMuvzPcB9s
	 sqdDJULsbLMPg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id EAD0D58E42;
	Thu, 31 Dec 2026 09:42:52 +0000 (UTC)
From: George Moussalem via B4 Relay <devnull+george.moussalem.outlook.com@kernel.org>
Date: Thu, 31 Dec 2026 13:42:50 +0400
Subject: [PATCH v5 10/13] dt-bindings: usb: qcom,snps-dwc3: Add clocks for
 USB3 on Qualcomm IPQ5018
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-ipq5018-usb3-v5-10-487dc1ef1241@outlook.com>
References: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
In-Reply-To: <20261231-ipq5018-usb3-v5-0-487dc1ef1241@outlook.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Nitheesh Sekar <quic_nsekar@quicinc.com>, 
 Varadarajan Narayanan <quic_varada@quicinc.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Wesley Cheng <quic_wcheng@quicinc.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-usb@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>, 
 George Moussalem <george.moussalem@outlook.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798710168; l=1580;
 i=george.moussalem@outlook.com; s=20250321; h=from:subject:message-id;
 bh=fLGfGHf4Q2tSmglsaEBlkL1/eIoBt3BI66u0jqOX/l4=;
 b=xmiHQ2Uo6DizhION8rvp+HLTBL5qw+pNfjj4lV4HVdpMkG7cGVIKIZlP7jkQnGvV7MiI2c35x
 cQlX1J+5GSXBKDi3BXUKPndbYpuZpq9W/9m0TKf+BzxZOH/N2A3UAsb
X-Developer-Key: i=george.moussalem@outlook.com; a=ed25519;
 pk=/PuRTSI9iYiHwcc6Nrde8qF4ZDhJBlUgpHdhsIjnqIk=
X-Endpoint-Received: by B4 Relay for george.moussalem@outlook.com/20250321
 with auth_id=364
X-Original-From: George Moussalem <george.moussalem@outlook.com>
X-BeenThere: linux-phy@lists.infradead.org
X-Mailman-Version: 2.1.34
Precedence: list
List-Id: Linux Phy Mailing list <linux-phy.lists.infradead.org>
List-Archive: <http://lists.infradead.org/pipermail/linux-phy/>
List-Post: <mailto:linux-phy@lists.infradead.org>
List-Help: <mailto:linux-phy-request@lists.infradead.org?subject=help>
List-Subscribe: <https://lists.infradead.org/mailman/listinfo/linux-phy>,
 <mailto:linux-phy-request@lists.infradead.org?subject=subscribe>
Reply-To: george.moussalem@outlook.com
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: 7bit
Sender: "linux-phy" <linux-phy-bounces@lists.infradead.org>
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: George Moussalem <george.moussalem@outlook.com>

Add aux and lfps clocks in Qualcomm IPQ5018. These clocks are required
only for USB Super-Speed support.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: George Moussalem <george.moussalem@outlook.com>
---
 .../devicetree/bindings/usb/qcom,snps-dwc3.yaml     | 21 ++++++++++++++++++++-
 1 file changed, 20 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
index dcc60562c585..4ab343fd949c 100644
--- a/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
+++ b/Documentation/devicetree/bindings/usb/qcom,snps-dwc3.yaml
@@ -189,6 +189,26 @@ allOf:
             - const: sleep
             - const: mock_utmi
 
+  - if:
+      properties:
+        compatible:
+          contains:
+            enum:
+              - qcom,ipq5018-dwc3
+    then:
+      properties:
+        clocks:
+          minItems: 6
+          maxItems: 6
+        clock-names:
+          items:
+            - const: core
+            - const: iface
+            - const: sleep
+            - const: mock_utmi
+            - const: aux
+            - const: lfps
+
   - if:
       properties:
         compatible:
@@ -293,7 +313,6 @@ allOf:
         compatible:
           contains:
             enum:
-              - qcom,ipq5018-dwc3
               - qcom,msm8994-dwc3
               - qcom,qcs404-dwc3
     then:

-- 
2.53.0



-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
