Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B5A9606A69B
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 13:09:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=NRIJgbI4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nTxOuAzm;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CkSqtj8P
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YbHBzDx+3MKdWxlidIFjSzImT80vTVx2nqL4voKP4j0=; b=NRIJgbI4qBoG7OSWZvNn/I+SKp
	CGSL/5MxbdeWZkNjiNmEJlVs8MqqDP5NZcRAV9r0dz4x/98fNVC/Xy1lLwfLF3kd/7ndJcu0b1ezC
	59bx99xCM7QZdIBs7kfnkabcpLho7jJu7wBIR3B6qosboxMJ6vQOohWbk5OIGPA5xOBegB0gL48JS
	eY73fQkOn82IQV8MrdM0frAHOkxieDTF0QXrnRqImm3DKZLLlfQqmZkiDAqhn5iuQL1vs0cCTeDu8
	SREJXsml8LJ2M0eUkj1s5MFH4mNSiBM3WBsGhvQuLDr6b7ZLKYDyOePZ2hP0jiQ2M94KdEb4GxtFg
	uj6Rd7VQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXid-00000002XYi-1IoL;
	Fri, 18 Dec 2026 13:09:56 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXiW-00000002XVa-2QVd
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 13:09:53 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6Wu2620400
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:09:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=; b=nTxOuAzmBhwP3msm
	z9ebQIPTpdZbJE0M3vzREKazflgLl3SVXqBZnshsyw2ewigIpk6qgSEH7RV7iqrt
	r1Pv91ndHZa+jVynJ591uxoAXGxllw1qzt+L/mKFXZLv0SkFQTI79bIg3bEm4phE
	Te5w25qJEf/LdWK4J8k/0QTFeHXVu0FE2aXICkpfiHJkRMlBSUD2v+mOGqk5ikSU
	A+X89nrbDjB6LrmUw65w7y7vEuYtHjfVDsjYdhDOFCINORRCS1aboYx6+KtUGIa9
	Kd66izjnqkyn88mUezyWHseSSSdzTMJVXrJtpKDYSfCqzl15PfQqndvpHqwRZtyx
	a1SyJQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7abtrx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:09:47 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cc73895c7d5so2410036a12.1
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 05:09:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599387; x=1798204187; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
        b=CkSqtj8POQ0M68vD6yGTEeCPFC0I+sJZaCblo0UWL/lSSWgXMaVFaSNPORIoRNQ4lw
         BPSDZRx3QYNuVYy9NsL9HgQYpTwRJmfDlAQIUl3ulknfjyS2n6SNtUlVtltHuCOzqp9c
         I8fBRPY7/5IdlIJvhrxtpSgyUJK8iZBlnTaJZgISnXn6ef63xYOKML0GhbPGDuH3CqLd
         EWnkXklUZgWcBRs23tRjs3kqzin2WFWjLLaAA0LaB9M0r20wdM3oYX4WAQLsYvzGlKDA
         cDQddXgva/totl1izPWx7Iq/Fy7n9ErSsW4AV5UXsx5Jk0TJ2LNeXwwgevpRABjO6EPy
         M31g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599387; x=1798204187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
        b=EXQqdsmu2IFNQJ0r/2iGKqybV0gdq7E/by7utL04YE/XeI+35Ixj0zP9UDd/dutwpI
         8GIWT0TtcKv/f44OoU3agogKtQLQCETshtprtMV3Pl7inTMQ5qhORkH190kZrGlUUVs6
         6JdhQ0iR6yMdRC73KVLi4vAAypShplZhA4mZ3xHccdE9+faSOHAi6Xc9ioddeUJEwwQ3
         EGOWFT1urZ1nZMK8dKq5QlbQOab9cK/8TclX7Uan4HXJXa+HBJf5FqUDhvvlqGsJ5bUy
         odNINonbNNTdzDzgBGFSs7KudsTD7raKZl8FkKzwDYk7UHJvkjWjnE0lEvrDTlJioNIR
         69zA==
X-Forwarded-Encrypted: i=1; AL+hErGsa9naYqs+mLP5VH/Rra7dyTfgcMzgqSMg/OQhAMTixnGL/6S7fM8YtYmRECqQeZJqnXgPg6Hb8m0=@lists.infradead.org
X-Gm-Message-State: AB4q+uGHZ4tlrZDqteZwoyJwPViUmwUjHOeUXB2WbYuTU48jr65QkK02
	0FTMl9BD+rrnv4SeKe40vXEtyot13sIZ3FmnoME2V4DX1aQjyaWAwmThZrWMQUv1X7Gs5WnaThz
	0OztCcC89XfQXNAp4Wj0jDC4VjaEyEr7KIYNnXlI+REAIFWnSFv8TlK9S76kP6hWe+4mr
X-Gm-Gg: AZFdTZc+vEhNhZY3b+BBzfowoxygsS5/I+0JRjSnwtw+K/6qd9WJ80yxv83pjYY0oXQ
	mLiw36VZbAd5PVoBO9889n2zb8c7zv4QDc4yh1sJtDyfUOWTUNCCyjPy4x5tE9/ii33nFQykWMp
	vKXwG7rWF/ToFiGafP1FWhAR+36v43nVqGoQ/NzYicjILTdSxhO0o0SbSXA7/BrFsdtL11cmyJw
	+cuVajbSrpXiyfK4Oa27ikkRv9k0vpERmlgtF7Sah4COwuIM0OvguXOXtnN6M+BONF8MkHfepmX
	4KnVFnSk+MYIPyTued4RfXOhrzIWc0/MgjKW5srdjJGgOaF+yOOaBRluVVj3HN2jUkqFdU45g+F
	47Km2/X3AkeHJsMfJz9OD8F8/+aeVG/kkw2Rpd1CJqHnDhpZOIQrsCEm8XltENA5zUUmnU+V8gf
	tTGQWLc9QWZXo=
X-Received: by 2002:a17:90b:3e87:b0:3b9:5cdf:e7ce with SMTP id 98e67ed59e1d1-3b9702e051bmr4137992a91.64.1797599386615;
        Fri, 18 Dec 2026 05:09:46 -0800 (PST)
X-Received: by 2002:a17:90b:3e87:b0:3b9:5cdf:e7ce with SMTP id 98e67ed59e1d1-3b9702e051bmr4137946a91.64.1797599386063;
        Fri, 18 Dec 2026 05:09:46 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:09:45 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:38 +0530
Subject: [PATCH v7 07/10] drm/msm: mdss: Add support for MDSS on Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-nord-drv-dt-v7-7-4c8863a69d98@oss.qualcomm.com>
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=1045;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=S2IQev/pwLj8ujwj5XozVkaYXQb5Pez+20V6ymVyKiY=;
 b=CrdCTINmJ7GhVO7PvJdC7OZeJSFAW/r2eJz3zFQh6jOREDarg2KPdIKJhPMfd3ZgKktm+RAmh
 QQK7oYWwNupDwW79SU7PS5l5rOzdWoLUV+dh9Wb6RSqhF8MAQyxTUou
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b25309b cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX/+ZCwRR1MTgW
 hPN3FGmAkuZC7lv9ZuHDVQjJ7Sht858oa0SLnp1WVjy1+SsbUEf2BWIRcWWnNeGlMUmAK4SUw9F
 Nm7TNAm5Qse6L+JnqiXKaM52BtBPhOY=
X-Proofpoint-GUID: 2k1dkMlW9kOj7huraJgh9BPX1IrHQyfY
X-Proofpoint-ORIG-GUID: 2k1dkMlW9kOj7huraJgh9BPX1IrHQyfY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfXwkehbtbPg4te
 n3Qb120Rh4DVz8TytrXK0ISQ+J/JmO30nxcmkcSiwysQSBtmcY7iBMDma7LlBrkP+rJ1KBUT9T/
 kP6RrGBnZyNLhOZNX5zxpcKyxRrChdf9iepGCKx1fWaRabuzYNN+1ciE1pp/UnANLdNx0KTofn6
 bJRIXzq77GKhy+ZIspOu9myQFgp+oUlaITwlQ3w6XD+hEkTrkJyXNPFWbS+i1rSf5wYe0TXYGSq
 3oz2z17pfx21F9Mgd224TeByWBNQpNeh6QHApnwJ7h9iiHmFtaUaNIy3QJ5Sz4LKly8m7sesv0I
 AzZ73yGUzh3sfF49HclfkoFr8slM3GQF3Fcy+lSFVpEo5FDutQzyfZGIoBGEWQ3D8nNSgc45yCJ
 99BAQQQHnUx71Lrgvt91m4D0e7KzyYmZVrBlzYJwNBFXHZtlcNrKpFaUfU83xyxF7M8OWRc66qz
 HYN5b0QIP2uVylfqHkw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_050950_456311_BF88A48F 
X-CRM114-Status: GOOD (  12.19  )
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

Add Mobile Display Subsystem (MDSS) support for the Nord
platform.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/msm_mdss.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/msm/msm_mdss.c b/drivers/gpu/drm/msm/msm_mdss.c
index 8097e8f9144e..9d8a274f7556 100644
--- a/drivers/gpu/drm/msm/msm_mdss.c
+++ b/drivers/gpu/drm/msm/msm_mdss.c
@@ -547,6 +547,7 @@ static const struct of_device_id mdss_dt_match[] = {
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
