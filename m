Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F86B606A337
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:37:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dc24eYxn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=azaCFw5A;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DquLIWOq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=QThmDbzNJzp+dZzdugUJHIa3tYDX47YiKzq+/s6Zh6s=; b=dc24eYxnkwwEQlj/TvPmfk4lRq
	tOA2vnkYH752R+DMZkTRYWw49C8o3h7BkjEU0VYfbZcgCYzmIrAlkACxywSPGkjLtaNics+YzPLjc
	sqn6SanS1gVLPx9hsVtneA+khakF+txQKTvdeVF48yTJfVGuzpH8WkCOWrBvCzU549V4nyuqC55mp
	36N1z+6Y9nJOucfevvXJVDUNA86256Vf+cbLjCjk7S6QWRPA8MEYttQqWAyOIa1Dx64I/e+ufgW4l
	OGe4kDgwrrE2c6kqEhWeAc4bHW08g3MaxrmEwxh9DoSmdAjav8abmIBXgCRrl80CqssrZQ9nwvdD/
	SFE4LJXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe573-0000000Frno-1gha;
	Thu, 17 Dec 2026 06:37:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe570-0000000Frmf-28jb
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:37:11 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bAS43529026
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:37:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=; b=azaCFw5A5l5OCYnq
	kpBbWbXpcIBd3dYGskHZIjMtzMrng+bvgcE1ITv2XtAVvfDabc95Zer3c5Wr5H9+
	FAO2BvDM3neTOGbzB41g65EZ6YXdXMdJ59hGXUxTh74gVYCa0fQu8iC4vraWPkmD
	2RLOhk8Y2cq+Y1IGkZNcFUhmw5wBIfOejdnAdvZYdngM0STTYapoDNewklw7YpCE
	nEFjcDJ2+daFPdSADz/W8So7v/2T/ZgiPC2+1qW/hKhYH0sieac6xcfQwN+k+hOh
	WNO9FTw2bAmXl8Aumnzz0kHPjZBchE/nEiBV5WdNBe4N0cLUsqKoq1P81IcUaEe6
	tFgYFg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkv9h3nh2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:37:09 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f53a47041bso3991425ad.2
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 22:37:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489429; x=1798094229; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=;
        b=DquLIWOqOB6X65INtXhKC7TZCZvxcolqCvv3qxj+zntef4C98CuqTs8qW/3JBr+k0I
         JU8c1mRtCjO+pt8oZcrFWckgI0w3dKeX5lBAla8SmNA8M3++ZVHfbi+nlxxk7DFl/jvi
         WKLjHmXMHcaqxK9Iz2Xh7vf5f4Nu9l5zq5JZtTHfCmw3EXR9znWH2bCNOqectKBI+jIX
         gCUjkwCsK0FGzAwMYxV+ysb4aQAf0IoI1vEtsUmvXaM8sTtsSGIRg3Os5w2cWmqRiyiS
         9v3V+gVua5FKJulvA/MeiEu2COeTdGbsw2v1yvNADSlOKgvKPZV2IgMgSa00+KzQEiph
         23Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489429; x=1798094229;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZOJ2FsQIcxGYPKHVlAcoEDaBpNEkkyZN9CueiFUGLfw=;
        b=zn9fKM21b65oI7VdN3DPirt8nU+zPSWA5S1/XYnHDFmk6GRyCirCP9GqCHxKYMOIVD
         9Yth06PwhK3WoVevhvcdjPp1MKMcdKI0YMvRvoZ596G3G7sVysfnhzKw15vJbXGF4iLd
         bgmfOTNYDfMLIJFHd8pJc+Q6aIAm+TFP7vfUivAlsAQJ7nFt40hJL+NhZ1JnjG+vDVIF
         zuDXA72Sm/uOOZdqkbnvydAs/87ZUQfeDBQ1ZehKHHrMpCs98DPCrC1sEaqjJJxLV8uO
         BpmrzwGbVF5cl1MTJV4v/6irE3PHSK7WwItgnGiW9qee/dMas1rY/fs9auAJyURdgADd
         8uhA==
X-Forwarded-Encrypted: i=1; AL+hErFrKboC35+aIMJLL0pYcviV0QDuuowopPfRM7pIaFIFOVgWfhfnPTdmbC7K/dsN9aUg8f3JQ5rubxM=@lists.infradead.org
X-Gm-Message-State: AB4q+uGPZBEMy9Zp7LXdb2Zv9Jg54/nVF/GjjhPHyVqYLMnhCXvJvJy8
	Hbin+ig2M1EXTW80UkIDRyBFkl6ekkbJNSiXZ+cIwoZDmkKIJ2yHD5Bk3N2RlSRVCjXWLFPNjKq
	BFV/OfHQKUnbX1VYxG3p0n1LESyKejp6QfsUqyXOVK10BhoPqBJxT7Ab0D8SGe0KsnDRG
X-Gm-Gg: AZFdTZcYNAEnq7iqr1O+5H1FJuQgp4orfJ9WTEd2z68a/pOwUHuI/CD7lplK93hYQZc
	Dkra9IsrQlTzOQ3GSmKfurcajWXVkJZLVGeK3dE5PQixNSpa3isxuKBNjJzHQ9RjzSk+8irYe4/
	oVjO4aTGwr6I96ITaPXAPNgEX9iI8BTKCG+HKl9y1f39tzHnlZZp5LH64uV2T4l5eD34WPlXPbR
	UL6jqArrsh519BIOu8m0oPeVTFKH+RGKjYl84WQHwAgtOmGN+Elt8LVAm5HYWezTWiU90LEPNlW
	GJ2DuWSKedlXKmaN6B0FegDHh1LjoPu9vZvz3K7FM6lZvFYiWBwHqJun6aXD4d8s++OD68YFbmi
	QPAnXzMPfVx02x/Iiq6C3Ivlb+DS/htfokXJqQxgZ7LPmvpICfLw9i6w1owBa02QgBXHCvMj7vA
	6gTQhMSGsD590=
X-Received: by 2002:a17:902:ce08:b0:2ef:ddd6:7176 with SMTP id d9443c01a7336-2f548fd5f68mr7351665ad.70.1797489429119;
        Wed, 16 Dec 2026 22:37:09 -0800 (PST)
X-Received: by 2002:a17:902:ce08:b0:2ef:ddd6:7176 with SMTP id d9443c01a7336-2f548fd5f68mr7351375ad.70.1797489428619;
        Wed, 16 Dec 2026 22:37:08 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:08 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:22 +0530
Subject: [PATCH v8 06/10] phy: qualcomm: qmp-combo: Add v8 pre-emphasis
 table for Glymur
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v8-6-404b959b4d03@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v8-0-404b959b4d03@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=2225;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=TAfLmMqNe5RkPooSB2dMvOxRCUQTaVYXzounaJJCseY=;
 b=4WrZJvi/k5QVdwSMqThn1tdH0zZI6Q/vZ/Sn5mokkkdw8Awa/rydVRFHvl5WE5hJ5KgZOLSLt
 UFVx3oX2q6OCrjxE+4RkBxQcK1CUhcHTXaCisoIJPyXo5BWy2fwcxWV
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX+sKVtVbK3pIQ
 pr9EL0Imnk4nF8AKOQnufz2fh687l2CDjaOwR1boqjlNNpDA7WwOd54Abx9CuOR+m81g7oSsM3g
 3x8iLsmvgvcr7teGUWbYSTjz6yfmERThE4FsP4x16/kAEnSIByhmaAld2P2RP3jAwRr5BSvUdkB
 dzKaZMLM4Ck1NsNnAko2pWRNrQXPbQIOV7OmtOGFnv5MZNRf7Dr6dByjbyq2XXkseU7JkMnYct/
 gZoLRa1BWrjJ53ZPcmtSKMhUllvm4JHoZ0bduo5cLnOXJb2RK7Ej0nWrMRgI6BdYbi6WUwExNoQ
 Ur28YjMrHfsewPl+4czED0MbxesPDnHXfzB1Cf26gIWcBdLa4Qvp/LlhFwJzrdaBqdCbnSKmAR6
 RDmyvJSCVUeAUSyM8afMtsKddFo6wFyTD3n/s30/y7Wj1Ib2WwcjcR3hVnQSrt/KSOhmOtHJsFE
 Fx9uRydIU4BzSahHlOg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXzu1E7CMufo7c
 uB/XNsMXqG/A5eJaD5H85ItbS3RFnEYIEtMK+QZQJAGC1fOzUhzMAdHxIX5Az10CBfa5RjzYZyv
 RPFOzivRuagkMNo8uEOrHL2eTGwYgJM=
X-Authority-Analysis: v=2.4 cv=Xv5vqlF9 c=1 sm=1 tr=0 ts=6b238315 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=8NPMywkJlYXOCH8jTggA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: tE335SayaZLa8Zp4lpDDQ6tbpqzgJyyx
X-Proofpoint-GUID: tE335SayaZLa8Zp4lpDDQ6tbpqzgJyyx
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 clxscore=1015 impostorscore=0 malwarescore=0
 adultscore=0 suspectscore=0 bulkscore=0 lowpriorityscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_223710_570948_BB52DB7C 
X-CRM114-Status: GOOD (  13.47  )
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

The Glymur (V8) DP PHY was using qmp_dp_v6_pre_emphasis_hbr_rbr as its
pre_emphasis_hbr_rbr table, which was designed for the V6 PHY and carries
different values for the V8 silicon.

Add a new qmp_dp_v8_pre_emphasis_hbr_rbr table with the correct V8
pre-emphasis coefficients and wire it into glymur_usb3dpphy_cfg, replacing
qmp_dp_v6_pre_emphasis_hbr_rbr.

Without the correct v8 pre-emphasis table the following issues can occur:
- Link training failures or instability at higher rates (HBR2/HBR3)
- Incorrect LFPS signaling timing, potentially breaking USB3+DP combo
  mode entry/exit

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 56c5a7022bc0..954272a59808 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2481,6 +2481,13 @@ static const u8 qmp_dp_v6_pre_emphasis_hbr_rbr[4][4] = {
 	{ 0x22, 0xff, 0xff, 0xff }
 };
 
+static const u8 qmp_dp_v8_pre_emphasis_hbr_rbr[4][4] = {
+	{ 0x20, 0x2d, 0x34, 0x3b },
+	{ 0x20, 0x2e, 0x35, 0xff },
+	{ 0x20, 0x2e, 0xff, 0xff },
+	{ 0x22, 0xff, 0xff, 0xff }
+};
+
 struct qmp_combo_lane_mapping {
 	unsigned int lanes_count;
 	enum typec_orientation orientation;
@@ -3460,7 +3467,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.serdes_tbl_hbr3_num	= ARRAY_SIZE(qmp_v8_dp_serdes_tbl_hbr3),
 
 	.swing_hbr_rbr		= &qmp_dp_v6_voltage_swing_hbr_rbr,
-	.pre_emphasis_hbr_rbr	= &qmp_dp_v6_pre_emphasis_hbr_rbr,
+	.pre_emphasis_hbr_rbr	= &qmp_dp_v8_pre_emphasis_hbr_rbr,
 	.swing_hbr3_hbr2	= &qmp_dp_v5_voltage_swing_hbr3_hbr2,
 	.pre_emphasis_hbr3_hbr2	= &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
