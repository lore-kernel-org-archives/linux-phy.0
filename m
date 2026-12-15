Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07B1B606A338
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:51:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LZ/qaXCQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=mwoAo77G;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gpp6vKn2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=H2pbomFgYB5N3BYL+WMXzLWKWnQ4TfZNrDqAKSUsgsg=; b=LZ/qaXCQiynr5XR6FghqCkS38E
	AEyjXpx0Xk48hGtqtO+xOUqms6yntj8UCIaZzoiYsZEX2xEC6n8sgA/hII0FX8PdJOXscKwREVJHW
	ZoVONtifv3Xp6uL1353adYsyU1gDOV8tzGbU1fLMpvdhwCoMRymSPFk8z6rsdREVZUrqCTNAEQbQG
	TFuSGu09V2aK1S/oxibvMFjoHARaYYzt9+vmncfLWbeJPhyMkaWnlpnILxhe8jFG7YMmglXvRfXc1
	edrJRYrj8c6WdFy1Z5UgkkJg5l+B8JaOyRGI416YpMTTmeN7q4dRa4IU3nH3NA2i/NNuzcvgGcSU7
	PSeEI5uA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXcz-0000000BPJu-3CeQ;
	Tue, 15 Dec 2026 18:51:57 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXcx-0000000BPIU-1YrJ
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:51:56 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwMSE4031804
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=; b=mwoAo77G24+Ll1Rr
	PxaLhg6k4H790zmv9z63Gzj0Q9oCPgMKgCr+aSyN9PIO6riKpj9j5qhgmAZ/0Dyq
	E5eGlv+y/NKMmLnMO+guUspK1szhfzILLDl76VA1fnAjv1jf+QeX44+9VyVPhF7c
	P0YetYLOwkQvwUb8ZncRpVEBYq196Z5HT936xXVFgmNgcPGzClbh7djadGIL0fed
	SZaaDOevg5bCTKC0sNdrWCGqlbKOklAQVhVXWCZXjpaJY/RTfKuDYf8n+hiUw9yh
	Te5mIgUkQeo0/k3Fat0XWx8oRYz+TTnJo8SBTD5wSA1bJtddxhBvFvYFO2/kBacc
	We33ww==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjac0c5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:54 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55eda8eedfeso14282251cf.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360714; x=1797965514; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=;
        b=gpp6vKn2llJiIDlaraWXZ0RBYIsUGkAT5dVCHM959h2c3WiNoNrbOFeHu5jVDHdvBG
         EB6KJUW4gcZUMcrKBusnxwFkbMJrms6YjcKtw+0l9nLRaDP3xmAfh9cMVrj2gWxEbWwM
         XltYuyCTWZxZf2OEO5V1QjKLuagMdsWSLU09DLPmtl9GkiKvHpoSHUaRwkIrmNbLeU9t
         iO5MyN5Gta1Em52uTP4ucYYrxeV5O/8NKd4fajAQfsLkFJgNpOuWdmEuITeeMVR4lv3H
         o5S1so1/PLjRiMJKZGjSkid78bglfb1SNLlCKqp05ynMJss0eQKTRSiKxWZwL7VCYAqJ
         Ov6A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360714; x=1797965514;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vDn5SE8ArLtDI5vo5E0Gtsoskw+hjoHm9AtvJs3/vaU=;
        b=2bvXbsUkbdF4JBXa4T4b2XGShwiXOwA7P2IkKFPcD8pa/LBtbWenCcA4pofgL6B15T
         d3dIfhyCgN+ql/+Py/wduy7ZFbulHd6INUvL9GgQTHDyPPhE0RTmQJ8JMVFQsaANyWyl
         DyfwKGoJE9v9AzfNtcy8GwbZAgnArGGAu7uKgTGndZ2mT3EXPxbC075UWZ/ihqIDux5M
         672h2clJj6xSncNC1/Mp15jlG+sN/kLrA+s44s36OYOMTOWPUn8H0wWDVGUKhCIx+p0P
         HCys8RQFcl8JE5nwsZfLO7PWrMxQCJRBj3aZkWIbos8HljdRK7V+a+hM++RHSFIZdCSj
         dNew==
X-Forwarded-Encrypted: i=1; AL+hErHai5gzRDIeT9JXqFU+ZlumokEMsw0Y2v74B//6d5ltx0CNNaLL1+PozDwiM4BNrtENkYd47weM3bw=@lists.infradead.org
X-Gm-Message-State: AB4q+uHmD1t9L7BRs0JuoCQyQa5Wbe7M/RTq7nySiJg/BBYBuRtwRG+V
	TDGOiY6PJG44HRgJnwfVmXxk3xdjDRJmKiOWxuY6tzqL0/p8/sajTOsPAY9tMrbbqhxGo66t1MI
	4WxLhUyWpa3yq0DcVgLv75uvilMdtO1cBNpeSZJr8kP1VBdQbrC9EQKBvNZnC8lNC3ZLU
X-Gm-Gg: AZFdTZfys1jOQVfzjGlntrPOJMwFoXJWCPXiX3Xh86vtnaILdjmC5jHoyxWpNYOrFPA
	qTvx6jR6euPNX8YXpdfK9xEmrUrB84ZK7S+UCQJGzE6AL8iDcI8ikq/YCfaydPHC1MfjgqyC9xG
	iEDJqt7XTXjGjry/9+8d05co7CFoTjyIKlyp/pc3OwkF3SI5ZRa9LimgTpgdZ5L0ji3jULT1kcA
	pXOK+Lg7jzkHU7W6vYv/tOMDB28EB0yWW328m5HU4EwRF1c8lfkPelp4nwu9p6Isq1WIgWcrSqL
	cutMF0qJgq3ZqoaR5p/9B3cyJgP1ATpQk4q/p5LrGP+KJIvLryqlNsUzNDTyNGtCRmAV+XbhVnX
	+Ow6mSMEHvQ0/kFqaDhkNNpUyd+LYGv5mJOsLcsZm7pyXueIvOqRLz/bCSObDM5VZkwUIpMVO6i
	hmsOYuNhrNekRyFjuGMbZa2Fv3nLIwzxt699pqt3hDVtENg0Lulv1ikojR1sythoLPtbzHbYLY
X-Received: by 2002:a05:622a:30c:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-5603da94f5amr6379521cf.4.1797360713922;
        Tue, 15 Dec 2026 10:51:53 -0800 (PST)
X-Received: by 2002:a05:622a:30c:b0:55c:fa5a:b232 with SMTP id d75a77b69052e-5603da94f5amr6378951cf.4.1797360713264;
        Tue, 15 Dec 2026 10:51:53 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:41 +0200
Subject: [PATCH v2 4/8] phy: qcom-usb-hsic: do not run the sleep
 calibration clock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb-hsic-v2-4-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3103;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=TwP9ecNru2zXPsHMK6o2mjAltAxVedPWG2VC0+hd1Jk=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw9VP9cpKIJnACXP9gqEVfRkYteWo8kz3zzA
 6huSDwVNJ2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPQAKCRCLPIo+Aiko
 1ZzoB/9v5g5uZNYmbEF4QK120u/2CGY8VZcGR4KrMrZPdR6VzFczEg1Yk00FTsMBp6+nmgfiEl+
 w+7NgNBkmrkE4zZbxXthIrNIxA9GokplAxHlvh3TxOBqN1ugJ031YmYKNWNF9qPEpu8z3Kkqf77
 6aE2TwZSGG+/136Rm6iQUom4INYdUviTMMoFoUV/qxU2vLKP4uYBnvP/6/78CNzF5uPMXBsAtgm
 VSR6DzhTPzpDPjv0FMRRo19CB2cBwuPLm6X624lImeCin/g2G8TSzAciZCJw/UqMOC4kLaz+4x8
 7QQZrVujf2t+ch0jarFbVcCQSQQ7Vxf12awM0V9+vWbBRGA9
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfXy0qvvYLIXit0
 5Z42zYJkTNMuZlk7+sPOika3xSrAnJyyp5pKZOPGTPg8IbEqPRab/nIAooyBJObQYDFhaAdlqcy
 lUn6HxCuTovipHqWdvH0AAZMy88D+H4=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b218c4a cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=sLAUd6rJZ43N6hTgV8wA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: 06rW9I9dAUS-zb1QcYS8tApz3COqSYBj
X-Proofpoint-GUID: 06rW9I9dAUS-zb1QcYS8tApz3COqSYBj
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX26KOunpa+9uQ
 6+Vnpr66RZdXKS5qzkWIpQAtPMQM2xxw8T6mt0hh0zdslRH9Yj7dQY9szGtUesPOjvTiM5r7PKq
 niIsn2U/mYdYlY5Gerz2ZLm9KGex7PgYOAs2J+A/px3/lVLdMAYMRqI72/c3mN82wdRKrRtca1R
 S5EnE9HLX5IC3nu7iSC2YzfnI7fJCTm/Kqb4rqZAsF7WWMCoyU4GBYabAPbozCKvaRrSgC/7LsG
 gGpXDzHIkYubT1N67Fq2rTw5Mijviz1Epc1XQkkPlYfeo7dmacYc00iXRKO3wOAjsigLEyb5EUp
 j5P7LOAQp05f6wlSTG1lTCeeK/foo9ksJk6qr8RfvQqoAXnwkjwm8nsFhG4J3qS4AjZGEeH4BWv
 8bIZVIcLDH2e4OhQOJV3nUBjs8Zm8mZIpM38Rj2Ue08QdC+A+NgJmCpOWcODQVnJyF5erpuWZW/
 ZFsgne4IFTspQZbJQPA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_105155_532071_8990CA40 
X-CRM114-Status: GOOD (  16.18  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With the cal_sleep (32 kHz IO calibration sleep) clock running, the
HSIC PHY engages its sleep calibration: the strobe/data pad
calibration converges to different values than with the active
calibration alone, HSIC_CFG reports the sleep calibration state, and
the port no longer detects a device connect - an onboard HSIC hub
signalling its attach after reset is never seen (observed on the
APQ8074 Dragonboard against its USB4604 hub, by comparing the ULPI
register state against the vendor kernel, which never enables this
clock: with cal_sleep enabled ULPI HSIC_CFG reads 0xab and the pad
registers 0x0f/0x0d, without it 0xa9 and 0x10/0x10, matching the
working vendor configuration).

Stop requesting and enabling the cal_sleep clock.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c | 18 +++++++-----------
 1 file changed, 7 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
index 492559c5aa01..46f3a64f728b 100644
--- a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
+++ b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
@@ -20,7 +20,6 @@ struct qcom_usb_hsic_phy {
 	struct pinctrl *pctl;
 	struct clk *phy_clk;
 	struct clk *cal_clk;
-	struct clk *cal_sleep_clk;
 };
 
 static int qcom_usb_hsic_phy_power_on(struct phy *phy)
@@ -38,9 +37,13 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	if (ret)
 		goto err_cal;
 
-	ret = clk_prepare_enable(uphy->cal_sleep_clk);
-	if (ret)
-		goto err_sleep;
+	/*
+	 * The sleep calibration clock must not run: with it enabled the PHY
+	 * engages sleep calibration (the strobe/data pad calibration
+	 * converges to different values and HSIC_CFG reports the sleep
+	 * calibration state), and the port does not detect a device connect.
+	 * The vendor driver never enables this clock.
+	 */
 
 	/* Set periodic calibration interval to ~2.048sec in HSIC_IO_CAL_REG */
 	ret = ulpi_write(ulpi, ULPI_HSIC_IO_CAL, 0xff);
@@ -76,8 +79,6 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 
 	return ret;
 err_ulpi:
-	clk_disable_unprepare(uphy->cal_sleep_clk);
-err_sleep:
 	clk_disable_unprepare(uphy->cal_clk);
 err_cal:
 	clk_disable_unprepare(uphy->phy_clk);
@@ -88,7 +89,6 @@ static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 {
 	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
 
-	clk_disable_unprepare(uphy->cal_sleep_clk);
 	clk_disable_unprepare(uphy->cal_clk);
 	clk_disable_unprepare(uphy->phy_clk);
 
@@ -125,10 +125,6 @@ static int qcom_usb_hsic_phy_probe(struct ulpi *ulpi)
 	if (IS_ERR(clk))
 		return PTR_ERR(clk);
 
-	uphy->cal_sleep_clk = clk = devm_clk_get(&ulpi->dev, "cal_sleep");
-	if (IS_ERR(clk))
-		return PTR_ERR(clk);
-
 	uphy->phy = devm_phy_create(&ulpi->dev, ulpi->dev.of_node,
 				    &qcom_usb_hsic_phy_ops);
 	if (IS_ERR(uphy->phy))

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
