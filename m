Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B296606A331
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 10:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=b2K7ArQt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l0n/TnVK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Hh8K1+OY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3O6/5HVLMrWJG8kYlE7PS0b0cnChyDwHSZ+98c8Z8Q8=; b=b2K7ArQtJoR7tMhGWiRLtWReou
	OZ7csvLQX0ZRAjtkTusOGA38Yv9ruyl2aCfEkKeCeSog0FLWkAIEkKT5Cgwuw6vGUrlwnMFE+/iE1
	DlqMuvhKwmu/AqVte4F4s6bsST1TRaT4s0kvAdmS3mWXiI6tbBJigxckPc4OHmql6oQqLLRqbCMMt
	rMPm0D5Nc+HB63VKTNxCnrE8P0j5ABQy6Biy5hW4Wapf1GNt9/z/3JjQh0c4HfaE2vyNoVs4ZM/Qm
	8sfJYR03zbTmeblQBE4L/vqYMNc+n8qxVA8c+lbvbRtJcQGCojfKfByPJXcFlncpBfErVQD9irLlU
	f2x1u9nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyHQ-00000000V48-3qrg;
	Fri, 11 Dec 2026 10:55:12 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyHO-00000000V2w-2r45
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 10:55:12 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8qEKR3115273
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:55:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=; b=l0n/TnVKNPKf5qy3
	GW97wapqSdV/1PF293tIneBP+kWB6BSFsS4m6ZNOsuKDWqMhcMGNadjLqDTDwBYS
	l6YTszj3plY1ZAuV2o8UM2kpgCayEX2X3xHKY8rwlHemw1Zln1CCao2Rrkc/ARb+
	RywPimxfOC1oyXxplUD7hCd+SBhA/CMPVTk6tRPPX4+92KjmixUWt0kKpYwwkolp
	khhElN9pUk80hwcGiHCO7EMLp6CNhXFqK53MlRSuhCSwZK9jhnItYXUChoHI33Op
	1tbrNZv6k+BSGyYWRlGhkrOON5ht3kn8EuabUIxJWUeUh8uvMpG8KJCZQPvbCSmW
	TOC5gQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3htjpkj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:55:09 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8dfc23cde93so734954b3a.0
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 02:55:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986509; x=1797591309; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=;
        b=Hh8K1+OYBda/h0NrMH81xihwXaOPRaHpLdOswyK4TgyNGwxG/BVARZH/bpWPTPgu6c
         z7fFPT1CGNZerJn8BnNG4MdZkBIGSDZ8kO2Pag824mVO86ayd+pWdPK9Q0PZ1vsW1ghU
         7IXWV7mADXU40BXBJu+LjJyveABpF6D2uo2EQU+wtUfnz5pJ/l0FPWu+WUGrcOA+b6s2
         43Nz/Xrm5/Y/Hh+sBIVcrw0BZVoGQkJQF3cavR23rHq6tRwRPMR2jmrY55TipkwBB9oc
         7FtJs32JVXKwmuSX4sLCG49qrBrMREnkwYuI+8bMYP//f59oHhbz7bFgyuQUzSPRfWB5
         wR7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986509; x=1797591309;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B7vJfa9fG6vM/SeZEgKoVE/zZlVKAFKTc/twr/Y6x84=;
        b=L0tMOIQ/rkxanKkHgfH1Y8iFQqL3UTFUIakMlLgdR+XCkGjOtsst57kIv+8VhihZ+6
         PaMS/SM5lIVS1KBB4HwaWUjw4JYsuZ0uBgPP3o0WbxY5txAwSaziX1iciSoQTgnnWt3m
         elLVL7hkg6ZQXGX3Y9KJkQcK0WYQofjH/kkgUDWnQbGrWg5e1WdQr8pQeT6bIUrpRmRT
         M+ePUSzYw4Gya15QDW/FFqi9vs/pHeWsUfxsPXvlcdB7TCl0VpnnUFNckhtyD6fmkYGB
         dou96wjAohFi6LnsWcgs7OrYtUjBgD830XfdESi5H+mdZdq70T+eNRQQgsFPTrshOUDR
         LJiQ==
X-Forwarded-Encrypted: i=1; AL+hErEnT7npfe4A03rK73YDA28tgJPRZR1SqbSHMWHdJcPfif+bkZOInu8IJentkTQ42nHh6YqybMm+AP8=@lists.infradead.org
X-Gm-Message-State: AB4q+uGDMJyEEUBFqDGh+bUzGse7ilrF3gbFAFlCtnTYHjsAMbQ+/Zq6
	z2qErlxJp0EnvL0KPcy28evqS5gKlrtmW/a6yztlqNgPA/8U4hF7d9wdwq74ie3QY4idc3FgXYk
	7h71NXqIAcuGHoSFLMSk5CNhCkTv6VuM+KSyZBn1nE70If7jjAxmq6GewYz36zCrrhR1q
X-Gm-Gg: AZFdTZdKRuYfZCFEOpcdBYvR3KIBPhO5aBCKmIRBK4uRPTE6Z6dL3qvwbCZhVIRSWMa
	n5ejBvNuExKdhgnoTyq99RM5Xgdo1BDrrGom1OrAoeLr4BoLHTnT/ctdkz4vji0xMw8LPgxemrt
	ilpE2QCv55I310jMoB5dqzg8CfOJdHORzXv5WRTKvls/th8i04gwi4W6aAAqK9xIhBzzIyMWI7D
	spWuf7+cb7TXtr7BwqC9mLJHxpWr0sIF/a206AJRvOfbvOA+/wv/+aEvONx25FloaZXz1Gp+1fW
	XdlmJ0uCdU5CxUelz2PyhU+buz6t2m/Vruxd/nam6pgnWqI/K8DvHC8zaNTq7w93ZbuJxWXY7gk
	MlvgDRsqmZ7FYVP8oB9ur+5fNXTMqPaiiT+g6yoXj4cQYBJRpP1WYBCNdBlhnFQFgQ2mXbAKdCC
	4=
X-Received: by 2002:a17:90b:57cf:b0:3b8:adaf:261f with SMTP id 98e67ed59e1d1-3b8ba41b469mr1807674a91.2.1796986508675;
        Fri, 11 Dec 2026 02:55:08 -0800 (PST)
X-Received: by 2002:a17:90b:57cf:b0:3b8:adaf:261f with SMTP id 98e67ed59e1d1-3b8ba41b469mr1807636a91.2.1796986508175;
        Fri, 11 Dec 2026 02:55:08 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.55.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:55:07 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:52 +0530
Subject: [PATCH v5 08/10] drm/msm/dp: Add support for DP controllers on
 Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-nord-drv-dt-v5-8-e33a86730caa@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1278;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=js/42ZM5TRuRKh+ceK/4EKZGO3ocdGrqDlM65lvykyM=;
 b=HvGfNxWs6zCb2vm+hPjDoZ+CBHXTgsv1A8tXRr387+sfkn/1mUSFUvg1NFjBD4+15/qyy5ham
 gzp9vE3Kbx4CQhpIqkycnbXhirMjqO/GPjBvYPBKsFOZB93pCTRcKH2
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXyMNHEnJEhzOF
 tbT5KXbUBu2pg/vNictVmKWXMK6gEx1/+8vI3Ll59vANvBXP6CnuBM0wHC7BvZnao8Ar7XsZKs8
 aHWTS+c95OwvDITOARIYtePkJmqLcjOvxRDfptEz8eHFW4H2oX7G2Y/QbqZKUncUn6OBXhbjCrZ
 IIztYaNUulOsnlew7NXY7pmgH1fjfK3Rhnq/6qKoOBy5IWencTcQpotBVAAAbkhNpWT0sgOxYk+
 ev8928yDSErZnxwZINDdelFoKPsof6Aibp13mpH+fUwP+wgRN3q7FdOMv0oo/1sg5LfO5g5xqS5
 HqoPyAJsDJEhKBQcOUmX8QaEh4AIS2wJJvlNB7slwQdykwcZO2JN0j0c3gFLZKE0ryZb88NTeyr
 cgrByOO74dHLw04EToV7I1iS/Vi0LRSEPxqyc0TYXa6A1ry7CTxWlJJV7HBFHwE2hxtp5lHOi9Z
 3XGC1b1mjXw/2o8dtAA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX3cITO60SiuYN
 qR302BcaDifpagvMn2v5QkZ7Fn2gUuEZZuK+8IoV/lvC9IqJGmP7R6ythPZ3ubrOCB6Qj2uOlK+
 Y7hH2Ca2iDpDsKyMKV5OLU205p3YDiQ=
X-Proofpoint-ORIG-GUID: FQ5NmGhsP4d-NYfYNF3-xnKP2LAWBFDz
X-Proofpoint-GUID: FQ5NmGhsP4d-NYfYNF3-xnKP2LAWBFDz
X-Authority-Analysis: v=2.4 cv=F+HC5ahN c=1 sm=1 tr=0 ts=6b1bd68d cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=tTS4mT6h1kkz99yYBxkA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 spamscore=0 impostorscore=0
 phishscore=0 adultscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_025510_867530_784AD0C1 
X-CRM114-Status: GOOD (  13.21  )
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

Nord has two MDSS instances, each with two DP controllers. The IO
start addresses for the first MDSS instance's DP controllers are
already covered by the existing SA8775P descriptor table. Add the
IO start addresses for the second MDSS instance's DP controller.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/dp/dp_display.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/msm/dp/dp_display.c b/drivers/gpu/drm/msm/dp/dp_display.c
index bc646d172abe..1f4ff0a986e1 100644
--- a/drivers/gpu/drm/msm/dp/dp_display.c
+++ b/drivers/gpu/drm/msm/dp/dp_display.c
@@ -104,6 +104,8 @@ static const struct msm_dp_desc msm_dp_desc_glymur[] = {
 };
 
 static const struct msm_dp_desc msm_dp_desc_sa8775p[] = {
+	{ .io_start = 0x08d54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
+	{ .io_start = 0x08d5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x0af54000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },
 	{ .io_start = 0x0af5c000, .id = MSM_DP_CONTROLLER_1, .wide_bus_supported = true },
 	{ .io_start = 0x22154000, .id = MSM_DP_CONTROLLER_0, .wide_bus_supported = true },

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
