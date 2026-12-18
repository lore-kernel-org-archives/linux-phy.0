Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BEEF6606A6A7
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 13:09:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=feyjeRIw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=M9Sk4UT5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=exkKC5HZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rCC5BOWjpHDaoBQ4AUkuqCHrC/esO1lghDZY8hQ1YKM=; b=feyjeRIwV7RBOYR7xPAV1QrR5m
	Kqh098IsrKi9rZZNE7pfQe0eEEMmnnAeNNMF499Y1vzm/Kw4qLPebpiYG47DNcahGUYsAy2Wh/pt+
	3GHJkDIFK9Ysb9XBL5cCnY7Xm09jbssq6thbXI3X6pLs4Z5MFWv+Wj55k+hkVdUfrpx9RPH0DstY6
	Z/SASOo6E4ly38IpxM0KNUOnY9TPuJpu3DVgR5lQAILS/Wqmg895PX6UtYkH0P+YH/Ogvcl2zVIWa
	s55aj/qbfZYFxZ2xCmaAk/GPpBajZTXqQwe6eif3NJb5s/pb+VoVj9lfFjZbPmJHOpM2BoDGkHayf
	S2Nkp3Jg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXhw-00000002XAt-11w8;
	Fri, 18 Dec 2026 13:09:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXhg-00000002X3E-3Npy
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 13:09:06 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfswe2454446
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:08:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=M9Sk4UT5J704nv/R
	fLvqv4Aq/dqLaqiTko1sf/1dKeETeaxKv7TifGaveqylu9tjdUFfXcRIpz+3bjz5
	s1WWnmY3PpvUhl8SchrRFMbPVPbHai+NufgHSw0uQEtAPIWqY5MQ6FSc7AQosmqr
	cJaxHTx/jBiDI78PbGPlJ89OPO6HCLgWHVgUlM/jtEjFN8WU4KK2gn4N4CckgM2G
	QyZkadPJHDWEis+U6RNBLHZ/hiY9a0ASy7ECWu8Ckp3psTO5xQq+LccGn5p32YHd
	jC6ZKLcDr5lskgdlsLrsRhwxkjQffV5ggzsUf/yJZfUFBIC+Jz+itm5VpORJj9zO
	4xVxBQ==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfp1n7p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:08:55 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f2304e2653so819927b3a.3
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 05:08:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599335; x=1798204135; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=exkKC5HZT/rEITJRMm5ajwIl8K9ML29KrlLJF3Ln8aNQVIpFnIT+jVdvEA9Fb+nmgR
         /QKAHuhvMJw9Jph+HL6zfJYl0nMbVXfnuWdQ8Vh93WmTbeIfqSUBCf0sLbQhXySC6oH6
         1ISjEIdgwUHC+p4QWO7FIXLTZN13e01ygNfLb22pd2ydELqKap0Jwsuh4koMDhYtj2SX
         VWb9Cx5wUV6pnzuaiZ69Sx/6dIdCVg70KGGbcxi9GFmlI2MshjtNlkcMByL7xyz1Oifn
         bt7+6LGX0OqtMTZ5EWSPi7o6euTGhPAAqvECdNWdzWXh2iuJDHb5359MADv2XmVg0lpZ
         QnyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599335; x=1798204135;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=guAqqvvK/2mKF7qR7bAk0pStNsmZ0r7LXIMMlU3x2x5GOZvK9n4QjvEDsmL/7fTfbU
         ppqXk85Eol95KNtVS67qC/Bq/Inq0+psLXdyCO+YCJFDi6js5R0gSCgO6vqakVaraWEx
         cvinG7z0s0BZYdhjHHDEkcP8Gp+u+D+e2rug8dNW4IQbd20cLEuI4VlLSpls1z1/w9L6
         zlqNpj2BZRs4QXqr3qPAND5TUu0Rq1yNWH0/0wj5/h2hdkqrHbSSrZWK49ervuxUmfqR
         posNIzYkRS6P9se5kFVedsmPaT2zDk6YQD8+QNmLA/5RxXMfLRnT7mTcZkPi5Vz8eodh
         EfaA==
X-Forwarded-Encrypted: i=1; AL+hErFWumC82rrU4gezCIfSvnPmz6NTcj8k7fxXzNUiZc5mBpWuXf/vgMIN4+ZxkVivS4CqQxPvDnn7C8s=@lists.infradead.org
X-Gm-Message-State: AB4q+uGqdC0+LC5Fw/WQJosj0Mt6OASCbrqNKjptAVPBWz2MyNSqclBj
	1Ay/LhPQStS+FkK4MeT/64Y9UrBdn6bynf3EG0D+glsGYJPdu7AcBiwlhbyICy/KYJSHp+F85cd
	Eo1sHzXgGpdXSSwvp+LG3nqLLEM1S7mOsxg1u3ehlmfP7JPPpb6H2Mh/wpD6w9iiI6HkV
X-Gm-Gg: AZFdTZcZIOQfJd3DYSja5tovLRxjUFtB8l7Ef93fSaXggdLcxpoPggETNzN45/Ue5nW
	gFL3cWFyq1yMJjv/mRGIvjrzb0o5umnN+ouQWI9P/8s7XfJOeDDYOEmURlcoYFEaY4bHz63Md+0
	kIZw9gzzffvecIpjdQa47giWrXCVIWP8C327N5yfBPMXh8f1qm8JAMSIyPSONpVVa8qk0oUXKKd
	jnBwiHrFHfGdDcwv/cZnUhOX0TwN1aKXCSORtkGl6nlHNX6zm/o5rex5Tyw9KdXPYrP8gkwCk5H
	+3as5HdOlWD0RAt4zMTpSuaj/bSNbylB5w+dl7uZ4Q94BVytKGJgIVpL7+ZYgvbDGUkQpmNrCO3
	1wIagfx/dy5hBYrdGzkgK0SfW3yE87WvifzK70KO3QBrTqNKBFoNGjsr8knMmlfNp/ib8y+dBaR
	B+cb8ATL7LX4g=
X-Received: by 2002:a05:6a00:3c88:b0:8e1:5e28:e062 with SMTP id d2e1a72fcca58-8f2124b3241mr4408736b3a.56.1797599334734;
        Fri, 18 Dec 2026 05:08:54 -0800 (PST)
X-Received: by 2002:a05:6a00:3c88:b0:8e1:5e28:e062 with SMTP id d2e1a72fcca58-8f2124b3241mr4408703b3a.56.1797599334231;
        Fri, 18 Dec 2026 05:08:54 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.08.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:08:53 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:32 +0530
Subject: [PATCH v7 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-nord-drv-dt-v7-1-4c8863a69d98@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=gTh+LSLQdx/6LcHTICqQO6787FPKzMSCweMmzHZTv7DQxaEXb3LbUjhaeFLkQ/OhqEBVVnUTX
 38IvtH6tStPDp6oAGF+oa92HpjUAL34bg7lQLuMblh2DYzpEioVBfSL
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: fM_G2Q1ry9PBAiIld8_g3v6iLM94vs59
X-Proofpoint-ORIG-GUID: fM_G2Q1ry9PBAiIld8_g3v6iLM94vs59
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX5gwSxKTbBNVE
 bZ66unDMVISBgBL0c8qM0sV6R/stmGYZFwL/l4RLPi7iZHjwptKSU2z+lQ2EGHrHOnwoi1KOTMx
 vqEoIpSdmBz4Xg5qioj2cP4/tLooeZyMgq4o41moXhJtbUoFYbz8Y6vEXmkubGrmiqp2Onxjwcq
 a66hbPWLbUGbUr0E5/3UDWeO/sjSxX/7KFNlGJwGgOIvGX/Z6EpE30IPfqSMaYoK+4NXVX3Ndri
 fMcYc6ijM3dYCJoID65nxktmCl52/cQxf+pj6FctoDjXz+iYGgcUgFbapLLJ3PcJXQDAB2LdSHO
 Ro+fnMRaryT5aZGPwrQ5eRglxZElzY/60XsuFV9hRChZ3AMhvp+z8kJlu0Ts97qlPymEk5yhnf8
 eT2cf+BYZE5X8Ysxowrj9KGl+K3oi44A2jauDxJwaHGguannb+Sg1vGuRURZquaNJ4wILN1bCIH
 2OAAeZpQufUc6JTEHnA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX6BtDrlNcn2Yv
 gM63HRm1SBY0PL7VjKbPRE6yh3wNr8Gdh90EUW07kXBkG8s7umfRAXeXLSWBXT0rxVdXcZfxavG
 9A/i05XfM1eqqIgej5J+yCBy2jhyKpw=
X-Authority-Analysis: v=2.4 cv=U60Hnuru c=1 sm=1 tr=0 ts=6b253067 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 priorityscore=1501 spamscore=0
 impostorscore=0 suspectscore=0 bulkscore=0 adultscore=0 clxscore=1015
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_050856_972663_31893C4D 
X-CRM114-Status: GOOD (  10.36  )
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

Nord relocates several PHY/QSERDES registers relative to existing
SoCs, so it cannot reuse an existing compatible. Add qcom,nord-dp-phy
to the compatible list. Nord also needs a dedicated ref clock besides
aux and cfg_ahb, so add it to the allOf condition that requires
three clocks (aux, cfg_ahb, ref).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
index 0bf8bf4f66ac..0ff07ddcb76f 100644
--- a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-dp-phy
+          - qcom,nord-dp-phy
           - qcom,sa8775p-edp-phy
           - qcom,sc7280-edp-phy
           - qcom,sc8180x-edp-phy
@@ -74,6 +75,7 @@ allOf:
         compatible:
           enum:
             - qcom,glymur-dp-phy
+            - qcom,nord-dp-phy
             - qcom,sa8775p-edp-phy
             - qcom,x1e80100-dp-phy
     then:

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
