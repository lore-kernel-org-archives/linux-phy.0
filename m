Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FE02606A329
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 10:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=uwxtiYuC
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=LPDG/ibzEnx2C35jJ5HnRawCuzVaZSCLnHrmt8iI/Uc=; b=uwxtiYuCO4REMJtxoBCXbeFS3t
	BPOCXzVmYONYZFz2F5gLloJd2q/vxvsOfP+O4DGwgwCql7pP5vNo/NdwYrW5aZMJKObFcCDqH5GzL
	I2MWF00zO/nsRVS0SrM7Bc3OhRRxWLd/+ZosRPSanWETJk47LecqCAMNKhcYaSH5mjJ3H3aFU20NJ
	4Ol2zui5QUpxjDG29DmlFwBXt/Vor096wA8/tZCAIiHPCmwWCEuAW+vktKkXk4f2cDTsjmRvNy754
	+nI3mIuUFgbM1pM1cIRGoSsWrjPUm0xbeL8t0OSn4vFR0VP6B3JzGQ2tM3ce91VeYadt+aNthqx2K
	PMthYdmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyLx-00000000VhI-1AIw;
	Fri, 11 Dec 2026 10:59:53 +0000
Received: from smtpbguseast3.qq.com ([54.243.244.52])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyLu-00000000Vcr-2DGC
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 10:59:52 +0000
X-QQ-mid: zesmtpip2t1796986770t14b99680
X-QQ-Originating-IP: JvAaOHYuQCZL8cMTJLQ8EplVXag7hkLVsOhq7pVrPUc=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Fri, 11 Dec 2026 18:59:28 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 16826743720806514941
EX-QQ-RecipientCnt: 15
From: Xilin Wu <sophon@radxa.com>
Date: Fri, 11 Dec 2026 18:59:17 +0800
Subject: [PATCH 1/3] dt-bindings: phy: qcom,sc8280xp-qmp-usb43dp: Add Milos
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-milos-combo-phy-v1-1-a3676a0fb109@radxa.com>
References: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
In-Reply-To: <20261211-milos-combo-phy-v1-0-a3676a0fb109@radxa.com>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org, 
 devicetree@vger.kernel.org, Luca Weiss <luca.weiss@fairphone.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1313; i=sophon@radxa.com;
 h=from:subject:message-id; bh=nOQsQ9yKsJRkK1IAE8f3isbOJDXwyTlZiUZtLx/VFfc=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNnS13t9CpeeckrTY5abN41Te/O/mYn/XY8ysRjmfGO2f
 fXS5Y1jRykLgxgXg6yYIotCPMNc9srca0/FSvVg5rAygQxh4OIUgIkkvGP4K1q43uDL7uTjF+3F
 VzbYaDWztd6O6qusyJd/r/EgLOXWD4b/sdf3OCmcZL2ynf/B1/uPVEs+qPPyrrI4KC1pPrfxjuJ
 zVgA=
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: Mr5D3cXX4TfKf9rdYxzgLo/vesyikSFJ0/kBKNnLvhqwwk4/jGQyhGE7
	GjRhYrXLSZHBtpOmbQ9dzSeRurK6asVCReM5RYC2AuqWikhpbzA5YOgXfTTgHTxolLCHL77
	N7ploNEZKM2xpU1huWoKlr/UQe3jnC9Guvpg1bbvOVHBHBlP64CszoUpBDhaR021CTURciY
	7SBXKBhiOJMGVmDeGOSp8MlLYrbD7paounHRoP4vx2ywNPrSF0xiX3KTUhdq9CX6HsAeLPl
	3hFWez0fhOeU4pXbm50Kc7y875OTghnPK5U9hdkLOPRec3xl9B/DsiCJzpR4fbbGKQjzaQG
	9ehN8UBQpQsk+EbbExIpsK0O8aXwoqPHaBBuZU73pfXN/qYqTRIIBaiOJvOLbEX+Q1OoAjp
	Pf8ZwFLr8DOSVtokkS0ZghNmcmSXOgMRk3aWCSW3pNerwGC5JvAiF4vLwVzifkD2uJOd8uH
	pP0v1VcLblfYuFyLveQQED5gtdxyM1j7XY31LQ5uDZbB5PNeXpdE9mG2zAfcp6XWVbFBL4g
	zFT0Ulk15CvRfWOSsdtpxJFK5aaeNJlcBcWGBtdIy6LALBmI1unOLiJCqcokHBKpWyVNG2W
	BNik/Pj9iQQ8qj2yZaz2atfLB+NgaYbXZXYNM7iW2sElLo6bIxZclra4sGRo2Ke1T+tRvV/
	ozrxeNSRAbC96fPRXXo1NUjyE8trDKG+Bl0Urtf5pA0Igh//Xn48MpjcPPYCqJI/tmaKzFY
	wmLjNZ3hql57bWfz1OUqUPfu5gT/6dOPPb2zXahWELj5xgTcGRDUsuSzY8sM+jYj/WwCCSf
	GM1Cao3bR6z0Po/mYTGjya36mR8nUbVuqXtJCVLojGR1y2/VidVKxeJPnJ2ib9Epi8XyqqV
	foAW8ZWTPIza0A4KaTgdLYWVNSlM0oKTobULgrtI1YSGsvXqf31g3TqVHLS6UfwnWPIGIJi
	C6rQOMuewIL4BAlxq842z6bHfQPhGaztwIzh+T3WLicY9jtjqgf2wUMgiS4GJ63GczBdJ36
	sor7TTC063JnN5LBhTnvNBO/SfcObLZQ0T3KN6t519vCw6urze
X-QQ-XMRINFO: M/715EihBoGS47X28/vv4NpnfpeBLnr4Qg==
X-QQ-RECHKSPAM: 0
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_025951_098918_797F70B5 
X-CRM114-Status: UNSURE (   6.21  )
X-CRM114-Notice: Please train this message.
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the compatible for the QMP USB3/DP combo PHY found on Qualcomm Milos.
Require its power domain, which is controlled by the GCC USB3 PHY GDSC.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 .../devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
index 13e64fe510b8..92d21e87d229 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sc8280xp-qmp-usb43dp-phy.yaml
@@ -31,6 +31,7 @@ properties:
       - enum:
           - qcom,glymur-qmp-usb3-dp-phy
           - qcom,hawi-qmp-usb3-dp-phy
+          - qcom,milos-qmp-usb3-dp-phy
           - qcom,nord-qmp-usb3-dp-phy
           - qcom,sar2130p-qmp-usb3-dp-phy
           - qcom,sc7180-qmp-usb3-dp-phy
@@ -250,6 +251,7 @@ allOf:
             enum:
               - qcom,glymur-qmp-usb3-dp-phy
               - qcom,hawi-qmp-usb3-dp-phy
+              - qcom,milos-qmp-usb3-dp-phy
               - qcom,nord-qmp-usb3-dp-phy
               - qcom,sar2130p-qmp-usb3-dp-phy
               - qcom,sc8280xp-qmp-usb43dp-phy

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
