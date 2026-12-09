Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 838BE606A33E
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 09:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4Ou0erGS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EmsBZLQ0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=audRzwJs
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OZH0Ydz14e2tCeoK6F/4nr1+75VilX+sMo4s7vsaTyA=; b=4Ou0erGSik+HAEUbos5G6fFupU
	O7Mbn3k7tfACTEs8CUOMmeDVagx3ilo6A036OJqHUFIMhfODP2QdZOYIV2X68kUJlgOO2u4ZyyODu
	F69LPR3Tlp9qBhz/IOYBpYPHbaLjPJyA4jEIDlqKXOqs4lUKBhhEW7YoNFVO3fJ0V5Et/rp7DTCod
	xRJ57tojUvrINyYgluH4rKtAMOLCNsMFVo3IGklUjw6zpprWVXt/hpdjrmO7yZ/iSul4ykenVFAxi
	lhGgyzkejh/Y6bPmlL72RGVmCeUzZoIcMRYyABDcl3XyWm85LCmRg8/bIUDspFqvM912EfGxtwOUr
	3qANbSZw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXr-0000000BJUI-0gDa;
	Wed, 09 Dec 2026 09:01:03 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXI-0000000BJM2-2hu6
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 09:00:51 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97arCs2697853
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 09:00:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	n6S9j0e8xz5AWXFRXSPUkyBnMZ2hZvKAe9C1riTDk8s=; b=EmsBZLQ0m/EC/ulb
	vEEeUmnSL7YVsinXQ8w9rvBiNq0S9GNeAGvecw5WrGcmaAXVUJsLBJw/C78ePmdC
	giI44y6ltZVGWBfUyzdbBKFXoRKAa+ddh9HiRs7qpsCu1I66BR2zLVLskdbBOgiK
	w/pbf3RwpT038U4oOfxmna/5P/r2TufvJ5EsEW7gvy5a+6OLnL5XMtMu7uXZ3VOZ
	Lt3KLv4KYfLPXIcXJBLFJ8XSpSHg4CNjGligtmZd+o3dFOd6xJSxzp1vUpPVKTps
	qfXILzwJc8+23afxgcHChXc63O52Rklvi1ZCaY5dsAw5nfezdu8j7Rs8T12IL3oT
	eVBy4w==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf173rn98-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 09:00:27 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cddf142187aso422256a12.2
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 01:00:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806826; x=1797411626; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=n6S9j0e8xz5AWXFRXSPUkyBnMZ2hZvKAe9C1riTDk8s=;
        b=audRzwJsP1Y5FSrnyOYzf+0TfRyq6aFQNINjIvA8jhUos5G6We36Y0ytfWFfJwg7r6
         SkgG724N/9LMI8rZXR+1hpX7BmxjqT33beN6lgc85UJgQ1s8G+L9P48Y3s2up3+XdnBk
         3LdzVjpKwnUQuuPZmhQ8zLsZ7JYT3fcvxtUILqyX6tjRfe+BCrOVPWTB8vyRRLnxaSfT
         r7Sag645WSeBvQJcQrOmDjwyEhc+E+03jltf+8OYmj3T+CLSpzsL8EOiF1aURyxQwutQ
         vOGz3uHvTgq3yhgpInn+uuxCigM/D4aoa7BisRNK5AbqIm1QEGfsXWIZneowik+d9UFp
         mWBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806826; x=1797411626;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=n6S9j0e8xz5AWXFRXSPUkyBnMZ2hZvKAe9C1riTDk8s=;
        b=JSRJoPhezIpXu9nn4KCR5LV4dAMVx/+H1znJ9MX9Os2paCzwD1uRYSc8H1ge6nMHUn
         aWzDYHjp+gOWdvIz+4r28AdKlJWnhqDIbQn1qPmEf4Ezp9ku/5t56bfcHjP8OMoTNXt6
         yL0+SORZHBFlby0tJbYEVjgjhBGMi2quCaAnZCXA0vwA5vgfiP6QrE+PycigfHtM7CwT
         kA4+NYVFFOV5m2u+wvP2R4tux6oSUc8UottRbb6XNylvJ8BaKu7Der2t4aRtkpGhcMAL
         DSkb3uNhTOEutB0NBuo+qGwVPRzXNRwWOHn0t9K01rm7WnhF/QK8y3zFT8w8yw6XTn7G
         PIgA==
X-Forwarded-Encrypted: i=1; AL+hErHTAgvI/RyLFpm4fH+vUcHX0jLpITzY2APwNbsr97mbeNjm1mBbNWgW2uXKyDfziDVejXUCj2D2/20=@lists.infradead.org
X-Gm-Message-State: AB4q+uGu7cnIsOGO/ZvLW4Va6OtgkGdMtAI1AK/qyuXVflcq8W8kp5iL
	9a0Engz8YR1MziOh3TOARz4MiCIShgo4RasAazMp0/geJrrcbWeVi2zUN/avRZcOMhqnYxBqLu4
	dvUyKIwylWgvVfMwzbaIqpmBuTufhYVZB5mcuC9rvBbL1hpUTfIh7pwBsZ+CgqdgLjdjN4VOcp2
	Zq
X-Gm-Gg: AZFdTZeNZGEuKeYA761dv01JbyPfe5k498lc//cDZnRLCzMTc4FBhX57LhpuCr3iuVh
	ZvIFv9BKTRDQ7A6qoiBPdLrKlwGProUXmja3BoZDsUlVPmDkVch/Y4eYZE7i5x1q1STsp7mRJ7N
	I/IPMj+kthGIbhHEIe9xn2UetW96mq5Ia5Q0b+Fdao2H856APaiWw8I9L9fhqBTvvDTVJqVTf7/
	ki+s7PVtYmVhG/HajfLwvFM5eczt1GZX3OEEddmfAcGYCNlVyhKKMHitL9WNSmPsyxCgCFhz8gR
	/o5ko5SiKheMh3z/InEwukbMKgf12YhVf6JfA701yJiPXCPfmr/qKP3z1hQdTg4Y6HKUgDOw5Wh
	LuGa3/bJY4wxvv+VtoSyV7ef80haw6NC3iaG8Cz/ipsXgI6sszlfahTu/xNXqQvc6gQQ1CI1bU/
	mw
X-Received: by 2002:a17:902:ecc1:b0:2f2:f9e:3abf with SMTP id d9443c01a7336-2f42c427222mr19442945ad.13.1796806826438;
        Wed, 09 Dec 2026 01:00:26 -0800 (PST)
X-Received: by 2002:a17:902:ecc1:b0:2f2:f9e:3abf with SMTP id d9443c01a7336-2f42c427222mr19442685ad.13.1796806825993;
        Wed, 09 Dec 2026 01:00:25 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:25 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:28 +0530
Subject: [PATCH v7 05/11] phy: qualcomm: qmp-combo: Add hardware-specific
 dp_aux_cfg2 and dp_phy_cfg1 fields
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-glymur-phy-v3-v7-5-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=7138;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=0qNuwG7Ga9QogxCdLgQSh5rSHlCo4YbC4QGmKUEvHPg=;
 b=pExbX30J9nLgwR07fSL1QXiZHYZZjs5FNfXbnvLTlRIQIPHR1tb0kcqRC691YFIVqYROC9lNt
 NOuK/MNm+jOBWw9weqZX98RSZ6v0S3BxrM/66Ez+BFW9FnpwRb3IVlq
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: RnMBKAXRrHTDJ1m7jO3DOGeRgnCvRVN2
X-Authority-Analysis: v=2.4 cv=Ut72pOwB c=1 sm=1 tr=0 ts=6b1918ab cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=ewTIzfVZd68T06PS6vkA:9
 a=QEXdDO2ut3YA:10 a=x9snwWr2DeNwDh03kgHS:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX9Q6JyR0SbXvm
 fxfoCxnKIE6ZttmnmlCGXUOqvyxsdkigqszeJpebjj7B9tgHGHcSZ1ztyruEmzrZDsqAeP3RwBK
 Uie55ocO/PfvWVTE5/qDrWzgyGmh6Fc=
X-Proofpoint-ORIG-GUID: RnMBKAXRrHTDJ1m7jO3DOGeRgnCvRVN2
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX18rvtYFWHWiJ
 yUboAi6jXo/QhEdki4sowFjcbA7wF+LFf6gjwzs2lxP66W9Bpe/yEg9C9El9FR1Pioijdd+Cbc2
 JoNOfwbnq7zKWvWXHEjmRG40CzB8lNqyxRWGk1P27XmO2j7tZynC3DHwmoiksgy9a7jJIkq4e86
 bleA9TzPoFNlg5/RoEXeyBhAr0L6XSxLqf4bEQwYxF5xhVhuJWEX15CBZCtb0t7dMFwD9R22G7s
 7G4CiUr+GLOHYC/C9+2WFn/EtYyymxBbJ2WVtEWztFQBzQayaqdkiCWHo8RB46texEW+k4D47K9
 HrfUquru4tDF/3QrOsNuZbJ9pbx/pOF4NrZvl/Y6JgniqVJppH32DbH4JmqWsWlMjFDaukazeFh
 wig5T9IBYVk6sMfmsT4qyvpGdyGDDDANSWNLqxKsgSm0ntaDDNpitQ+KX/YmpViTcjQS0+0/26p
 aNwwDko7K6Kr9M/Eyog==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 phishscore=0 bulkscore=0 spamscore=0
 malwarescore=0 adultscore=0 suspectscore=0 priorityscore=1501
 lowpriorityscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612090032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_010039_942785_009ABFB3 
X-CRM114-Status: GOOD (  13.84  )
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,UNWANTED_LANGUAGE_BODY,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Add dp_aux_cfg2 and dp_phy_cfg1 fields to qmp_phy_cfg to allow
hardware-specific DP PHY register values to be specified per-platform
rather than hardcoded in the configure functions.

Define named constants QSERDES_DP_PHY_AUX_CFG2_V456/V8 and
QSERDES_DP_PHY_CFG1_V456/V8 for better readability and maintainability.

Populate the new fields in all existing DP PHY cfg structures:
- V456-based platforms (sar2130p, sc8180x, sc8280xp, x1e80100, sm8250,
  sm8350, sm8475, sm8550, sm8650, sm8750) use V456 constants
- Glymur (V8) uses V8 constants

Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 39 ++++++++++++++++++++++++++++++-
 1 file changed, 38 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 916bf07e9aa8..56c5a7022bc0 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2503,6 +2503,14 @@ static const struct qmp_combo_lane_mapping dp_data_lanes[] = {
 
 struct qmp_combo;
 
+/* DP PHY AUX_CFG2 register values for different hardware versions */
+#define QSERDES_DP_PHY_AUX_CFG2_V456		0xa4
+#define QSERDES_DP_PHY_AUX_CFG2_V8		0x06
+
+/* DP PHY CFG_1 register values for different hardware versions */
+#define QSERDES_DP_PHY_CFG1_V456		0x0f
+#define QSERDES_DP_PHY_CFG1_V8			0x2f
+
 struct qmp_combo_offsets {
 	u16 com;
 	u16 txa;
@@ -2568,6 +2576,12 @@ struct qmp_phy_cfg {
 	int (*calibrate_dp_phy)(struct qmp_combo *qmp);
 	void (*dp_aux_init)(struct qmp_combo *qmp);
 
+	/* DP PHY AUX_CFG2 register value (hardware-specific) */
+	unsigned int dp_aux_cfg2;
+
+	/* DP PHY CFG_1 register value (hardware-specific) */
+	unsigned int dp_phy_cfg1;
+
 	/* Set if DP mode configuration should ignore TypeC orientation */
 	bool dp_mode_ignore_reverse;
 
@@ -2823,6 +2837,8 @@ static const struct qmp_phy_cfg sar2130p_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -2959,6 +2975,8 @@ static const struct qmp_phy_cfg sc8180x_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3005,6 +3023,8 @@ static const struct qmp_phy_cfg sc8280xp_usb43dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3050,6 +3070,8 @@ static const struct qmp_phy_cfg x1e80100_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3159,6 +3181,8 @@ static const struct qmp_phy_cfg sm8250_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3207,6 +3231,8 @@ static const struct qmp_phy_cfg sm8350_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.reset_list		= msm8996_usb3phy_reset_l,
 	.num_resets		= ARRAY_SIZE(msm8996_usb3phy_reset_l),
@@ -3254,6 +3280,8 @@ static const struct qmp_phy_cfg sm8475_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3299,6 +3327,8 @@ static const struct qmp_phy_cfg sm8550_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3344,6 +3374,8 @@ static const struct qmp_phy_cfg sm8650_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3389,6 +3421,8 @@ static const struct qmp_phy_cfg sm8750_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v8_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,
@@ -3434,7 +3468,8 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
-
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V8,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V8,
 	.dp_mode_ignore_reverse	= true,
 
 	.regs			= qmp_v8_n3_usb43dpphy_regs_layout,
@@ -3481,6 +3516,8 @@ static const struct qmp_phy_cfg nord_usb3dpphy_cfg = {
 	.configure_dp_tx	= qmp_v4_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v3_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v4_configure_dp_phy,
+	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V456,
+	.dp_phy_cfg1		= QSERDES_DP_PHY_CFG1_V456,
 
 	.regs			= qmp_v6_usb3phy_regs_layout,
 	.reset_list		= msm8996_usb3phy_reset_l,

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
