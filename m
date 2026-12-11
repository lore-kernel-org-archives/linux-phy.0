Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB3B8606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 10:55:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4V0mXc9O;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Xou5r6M2;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ib/UkG/V
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Moi1A+vd+B3CebvDN5xws2esbhzVtYLnXrHaZN5dTe4=; b=4V0mXc9OOYAWriKS0USrk8t2/S
	pqS16cZmyUhfFrq5ydL9c0EHC++0QWD2d0P7lak1n+D36pydCUXJoqBLbhavmF8EfSlrlrGqm48Vy
	jQiJWEENPMzJfgwuVaN6+PGnrlDD2sO+Q9fC2WJICuLYnYeDXDfsmlweHQZqrFkGpTBv74f0GX3aG
	+o2P+QuKlo8j5sAEXqR3GaBTX9eNclshMvttKik7N074/PFB2Jn5Y6sci1Th23zI6XHg8eZGax2uD
	NkzvDEa5w1syzbFgTxy6FjPw9KuareXyQfYCx9NbgnSoclPlbrwNUC7LmDa95McoPGZ9+sK9EnaHu
	YlGQBcBw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyHJ-00000000V24-2lN2;
	Fri, 11 Dec 2026 10:55:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyHH-00000000V1A-04dy
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 10:55:04 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pAIj074114
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:55:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=; b=Xou5r6M2ZAonRIMU
	lL1H8u8RxEVdu2AdGVGJJ6ADkHPKdaJixcW4OQ5heG9bH6v9OAkM6uQZXKBt5T75
	N2bHSF1b4JxwS9FvcNRzs5OxW5GNoZMHYwUAhc3qaG/cXz+fCBTd85GHAnhW6tpg
	RDuxB91G0jLQAqJxxOdOrq40EaNuGllUDgAfAu3nNViY/oVUB66Hepn9453ShK8T
	odqhgsSh436hVADemN1AD/H+RClZ0qP3nr2hLwb3sVBzaU67L7dk7fMXlYuOHqg5
	Ve/XM6vPWOy4Ds37K0qWBqSPH9eMhyAJk1kR4SWu81+KqYthfdiKGSULNnXmJdlE
	bOSh8Q==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt9105k-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:55:01 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b49dd1e77cso786267a91.0
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 02:55:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986500; x=1797591300; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=;
        b=ib/UkG/VCdukAddVaZ47EJxl4BxyfBfFgmW/tifNDEfsVU+CtQpAkUdamxjleZXY5g
         FTAg+D38jc4IGiSsFG3x9GRuAydOgSFFqenmX/ox7xW0v4uQtJN9tcUDXNwaUtpSEGbx
         hcfTUZP2Qg6J+XU2wqt5T68WcIQprLlxHEOQKIAwPPumSuFyFh5aM3+TgKJE9U11/ea4
         v4yfSB0NWpEjkX4tr22ukMDE+6v/nMazrYChNDfvZyILx8fd1JVOLTwnTh0aDPL0XPMv
         3Ig8MZ2ZrvFtgHPrvTMGLLOcNKkLTuqoTXS6UUH21lLMMQuY5CR3K3lbaqy63+iJ1b+y
         DoFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986500; x=1797591300;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lPyVc3ebvtJHkaVnWXdjSOlYnmtQO6KouwrOVrE5Zoc=;
        b=yF2vj6EJ9f+lv8j3WzXiFXPBzr3Ico8GzoNl8S6wjL5s1SCK61QLKv8316v+Qab053
         FoFQuo2zZVC6S5ehjwyy6hyS/k6DgR+9/rqCCKF3YcZoBKBlQGJTagD++9XXssH7k3sW
         yo11xXZMoCzbs431eH9n5RgDWFrn4xOBepd3N0PS9YSlX1Ur26LiuCR//vgBqUVQsjnr
         2QeHir5ffG+YzR8kbrTp7wSvMMJvsMeECrie+9t5Efj12PpeV3B5lTqTthmOykqc5/hd
         cXELNxH/yNx9isrAvCrdWrZqVKYPdq0Xo80TJKTre8EnZ/jiUmfHbLMhW7GX1SCaeP9l
         c7aA==
X-Forwarded-Encrypted: i=1; AL+hErGnXnSAd/oI5uCX576rpWtetAniS7V12rP/uZhxvgIOQ6xSjD4G3oILFUHbS2edNhJB4gkmtNm6mjY=@lists.infradead.org
X-Gm-Message-State: AB4q+uFNoXQlz1kzyfAy1DwAYPr1AXoelF4pMuzgb8Vj18MKI1zerkpV
	4voQlqQ3O9QxFsclWZKtFowcLLakIT5O2q8Rk6gcg3z6fADTOPahH+WCdfQZNNdJrO4u4dOauuX
	nuQtdkMebAoA46hTvQIpru72tUf/AYvJGSfTal5lu40K+rwFM+cgbdCskA0btyyKyhZUT
X-Gm-Gg: AZFdTZcCs6NmMrwpsXR1PZPilUSNoMZ0cc0HkAq4K4cBr9TUUYv89o/qNo2tVKf5cSJ
	/XnFX7JWz1phXrUe8kjjUgals4CreosSnIshtAKKwqFtvnHtTpclKeChjtKlTLmP4zq+grpA2/w
	WXBJXDKgh7nKK253zq139IohfzbwZiNzuKehOwYK5IdElmRxRD5ot/LvUTrYNSTetSWWTHIqhBh
	20C0hjeDoWfPKMueqvKKfTvep03uD7Vti5X8PLFwypm9hMVapMnFrosjZ4y+9PTmFWGz3cQ9DHT
	vnLlH9yV/VKf4G2QhmKO8XpJLKZA0poY8+Gczaj+SKELu0K7Wf9oSIvzhEvpr0OsY/dNokpfc4k
	gTuNJYxoeR2FCUzOXKUlPKZHNrm+Pp7+yAIN9WaHVWJk2lgRUJOV5buFhYgNgO1vGHyHy7NCTfj
	M=
X-Received: by 2002:a17:90b:57eb:b0:3b1:ba59:56a1 with SMTP id 98e67ed59e1d1-3b8ba824e38mr1871535a91.39.1796986500453;
        Fri, 11 Dec 2026 02:55:00 -0800 (PST)
X-Received: by 2002:a17:90b:57eb:b0:3b1:ba59:56a1 with SMTP id 98e67ed59e1d1-3b8ba824e38mr1871525a91.39.1796986500053;
        Fri, 11 Dec 2026 02:55:00 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:59 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:51 +0530
Subject: [PATCH v5 07/10] drm/msm: mdss: Add support for MDSS on Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-nord-drv-dt-v5-7-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1045;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=TPerpE5ONNENjbD0VpPMST3VE3Vhdc5WPReM48stMG8=;
 b=eHxDFo5oKqZc0RxP698kwZsprmIshOLFdg51wXDz6RKCCpKiit6S+TZZy7dLBBHLrYkq2yBBm
 Wpu+EKvCsWLDnkwhc3XYJzGGfP3VuLRxE3hOWlyvc3yXl3UlK4gGIwB
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX4oXcRsDkx9DP
 GyrxmXTESDHga5YdeiSVwbqgxVMgTCH002lwIf9bATQ/z47D3My2Ndp6En1N8iBXGchcplOC1aS
 Gjz9PsrNhIjste7Ps/s4V0hTw667WYM=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bd685 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: j6uCvTmPf5Oe0vujwfSCEO9OfnCRglgw
X-Proofpoint-ORIG-GUID: j6uCvTmPf5Oe0vujwfSCEO9OfnCRglgw
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX1FXgBDAovenc
 pGbOwpRM98UJ8CGdlOVlk5XZgWVlflXvfmYqoMdq8OLGfPYf98sPTNyE7hxnDzJuKM1WSIi6vrp
 7wJruMlnF+8MHy2Fy+yj4+bBP7zd3OmTlunGKDipWhk5iJ5DNjmttYYg7ijleaTIgJrAz2Oo30G
 /t6cfetq1g98Kf9rVd8or0Qk4lTuR32Uxx0WCioGFg5YKazLScxn1gcjyPHlMBNxitXkUFl5mN9
 SZpII3xC26uE7ABjx90o9euT9he+joRvG85b/34Dbnv9MjfGKKsNSA1HayookzdIeT8rxq2BhNR
 Yam+cOhmYZabgmLy3+riYVcQEzNYuotIIaOnGif6PV2Tj69VRPyuXDyfL6nPRhTzD4duJGPBijM
 3uqeFLFMjlmmPukhJulpQaEhpJi5Z0nlZCQSXEqY77FntkFORtlhx1H+FjWff4ZyTOBP6OPy+dn
 fGx8iwucvGoQwIub+aA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_025503_202397_08B78E79 
X-CRM114-Status: GOOD (  11.66  )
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

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add Mobile Display Subsystem (MDSS) support for the Nord
platform.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_mdss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index 9087c4b290db..90bcc8c28dc2 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -531,6 +531,7 @@ static const struct of_device_id mdss_dt_match[] = {
 	{ .compatible = "qcom,kaanapali-mdss", .data = &data_57k },
 	{ .compatible = "qcom,milos-mdss", .data = &data_14k },
 	{ .compatible = "qcom,msm8998-mdss", .data = &data_76k8 },
+	{ .compatible = "qcom,nord-mdss", .data = &data_57k },
 	{ .compatible = "qcom,qcm2290-mdss", .data = &data_76k8 },
 	{ .compatible = "qcom,qcs8300-mdss", .data = &data_74k },
 	{ .compatible = "qcom,sa8775p-mdss", .data = &data_74k },

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
