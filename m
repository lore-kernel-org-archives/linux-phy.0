Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A9E606A331
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 12:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=A7d2d8iF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WcIgQJIe;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GbNDQLDz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YbHBzDx+3MKdWxlidIFjSzImT80vTVx2nqL4voKP4j0=; b=A7d2d8iFLZlf67wTU9zxKI10le
	DAW0Oybb+bS8TzJN52X/ar3fBy6pPocLEfZg/r00olSel/v4/h1+YIf9ezbXuTtAoU50w54+lI7tK
	AoViK3ArFHV/iTH0yvtZxKnR31SwK+SXcDoQ8BXukbumZIwQ79JOmOJ7Iv2gCxIz2loARUU4M+9KY
	bwr43T+3jpKoIsHQvXbnvTNC0CFApoUlbttwHp569zFiHTn+ZrYpCx9iYbzywDrGKJztfyIDp560b
	2KB829qICJHGVp1HfES7DE3qnaEuBwcqFfj+k6dcNjRjhHCTNduUxFGdBRz14d7ZAerKoTrb2CX/E
	NA/ht23Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXCz-00000002QlF-0G5U;
	Fri, 18 Dec 2026 12:37:13 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXCd-00000002Qiq-3XTG
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 12:37:11 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBgAS81084964
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:36:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=; b=WcIgQJIekjo8WEGB
	wg8OAQguBNhiTTuxKY2Byyc11AmUzIxpczLueOCC/Lzy/gLvFMcDtaHEvnTcXwFw
	DH07kzk5H9pWk0Q0q1Z3VIwOE8ePNpjZ0wBiQaAcCi04u4NP5GafFJQ3KM9wEtWt
	VmbKAC9HYCzyBqI6FQ5bZuuRp/nT0KgDWUzrenjXYA+mDCqGDc6avPRBhOZrBjOd
	8WqhG6Q3VOWsHVswsazV2iSJQHsV7/YNobSl+lH2GTgYsaTzQ3jjLWESU74lse8p
	XwzfAmh2UgcY5vzy9KL1Qlo+yKNbvqLDxo4booWn0uiwj8G+9HnTGsovVxD9oLV7
	GQgmlw==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7hbq4j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:36:50 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce139d76d1eso1213141a12.0
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 04:36:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597410; x=1798202210; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
        b=GbNDQLDzgwCUlNHrJu9CHZguC0KCVr2D/QPayXvRIsEefwqUWZcFd7tEYOWWyXscwz
         Wtdoyuw3Mg4XkFambuKBPfbYaPpQVXhm7vRTqN4+XLfty27bjLdg9CqoHkKSeuzn221p
         ckU7vGg1ljHwUvil/IJWTY1MHpp7fCSceogLRajcZcymrqZjAC+mMQ800tsYSXwUxBZc
         +XMHozMgqH2Vy+5xlfMB4Pg1dGzbW/2WZRsmAfuhVQSClFOK3nmAyysdYgJSfdJwpY6d
         CTRnYQIo9/6PchZV7lsL4AERL3Ee/28P1a1Hcp5PTVCmfOpbFl+AIBTSZn56XZr5QeNu
         kGpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597410; x=1798202210;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVtDNTUzKVEhsi4f14iTYXHiKPe1XPCcrQ3uPQafi4I=;
        b=glnZUIgxAo28ufhQE2Zvmzn5H5OK170sQSnS2c7Aa6l+5E5XFpjtm++m7u0kvgHSp8
         MiC0Vo+8pF3z7D9Rgw/dMPWOwawQZyU78Y3HWM5sss0Df2+JoNWDT3AdPELRDoFZsRU6
         dnuLVCv44c2ntqohc96nnGc1gdxr48tGN4HyaF269DFptywM3miPLDNkffTuZwxr81+x
         1xZvRAn73lbMgq0Snp8XKqwVgE39ks7hGA33T521yX33tyTVPGq6IycNqeKhuUqqGuRf
         SRSpMLmwjfFtwVgSiyrtXxt9o3DRm81vzPXL3KQLb3idCihxlGJxwW2bdAFpWEygllgn
         Xjsw==
X-Forwarded-Encrypted: i=1; AL+hErH9pxDxSfybbAl5dTXgJNPKVQ1qxpa5za2zrp9jDOX3RJPoGr0zUIIZ0BRutlbQ2RoXUMaGJgAApls=@lists.infradead.org
X-Gm-Message-State: AB4q+uEkGWRJ7RVY0E83KwiO4kNIFQvfhsxMj4DBzaQGB1l6djvoJjFb
	r+Gkys+ByX248brAmfsHTZcB29KMjVyMPofLVFXk5KI9OsP9v2JEvHnClOA5ru2zOW9Jl69ELe0
	5Y43aV1/DbKPiIVE/kSCplb5J4lPeMlkf3qlOECoP6nRvNopv43MjYmIm1WwdxQmX9+cH
X-Gm-Gg: AZFdTZdE3MsEqDZyOpK2iEbGTpZlErB64hpZ9e5IzQRKYLqYYXmp0LILk/pM09aUmGT
	UpJJsyVDgrwFTi9xy0nYh0eDrPmWMpU8M6O/fdplF+peEwJMCFXKXFtDIjI1W8H8PohbPLHwEEr
	qcIxFE31ONnEsOc9MZCKjZ+xqUNt6QyaSpps7L7INBsDAtJf9L5jB9ZH7SZT/b1TUhilWnjFqJA
	5+dp7xsjO86eUUxz63HK6u4+wbStS2Alq85//nDhp1yPF2z1UuVQvm4fcgzPxAg3EMH0sP8hUcp
	qkpWWPzGP8Yj4+7n4eOgWiUnVngA0e/fZiWHQAXHJPYqf2HVw//5nYAUGiwqLQ8Vh3ncud3nV/B
	1xyrYKEWzbR+K7dyjAd34zWzO8dbd+hcJbjnlY6JJF3u3eoFnYD2iFaDPYctmE/gXNlKFaZIzwo
	Qs0HWphHwVuCM=
X-Received: by 2002:a17:90b:2e41:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b970235c68mr4563101a91.24.1797597409718;
        Fri, 18 Dec 2026 04:36:49 -0800 (PST)
X-Received: by 2002:a17:90b:2e41:b0:3ab:36c4:b4ff with SMTP id 98e67ed59e1d1-3b970235c68mr4563053a91.24.1797597409242;
        Fri, 18 Dec 2026 04:36:49 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:48 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:42 +0530
Subject: [PATCH v6 07/10] drm/msm: mdss: Add support for MDSS on Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-nord-drv-dt-v6-7-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1045;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=S2IQev/pwLj8ujwj5XozVkaYXQb5Pez+20V6ymVyKiY=;
 b=hoDINEdUJczjnDhJejAS/xBTyLxtb3K1XP7mkHxWp76iBIip2ije9scBcCMR1uZQolo40NHz3
 0GM86hQnP59A1xXtsuHAIKXIiIO/kEmhkUrCIyI25p7aKyxT8VaN3Eo
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXzNz+kPMZbk29
 M86OM/OS81ZQNlgNk9bX0VWaXnJPPNfeUncR3g9VoA7Dtr0HMTGBn2H8YBZFUQiQdqNUwzdzNJQ
 +32BBJ6xJmwgnjckvg5XB0B/M4whZFREgpSaQQmfXDCGOhM4L5o5ybBjEJbfCrgZbJXjGByIAtH
 9bu3xTo+4xhsyqOQbewviCOsf333BpBshL41ggQK+D1R+66fvGOmZ7TyE715U88ArOoJucRpwA9
 s8sY9jP9NFebdm+A8d+Ql06VzN1cYmYqnXWFoASNqVT9+FEEzv0OmbsNg3YFOmv57c1d2a/F77Q
 rXL06UN/pS/EElejaIA+Ko51Z4k1C51jbk2/xTmSiabY0xvd0PGGD4smzdTEIx/KTYTD/wuGHdl
 3s0WpsVbENcGZ9rfM9u2MCDEpuJxkOenPQ4UsCp06qBlCm/s4WzhW6T+kSSGBwKlbmQb9ASzMgY
 WUXze8Zgy+5IKAkCGug==
X-Proofpoint-ORIG-GUID: RbLFtbqSbcOI94yUuceJ9ALhaEvXDDaw
X-Authority-Analysis: v=2.4 cv=VOVIDNPX c=1 sm=1 tr=0 ts=6b2528e2 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ikCT10dxFQO67KJDykEA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfXy1JjBqEmUyrC
 DYqifIqivt8cugS/LQM3UN7b7s9znTNZBwPzdRWqO8Ct8WvH+ppL9Ln0+B38Qf7boCT44bQTup6
 z5RDCRJ09Y4QgCfnddHu73rS1Jer5ac=
X-Proofpoint-GUID: RbLFtbqSbcOI94yUuceJ9ALhaEvXDDaw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 bulkscore=0 suspectscore=0 adultscore=0 priorityscore=1501
 malwarescore=0 lowpriorityscore=0 clxscore=1015 phishscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_043704_999288_6D1FD3E6 
X-CRM114-Status: GOOD (  11.96  )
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
