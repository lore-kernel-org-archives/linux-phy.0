Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 216B6606A32A
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 06:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=efBz82dw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=RRM2cfIg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=d/BAECgV
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=J6ZJZGaNB6UBHNdw4HW6MAjzD1kwEY4M5p8WbA25fm0=; b=efBz82dwQMqTPK1vSj76C9OsII
	Zy1F5hgdysudqqByreBrnwej4hU5XBhnS70NLmFxQc2AjyR5b1Vmekpdy7k4FGR7cKEQeyrJRm2zY
	5FRdfCIGoAiab2PAWzYBhQGybCw/Oc54aTDKOFrZ/7ULGSp0QIdVKQI8uh9lDg3MaLkiNWY0Z9AVK
	5KoTDBg58Ymz1u+WVZ6CLllo/h3pFQ6jopyQf9O3c+OEwyVV2pWF/toO2jSWrYrdhnp1AOsvhd6pD
	m6mfphp+CoX4AWmm3EJa9JI8DQ+cMr37M1sMlI7RmHlG+Po6G5zUqftk1zlIlTSGkLDSx44QbVksl
	PLiv4vXA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe57N-0000000Frsm-3hnG;
	Thu, 17 Dec 2026 06:37:33 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xe57H-0000000Frre-3VfP
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 06:37:31 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH3bgr73585372
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:37:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	hHhYekUHKFwhYmVw76DEG8g13JuZN1H1xveuuZtlQk8=; b=RRM2cfIgxRtbP1aA
	WAqeDT6MrZ9Sh5djNHT432qiggDi/jiabKN4rPtw9jw3TOvqaNvM99GssSwHfZdt
	rICq/hqY/JgAX5FqBU20fsaQO/ftkAa4/sb8RdQwrwgxY9IGJSdRccQHZI+4X35S
	qeegGVzjJDvmqcoSHNzN+YD5XsANz7KEVJCDofOJhaSJfo7C2GYi8XKlo9HJZ580
	LvUYJzgk17jYyc4F2j4xG39XsoPZgPaLt6meNULmu1PFvP3wbfclMVBPqtLcdSN1
	c1TTYKLbhx2daWXM4d2VM9k8UZTK0nLK8aHnMZNFECtt/CqHsiw0J6A6QFFgaak6
	SOiy7w==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkse74byt-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 06:37:26 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f5574bcc63so691005ad.0
        for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 22:37:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797489445; x=1798094245; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=hHhYekUHKFwhYmVw76DEG8g13JuZN1H1xveuuZtlQk8=;
        b=d/BAECgVIs+5RJBY3K/OHAc8qzQ7ng3jPi2HYIrRBL4y5UctGsXYnlcVQtd2XCRl2r
         +kyhiQ+JTOgr5+lt13JgvMQ9gtgexORW2VlaL+MDW7jJoEOw9tR/RAA4KRHmX19oZulA
         NDy3IdTMUaonh+PGuOLSAU2uh1B392wvYv6uZOSBN/NZQqZ/andVukgO2GN9G1yIwSSz
         NlPhaAJ4zzVEUZMzBBEr9Z0wEdA3QQdHIcyu50k99Mhw3hRw6KSSLrdhOQbjHLuOQA84
         bX3c59ZCA4Coa0oTPE521c5XpzHHfPfwpeHVB+JFU8vSk+nbot7wFo/k9NIGTD89JlMh
         G98Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489445; x=1798094245;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hHhYekUHKFwhYmVw76DEG8g13JuZN1H1xveuuZtlQk8=;
        b=dlONhlI4vlT+GalFKc3LLAwXXrLiy08HV6tB7Ii/gofhfhtH6lBPZp2yX+y5bwj5kt
         LvFFuZKYk+mEangDdC+lF2HAGrHluMvoDt8CDtC4kN9JAztw1fBYPSxzd1BuXgsXVEtQ
         QCVMJazeVXB+WYtWtwk4D0RhZaFeaoMeIPAupjJEaVTzU6vk7uI+HcRJc/WEcYLfh4Zg
         jx9AY/yVZcQ1tOOvw9L5VuY4JJlkn6j9UOr9kFjPRAjMnLU9nbdjvFVoUwtEu2TyfTc+
         sJZ4d5C/wDjd3X9g4JENVRdmtM/4UcORkxj8GsXrhzX46Qxcp9qkn0k1PAp89N8n8j6M
         mnnw==
X-Forwarded-Encrypted: i=1; AL+hErE2u1RKikf0umd0vAhTS8zupVnOQLwNTJGecKQRCdp+SsrdebvlDRLtH3l5K+s3LuejOl8U+abkKl0=@lists.infradead.org
X-Gm-Message-State: AB4q+uHGW/fEhQTmSFnVWwdAQKlUtMwbUDH8BgBTCv++wqm3oS+aT0C9
	hDnBOpmOXzST8bZi94tlOpDqflGGlsJHH4Rm7z06o6A0ezy1Ye1sF6Xf8KqtoFwOjTKV0kbMLgs
	nnOCSibFvgorTQ41p67iPyQXGsTHOzASqDUPBPBf+qrsTsegX4BemzWBFyvlaYL35IgeK
X-Gm-Gg: AZFdTZeh2rvDmtxQ4m2VTLq86CmKhYhneK1B9G9K6XGo54fSAsMwGugRvgqJ+rpdT1i
	16hKIdTVsTqRgyU2hG8mftkkUrLkdnqos7JMGyEAL7ai5RTbnviWcRfPo9dWztbAWqc6QRXFccl
	uk6WnffRqgCHYmL3RSvlP311G/eRwp8k3v+Y5THmtXhoqT6jQzjhuvzCFLY5WuF8YhaW9WpSYlz
	pyoHkPgfWbO+392efAOmJABFNme6339pGoX1I1/7QsfyRWDWfSwsWnGxH5ngdB/K9b3WfenWnm3
	NaZNinDZlXY5lflONeDvCY3XwI9w7BFpdmN8KAZAVHFLluQn8iqk1SLKXX/xEM0okMl9BnOwfeL
	e5WC67RUmEYTshc++Y3VF9CU2eboBRC3dBQf76LVGir+AARZ8josvHelsf5CHZWFRVB44utTJcL
	HPKKpBBqfOPCE=
X-Received: by 2002:a17:902:e884:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f548c676femr9852595ad.45.1797489444754;
        Wed, 16 Dec 2026 22:37:24 -0800 (PST)
X-Received: by 2002:a17:902:e884:b0:2f1:9311:2da5 with SMTP id d9443c01a7336-2f548c676femr9852435ad.45.1797489444227;
        Wed, 16 Dec 2026 22:37:24 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a28b30sm65771695ad.13.2026.12.16.22.37.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 22:37:23 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:06:25 +0530
Subject: [PATCH v8 09/10] phy: qualcomm: qmp-combo: Add per-link-rate
 auxless/LFPS and drive level for Glymur
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v8-9-404b959b4d03@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797489389; l=6542;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=x/ezRJIMPyMKdklkw23u5uKkC8hX8fz+74X9xMym9dE=;
 b=WgYMZ2hck31nBjbr+dpTLYxDnbmRaQ1Jmv2RhfNKaM/mqLW+ITDgFmF3Zr/XPNYjV5K7O5toT
 rtqOQYBfaUyByw9GC9I/u2hoorwXxH7OMzs2QuDU9i8jaGvxwMNJWAp
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX8u/UJT/cmASM
 HPoE8Lmx59o4dcAdUSKlVavDNf1J3vhULAT69WEJuZ3wqRcgKjLPFN0rCt/b5oC2H2A7iV6VdeQ
 Nvis6UXzAELA7/N5fmqWI0yeAF3UJf8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAyNiBTYWx0ZWRfX8YU0AOobLUwd
 r70DGwR802VeFQLHAXMkcZReMa0CA6FpDdEU7cybwTrvu+jgq2gPdzIeWWJ+19e3sLTMH55O1eN
 XRo62GTVi/75xDCBfnPzh9m8TSmK0gqKqRAW0Vc3UGYWnuhDqQUN5XhGcqHt23iW+VawUaNk0n2
 uIcOxKR+yDJVJvFIv8bNWrQVTv560Cx5l0L4KXbur3oRNLStiz5MNsvE1vY/wouu/W+15OYRKUM
 MiqEUxUSHtevW/BAzQctModbLGam+k0MbpTVtVPi3XCtbG+aVHmORfVXRtT4r2oE35xsm3ZaWO0
 ESk17/7/T71yCiRR1LWtj6pLDxxjGtbbBCZtTw8WnlM7+S+P1jo+p8WFvk40aI5p+ZwsQdhQNhb
 SbBsLMqDClaNCx/Ne+qZty2jdzHLpJnvaFC2CzkGd/C1WxMil+heWGzF0XFNPmDtrDIg/EPwh/h
 KBBKEWYB+Uk7SgfT8/A==
X-Authority-Analysis: v=2.4 cv=aognmiZV c=1 sm=1 tr=0 ts=6b238326 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=H8RBPz8ouLndZUhEoksA:9
 a=QEXdDO2ut3YA:10 a=1OuFwYUASf3TG4hYMiVC:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-ORIG-GUID: NOaCc3b0CBLzPyqI6WAuF7XQDYOE-L7n
X-Proofpoint-GUID: NOaCc3b0CBLzPyqI6WAuF7XQDYOE-L7n
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 phishscore=0 adultscore=0 priorityscore=1501
 clxscore=1015 impostorscore=0 malwarescore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170026
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261216_223728_553196_4C42A808 
X-CRM114-Status: GOOD (  17.73  )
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

Add per-link-rate auxless setup/silence and LFPS period values instead
of fixed HBR constants, so RBR/HBR2/HBR3 get correct signaling timing.

Add qmp_v8_dp_drv_lvl() to look up LN0/LN1 drive level from the swing
table and validate against the 0xFF sentinel. Without the check, an
out-of-range v_level/p_level combination silently masks 0xFF to 0x1f
and writes a garbage value to hardware.

Add qmp_v8_configure_dp_tx() as the Glymur .configure_dp_tx callback.
It writes a default TX_EMP_POST1_LVL before calling
qmp_combo_configure_dp_swing() for per-lane TX swing and pre-emphasis,
then writes LN0/1_DRV_LVL via qmp_v8_dp_drv_lvl(). Previously
glymur_usb3dpphy_cfg used qmp_v4_configure_dp_tx() directly, so
LN0/1_DRV_LVL were only written once at phy_power_on() with the
initial [0][0] swing values and never updated during link training,
causing link failures at non-zero voltage/pre-emphasis levels.

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 81 ++++++++++++++++++++++++++++---
 1 file changed, 74 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index f7473765f016..2c5c94a1b54c 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -2697,6 +2697,7 @@ static int qmp_v4_configure_dp_phy(struct qmp_combo *qmp);
 static void qmp_v8_dp_aux_init(struct qmp_combo *qmp);
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp);
 static int qmp_v8_configure_dp_phy(struct qmp_combo *qmp);
+static void qmp_v8_configure_dp_tx(struct qmp_combo *qmp);
 
 /* list of clocks required by phy */
 static const char * const qmp_combo_phy_clk_l[] = {
@@ -3472,7 +3473,7 @@ static const struct qmp_phy_cfg glymur_usb3dpphy_cfg = {
 	.pre_emphasis_hbr3_hbr2	= &qmp_dp_v5_pre_emphasis_hbr3_hbr2,
 
 	.dp_aux_init		= qmp_v8_dp_aux_init,
-	.configure_dp_tx	= qmp_v4_configure_dp_tx,
+	.configure_dp_tx	= qmp_v8_configure_dp_tx,
 	.configure_dp_clocks	= qmp_v8_configure_dp_clocks,
 	.configure_dp_phy	= qmp_v8_configure_dp_phy,
 	.dp_aux_cfg2		= QSERDES_DP_PHY_AUX_CFG2_V8,
@@ -3926,23 +3927,90 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 	qmp_combo_configure_dp_swing(qmp);
 }
 
+static int qmp_v8_dp_drv_lvl(struct qmp_combo *qmp, u8 *lvl)
+{
+	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	unsigned int v_level = 0, p_level = 0;
+	u8 ln_drv_lvl;
+	int i;
+
+	for (i = 0; i < dp_opts->lanes; i++) {
+		v_level = max(v_level, dp_opts->voltage[i]);
+		p_level = max(p_level, dp_opts->pre[i]);
+	}
+
+	if (dp_opts->link_rate <= 2700)
+		ln_drv_lvl = (*cfg->swing_hbr_rbr)[v_level][p_level];
+	else
+		ln_drv_lvl = (*cfg->swing_hbr3_hbr2)[v_level][p_level];
+
+	if (ln_drv_lvl == 0xFF)
+		return -EINVAL;
+
+	*lvl = ln_drv_lvl & DP_PHY_TXn_TX_DRV_LVL_MASK;
+	return 0;
+}
+
+static void qmp_v8_configure_dp_tx(struct qmp_combo *qmp)
+{
+	const struct qmp_phy_cfg *cfg = qmp->cfg;
+	u8 ln_drv_lvl;
+
+	if (qmp_v8_dp_drv_lvl(qmp, &ln_drv_lvl))
+		return;
+
+	/* Program default values before writing proper values */
+	writel(ln_drv_lvl | DP_PHY_TXn_TX_DRV_LVL_MUX_EN,
+	       qmp->dp_tx + cfg->regs[QPHY_TX_TX_DRV_LVL]);
+	writel(ln_drv_lvl | DP_PHY_TXn_TX_DRV_LVL_MUX_EN,
+	       qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_DRV_LVL]);
+
+	writel(0x2b, qmp->dp_tx + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+	writel(0x2b, qmp->dp_tx2 + cfg->regs[QPHY_TX_TX_EMP_POST1_LVL]);
+
+	qmp_combo_configure_dp_swing(qmp);
+
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
+}
+
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
 	unsigned long pixel_freq;
+	u32 auxless_setup, auxless_silence, lfps_period;
+	u8 ln_drv_lvl;
+	int ret;
+
+	ret = qmp_v8_dp_drv_lvl(qmp, &ln_drv_lvl);
+	if (ret)
+		return ret;
 
 	switch (dp_opts->link_rate) {
 	case 1620:
 		pixel_freq = 1620000000UL / 2;
+		auxless_setup = 0x03;
+		auxless_silence = 0x06;
+		lfps_period = 0x00;
 		break;
 	case 2700:
 		pixel_freq = 2700000000UL / 2;
+		auxless_setup = 0x04;
+		auxless_silence = 0x08;
+		lfps_period = 0x11;
 		break;
 	case 5400:
 		pixel_freq = 5400000000UL / 4;
+		auxless_setup = 0x09;
+		auxless_silence = 0x11;
+		lfps_period = 0x33;
 		break;
 	case 8100:
 		pixel_freq = 8100000000UL / 6;
+		auxless_setup = 0x0f;
+		auxless_silence = 0x1a;
+		lfps_period = 0x55;
 		break;
 	default:
 		/* Other link rates aren't supported */
@@ -3952,18 +4020,17 @@ static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 	/* disable core reset tsync */
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);
 
-	writel(0x04, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SETUP_CYC);
-	writel(0x08, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SILENCE_CYC);
+	writel(auxless_setup, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SETUP_CYC);
+	writel(auxless_silence, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_SILENCE_CYC);
 	writel(0x08, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_CYC);
-	writel(0x11, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
+	writel(lfps_period, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
 
 	writel(0x3e, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TSYNC_OVRD);
 	writel(0x05, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TX2_TX3_LANE_CTL);
 	writel(0x05, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_TX0_TX1_LANE_CTL);
 	writel(0x01, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_AUXLESS_CFG1);
-	writel(0x11, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LFPS_PERIOD);
-	writel(0x1f, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
-	writel(0x1f, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN0_DRV_LVL);
+	writel(ln_drv_lvl, qmp->dp_dp_phy + QSERDES_V8_DP_PHY_LN1_DRV_LVL);
 
 	clk_set_rate(qmp->dp_link_hw.clk, dp_opts->link_rate * 100000);
 	clk_set_rate(qmp->dp_pixel_hw.clk, pixel_freq);

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
