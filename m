Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44593606A323
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 12:58:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=D8AD0chQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fPtKXbkI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hDJ7tqhA
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=XUqWl1cwo7KZ/x9LZ/5HhY2qsTltT9FekvFUWAz2REQ=; b=D8AD0chQ6/FOx87V+tm75JRMXU
	bBI2KH6ROSZQqH/XFtERoGA39LbzYIxrvt8SOLfns14uCMyqizjOpVfYkZKnMFsQmcaeK6oW3JoLC
	DnilShRX65Shyug9g803OPQ3NZ13CZBstwrpnze+Y2pA0/gf7rLi9+HacqQVZCMN68kqbHPeXmpnA
	vd9Q8lykUQPqmO8yoiF0Ta41Cb8mzhZ41YRUndOun2OTab34KXXWKJ2Yrl9vFVPMwMSaIpzaIe2xo
	r/Lt7yuUGjtRJ6HeStLbWtmdv5XlXHeYxDKk2WpCpFTSHWu3aiJn4/xclRCptH5OpJJeB6ZLY1Ik/
	VW7sn5Bw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3q-0000000Gon2-4Bqt;
	Thu, 17 Dec 2026 12:58:19 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3n-0000000GomC-03rB
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 12:58:17 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQWET2912992
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:58:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WNOOvklBXpKmYn88U7P21PrNF8yAc2rzeEbFzldHc1o=; b=fPtKXbkIoHV6AOSW
	GtXKGEviSylWepyiwHej+pjgy6cOkXvYIKxxDlR41OD/6wjKyNca+dAPdk/LBExI
	EBtrfATtewRm1vZ7M1Wg/KejL1NNhIUECASMPYYKAXFPeFo0jGsIj+K7huAxA6Vx
	OActR1oYM/gKLyajLdWBEKRcFPtHeqQsU+BVglQ0wrD5GdM1zX96sB0ju/QaOHIo
	t3CQFJclz7OIO7B96+YmOZ0B9z6iFQiJK86mBBXHG99mXFg57zWi03j07cLlgkcA
	cvdSYBOLEkFhMCZxgy8YOFyLIdpAeOam/2KlpfVRPJjtPKohfoh6kIthE6Q6pipc
	BAKnKA==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkxqxmar9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:58:14 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd66551e02cso891719a12.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 04:58:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512294; x=1798117094; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WNOOvklBXpKmYn88U7P21PrNF8yAc2rzeEbFzldHc1o=;
        b=hDJ7tqhAodX/RqOoT9lcn1+nYLHAD0JjgwyK/erz8SKSQRJAw5/OXZQ35wMci7J+/I
         1TWvUG+I1Twf6t+MtCF90dDaoQE0yLeIVYZaA/OL2qyO8/W3QS3sfa/Hy5OCB+d0o2uZ
         vwPdB1AWoPkBwuUrzR4IAtd8JADSwEpMQO4wSUMdlEKWiiAtkmzzSxQJCBMbYtFAi/mx
         vFPbivfWqyA8w/xqX4/pLxRPj6PVKixtZ8yEWJM/NynXyjIRXEJvVVmYEoyH/hp3tU2h
         yPGeiQvdObtYDAmFP+k8J+ORYBKHNxESh+rgfvtnmaIn+CoOKX8FCtgkbuqdIy/aq4CF
         zc4w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512294; x=1798117094;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WNOOvklBXpKmYn88U7P21PrNF8yAc2rzeEbFzldHc1o=;
        b=b4+p2jM8vItr6Z0sYlbwajL7Rx+IQ59J0ZV4sjzpd0wzXmPl8/WsgCsq146VRvBiIN
         6LhEotPVY3krdUVz4Fzt5z2CgcIJSNAcB+qzB6DVAvPH6X0L5ZglniUhDqpaddkc4YhN
         gOyepXu620hamkPM9U5YzUUmYGMmvvxAXWAiHNN0w1H+6Prk1qqhjavWu8jUAp0emAQI
         PenXjoJYaWYDw0Xyl9vQjvgflTGNXhc4fVpkbgQAwCKuQ90p+ngusxe6AfHcBaf/mXeR
         ok5fO7Xr6yw2iDPu2qAT2DUMbU/+T0L+c1cg3rvszDr6X1eg+TumLJdPqK6N+cti9tm6
         17Bg==
X-Forwarded-Encrypted: i=1; AL+hErGUdgLXK1vXLiYtqd2D9zcHlOaOJAVwIaOpVbXNLJ8+DYu0lrhMjadctt/oTziRlQYGe0RkUv5ipQQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uGjPPZNYp/V/YD+NjduEN6HX3CSDcrE0qQnZpw7LB8cC0fX1pJ4
	D+0fDe25nUlDOcPqjU6fzE+uWKkQDE2aD8b2Ak1PzwWXUucjWSuvl3TLqe8g83q4lnzZisN6vSj
	frpDDEtOSQV3AD4FrHdj1NGbNDIYccvCwzfBjfIrua5AW5hbHhlD/PuA4IACCanikTj4y
X-Gm-Gg: AZFdTZfXtuPvBsqVNCHHWYBkW3PqC8NXOz0zn1fdscMH+K7Rd3YtcRR7Z0uX8/CH1LG
	b4nOQTGODs02Hp2FXaPrSY7yTi3MhapvYOru1FLPO3altEjKGqWtnjozbzTud6mcbd4IukqB1HP
	ZcyfpXzkA2tN3ntbt3pJj/PZ+NR3Pyxg0eJdyZmnEoOQUptzStnfH+nCkwT2VwldR4qXIFmJJJy
	c9EMSElo5FoxJY9jTCXxrqzS15pzmkfcxAQKu1y/xCLkBZJF+u4/5M4Y0MXA+OkwiHXWhUoAqpN
	3lHslb0SSL1gQcnubiJbNvtwtlC0If+lJFA9iX/+rX3+4XLhxvuNajKii6Cepe/zTLz+Ddekeig
	YX1+hmEC/QHAOn+xdmExCpENra+hqXUtOw6KLb7IQ88FLFUci/UFyMsTNVAvK0cxIZE8i7n6E2A
	JoTLObZ5R6TgE=
X-Received: by 2002:a05:6a20:7fa2:b0:41e:8ab5:9ae8 with SMTP id adf61e73a8af0-429e9a9e10fmr1991467637.57.1797512293705;
        Thu, 17 Dec 2026 04:58:13 -0800 (PST)
X-Received: by 2002:a05:6a20:7fa2:b0:41e:8ab5:9ae8 with SMTP id adf61e73a8af0-429e9a9e10fmr1991431637.57.1797512293193;
        Thu, 17 Dec 2026 04:58:13 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.58.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:58:12 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:12 +0530
Subject: [PATCH v9 09/10] phy: qualcomm: qmp-combo: Add per-link-rate
 auxless/LFPS and drive level for Glymur
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v9-9-d3562462dfc1@oss.qualcomm.com>
References: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
In-Reply-To: <20261217-glymur-phy-v3-v9-0-d3562462dfc1@oss.qualcomm.com>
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
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=6213;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=l7iBfWQCkmDdw3qvLj/59xupC6Sl51VcthuqXgQE0qg=;
 b=shoWug91mV+xls6XiVwGxwzjLZ96oFsH9Iy9uMqx2SwYGfsiWOUuQBZSsUNCrM68A4aU+IDZf
 PzNaPuUVR39DJ8MX50fFIZi0HlCG82TnFPyAABwx30EnenYv4bBNs/6
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: Vua_dV-qV9TIsMqlHZKrZteQS-7tKClD
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX9/5aQ1VDN2fJ
 LxcbppiswZJmsFX54CKMwwyBDnFXB5GLkLPnymV+oq5Sr5x4TJ6QzV4rR74b8P/iVjOiifMuVaa
 SRmV0uile7ZaHW8T8+4H/waFbo/LgbQ=
X-Authority-Analysis: v=2.4 cv=dIszC+Zb c=1 sm=1 tr=0 ts=6b23dc66 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=H8RBPz8ouLndZUhEoksA:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX89fZB9X88oFa
 EAlrAesbV1wUhAyki4Vr46zlWCeTJaC8UW4g+TD/0TbySC60nVJ3VILDvqkufMIv1fv/aD5EPOh
 OUYx4LgDixpabUE6ZEaI2qtozi7FPXm9xF3towhk7hOd0Ru080eAP1YTMwSeBkcTbfof8JdTZJT
 rQW4B8MiZKFwPh1ZZhoEaUm23T9DXKjRuZccMWj13UJaVBm8pIm7yG4/GULU097EXsJBxFFPSkQ
 rdjm1mHOd0wdoRfnFug8QGDWLBVoPxu+m5eLJTZorHB5QVoRfgaH/s0HzodPui4OOOgmxpmrmtD
 20E8k1FVdGerjtRkeZPbiZZOTKFou3E2x9R3zgKwZ9TwLIIiz/fkocj98qpKebRwvKjA7Ts85tw
 JlcG+SpC6LTSOq4cj6f1uQmbYfE5aZDBHpHqdzeTA5OUAuN+JIsVniyAuzBcWfl0RyMZkyzQvMQ
 LNS7MJyp/bhRHdECtJw==
X-Proofpoint-ORIG-GUID: Vua_dV-qV9TIsMqlHZKrZteQS-7tKClD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 clxscore=1015 bulkscore=0 lowpriorityscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045815_072273_88E07F85 
X-CRM114-Status: GOOD (  16.77  )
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
It calls qmp_combo_configure_dp_swing() for uniform swing and
pre-emphasis across lanes, then writes LN0/1_DRV_LVL via
qmp_v8_dp_drv_lvl(). Previously glymur_usb3dpphy_cfg used
qmp_v4_configure_dp_tx() directly, so LN0/1_DRV_LVL were only written
once at phy_power_on() with a hardcoded value and never updated during
link training, causing link failures at non-zero voltage/pre-emphasis
levels.

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 75 ++++++++++++++++++++++++++++---
 1 file changed, 68 insertions(+), 7 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index f7473765f016..f00ef2db2370 100644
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
@@ -3926,23 +3927,84 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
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
@@ -3952,18 +4014,17 @@ static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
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
