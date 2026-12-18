Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937CC606A337
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 13:10:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=H7qc/11d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SmLJoERb;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UmLgI+8f
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=p36E19SkzWFXtmKs7NshTCWQ1F5SjcUx3pj4RZGreAk=; b=H7qc/11d1SkpLWvwL5bRq2ILcf
	h1o9vleB2owBZWDPGX+ybqa9azU44MWlO8y4L9UZKiw3V9ecq59YHlbrMkT9hfvcxAQe+tYjqi5Bx
	s3w9X33RZW75jO2cUbL4FERHUlDv/VYPKtT+/2yKB1utbDL4co/NiO/FljxUoM60NGUh6yXPADsdk
	H1gLLvtidvWqbz3bGbDgmGvdp6VVH2YcLBGgiL3teINidoLf5JUuQS8U4UcTuAHwkF7qHg+DBByq0
	OLKoKM0wqoWLAXU9XQrZVGFMVOFDcpg24yflca0OvBTT8qv03wEqDcH/FDlSL+5433czuYvJ0leF6
	5xuxyJFw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXit-00000002Xdh-1PPy;
	Fri, 18 Dec 2026 13:10:11 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXio-00000002XcT-11qz
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 13:10:08 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfmDp3460797
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:10:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mRLmI9isc+Iyi3w9CUcOUNXPExuI0+wuJ2WoxFPIzXg=; b=SmLJoERbdX/9UXi3
	8Djbb9gRoToujFjjtLDzsjV0v2zPTppnhzbPYAyPaeMJ0fJOKxEUb8UxY72whSN4
	lYC0fwv6yYeaexDV4n/509ZTNczkxjTtt8EcV+ybRaM6zQ9BgZYEOgj2GZwp6ISz
	KkXruORp7zaOIGX2b3uzZYbkS2jJvYyGVMAqrYDPoagIh/gF20i4yyB4wnlY/fnC
	ro2YQZFCtEqpZSeiXCRq+WSQ4+Ck1xJ+AEdNDeFnHYOe05khBkacnTzR9rWNPRkI
	PV6dynyvYie3x3RXHFVl8q5ucTPNVOQpPh1g/2wIfz3Se+TddNEpLqmGSR9wNaWP
	iC8b6Q==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfb9mbf-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 13:10:05 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so1335199b3a.1
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 05:10:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797599404; x=1798204204; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mRLmI9isc+Iyi3w9CUcOUNXPExuI0+wuJ2WoxFPIzXg=;
        b=UmLgI+8fhCOYEVCoZ0yVPCm5K2tf4ZI1+unlAWPth8V1Ou77xnX17D2kYXx29iT/eT
         K5NlKtxdCuGPZuw29AhCeI3O1xYfL5718bbyfb42PIcRkP59W99vaZQnk3up/YtNFQkN
         xMpL/Wld5oo9KAhzBE0QU6IocMdmUjPerjtuG1xtr+NkMixl59BpI1JbxY/ApSxWT0HZ
         r/ALBYLEox6PJ7dHJcc3P9SiukOximNseoq9gkFQTwhyRQ5/APKssoKYMpfqckqCvljY
         rO3+LkG1b75VhsNyDM4XrGVvcNL4eHTzDISn/lLT7gn2hEjX1A2bWvVUyVwwYk2hBa/A
         QWHQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797599404; x=1798204204;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mRLmI9isc+Iyi3w9CUcOUNXPExuI0+wuJ2WoxFPIzXg=;
        b=IW5QXNzmSHTkUXKaFLCm7zTliXcImxljpNDDJxXIQyV4zwNSzH8sLZY+YZ4B74vAhc
         0I9lTyaJbsS3dafuqcn8Z+QbgxXyBRsP6TO6S40jxntxK9JHVlBFwf1WYlg9qno67adJ
         7jjw/VBF1T9YT+La0IbavSFkfONVGN4msMhZure0dIuipSOVTwwj0poviJtpe0d3nsVH
         2TCoqPKA5n8EBCzUbc3KICffkFJGE0Y7I0YZeykgb0IkOq0G0BGs/zTHi1Q0zasO89Uk
         mwV1qa4blLZxeVZwFpBD4BSrCYU6FxLtxmzTuE172PbDDql5qDDFl8tdEv/azxsTu1zX
         dQ0w==
X-Forwarded-Encrypted: i=1; AL+hErFRXW9GzNHosukkg8WpGpTo7nkmuO2taPHbWQEDhbvSX7CjAQ5O2j6q+t/ptzaP0Vfzn0HF26BUQ5s=@lists.infradead.org
X-Gm-Message-State: AB4q+uELHXZC7KsigviL11aEL0COXuVmOErKPnITo27LwOpXSLwLBNH+
	bpdxkC17K+ZzDBWPRwUwY6jK40qsx9sHPVFxsOTvfVI7ox6l5cZvYeGZYR6VDO8whfftg4jxiot
	aVh/HsBALnq4npb2rLdvsQClmT30R96RGb/RYAgl2ZC3PnfRUT4o/LXAD+jY2xC8x8sRo
X-Gm-Gg: AZFdTZeFY693xJ03zg0YUZYF3ZJgksem/CG2/bSg05MpnWjRWvz0iUFcmcCILNwMTJz
	6htnk2jAclp2gbsgUG4iRcjlA3Et7YT1xef1bfmmbgTqMQgIgMhTLEj60qTrOdErNe1E5azfxL8
	jIYrIx39gGCOrXitX4roSVuLd/ksheSkjdkpLo8QYr/tc96dzU6xZQMSeu/qD1mKMioTaTpRtQ0
	7Nr3dmP0LMrcul7x6m5l8wwytndZrD2g+Eaft+uq+Lkfrj8rxLPfwf+yF9Rus1qIZNuTrDcnqWM
	MaP3iRjR5y7U7Z8EiFXjht2OIkMvqa/xUhN3cHgpJjRkjPLEx2QP7wgCF3+REiJhLCB3XfB07rR
	vwBDebw0mgMluIiM0JA3yvJUR7c4Faz/2eDla67XzTRLVUgbJjItP6VoQJNOVApbw/3IMC1TP1I
	v60Adwut1Qu7M=
X-Received: by 2002:a05:6a00:98a:b0:8f0:55a6:3914 with SMTP id d2e1a72fcca58-8f210f08bc1mr4608647b3a.56.1797599404134;
        Fri, 18 Dec 2026 05:10:04 -0800 (PST)
X-Received: by 2002:a05:6a00:98a:b0:8f0:55a6:3914 with SMTP id d2e1a72fcca58-8f210f08bc1mr4608584b3a.56.1797599403545;
        Fri, 18 Dec 2026 05:10:03 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7970363csm11031645b3a.10.2026.12.18.05.09.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:10:03 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:38:40 +0530
Subject: [PATCH v7 09/10] phy: qcom: edp: Generalize power-on path for
 per-SoC overrides
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-nord-drv-dt-v7-9-4c8863a69d98@oss.qualcomm.com>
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
        Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797599316; l=11431;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=frGa1ZhdOKabzSRvmJ2tzxonnc5jEfEsozrgNQb7mhI=;
 b=z5nv0qJ4/+08oopNCgxsD9SxNBDrrLwJyVg4uV3II3csTE5Qlt7jZdf6Dk4PBLBZCU01XvIgQ
 YyEBTxL5s+ZCw7bs6ci/3kfYpJHxAleNWAee9U73ZV76fALKugDU7Ib
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: gbr2rbbpVt4wh4NtOi9Itb2VNFofJ4Rc
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX60UfEct0kANG
 bZuGIF3Sv2smEMojLzabH5jnUAqIdQ/TppzFJLx7rB0i+Ofp71eQGU56/pouMDvaElqwL4AOKRJ
 OnLv+C79bNrZPq6Wk6V1GsqnBc9t9kw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MiBTYWx0ZWRfX3BeJNIhgUGkP
 v5CCxhjDH1qrR5r4rMLccg5GeKlPkIJjRSR4t82GCYIAGD5k6zcCheLGzSutR7Y/TeChv8/VHCL
 pOT6nFPRmNj67ggGjMQWXHOOaAJUzh62Sb3epl4KCvgDSHD/ospg3LuNmGxwLMtp9R3zcCNck73
 3BAYK7t1CWGdTnZjAVboW8sBXfE+M51omd6P4husehvw4QEU8swSxZ6/xqTAVfaNzXwOOckk/sJ
 E67PUCYxAXmUKzdukCNstS+ojpHcqSOAOjey9H15m6lEUa6JcwO4V30fsWoP4DpiHPjvwuUAHeO
 e1GhKp5ruIMYye5lV7TR60lxuu2fNuG04hxKqDFaUGcAdeiUceQW8FXpGCkIoEvHWhk++NPdNjd
 qk1qqbB56gXK7+2c+SrYCzUmo5i1NBT7rMLUT9F7uckH81Zh6gy2c0wd547AGTwgnI2tYfBqGHr
 IVJE9h4/qIrljJe4DpA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b2530ad cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=gsmNp1BrZOxqyMHOyuAA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: gbr2rbbpVt4wh4NtOi9Itb2VNFofJ4Rc
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180052
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_051006_394511_E9004963 
X-CRM114-Status: GOOD (  15.44  )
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

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add tx_res_config() and set_voltages() callbacks to phy_ver_ops so SoCs
with different register layouts can override TX resistor calibration and
TX drive-level writes independently.

Move the RES_CODE/TX_EMP and initial TX drive-level writes into
qcom_edp_tx_res_config_default(), which is assigned to all existing SoC
operations tables. Likewise, dispatch set_voltages() through the
operations pointer before falling back to the default TXn_TX_DRV_LVL
writes.

Add phy_status_reg, tx2_tx3_lane_ctl and bias1_en_2lane fields to
qcom_edp_phy_cfg so the power-on path takes register offsets and the
two-lane bias value from the per-SoC configuration instead of using
hardcoded constants.

Parameterize the TX band register offset and its normal and HBR3 values.
Keep the TX band writes at their original per-TX positions, before VCO
divider setup and the PHY reset sequence. Populate all existing SoC
configurations with the current offsets and values to preserve their
behavior.

[BK: added per-SoC voltage and DCC hooks, with calibration performed
after PHY readiness and before clock setup]
[QGenie CLI: assisted with TX band parameterization and ordering checks]

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Balaji Kalkonda <balaji.kalkonda@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-edp.c | 98 +++++++++++++++++++++++++++++++------
 1 file changed, 83 insertions(+), 15 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-edp.c b/drivers/phy/qualcomm/phy-qcom-edp.c
index 5e773843d6e6..dea435265bc5 100644
--- a/drivers/phy/qualcomm/phy-qcom-edp.c
+++ b/drivers/phy/qualcomm/phy-qcom-edp.c
@@ -82,6 +82,9 @@ struct phy_ver_ops {
 	int (*com_configure_pll)(const struct qcom_edp *edp);
 	int (*com_configure_ssc)(const struct qcom_edp *edp);
 	int (*com_ldo_config)(const struct qcom_edp *edp);
+	int (*tx_res_config)(const struct qcom_edp *edp);
+	int (*set_voltages)(struct qcom_edp *edp, u8 swing, u8 emph);
+	int (*dcc_calibrate)(const struct qcom_edp *edp);
 };
 
 struct qcom_edp_phy_cfg {
@@ -91,6 +94,12 @@ struct qcom_edp_phy_cfg {
 	const struct qcom_edp_swing_pre_emph_cfg *dp_swing_pre_emph_cfg;
 	const struct qcom_edp_swing_pre_emph_cfg *edp_swing_pre_emph_cfg;
 	const struct phy_ver_ops *ver_ops;
+	u32 phy_status_reg;
+	u8 bias1_en_2lane;
+	u32 tx2_tx3_lane_ctl;
+	u32 tx_band_reg;
+	u8 tx_band;
+	u8 tx_band_hbr3;
 };
 
 struct qcom_edp {
@@ -383,6 +392,9 @@ static int qcom_edp_set_voltages(struct qcom_edp *edp, const struct phy_configur
 	if (ret)
 		return ret;
 
+	if (edp->cfg->ver_ops->set_voltages)
+		return edp->cfg->ver_ops->set_voltages(edp, swing, emph);
+
 	writel(swing, edp->tx0 + TXn_TX_DRV_LVL);
 	writel(emph, edp->tx0 + TXn_TX_EMP_POST1_LVL);
 
@@ -645,6 +657,20 @@ static int qcom_edp_ldo_config_v4(const struct qcom_edp *edp)
 	return 0;
 }
 
+static int qcom_edp_tx_res_config_default(const struct qcom_edp *edp)
+{
+	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX0);
+	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX1);
+	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX0);
+	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX1);
+	writel(0x10, edp->tx0 + TXn_TX_EMP_POST1_LVL);
+	writel(0x10, edp->tx1 + TXn_TX_EMP_POST1_LVL);
+	writel(0x1f, edp->tx0 + TXn_TX_DRV_LVL);
+	writel(0x1f, edp->tx1 + TXn_TX_DRV_LVL);
+
+	return 0;
+}
+
 static const struct phy_ver_ops qcom_edp_phy_ops_v3 = {
 	.com_power_on		= qcom_edp_phy_power_on_v4,
 	.com_resetsm_cntrl	= qcom_edp_phy_com_resetsm_cntrl_v4,
@@ -653,6 +679,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v3 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v4,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v4,
 	.com_ldo_config		= qcom_edp_ldo_config_v3,
+	.tx_res_config		= qcom_edp_tx_res_config_default,
 };
 
 static const struct phy_ver_ops qcom_edp_phy_ops_v4 = {
@@ -663,6 +690,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v4 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v4,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v4,
 	.com_ldo_config		= qcom_edp_ldo_config_v4,
+	.tx_res_config		= qcom_edp_tx_res_config_default,
 };
 
 static const struct qcom_edp_phy_cfg sa8775p_dp_phy_cfg = {
@@ -672,6 +700,11 @@ static const struct qcom_edp_phy_cfg sa8775p_dp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v4,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static const struct qcom_edp_phy_cfg sc7280_dp_phy_cfg = {
@@ -680,6 +713,11 @@ static const struct qcom_edp_phy_cfg sc7280_dp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg_v3,
 	.ver_ops = &qcom_edp_phy_ops_v3,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static const struct qcom_edp_phy_cfg sc8180x_dp_phy_cfg = {
@@ -688,6 +726,11 @@ static const struct qcom_edp_phy_cfg sc8180x_dp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg_v2,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg_v2,
 	.ver_ops = &qcom_edp_phy_ops_v3,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static const struct qcom_edp_phy_cfg sc8280xp_dp_phy_cfg = {
@@ -696,6 +739,11 @@ static const struct qcom_edp_phy_cfg sc8280xp_dp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v4,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static const struct qcom_edp_phy_cfg sc8280xp_edp_phy_cfg = {
@@ -705,6 +753,11 @@ static const struct qcom_edp_phy_cfg sc8280xp_edp_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v4,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static int qcom_edp_phy_power_on_v6(const struct qcom_edp *edp)
@@ -898,6 +951,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v6 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v6,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v6,
 	.com_ldo_config		= qcom_edp_ldo_config_v6,
+	.tx_res_config		= qcom_edp_tx_res_config_default,
 };
 
 static struct qcom_edp_phy_cfg x1e80100_phy_cfg = {
@@ -906,6 +960,11 @@ static struct qcom_edp_phy_cfg x1e80100_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v6,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static int qcom_edp_com_configure_ssc_v8(const struct qcom_edp *edp)
@@ -1031,7 +1090,6 @@ static int qcom_edp_com_configure_pll_v8(const struct qcom_edp *edp)
 	return 0;
 }
 
-
 static int qcom_edp_phy_com_resetsm_cntrl_v8(const struct qcom_edp *edp)
 {
 	u32 val;
@@ -1079,6 +1137,7 @@ static const struct phy_ver_ops qcom_edp_phy_ops_v8 = {
 	.com_configure_pll	= qcom_edp_com_configure_pll_v8,
 	.com_configure_ssc	= qcom_edp_com_configure_ssc_v8,
 	.com_ldo_config		= qcom_edp_ldo_config_v6,
+	.tx_res_config		= qcom_edp_tx_res_config_default,
 };
 
 static struct qcom_edp_phy_cfg glymur_phy_cfg = {
@@ -1087,6 +1146,11 @@ static struct qcom_edp_phy_cfg glymur_phy_cfg = {
 	.dp_swing_pre_emph_cfg = &dp_phy_swing_pre_emph_cfg_v8,
 	.edp_swing_pre_emph_cfg = &edp_phy_swing_pre_emph_cfg,
 	.ver_ops = &qcom_edp_phy_ops_v8,
+	.phy_status_reg = DP_PHY_STATUS,
+	.tx2_tx3_lane_ctl = DP_PHY_TX2_TX3_LANE_CTL,
+	.tx_band_reg = TXn_TX_BAND,
+	.tx_band = 0x04,
+	.tx_band_hbr3 = 0x04,
 };
 
 static int qcom_edp_phy_power_on(struct phy *phy)
@@ -1097,6 +1161,7 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 	int ret;
 	u32 val;
 	u8 cfg1;
+	u8 tx_band;
 
 	ret = edp->cfg->ver_ops->com_power_on(edp);
 	if (ret)
@@ -1119,23 +1184,26 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 	if (ret)
 		return ret;
 
+	tx_band = edp->dp_opts.link_rate == 8100 ?
+		edp->cfg->tx_band_hbr3 : edp->cfg->tx_band;
+
 	/* TX Lane configuration */
 	writel(0x05, edp->edp + DP_PHY_TX0_TX1_LANE_CTL);
-	writel(0x05, edp->edp + DP_PHY_TX2_TX3_LANE_CTL);
+	writel(0x05, edp->edp + edp->cfg->tx2_tx3_lane_ctl);
 
 	/* TX-0 register configuration */
 	writel(0x03, edp->tx0 + TXn_TRANSCEIVER_BIAS_EN);
 	writel(0x0f, edp->tx0 + TXn_CLKBUF_ENABLE);
 	writel(0x03, edp->tx0 + TXn_RESET_TSYNC_EN);
 	writel(0x01, edp->tx0 + TXn_TRAN_DRVR_EMP_EN);
-	writel(0x04, edp->tx0 + TXn_TX_BAND);
+	writel(tx_band, edp->tx0 + edp->cfg->tx_band_reg);
 
 	/* TX-1 register configuration */
 	writel(0x03, edp->tx1 + TXn_TRANSCEIVER_BIAS_EN);
 	writel(0x0f, edp->tx1 + TXn_CLKBUF_ENABLE);
 	writel(0x03, edp->tx1 + TXn_RESET_TSYNC_EN);
 	writel(0x01, edp->tx1 + TXn_TRAN_DRVR_EMP_EN);
-	writel(0x04, edp->tx1 + TXn_TX_BAND);
+	writel(tx_band, edp->tx1 + edp->cfg->tx_band_reg);
 
 	ret = qcom_edp_set_vco_div(edp, &pixel_freq);
 	if (ret)
@@ -1159,15 +1227,9 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 	writel(0x00, edp->tx1 + TXn_TX_POL_INV);
 	writel(0x10, edp->tx0 + TXn_TX_DRV_LVL_OFFSET);
 	writel(0x10, edp->tx1 + TXn_TX_DRV_LVL_OFFSET);
-	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX0);
-	writel(0x11, edp->tx0 + TXn_RES_CODE_LANE_OFFSET_TX1);
-	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX0);
-	writel(0x11, edp->tx1 + TXn_RES_CODE_LANE_OFFSET_TX1);
-
-	writel(0x10, edp->tx0 + TXn_TX_EMP_POST1_LVL);
-	writel(0x10, edp->tx1 + TXn_TX_EMP_POST1_LVL);
-	writel(0x1f, edp->tx0 + TXn_TX_DRV_LVL);
-	writel(0x1f, edp->tx1 + TXn_TX_DRV_LVL);
+	ret = edp->cfg->ver_ops->tx_res_config(edp);
+	if (ret)
+		return ret;
 
 	if (edp->dp_opts.lanes == 1) {
 		bias0_en = 0x01;
@@ -1177,7 +1239,7 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 		cfg1 = 0x1;
 	} else if (edp->dp_opts.lanes == 2) {
 		bias0_en = 0x03;
-		bias1_en = 0x00;
+		bias1_en = edp->cfg->bias1_en_2lane;
 		drvr0_en = 0x04;
 		drvr1_en = 0x07;
 		cfg1 = 0x3;
@@ -1200,11 +1262,17 @@ static int qcom_edp_phy_power_on(struct phy *phy)
 
 	writel(0x19, edp->edp + DP_PHY_CFG);
 
-	ret = readl_poll_timeout(edp->edp + DP_PHY_STATUS,
+	ret = readl_poll_timeout(edp->edp + edp->cfg->phy_status_reg,
 				 val, val & BIT(1), 500, 10000);
 	if (ret)
 		return ret;
 
+	if (edp->cfg->ver_ops->dcc_calibrate) {
+		ret = edp->cfg->ver_ops->dcc_calibrate(edp);
+		if (ret)
+			return ret;
+	}
+
 	clk_set_rate(edp->dp_link_hw.clk, edp->dp_opts.link_rate * 100000);
 	clk_set_rate(edp->dp_pixel_hw.clk, pixel_freq);
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
