Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3D2C606A31D
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 13:40:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mw3efol3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MlioFYMW;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kLvJIQpA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QgdLM8TpWWwR5fcQHi7RrHdkEYcBeIyii6f3C/OSuTs=; b=Mw3efol3ZKK2hF0vzsRXFVELYy
	CY3hRgAPDbz0W6uu4wWmZ57hIE9yrUFYCuScO6k4Nujmq44PcBPV7+WOUhG1EFvN7B34a7/bjCH9n
	1qeh/diZAzmd65cWiVrVyC9cfu2i4N/zTEZE/l2qT5L64Uk2rTdF3vDbTfoHd2b1p4/3+EOz/Hd/v
	zesh42P06RN+eAIzz8rOVSJEEKtg5rUUQK/yEaviQ4Awb/J580cROqwil3myyxHpSkC+2bKzNX+Pz
	fjlaL/ZuwVuOGGuN/EXxekAEfms51i7X9OcONDM/XefEcjxHaKO13si2TBqOkQpGfF2x7LlHb4wGL
	f5joW29Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeOA-0000000FGud-2aVZ;
	Thu, 10 Dec 2026 13:40:50 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeO7-0000000FGtX-1Yes
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 13:40:49 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9iblF3562612
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 13:40:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=; b=MlioFYMW4tBcEeqL
	9lGgUQZEovjJImekXfdZDqMOH14t0R9F4uomadDX/poqTTTNmlHnYWKdTag0x46Y
	yajd4Tf1N54CyI7U9/ANMOekv2U6xJlRYQJ3IaM90eWot78gjtaoyJQvYIdOC5g9
	6jC+YG61f0HyAPaGvldmpG1Szi2qjokdw0eOQQBqONs51m9KiVRKloLJ+v8aCCF9
	ajqAMtCM7zKZLx5TlCbaeDiX+Mm6NVPrr9e+qdVKINvJsEwuLIyWr/343rWaNhik
	Yfv5wIYpENRioYchA7bgu9kaI+090eb28k5qqLCmB768hOWWKa7PryxLSx5R+AKq
	FAhNQw==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpujuq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 13:40:46 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f0578f1d51so29097595ad.3
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 05:40:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910046; x=1797514846; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
        b=kLvJIQpA/xXc7neEXBrPmoxSinNp65Uny72s0cQQgX8ICY3SqDROnHsUFZgKYunsqe
         KZdgBrhDnkXxFh60LnhA50ewSNJVRbf4zN7pHTC0hEv3fP65ZzcWHliGXRLVzIu9RNdh
         fDWQdVeO/rBncdHZMgbrrppZ2pnsJoE+RC17xjQVioK/i80Us2kchGlmaoBxGCS39noN
         PoU6aYF0VQ5bw5YdKNsf/axl6WQumOmA62X5hmGU7ORytLBvAhpOgjxJiCGKP1G7O7U7
         +8yyqOtm2e+JldoqebnQyI4RXJ4pP98N3O1C8YVmNuTDZfiJ83HO1hzLIQt30xOI7CFD
         bNdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910046; x=1797514846;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=RMEN8asQKbx/Ar7zd/DwkqaXVO6+i/RJ4kE9Hk50+I8=;
        b=oFcFjU+TSj01T8kqOe3yeljlVmybyNDhYmOsHSqd1C/FhaqOgnmPfUvDkGvnodnzgn
         1UtWjP5uIsMHl33/CDm0Rt+DD6E+hrNi4MqTgLzJPvUbjRPYKUqmZcPZDBPBBAeI0RWe
         wMui2REFt5Dujx7exjLd7w7coAYlsX72mNlNrVHJYJ8izC0UGeRzYaA99Aq1HLBI/FMy
         V8TXCGFVfcruq5hIxMD/CYftdHspnuJNGDHvtPNSl9ty1smYkX5Z38vU6bLb1v2s0yz+
         myOgO660Ij5CcPNK1msASDMebiGyb8Ztp+8RtV5B4ma2yCWD5i9j3COWrXBRXYTL2lKM
         g7sg==
X-Forwarded-Encrypted: i=1; AL+hErH0n6R8pcdu2XdULyaa33M85lsY/7/pZY7UIGbXP4G+pDfOqVe+udpHFYyRMrWfMnW+Pa3JpHdUIPs=@lists.infradead.org
X-Gm-Message-State: AB4q+uE6hBIbcZkJivIcqtpkSzDbNzpTnd49stLBSwauvqvwWjK3iyJw
	35/DG7q7FuWDg20ijKX7272ER42wmV20E+/emcIJmCSVIL23VmSHsUarWneY1VtB9fXZZTqhxVq
	6MILMIk06dGK2oGznJRPw2EQp9KWkAS7UnHGMwWd9SKkZG4NrKkI4MnE4aLvt3vZxBUjS
X-Gm-Gg: AZFdTZevR8GLQscQ8ojwUTYrlFmm57Sh1MZLkHlCUmNXFEt9dTGQ8Kj+e4Jiwbm1+5/
	yL0VcCWrgTo/hC6gle7qv6tyJsKu2wq9k/XNHx1KP2L8xoDgmwYjDrKM3vRoW88DM/rTMog8P4K
	sbHlkfZ0CdrGfEn7Xt6zua13QltJG+i98uA6d0OjZa0rT9QWoXeo88Oq8ozXik/sobVie426pIP
	YxMwhu8gjLvI6bJMJ+P74Y1HoXNQ8o4wGYRoVQtzkN4Tkw6UegCivqqNbl7Q8h+TLVQiQPl+6Vh
	jxzsMaqKk1Nih0Kx99rZJx8lrLBcG/3F+hWMhluZ5oxwN5nFWwhM09C4fRijG8ejf9V+oR8WWEO
	dHiECqYqSs8CRgNLfx7tGg2Z9zChyxGn5XKrifjym1ERmUAiT/6qLWYahYNs23v1tqyLC7oyUKG
	DvGQ==
X-Received: by 2002:a17:902:dacc:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f42c53b6f4mr66611135ad.54.1796910045918;
        Thu, 10 Dec 2026 05:40:45 -0800 (PST)
X-Received: by 2002:a17:902:dacc:b0:2ef:d981:9576 with SMTP id d9443c01a7336-2f42c53b6f4mr66610825ad.54.1796910045461;
        Thu, 10 Dec 2026 05:40:45 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:45 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:10:23 +0530
Subject: [PATCH v3 1/5] dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy: add
 Nord compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-nord_ethernet_serdes-v3-1-ea7a25e2b89a@oss.qualcomm.com>
References: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
In-Reply-To: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=1322;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=jofsL4BwJJyig2dExkL+ti9gB3WV6v1+AVTHScqDJ6w=;
 b=e9fUcKDKpN7Ob224AZr/ThUjIuAmP40+y53z2OpzWa2clRV7OHAoYTfvw1nT6z+514SXq3+SR
 E6nV+McWxOICtHT3SGasC0/zftJg3LgR60ruKAaDKfJKAk69CNpYkJj
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX79ZUNZa5zP/4
 +YYxCSWjjIy8DZpCklT8i2LeC12aI6oKO95H5ysRUs2j+dhKHayVAuqm86dHXsY9LYfeKOLqUuu
 1NUHFMFAT0m2R7FNwByGSb7ci5ZuZnU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX9Ux6qHzEQ4Iu
 FDA1vnrQWNP6ax1q4LKJcb6VHXYEJL54WbJP0sb5Xr/TiNwvb7HuzfrV0OLfL6g8NX4Jhz3FHwS
 t2ClkZK/emSDU4ZjMPm/3kzzV1UDFXf8LUGEWv6gluYVCSVhyVf3W/9vPfvFIdjErMzqG8mYTFo
 qiSQhTcBWo53qDHfprFlsgg5foHwtmqIItLyp3lsXb7hc+I6HE7pgimp17yMprjN1olfM3LkLNE
 y6V0cr5D0Rjq1USJK80gxhDEm1ty+EI6xDdsfaRgDkgN8p/n2pEb70pmPyIjk8zmPrpko0ai04f
 RWKrXvSCOIYqaJLy3DnlE5jkpMvmWfMdIDdq1/23iWtl0TuKfe1La9xGQNTDbS8Mbnvi6X2OAC8
 T+/CjmiGHoyIQflT09QtghfMx2jdzd2vDPlK88UDH8g9h0yYeY/E0cv7hj5yCrMVFC1k1dYw3jN
 eL8Te/vAVHSMk1o9p2w==
X-Proofpoint-ORIG-GUID: XsC-REyDezzxR7hAgkEutwFclIvdOWNU
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1aabde cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=rKA-vH6nIFnrNyLHaiQA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-GUID: XsC-REyDezzxR7hAgkEutwFclIvdOWNU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_054047_621223_87F2F778 
X-CRM114-Status: GOOD (  11.49  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Qualcomm Nord Ethernet SerDes PHY. Its QMP v7 register offsets
differ from the QMP v5 offsets used by SA8775P, so it cannot use the
SA8775P fallback compatible.

Group the standalone compatibles into an alphabetically sorted enum.

Acked-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml         | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
index e573abcb937d..f1dc86b2118d 100644
--- a/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml
@@ -20,7 +20,9 @@ properties:
           - enum:
               - qcom,qcs8300-dwmac-sgmii-phy
           - const: qcom,sa8775p-dwmac-sgmii-phy
-      - const: qcom,sa8775p-dwmac-sgmii-phy
+      - enum:
+          - qcom,nord-dwmac-sgmii-phy
+          - qcom,sa8775p-dwmac-sgmii-phy
 
   reg:
     items:

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
