Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1075C606A32C
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 10:37:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=EcRyf8V0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BwiKMoHR;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VsoxJtih
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hrUNfuM4Ft/Dp0amrvdIqPngzAiVlVNkUj9xwZ+msXI=; b=EcRyf8V0vI4FGTa7DTUHPaoWhN
	9BWt1D0S09PP5mBl+cwTD1e58oTQoxmpSfu2FwZhkUXbPFyLcOz7AHLq4T7MMl2BwqxVpUeHTbQRA
	YxEV63r/if1lUrMQ4V+EkXXtc8zVXmkn8XUKeVZoCzxxOMKzOYhOQ2l4FsKAj6fF3AGcPiOKip89g
	B9kE9HRTfR/3fhn9DepkzEXFkglDXGKHaglJYSSqDCXJSBLJRNkOSenyzZTIM3h10q/SID0WyugHX
	K1P+KInhaEZHl25s2nmfKPkZIdH87UQgOHxthtTjEKve5qCCg+f4CmnZ9POg7VcZay5NHF0OgimT1
	pBIF/UAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4C9-0000000EBpP-37lI;
	Thu, 03 Dec 2026 10:37:45 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4C4-0000000EBoi-2JIm
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 10:37:44 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG5Tk346267
	for <linux-phy@lists.infradead.org>; Thu, 3 Dec 2026 10:37:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=; b=BwiKMoHR6Gw09zrw
	qM60vFB48z2INA9+N4NSIBfoFZiDX+J1VC0WRdfiCkIQray9wHN6Yda1/SuTmaev
	2YXSfAUs4pbB06FGG+mVAUwVJTHurPIExI+JT53YWFV6bEZKddWBpCSolW1SYkCW
	Koy1bJP/XH1HgvJacr8Af5kOQaI3ZuQiXXxnkGO948xdRwTyiXr7Da1fDxMeGCvm
	KEPv1V1kGq6cyUrDirC70TQPHDJ0oGfDbZZv7f0bBFGfK6pNn9ZgdJ4XyDwIDMLq
	Dj+HRMUCUHW9kizBwv2GQRD9XLMX9eEVbqBnx+9lgoSQsheeYZRQ5XG9yZgv697a
	gHmazA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqh5sb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 10:37:39 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb8e8bccdeso8173098a12.0
        for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 02:37:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294259; x=1796899059; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=;
        b=VsoxJtihk3yv8gs4/lB+TiXGzHHkCboIhLJNb9lJG3TYQRoiC04UmjXC+NGA8BDKWH
         Bd3YZtiFqazUsSa6zzkNkZToePfvtyRHZv7xN0uYvay6bLbwPafCCQqkjmQrJFUnmEIe
         9pPDfBBt9CmiPEjIYovjRyY10HregPNSgnWunXnUfbXs4J5YbIadsRTTpDw+469JlPbu
         1uzWhOg38DrMUeCrFx2QHbB4hH8JXtr1fRaGEc+RQyPfKFGXZv+dQncsYqyy7d6ETXh1
         EQZae7MbUmE9ECDYpRmvPvNF4RLTVbqjYwgwSzctzXOP0V9bGWIVceDs/4igG58bLKog
         Bmdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294259; x=1796899059;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eiucA+wtjzHIfQz9RvwaXxBQzP8Dhf3ByqiqoY+aurM=;
        b=hUEl3zUOYYfDX3rXcBTW0S2mng0ZpVjMF1d2SfZCQmEawKu5USK54o7iImXIMgo6tP
         huo4KstuWKLivTSw2FAm4hq30pcw5UCmFMtIp92T66IKOqoqrNM149Cdl129HFPUQpof
         LVsSlYYb+4C/RvqAlo39tzjy7DxfMiuBt7ypwCQobY3rBvvIQcirCexiF5j04Dj6cgrb
         3JuP84q0JJKno+cvTgRdULs94j1IzndFVuxctnCOsngKkKjh1SMrnSCjGH94mr+3slje
         uPo6Jp+6C+DII4EEHY305szACDipOiS/jtt5ITbxvb8fVFB9Q6k9s5FBIRQZn+fAr/wh
         GxFA==
X-Forwarded-Encrypted: i=1; AL+hErExqqc33BNaN9cQLgz6j1oRhvY5hEM0QSEVfmLwVg7AJajxYDGR+qzXQl1p/Clnwfvqh6w8OBHuDYU=@lists.infradead.org
X-Gm-Message-State: APuU4Z9BA/fx8PeX6UFJ6A2VDn/wBzaRjMAySqIWPwnJirSGrVM9d1Ro
	MYHMQ8evZBo0m9dkAMFo5aLKkJxLcBuuHcaz0rZxnPOiMx/mSiGamKbKP4HkLKRD0+cIB52c5V6
	anvvvmRwitZMJ0yWA2x9wmy6AqXMkZN4m7gMahq8iHSWKf2k5/4KCd/EcC0UDd10yoKi3orvmhf
	g8
X-Gm-Gg: AZFdTZfOFg1z0IjwF0AQb3NLgPQbxYI7iuRkyVq9DHSjiZg/TjFf+9a6/P+vBvthHnG
	90LIJYFuRZ/AqGC0WL7F/9gcBJ1KXII3huJCSN47BqK7mrs3vCI/mHMZLi0BLdal3ybGZx2uo/5
	SdtT30VgQ4D19GczhI0+7WJkG6rQKlqS2l6tQEfUhkTcoUtEvkOx/kUZGxV+RQ7/TgGFNkhXTTY
	fAsF6D0ebDGieNdwWdNexMHggFWR/gq3TGMbmndoO5EkZuHp+Yynfgyikm4kDdKfTB+6nVbxe9w
	rn5FxNVD/ZS4L5POME4JGZRITctuWEvgDsqqqfJMIHdLRAtRRkT/Cy6nV8uBKdeqtTNcIY+r5qp
	In7vPBzbfYC4kA77+kxgvAYdDPE5J5GwNWeRdL2hvYdWp3Pl2XAcP4cRtS0Fl811LCkzWlINYJX
	nJ
X-Received: by 2002:a05:6a20:6a08:b0:3f9:3f64:9b9f with SMTP id adf61e73a8af0-4014d2549c0mr51207317637.25.1796294259267;
        Thu, 03 Dec 2026 02:37:39 -0800 (PST)
X-Received: by 2002:a05:6a20:6a08:b0:3f9:3f64:9b9f with SMTP id adf61e73a8af0-4014d2549c0mr51207273637.25.1796294258765;
        Thu, 03 Dec 2026 02:37:38 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:37:38 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:17 +0530
Subject: [PATCH v4 07/10] drm/msm: mdss: Add support for MDSS on Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-nord-drv-dt-v4-7-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=978;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=cUv9ygkqVGKsKi0AqbVOUesQJiSTwCdwgeTcXPt+zc0=;
 b=NQHFvP1IG1bFL0Vvtib/Hu8YSzOKENdvRKzrL+EiVtZj18pcHaMi82ycIvTfqbKfkczC6nND/
 KOiJcNn4qJiAYydK24cxL4zjbOqvpYVPGAXhfSIUz+Zirf79bXXxmg7
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX15Vo5sDbnxIv
 dVQm2AKjsxYjAGQM1k67SQgsjBqJ4My++oZr1h0Z72dQ7eKdf0jTN4DPtp/Sl+SiMKHzsQnrsP9
 hXcIHo4C9jSI7otHHlNlpJt0gZM/m6dxzts7cFOt4eBAYTGhh9Xki+T4Fa0hoUbv58MdZUtZ0MZ
 JTw2i/Jd9SbWY0h8m1PMhaz20E1WBFCZsyIhcIK0Z+8k0PJv0SVSEPaGrUyerT0ni7PAilwF+LZ
 EsvoC9NyPX/E6GqY4VzeIBiVhLF7KxKclzwHa6d3tJSDMoAhZQxXpHJo1+vqJVCR/JFRF8/llDs
 I5JQRKEI0VKbcjH2AcPEpc7NvwSrO4du8dRVVs3ld70rSRaYhZQ01VhImeS3S1edxjAiM3kTYr+
 MBSzZ5nj9Y92JwxniwZRXZmZr+fNI6UcWD9yle+vOhIjuRY2YULhYAQ8R+iCb7FRKyoaTCtzqoY
 s/Iq+2XgGtOb2SuaPow==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX1ivMojcAaX+m
 koN6VLoLnay2FgHmmR18SZzZsSPktjBF9WbCDDFkLFm3N/0DHmy9BkzN+8kvOMzz8NarulKLxS7
 HCe7y3a430YmTEcqV4A3PPVlRcs3oYM=
X-Proofpoint-GUID: 7xm1a8kiMx5Tn7rH5ixccmneeeZjJVVO
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b114673 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: 7xm1a8kiMx5Tn7rH5ixccmneeeZjJVVO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_023740_616610_053664B5 
X-CRM114-Status: GOOD (  12.48  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Add Mobile Display Subsystem (MDSS) support for the Nord
platform.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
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
