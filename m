Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CE8606A6A9
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 13:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=2/QE2mLy;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TTv3PGcA;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IhlRvGkx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IjHweUEXFVaPUxvapFfegv48GvsxhLZ9wci/AEhOHFg=; b=2/QE2mLy2m/C0JBbawisd+BJlQ
	+fO9iQijgqCFK5HfMfU6t9ATXhH4vHVzdXQpSP2r0UALV4zvmaysZLGqWnISpUHIzOzKKrnwoTLdH
	1FyZotMpQ1MKdY9gsLeSkc0wf+VYYoiSl8RaYDfW70w4x2la5FtNbG5WUCrTV/ZPEt5emUovShb6+
	ACHlblq+XSmy5sQn+BMHEV1XJpnQGO19fpO719xORQyCoWx7PPDVB9TXhsm3caVFOdln+BjzxxcPU
	MGbxhZNOcWKbpPRz91wWVwIydrugCLVxX6xZEIKkVapHPFhUTmuHk/yFaWemKi7idPmnbeLn/Qhqo
	0aDUBUMA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXhw-00000002XB3-1y54;
	Fri, 18 Dec 2026 13:09:12 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXho-00000002X5P-29L2
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 13:09:09 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfdUp471321
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:09:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=; b=TTv3PGcAIcxPgFM6
	hJtb5AQIWiquDK0+VnpKhYmUbOsgaosrKkUYD78qxFIEKKNRWtMaG5j2rcMr5cVO
	pmLAgvf9zqnUsTQjXIEutVWYiQEE2eE6ywpZvzT1Ag6Qv7JkDVtZ7kqSCryp/EIl
	veKouwVUbKbGBprso5HDd2OHfXELUciEswBVTXMmfi5HwPLB3JsF74+AdYEpENsI
	dMfLCLziJKai4zUDkbNxvHkUySfzq2zZ+WJLRza6Q2m94shAdsdJ8P5tqbwEZ8/a
	RFR3Xe8nC7cmJYe6iOQfXqoNRqufmq6W4WHCU68Dnp64zAQ6f9xXgUJGycVgOnSv
	jAJ1gg==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmwjpa3t3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:09:04 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8f2276936b2so572861b3a.0
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 05:09:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599343; x=1798204143; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=IhlRvGkxGmycBQsQ8uxuloqjeiokrqHiPPEw8OcXXES3zwPK1GVKp7dT5QGLym46Vo
         KeRTEX8ZoYU1OL0A4PpqCPjv/P9xxJfhh+k4BC+5voGL7OEv8cfQR66g3iT3xqBs/IeN
         DYAvtKwahNCM/8m3HqVrdrjiSZ1tiEh+D257iEZTnEOcgZOtrM1acHCA97ANJQbG8cap
         gBwQLuylg7OcYmBKLTJiezlhYSyLMrzVomyDPxVqTebkEmY2Kv+DdNv4BkPdTdsuR6Ur
         2gbFKzmOJZCnzEW/GOAblUjhZA15aV6TOxGnj5IyWBXtsbGy6aCeoMFLLt4lX0KZ5Pxw
         mgng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599343; x=1798204143;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=D97JoFpFWyZMqYGc69Bu8Cpp5LHOliRORK/TB+kZMiStm20K4ZgSIUhAZy6xKiV3Lq
         Sh5F6us6R4CGLVv64t+m0W90R/GBIqzsZhstVkalupc9CmMhBLD/srYVr2hfd4r63aLL
         KzKMGzJrdVJFdn3D9YM+rRuvIC1llNiN3QCtihpCGE//Srjqyfefb/c5+SAkt5F+eGYK
         J9rIWLStVLGUpILCSAdef7niDwXxNP+dG3FvFUeuNfPzkaD/67KZwGcrt8RQPHTmPhW1
         Xtr6gjRsjnxTfjWXkRQbqA0LnLJOGDbPl99vKgDGapxWN6kVUCRpa+otweMK763QmCzz
         U5Qg==
X-Forwarded-Encrypted: i=1; AL+hErHdtaoZLguBql/PBFges+Y87jruuHyxY6rNca09ZLSQiacuRX/eFgHiCwAOlqX+t5JeX9evF8k+U2g=@lists.infradead.org
X-Gm-Message-State: AB4q+uF5lMbOqYH5edhWW55n8AGa3OYJB3F3I+0BJjlJuRijZIV7d4qO
	InGAvFOKU20vPdlGXZYBjCDOC3PPQyFCSevwrdqbF3pLR+/zvr/mzD7qvZF8xsb9mhCUHdFlqJ2
	GxOlJkhOL1M/QQ4wqTJP5jVpfGLGI3mLhMkreCvqkJiXCGASyBxFemh3tXW1I4fSOeYiQ
X-Gm-Gg: AZFdTZefQebAXb12+NoY++q5g29j/P0annEQDcszm50sdB9AZj1ycToG/vnyT4Ium5I
	/etx/xDhEhN3pBxCJmFtqBf+PByl28JBOVAaD5HiU2IrJ7VXxW8WM52+gmQgPVMqdBUV8Js+Jqs
	GBPyswUA7KYbxQZVfNAeU83yrK3YHTgUZ5rofJwbmGY4IZR7J3YnDlY8hnuiCvLN7hHhNbOakht
	+9dMEzpACP1hK7XskwD+irDdSFu0iwZEN8eZxiR8hMl4C/bP2kuv4aAX/YmHpB3foAhyc5qMT/P
	tHZmeRrrD+SSgZAWUxPLKO16ujh5Zjnypn1Odyja/1lsavUR+Jaq/FkpNlfOGj+P70C/aAE5iBN
	hdxZw5Oi2zEzdZnK9xHsWo0SpVaSyGMWmGA04fJOJAk1nflmlpoJB8swrIDcc3GIlVV35iUjSN3
	oHNLqv4Hfgb/M=
X-Received: by 2002:a05:6a00:428c:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f21062fabemr4690505b3a.18.1797599343250;
        Fri, 18 Dec 2026 05:09:03 -0800 (PST)
X-Received: by 2002:a05:6a00:428c:b0:857:72f8:dc91 with SMTP id d2e1a72fcca58-8f21062fabemr4690446b3a.18.1797599342712;
        Fri, 18 Dec 2026 05:09:02 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.08.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:02 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:33 +0530
Subject: [PATCH v7 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-nord-drv-dt-v7-2-4c8863a69d98@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v7-0-4c8863a69d98@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=p4iAYVe7hv0KJJ/wEFjbBj3b17PpFfeA1PMXLtaW6qk=;
 b=ktYvlONEOnHJekbw6eL2Dv+2Xr7L3NK4AhFLqU800fYxCCmJZCheKst5E/jMPXJ87FSm27prY
 GqurG3GcY1tDwPxVx5cbYhAy9HlGuJi2vDrISAB23Lax4N4qn7ID1LQ
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX/g+6aj7mekQT
 vCI0+UfIzLr5DKyknnMAl+W2i6NfZSaNBcxC7T/8Cli164XHJ/DfGR79F+rwNTiOKxu06lyWHyG
 r+xGjLOf+WnIIf0GPp6m3i2ZkLRhykY=
X-Proofpoint-GUID: 7uwhJEqZaJC_KNOJIRwadDavZ8qW2DSL
X-Proofpoint-ORIG-GUID: 7uwhJEqZaJC_KNOJIRwadDavZ8qW2DSL
X-Authority-Analysis: v=2.4 cv=XuJvqlF9 c=1 sm=1 tr=0 ts=6b253070 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX4EotzqAVEr83
 oLpjvuElLcWhxLBkT9OaxNLyAX6nX13O+mPLPdsvld7vG9Go1CnXgeO67vcIAZT9yIny2Q5bfgs
 4jr7srWff7CgKSYWV9Z2+DRgkE+kSNXt0hkaT+F5EDhotO7txbW55DfBgXNSlqkQTkA2tAR8u4v
 3W+iP6sW/lshLKN5NOt7/kj3xYAQ4bRGxL67TAtBfnJM+8QBL1QBGlLuTBel3ZYsKJA5zr5uSTn
 5GPisOPExgqTCxQVVMz/KHsUYEhkPECSbPbCbJ1DhdRz+AmUsSA92cOSOJKjh94EBvVDmpEUJmD
 tWy66fLR/vWyK9iyLppE0T6XRaw9KE/kqWwhX+IKq1u07SUQvSy3K0LW7O54W/aOrm2gPIlX+xi
 lZwPAZer6YBHSYR8wAjWhhc4OxUDjBKtkNRDb3deLMZ2wxS1a1DALQwnYzuWB1xzYfVaa0IBfEr
 U1X3MQXUUEwthZw8VYA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 suspectscore=0 spamscore=0 impostorscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180052
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_050907_918424_34683B64 
X-CRM114-Status: GOOD (  10.11  )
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

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 51956b1691cb..8fc4f34dd310 100644
--- a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
@@ -34,6 +34,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,nord-dp
               - qcom,qcs8300-dp
           - const: qcom,sa8775p-dp
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
