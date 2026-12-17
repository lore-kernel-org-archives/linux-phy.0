Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83358606A322
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=B7UagIyF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W1I6Ser/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hqp/UUiy
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IuxizxI2NvUOU+l7wgMUBD9oYOcDgdG4tcqVwGXq5p4=; b=B7UagIyF6XY8v4dvPXNT24bwoB
	elx54c/vDo4zl/BK04j3NtZJBlmXQcplBQCi9UkNlvUB2hzvgooDQaAhoYCKmdA9H77hkPoD2qKmk
	tV9/cxBbKEoSr+JAenJsryfMZcnqxUQEl+o5Mygz11vFFts99eED9B8ffhSncNYXyxF1lPfIFhL/2
	BJcDsx315ODsvJSCDbbVfEt97a021FDO0nteQUWjhQyCL1fRGup3Vptnkr1p8AGo1US15M4Taz9+n
	6i24S5sEKOvR4ngbMtfPQZdMqU0++fs9weOAkePiUusCDUQbd/bQksWEyd9OgnOf8BCM2Zv+BMvFr
	eyOBqPWA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe56s-0000000Frkb-15mq;
	Thu, 17 Dec 2026 06:37:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe56p-0000000Frjm-3tAn
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:37:01 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bC0g1849594
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:36:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=; b=W1I6Ser/mCJ7p0LE
	2gwcnIA0oX2wkHhdL3llgsuekAWnDSMdh2t+xCYA5d/8mZQLlHnK9cq1rUpwIEEU
	ImlwVY2kPASGu6iYRN+tPHPpDmj7e5f/l4tT/MIy3CqGlXensPwVSgSDjy52EofB
	Wm7VcA5B5ZvuPqs8cHCPOTfProRNjjyqvxq7XBkiZ3irJOkTMC0uu/aU/CQe2u95
	RfQrZdGcz1sYX0NFDyYO78paDl3tePmNcpnSSO1BNHmpCacmM2iVEJr62gQaGoN3
	DjiDvnsI8zcCfiik72Ye8dNwu2ST/Y3pyxATvB0Hte93Uo53rDMAjoIy1CpvxIUd
	y49jhQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxjwxf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:36:59 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso5084515ad.3
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 22:36:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489419; x=1798094219; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=;
        b=hqp/UUiyEW5vFwABKTSd6D7z5riONhnrDzleAs0LZLAuQ3fqnecirYtnO+ELtjL6Z6
         wyoMTNCUkjtJhsjfiIyp5EOscpVQC9/UiiulhsTwA154q3AkZIeP/VNnFn3LBT8z81HW
         GsKBNJ+uYNIjDF2Ap2x8nD1bpidJOyvQ2lbiJN3U0VJTYx9naqjffQiT4wljBXqbgm4K
         t+WuRKgmdttZ5iL56WZWptnGqvV+ezW0k7Wr93Xt5HjjkJhMbhE/XYAp/auCRdmoMyR4
         gI1OukuNRi1HDbrFO/Cut9Y3v3POj79kWrV04/3g27H+xAbTD88QjIQxQWEbwb7+j4E/
         Omwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489419; x=1798094219;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DejL9N7whvyDKj6MBnqb3hkSZsSMaqI8OB7wR0qn50o=;
        b=XXxK7DW8BoNYAYhXHhMOoFr2y8rynoZJtrkNNiAJoizXIr8doEjDQQj6YvCSBbWvBX
         02YxwJVcYLxvzQnr+HO0Y5mV38eorTs0rWP56jgKwXn3gzEYqfLTY4bPG5xLHT7EWEjC
         oe01rL+8iqA2iTuCN6ikVC9dq+vHfmfBvs19dNVFIbWchPRmyginin4hp5VHybze94Qk
         BPlpiisRzm49V1WweE8XkZc/Ov6pN5clHhoKd76h0HMbHFqFkEVKPnBuNq4G9bLML1DC
         WeOEgbuTVWsGapJBDlc6aYwB6pcu7D2taGDVCYWObmcMJUsOKpRaKdrY7EB49hd7YmWK
         ssiw==
X-Forwarded-Encrypted: i=1; AL+hErHJDUBOM6szm5Xz2Ju7imeTMTs2Af2HCdJ1C+L+m/33wfSBlKPQ0KV8Zt4bgOgOEIn0/JPqRxARpzY=@lists.infradead.org
X-Gm-Message-State: AB4q+uFYf8L4WLa+zc6HIPUjj/VNHZg+914m7qOJDtJ/vMdoda0I8yGG
	eICVVb78sao/Ncgkkk4+W62SYxugRUHWQvnyHYPvhxj5e6J+DLW1MBYwgJ6EmFwl16DNDAHUdK2
	Zz8/xwO84o3C+o1Go7MfIYR4/HE5wC9Cz4jQAHtEeMtcDkV1mhFrr0yR/fx4ZdCu2W5XI
X-Gm-Gg: AZFdTZecogjZjFSK6159DSlDZB/XsSqA/EQNY45a8vtNvrqw9/H2BmEkH6ZfEm+WZMj
	54WtTQf11p55lUTlUuT3C49+5w9Ifz2vRI2dvq6K4a0ZtVYIlf4yacaPadBn0PBDGYV7UoQmLh6
	lqyFM/X6Q3v+evZjkh+3elzYqnCghfxvW8XNdHtiu1TVFYIG7+Q09qFiExWkeh/1bWH7UeQIUeb
	pNX30XUwrW8ak9ytGzjZ8/KDUHxGnIll63/yk6FAo52mmA+mlV1vbnv+ZYd1eiFFlTf4UXB47IP
	krCu4UYmvCpljMe9rWUMWc9aNdkF1+kCoG52pEhgcPp0Dy5OlFW+tcbjTHanUXyA+mvjlpN+Ugr
	WNel7Pi0+QL5UJLOtblPnSsKn+6zaiA4kNbLa4jdG/8GyLr4pMrZDQa3svYGlIFwL6hlgC8LWDW
	TLzxE3wWtvONU=
X-Received: by 2002:a17:902:ea09:b0:2f1:8e40:72bd with SMTP id d9443c01a7336-2f54926b2c0mr10553125ad.53.1797489418846;
        Wed, 16 Dec 2026 22:36:58 -0800 (PST)
X-Received: by 2002:a17:902:ea09:b0:2f1:8e40:72bd with SMTP id d9443c01a7336-2f54926b2c0mr10552945ad.53.1797489418367;
        Wed, 16 Dec 2026 22:36:58 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.36.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:36:58 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:20 +0530
Subject: [PATCH v8 04/10] phy: qualcomm: qmp-combo: Ignore Type-C
 orientation for Glymur DP mode
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v8-4-404b959b4d03@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=2527;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=7KJulz2p/JqCOtwpDpVUAq+rwYAPQMh4IuAgsxDCUV0=;
 b=Y8ytyOpyXTlnvG0zwtbMTZr8fGFOBUfBT6qd1iXavQKE7HPRmxAqXi9cNmbWHXBu7yd15V70r
 rEiahMwqXrRCDNACwGjxg3rblHgdVqAzC6kSpRqqq+Y0kJfWoRWQ753
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: ULaILvDeJeKDh5l-xhiseBslWj5RRxQA
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfXxmbtpax2YWPm
 BQTm7mWfNVNUEc5Ynaq6PIv4pe07JfZZYNq04yrkIan/YlXiR41smwCuth16rXYc8nGbaglyrU2
 PCW/pfQIDKM1JdN/wjLuexlQNCoCDIA=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23830b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=I9iHhWb_IStLGF-kurEA:9
 a=QEXdDO2ut3YA:10 a=324X-CrmTo6CU4MGRt3R:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX3hVSSeYh6PTy
 cKjKOf77bOJskcVOxuNK1i6qAd+bSRU9NBPKKKJ1GfwwjVdTsBckeBJf2GJ0vxPG5ZnnFryCraH
 SjCBxQLM9/MNCHajHMXPtq5XF0XsY2ce5VIf7xhMUd493DdpCzyO7oHhTWN81RDhgmLaKXZJ1wz
 k7ljwcSRATp/3kBUuIjxMfdSqF2G17T0AESwLWj6wVAv9/j3mJa+bnmnkapssDNSWa0RYx0W58z
 UasgisTe8ObRoYoeppKsENSTbxHcnv2VoTvQYqwZbKRMXmGWujy28tGbvyNOWEjSapY+bgZ1/h7
 0zzs6NJlqHoAcqlqFqMMXPn0/M1WYUW8yAizDFpQCAebeXh3SF3lhjQwxUclmM1nQ+agedCNYYs
 YZO7j2GWiYZEvW/nuNVKOGmy2vVsTEW09e5onIggWU2gWADIfF0l6r3kaO2NJxA60FBOGj4swtE
 pk6u3FOOnqP7w5Tbx1Q==
X-Proofpoint-ORIG-GUID: ULaILvDeJeKDh5l-xhiseBslWj5RRxQA
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_223659_986201_1C37D14D 
X-CRM114-Status: GOOD (  15.96  )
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

Glymur platforms use a fixed DP lane mapping and do not support DP PHY
mode reversal based on Type-C orientation. Add a configuration flag to
ignore reverse orientation during DP mode setup and enable it for Glymur,
ensuring that QSERDES_DP_PHY_MODE is always programmed with the
fix mode value (0x5c).

Fixes: d10736db98d2 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index a51e5d6fe832..916bf07e9aa8 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2568,6 +2568,9 @@ struct qmp_phy_cfg {
 	int (*calibrate_dp_phy)(struct qmp_combo *qmp);
 	void (*dp_aux_init)(struct qmp_combo *qmp);
 
+	/* Set if DP mode configuration should ignore TypeC orientation */
+	bool dp_mode_ignore_reverse;
+
 	/* USB4 specifics */
 	const struct qmp_phy_init_tbl *usb4_serdes_tbl;
 	int usb4_serdes_tbl_num;
@@ -3432,6 +3435,8 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
 
+	.dp_mode_ignore_reverse	= true,
+
 	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3625,6 +3630,7 @@ static void qmp_v3_configure_dp_tx(struct qmp_combo *qmp)
 static bool qmp_combo_configure_dp_mode(struct qmp_combo *qmp)
 {
 	bool reverse = (qmp->orientation == TYPEC_ORIENTATION_REVERSE);
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
 	u32 val;
 
@@ -3638,7 +3644,7 @@ static bool qmp_combo_configure_dp_mode(struct qmp_combo *qmp)
 
 	writel(val, qmp->dp_dp_phy + QSERDES_DP_PHY_PD_CTL);
 
-	if (reverse)
+	if (reverse && !cfg->dp_mode_ignore_reverse)
 		writel(0x4c, qmp->dp_dp_phy + QSERDES_DP_PHY_MODE);
 	else
 		writel(0x5c, qmp->dp_dp_phy + QSERDES_DP_PHY_MODE);

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
