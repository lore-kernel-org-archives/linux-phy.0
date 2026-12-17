Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBD9F606A338
	for <linux-phy@archiver.kernel.org>; Thu, 17 Dec 2026 12:57:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=vqtAuwBr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SlaFEiJL;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gWVl9G1S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=S5RaPWbtONkghjL8jVH2WwHEpxssqz8ClTCV6yzVeDA=; b=vqtAuwBrPU8JaxitHUAajQIMe7
	r5EMj5UWLvcs4hyA/xKOD826nDrDYXj3qmPux9c6VBn4hzaUNXEcGXnf+ddcnoHicdInY+doyNSlo
	4g9a3Clkzr84CDJRe+wCSv086GQkesGuvpKqRrqHsxYUR3nMPup3AfiTdUx5RAODpamPtmUAr9DiS
	9GJ6SsGoIICKx8S7+hO0Wn4EQ2ZlNIIarkyWW7J++2JoweBY0oacKKiq/3piGgYxj2TyaiOJnvKxe
	SR5kmKt9E1thdbMh4onRwoDGIvCKsSWFDoElVBn0NT15pTnCGfsj2pHubZ6GRTKGeRXWPyy20khyw
	vGY1vbKg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3D-0000000GocM-2xvw;
	Thu, 17 Dec 2026 12:57:39 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeB3B-0000000Gobm-4Aq2
	for linux-phy@lists.infradead.org;
	Thu, 17 Dec 2026 12:57:39 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQWHF392405
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:57:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=; b=SlaFEiJL/PIJPT6C
	tbDUORogrJZbqYjrzkd/CDxdamnNYb62EUVaozBgkQ/tUfbz0L5jJbSLjuW0Xl9h
	is5ihdSabvl5QLXQk/mLoiamjrQAROM5QHo/kzoGNgJ/vSxgGIGBeAPfevmR6wPy
	4y498P7TyxKkWKCc/jYyTbZHKm8mIgub8KSOmHVlNsCKtcrQgQrZ5Z3yBtalO2bY
	TQPzizx1upENAUJ9qKfcsFswSR81g5yEY9fqWW/fDd9shHFNXI0FBX2HVgL5CjI9
	wgYHLbrLGYsOLCtaa8MQus0cDhgP2bgpK9Xf0UYYAquL6fr7ql1TpWTUiGeJkuYr
	OL6qXQ==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdunrhb8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 12:57:37 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-ce138f05715so793206a12.0
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 04:57:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797512257; x=1798117057; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=gWVl9G1Sje5szWqxQ0kL2t8uQSlhyZUE/5LjyGy4bDYHrvxAjRWoNfF32wK6rVoU3/
         v2bUDe/AY2HT3FQS03Jp3icHZMCzAMV827vNolpu0MIbG6OqMVVlWJaFe6z+NRYZbc7k
         wJZP1eJHTFIy9SA3cZ7U23gE4YRJHZU1/rx4PGaFqj3lIGLyR05ReB63pmwAYzrEzTCT
         45ml6zigG2tGq/reKKuAVTnhENrh45pZ1qIW181d7tlrp68Wj9Qd7Pc+4wvUgLFAO7hx
         lsOIPETclYWA6zTOvkxeLuQZFqVPjgdfRKii8ciMQYyV84ciMZhYi5EMkc8wPmeQIqn7
         J+gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797512257; x=1798117057;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZYN+Oihrijo9JWzaSdPm6IywLhZTI5M9mtM7VKk3Ycc=;
        b=h8ThxeGzymBLlTPYd5gR2B4kZtzuRDgoKEnP/amhO8X4nTrjme70qxTuRbjJqdwgI+
         EZD0QhZxCmYexU0FdacJ1TJMNktHPfvc5z4IpQJfbtDBBPziIQPOAJDjJRwBxBkZMRuS
         GwFzXasvWtUvEfH6K2w8SsVePPwXyiTuqcCy/43SfgvvVj0p87KrnAOGSR8mwSJVyvHs
         s2M7170qBA+OWonSPK5bOZnxKgLAH4OfY4J+cGegeaObSHZMXSSERrHtZ9nMNGsbC3q1
         SrThcL2kE509GG9uu+bmzKhyTUv4XCUWvjnw4iyuGIcet5VBBuevGLZqPY0Al2PDfM43
         Q5pQ==
X-Forwarded-Encrypted: i=1; AL+hErF8RGwmDIh2G+MMKOVnB3QrHGDm9WZubTLYOyFzAC3naO4kQtdg3vovzAOrknmRKJ/PIjJqimN/cCk=@lists.infradead.org
X-Gm-Message-State: AB4q+uGMeTRxWh2lByN8moiv3hkGt+etxn4ogBpxOrXvXo02cQkGkBRz
	cO1W4sRZ4d//U8u3CMkmJZziDsTQsXCcJj5GkQUZvZK8PB8SWxzMgUJm4HgQ5E43aqlw8DbW5qD
	khrnJqczlx2YI1JZzbWJ6cobZL3AXc2yfgqwS8GASkKfRUdaQeHb7aJHy6aWyPgI1iMBN
X-Gm-Gg: AZFdTZfddwsX1O7aj7FyM8Btoss5ghTv1Yk+PVdy2GwT2b8RX5SqT9YeYy2+1/rBce0
	WPaWKzj1g6HDJFEG5tGV53aZYeQ1CcXKWFAMiKYbZsmuugPJjMVi1q4pvDXV8DCOECYrWN6iYFx
	VyJ6vUY5oa0OVrCW+8qe5qlb2WIuh5MIdA33NhHotRZ5J+GG9ejDvkpKGpPeWAri7H5A9TOQV4l
	/kKwXv8gjMnOYv2njbgHyBmOlLNgVCjNwnBZMhsJ4Aito2cIXup1UYx7Moh+7HvYuptRC9QiU4o
	J/eencyPBL5fHYw7VTgh85fRNvxVz9NyKD81QUs4+aWcYVbJ/1//iwKeAqvUQ2662vd8BUoCHJx
	4CG4UWLp1r09/Kj+fPhPPCDZoSmvSxxxRwTyRRacvGv8X0mGw9RP7IAOZl1s8BijNNkc+mNMNHD
	OB9sB/08oDF6U=
X-Received: by 2002:a05:6300:2786:10b0:41d:e6f9:1d5c with SMTP id adf61e73a8af0-429e9aaad85mr1345115637.64.1797512256844;
        Thu, 17 Dec 2026 04:57:36 -0800 (PST)
X-Received: by 2002:a05:6300:2786:10b0:41d:e6f9:1d5c with SMTP id adf61e73a8af0-429e9aaad85mr1345081637.64.1797512256345;
        Thu, 17 Dec 2026 04:57:36 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3daf68d5esm6009495a12.12.2026.12.17.04.57.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:57:36 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 18:27:05 +0530
Subject: [PATCH v9 02/10] phy: qualcomm: qmp-combo: Update DP PHY common
 init tables
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261217-glymur-phy-v3-v9-2-d3562462dfc1@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797512239; l=5025;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=xYzEP7lrDkhKkySH+TmZBEI3lqMEMtKjXKsXYFc9al8=;
 b=SXRaQBcYFLFlisDeOwB3baRBig0WF8DYwiUQLVoV91IZFUxxyGo9+aq8LjMTGp7MJXgFSVKoO
 pBYhlYsIbhhDgRGKROCiiTsi9KHBHu9yCe1wwa/Qj5rlq25Pfl91cuk
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfX361WajbJFfPQ
 c0UjAifk3/qKpPnWb8Xlav//1fY7rmYQcs/a2Ih9ZbF2M4adIWdZtKrZXsN5RRPnuhNOOCc/qr+
 YPH6LjjKo8dfIQ39sLqaqD9/DLHRTFo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1MSBTYWx0ZWRfXxsbC3iGu53QY
 iTVPuI63HbTshHRQXGFy5XsF1scml29iBFKa7hROmTQh+TUtC2orBsfe2AqrkJPgkRKoRBUufXF
 58A3VRX1/1fMi45PuZm94QpooZIn8gD/6r/WJG/rHubQiJTjw7tVlDSL7PX5LHD8qgbiDYD2xUE
 J9Xl/MnFXM0kv9w9W6ZVfJitdOWFlKyhoGP1N5oUG55jzNXOVvcRWMlKCqlAuWYkokXngKrbRda
 XeZECQ4rxxGOboTTR2adj5IXP7FGbS9lAyKRyERzHjwY0ttXFQCjYpBZpIzIFcoe+XB8GoHK3i3
 SKu+RanCRp3/MBDADW8NW8DI8Yfuv089NSkMo/sGgL0+ngfrsmfMmgYKtDgkjGxG9tbwzhUkpeW
 r7UlM+fUu3qg9hLj+0SEuQRtFGW3Wj6oiPjHdstJydPddbWgoQHPmHOIoiMuEWEvtySMNa2tomy
 6uNsBwItXl7iOecV3wQ==
X-Proofpoint-GUID: FlgV1n8cKFc8_SyTYNgJLzobOgeJpJH3
X-Proofpoint-ORIG-GUID: FlgV1n8cKFc8_SyTYNgJLzobOgeJpJH3
X-Authority-Analysis: v=2.4 cv=Aq97T+9P c=1 sm=1 tr=0 ts=6b23dc41 cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=gdyAoERjSoe6FnXwYpwA:9
 a=QEXdDO2ut3YA:10 a=bFCP_H2QrGi7Okbo017w:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 spamscore=0 suspectscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 impostorscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170051
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_045738_046032_F3387E67 
X-CRM114-Status: GOOD (  10.78  )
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
	SPF_PASS,UPPERCASE_50_75,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

Update common DP PHY serdes and TX initialization tables with
corrected PLL control values (MODE0 instead of MODE1), updated
SSC step size, reset control, and various TX lane configuration
parameters including emphasis levels and driver enable settings.

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 23 ++++++++++++-----------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 80a909fcef8e..e531d3dbf3a6 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -1504,10 +1504,10 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_serdes_tbl[] = {
 };
 
 static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl[] = {
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SSC_STEP_SIZE2_MODE0, 0x02),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CP_CTRL_MODE0, 0x06),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_RCTRL_MODE1, 0x10),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_CCTRL_MODE1, 0x01),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_RCTRL_MODE0, 0x16),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_CCTRL_MODE0, 0x36),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORECLK_DIV_MODE0, 0x0a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DIV_FRAC_START1_MODE0, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_INTEGLOOP_GAIN0_MODE0, 0x3f),
@@ -1522,12 +1522,13 @@ static const struct qmp_phy_init_tbl qmp_v8_dp_serdes_tbl[] = {
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_BUF_ENABLE, 0x06),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_PLL_IVCO, 0x07),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SYSCLK_EN_SEL, 0x3b),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_RESETSM_CNTRL, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_LOCK_CMP_EN, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_CTRL, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_VCO_TUNE_MAP, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CLK_SELECT, 0x30),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CORE_CLK_EN, 0x00),
-	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x56),
+	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_CONFIG_1, 0x16),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_SVS_MODE_CLK_SEL, 0x15),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_CMN_MODE_CONTD1, 0x24),
 	QMP_PHY_INIT_CFG(QSERDES_V8_USB43_COM_DCC_CAL_1, 0x40),
@@ -1563,26 +1564,26 @@ static const struct qmp_phy_init_tbl qmp_v6_n4_dp_tx_tbl[] = {
 };
 
 static const struct qmp_phy_init_tbl qmp_v8_n3p_dp_tx_tbl[] = {
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRANSMITTER_EN_CTRL, 0x3f),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRANSMITTER_EN_CTRL, 0x1a),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_VMODE_CTRL1, 0x40),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_ANA_INTERFACE_SELECT1, 0x07),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_ANA_INTERFACE_SELECT2, 0x18),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_PCS_INTERFACE_SELECT1, 0x50),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_1, 0x0d),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_CLKBUF_ENABLE, 0x07),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL, 0x0a),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_CLKBUF_ENABLE, 0x87),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_RESET_TSYNC_EN_CTRL, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_LVL_UPDATE_CTRL, 0x0f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TRAN_DRVR_EMP_EN, 0x5f),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_EMP_POST1_LVL, 0x20),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_EMP_POST1_LVL, 0x20),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_EMP_POST1_LVL, 0x2b),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_EMP_POST1_LVL, 0x2b),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_PRE1_EMPH, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_PRE1_EMPH, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_DRV_LVL, 0x00),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_DRV_LVL, 0x00),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_HIGHZ_DRVR_EN, 0x30),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_HIGHZ_DRVR_EN, 0x3f),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_2, 0x50),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_LANE_MODE_3, 0x51),
-	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_DCC_ANA_CTRL2, 0x00),
+	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX_DCC_ANA_CTRL2, 0x0c),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_RESTRIM_CAL_CTRL, 0x20),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX1_RESTRIM_CAL_CTRL, 0x02),
 	QMP_PHY_INIT_CFG(QSERDES_V8_LALB_TX0_RESTRIM_POST_CAL_OFFSET, 0x10),

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
