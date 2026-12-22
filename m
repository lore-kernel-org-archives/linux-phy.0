Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29DB2606A33A
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 10:58:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ZfQHRyFR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=g6MB24iu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kKt/FRyo
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=JU0Yk/AYuyEvFx0oDCrhb7eklkiTwHBb8OEsFatzAaY=; b=ZfQHRyFRtI5SYMwgTKQH31Cp7i
	cdJti2uYxQaEPTjq0vXM1xTQzAFFUCguCATBDWeDWWdP4gg6qsAm1NSqMhST2QCmY9wZts8p9hIO8
	LMr+hiynVQkwuKQiLre5H1Lfnn2PFYsJ6N0YGJIU092Fgyf3J9lEjHmkxuUyFm7aEuouXXd86HGKH
	FesihIgT3zpC2bI/AC3ji8U0Xopz930xs6g3QkAV0vsjGgj5+Fgvd5ZdCk3kwjBU3hOmfboPPcEYB
	tKlHGLlRClpr/llJSDnx1xZj/5Fh5TgXBCP7NgPvXM+GAdzK19K508cDLBmj0v3JfmnZegDbJFJGs
	QYwHWffg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxZt-0000000ASvH-3f8q;
	Tue, 22 Dec 2026 10:58:45 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfxZr-0000000ASuY-09yw
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 10:58:44 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9Bl0G2187588
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 10:58:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=; b=g6MB24iuYUfg9S0/
	p3aEMGAxOZJTp2pMles+6UNiWnhobZ8i8m3/dkhJNTy77OqnOUpbgyBGj++s7h/e
	FfmfVqXjw7IGXOSBuZgRss4lo1E15rvVB7JqAh+LX1j4dOvJzt8bmTjvFdPs3g6B
	vgtz0/BTNh7gkBiMS0F6s7rtEfovzJzAJ0BjKnLMdEJ7c4972wuN1GxnRD8TPkGv
	5NSRqYwTiHW9QWIshKPbYiaEjglHiktvz1A8caFZZArrUoRw+70ukA4IDRA9VJpD
	gDyGq1DAFfOpM5QTzvb+j0Z9B2cLP72A8sadjuyUSA1HSnCgxmPRmIkeXxXhyTsj
	tO0lQQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpc40bfb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 10:58:41 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f596583959so6835825ad.2
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 02:58:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797937121; x=1798541921; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=;
        b=kKt/FRyobw2rUusp1uKiRRyk3wPIVXA4gC5DPdgWUPMSen3W6EIomXdMIHJjYm978v
         u/3RDhFkceqXN07BbVenW61sEhLnwdXOxle749GNpxP9wORxlTKmWLIOHsOJuQgEV1HB
         tMxO/xsGDfTcRkb4k6hY6FK6UjuXu19+Pq6JQH0rnvF9LPvk9phQQejBmcaCijU3H0Rd
         fc+wxgFt16PczQgs16uSgmrHJYRb+48Ef41F+Q3NPufpAhTbIRtrItJEVFBruf2qTLle
         8/NbQeBN/RiP4eCOh32UCW2Q1Z+DaZ6ZN4zer0RMUERdbd5P+jjoUbgpdxAVcSalcLXW
         pn2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937121; x=1798541921;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ablr5FAs//4VmLDa2TgKyKXIM6rDvO38vCrG6VZ/sYo=;
        b=0kQgH2XH+ifdKwi+ae4Lw40x+RaMvHUHoqCZLGJgGYD12dhUbLawvkkgxXC/66grUW
         reXYbNnFq2efeZfR4ibEDqxJhpV8gSiATsa2+tCcJW5dogGoK3Q2ncl36JrOxbhguKzc
         fmKOzKRmUUgfaIO7OhafFV3L+DyK7CeNQqxxhIddWRaJ8dRtiUi+vG52cTtfVubfPxgG
         dKurCe1+m/cpm6fKFwMaTt86nwMs2k5r7xt9Vu4T5LNkRdCZt3A+I+5wCdudE7M4mw2/
         osCiTl16TFurU5oQkDOFJl2krMSwPWM/PEh2fqlbQRYnh0yxG3Sykjni4iERNvBH7i/9
         sIXw==
X-Forwarded-Encrypted: i=1; AL+hErFLsFUdKe7bXTRzIiC1J4w8cP1dvaPJkFt8pcMAdtXV2NVWKJwy6kr3pH2GN0+nWUzWaFfQhf0XLD0=@lists.infradead.org
X-Gm-Message-State: AB4q+uHLHm0Y7qTvz6Iw5DhmBBpAziG4Z6qCHwwLRu9VDmxNt9Blh4e1
	6fzWWW0z+77zRF2MGcULnXL6TsKM2j4ZLfWuIXxmAyi/tBFhySJb45rWCrmn7bQRoMGv/N//71r
	qlJf8SSsaP4Xrdq5ik8/7IwgZOfO75U26yUqz9J38YiCkgMTIMUhiikZTCPo8N05SAfmJ
X-Gm-Gg: AZFdTZert7qULuMvzTUsMMqUmxuoJcU3nasios6sICSq/8KF7SgULyRbWE5VrSg89sf
	j9C/D+QDH3hSoN91EbrgZhk5GJeiwcJLsYLVI2l3eCJY/gGiD8h4cnObZbEdwWULxSVj86+6DNE
	7G5J6KoIMnahw2OuBzwH2dfqyeaEjTuejFfTHPCY19sCQIXvKPrfH4p3l8+uLvciU+6q4gPQjsF
	RMDxPXUa5t10OO14L94zRHBduShlsoTpzRsE36egLWV7AVo5b/MnaUVtH3oTwbhEx8dr1DqYwOF
	XNof1fV8d6MF29lhBJIx57vtqea0naw8iK3qYPBAnn27c5vFa/68GpBlnLeFVcrN1yMr/eL8Ahz
	xWU9Slfw//k6F37FRSawY+qMRz9YY5KzDH9w+cREjmx1HtlczjhdJCGARdZyQbcHNy2+kjvuKEJ
	XNXJM182Q8acj5b4Ur
X-Received: by 2002:a17:902:d484:b0:2f4:98fd:922b with SMTP id d9443c01a7336-2f771d46757mr15369645ad.6.1797937120735;
        Tue, 22 Dec 2026 02:58:40 -0800 (PST)
X-Received: by 2002:a17:902:d484:b0:2f4:98fd:922b with SMTP id d9443c01a7336-2f771d46757mr15369435ad.6.1797937120232;
        Tue, 22 Dec 2026 02:58:40 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f746e6667esm36723925ad.62.2026.12.22.02.58.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:58:39 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 18:58:16 +0800
Subject: [PATCH v3 1/3] dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add
 SA8797P
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-qcom-sgmii-scmi-sa8797p-v3-1-eed7fbaed20a@oss.qualcomm.com>
References: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom-sgmii-scmi-sa8797p-v3-0-eed7fbaed20a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797937110; l=2850;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=51ZJP0IO/uCd9+UqvsyiHYnkWjOzeb19Ix3ZbXq0ENw=;
 b=wEaftk3E+FJMrfZKqqk2bjBOydbC8ogS0WyMN1rm/0R6V/y2inXryyasvUrzryNlOfHT9Rns7
 wL5p1MoWfAvAyO3E2J2U3+g/Ynmwszd4q/bz/+6nqsAVecoT0gA+d06
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Proofpoint-GUID: QvkUjY1iWmnWK84RDPkpxp9nkl-jJhNw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfX74+P+3hpmklh
 a04BqOyAIBsQyzNbcwsFifiN8+r0+PnkLn2qtDenhWzDGFcqMxM4vwyMkw/p0Vvtm6IqiLdL7JF
 iUJRWnJcbAH5Uy1z/6pdoarwv4Zl33he9H8cdGq1yV8PwawBexPmcL1hcYfLLnr7q8HXgIHhv20
 Phd8C3jGLMnJ9GNtJcnbBiKZdOwUidrkrLMdHeVhzESnb/lCy49C0F8Ay9Fvh1oGaxxf1GtbbBJ
 mcK+/6cDCZeK6Ss5VMD6bzNebzC0F93+UpT3JujUNcpvftuG5grn6+54ksXlw02H+WQDOGFZ9VI
 eEwiBRfu+BdhnRUPdTwIt+mkfN5v0F6dj7Bh0jtW6TXTk2Yd/3EfNOAKHOK8L3qCPrxnoE6WHpJ
 j95v6ZdYgZuzq1+qg2iuNWwsI3MLQpmjkbaVN6h0n+H7dpqmtKDyLC633VSXb8gQiTjWhFs0mTM
 0WQqaOOEvaG7MB/8JOg==
X-Proofpoint-ORIG-GUID: QvkUjY1iWmnWK84RDPkpxp9nkl-jJhNw
X-Authority-Analysis: v=2.4 cv=Sd5i5fRu c=1 sm=1 tr=0 ts=6b2a57e1 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=cEEe8-twDia8o9xtgNsA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyNyBTYWx0ZWRfXwYId10wuQjSm
 uxHQgA5EMjeOUVhm5YadhqP4Lq7YNwatcoJD9x6lQApMA3yC7P/P6pElTwSJBxx6T9eM7vGAPkZ
 5FOnnb7FAhw7b5IMSJIT+PTrbbchmpM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 bulkscore=0 adultscore=0 lowpriorityscore=0
 impostorscore=0 spamscore=0 suspectscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220027
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_025843_199398_AEA57109 
X-CRM114-Status: GOOD (  13.71  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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
