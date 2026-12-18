Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1F1B606A334
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 07:45:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gE6idQK5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=dqDAxpPh;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BSQ1WDqu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=yWhmKC9NXKhYnP4XABM5Q1CIiL/Aud0v8h4pLxtwKsg=; b=gE6idQK5EB1cE9J7w48GLGXPMR
	H7ir5TGqArhqvG4uWWo+L6IASsdLUU8JgbJMT1AgAG5QtGyjjeb5whKBFK2oihIdkZ5JnzvSmYZki
	UJf5Efj59HJ63B6GAxAbuaNFIVDdC6KVd8u6dNBktjfXQQkZAKLuEnqUzDnnbhD2FHLOwBJYNTjeL
	YFHgZk1VFg9J6fq0AONrkhrG6stOzDT9gY6J0WEqfblQAWd33YX4FejOitRPj0br1t2ubq0R50bHe
	EomKBUdIlOv7dCuYI8OCfeOHNguZlXSBHOf0t+1mnoFZoqfXfk/0Fg4e6JnAq+fMNQwS7jOuBnVTl
	mraTKhmQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSeK-00000001Un1-0LqS;
	Fri, 18 Dec 2026 07:45:08 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSdp-00000001UjI-0Zrx
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 07:44:52 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QNZW2637371
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 07:44:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=; b=dqDAxpPhdS7TJ6JM
	J8t07/jeHh1GwyBox2oCk0s21xXlMxpC4zcKM7iaay8IY0xOU2pYNQ4oK39lxc8t
	iu9JgeoTTIBWYssXgBMZVnKklxb0kyj9qkHO/+2rpL7onCisELmi9FN/t/zWroeH
	INMPDc+IgxdRTzDpUR8jnUm7dIrKYFzdisSj+q691h0JE8zw8z27IjiLFujz1qDU
	jmh0JQQzZSDFfDvADfgLFcOfOmRedEhjjSmAoHuk9QVP43atmT2BzgIV3LnfrQot
	dy0awRBV5xlLzqNWZip4/bGCg1qCdQ8Rq2jJHbKsykc1Fvtrq3qFkg6TN5Vm/MPw
	h1DnZg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp882frw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 07:44:35 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f1426c0ee8so30254105ad.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 23:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579875; x=1798184675; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=BSQ1WDquSbhf/RNEtM2Fb3jecx5BQE3Gn4ck78xPgf5qi2/6EYWT5eOlA1EzMOspeF
         mA7oV6pPWJ66HTpGQl9WJJlmd7ekKiCgtj1Fkl/aNVRNinviD0iTYbcPG9xQAvegbIls
         XOxYTlIlqLL6xuBaquMYXrfyd/PczzYkJjQ3RW8T22clXQLOh3YDgyz5LjiG+bYUDy5S
         m6Lsshi1AUAriFXMHj3yLJqjAQbESBGT5YCMAkLt7YUK4L8aIABCmA24+PzWu+NyxMP2
         WgklAjIC/PI9W4SqQso9+shtVFXm/hb+MPgAm5/dvieO7bhquM4+15aL8AsI7URwRgrA
         vNTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579875; x=1798184675;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xu+q/No20cnAr/QS996cOJqasYQ/DhP01Ga+lfyJNR4=;
        b=bdVBi987hfVl3qHXFRO8aTNodo/2iG+ODXCspSQfX8PbVI0eVlAHXzg26azLxdyiIg
         1eb77Fj6IPJZ3Ebe3Pb+lRvNjnFvIeJUgh+swylfYZhUSuBGccoxzMEwoxOJmfAlN6IM
         R4UXgxTtTVcvG1RUrwPY2uXGmyoaaVJJZBLCry8IAw2ZxUVFXPIOTuDbRwZKs0A+DFWj
         WzWvwY47c0ubWVo+AtCn6ihmejVdIWX7PjMbG5NTU1gwgop2tjChpzRgENg7RTkGNJ5o
         k8EFsfyN0DCYT1Eb/OIgbDpTCsdMnInMSJkHNNmNQNKG0DuOK/8jMhRPK6dm5554S7+G
         kYxg==
X-Forwarded-Encrypted: i=1; AL+hErFDxdUB8g47niI8T0rbrW+QnCX4RdRF50+4r+gt+BypiL6uInVjMAX5q1c8lsJGOoJQHvxfZ+paUHg=@lists.infradead.org
X-Gm-Message-State: AB4q+uFVv8poGkYdKiXqx92cvwzZeyx7K0m0lZKTXg1j1YPeH0o0dDwB
	fWRphHkKawJrKNtu/xch4SHFDh+Q6Ect877iIY8If0cE/W4qk6Vu33oNxyWrhk213kco1WGcPJI
	vyuNmbEzUNSC170lVDB/6tp3inZgScuI/J+DNH8ylV+7xcAAaVYSjj/VAJnlxpGbkao5C
X-Gm-Gg: AZFdTZcTH3KqP98LRFVOvDRExrZa51RVg3x3FihHzbVotYw83HS/nhDUpedXTSVCaca
	MhCdDZqMXDvrJ980deAJ7aR/mNscx3ajjo07hFM5fXZTbESm7jc7E4zFSlt8SetlF/HOGHJ+wGW
	2LwQC3X0ql6IltlsqHDZfyQtnVLmhV9lDNji0Po+5+eGQpFJ3rU0aGo+fNQW1jiSZCHz4PSpRe+
	Z+9R66yTMU8R61WdITilmLOGQPyr2tdygdZMIbyMQ0rFykXhxsML4DhUG4d7eu0woLKxsL9aBrb
	t+BANMoSSBsg36GiJ1V4b3MkEfV5+HAFXzjdviw5tr1geS1ReVhxYQ0/bOUdNjLIyWLNCITe0Sg
	0Ko3Y0wTKSlexqojLknmqmEUYXziaFUsn4A9iWMxxwA2quQ3DyfYUvMueiZhFCrfF3dxivJXcHn
	1imWUNaToPqBcLEb/H
X-Received: by 2002:a17:902:d587:b0:2f5:626b:6fa0 with SMTP id d9443c01a7336-2f5626b7188mr24150945ad.12.1797579874939;
        Thu, 17 Dec 2026 23:44:34 -0800 (PST)
X-Received: by 2002:a17:902:d587:b0:2f5:626b:6fa0 with SMTP id d9443c01a7336-2f5626b7188mr24150765ad.12.1797579874481;
        Thu, 17 Dec 2026 23:44:34 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:34 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 15:43:51 +0800
Subject: [PATCH 1/3] dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add
 SA8797P
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-1-c16e2ca405b7@oss.qualcomm.com>
References: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
In-Reply-To: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=2777;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=I7z4nhoMv+PMqYh63j5xRxc9prI2qZHg9jnmw0aYa3U=;
 b=f37e6Yxm+wKENCqKpen96PGtlD1kZtGEExaXm026dI4IpL2rjTGhT+67tlap5XWtHyIi1q4As
 VVRV3FOdYZMBPrNlOR3NH3ctcWJh2KClTD6+tuL/kNrsIHfAbEm9G5K
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-ORIG-GUID: R9zozKi9Tq6JoKHsDJVgC_l3c9TCM0xJ
X-Authority-Analysis: v=2.4 cv=EuNHPicA c=1 sm=1 tr=0 ts=6b24e463 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=cEEe8-twDia8o9xtgNsA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfXw6VIktVY0tKy
 /dnFNjoT4hjQgPrjH4PjIunFPImzqwp1VRCtSKgflX5+LKoYEnsLmrXmNmgIG7op46j502ndeMO
 jJwGFhhKqyd2K3897+Kk2HdZj0SRB0kyIVtfQuETUyyMzbFlcTQEhE2r4QqUeTtlsOJxt9UPE+S
 YpMzWdlVYacRNjAom3cAqFiZvXCUzGFogsGRRbHXziPOiEtcTrIHg4mis/85FReN0HbluiBUZue
 +Gr4KLGZ9fmVdFZ2ocg28QRYi1IQSFf+Jku5UGCz2JUBjs4cYcuRrJCBQpXJVYrRL0D/Aa8odnf
 vuwmjUYuizk2JG7alJnsPiNbfiS4D9MUoeZNQ2rrDbx1Smul994r/5D5SknmOWrrYvN8lVaZJff
 pmFlmlyVcG/LreXmpaxI336WR1t63TYNBZmpWukNfTHhGgmRNxlDy5WS15wtcD4Rfdp6US6xlWE
 Ts9Man29/DRsruapfhw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfX2pwafc7a81mn
 8JDIqEBdKdLHjCdJTGcn+qgf1sj42lYCBe+4yB04KtOUIjjPyk414O7P5mffgDz4GXQ7bSF4Us/
 WAb3r/QZD4t6yxlpXMFXd541PErCreg=
X-Proofpoint-GUID: R9zozKi9Tq6JoKHsDJVgC_l3c9TCM0xJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 adultscore=0 phishscore=0 clxscore=1015
 lowpriorityscore=0 suspectscore=0 malwarescore=0 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_234439_928962_B70BDFFB 
X-CRM114-Status: GOOD (  13.55  )
X-Spam-Score: -2.8 (--)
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

SA8797P has a firmware-managed SerDes PHY like SA8255P, but it supports
different interface modes and its firmware exposes two performance
domains: one used only by 5GBASE-R and one used by the other modes. It
is not compatible with SA8255P, so add a separate compatible.

Add the SA8797P compatible to the existing binding. Require both
domains and their names on SA8797P, and keep a single unnamed domain
on SA8255P.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml | 45 ++++++++++++++++++++--
 1 file changed, 42 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
index 4cbf1c271440..e98a959f8676 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml
@@ -11,18 +11,30 @@ maintainers:
 
 description:
   The SerDes PHY sits between the MAC and the external PHY and provides
-  separate Rx Tx lines.
+  separate Rx Tx lines. On SA8797P the SerDes has two performance domains,
+  one used only by 5GBASE-R and one used by every other interface mode.
 
 properties:
   compatible:
-    const: qcom,sa8255p-dwmac-sgmii-phy
+    enum:
+      - qcom,sa8255p-dwmac-sgmii-phy
+      - qcom,sa8797p-dwmac-sgmii-phy
 
   reg:
     items:
       - description: serdes
 
   power-domains:
-    maxItems: 1
+    minItems: 1
+    items:
+      - description: SerDes performance domain, used by all interface modes
+          except 5GBASE-R
+      - description: 5G SerDes performance domain, used by 5GBASE-R
+
+  power-domain-names:
+    items:
+      - const: serdes
+      - const: serdes-5g
 
   "#phy-cells":
     const: 0
@@ -33,6 +45,24 @@ required:
   - "#phy-cells"
   - power-domains
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,sa8797p-dwmac-sgmii-phy
+    then:
+      properties:
+        power-domains:
+          minItems: 2
+      required:
+        - power-domain-names
+    else:
+      properties:
+        power-domains:
+          maxItems: 1
+        power-domain-names: false
+
 additionalProperties: false
 
 examples:
@@ -43,3 +73,12 @@ examples:
         #phy-cells = <0>;
         power-domains = <&scmi7_dvfs 0>;
     };
+
+  - |
+    phy@88f8000 {
+        compatible = "qcom,sa8797p-dwmac-sgmii-phy";
+        reg = <0x088f8000 0xe10>;
+        #phy-cells = <0>;
+        power-domains = <&scmi_perf 0>, <&scmi_perf 1>;
+        power-domain-names = "serdes", "serdes-5g";
+    };

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
