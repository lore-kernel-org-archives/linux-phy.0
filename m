Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38456606A33A
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:52:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=spHNBm79;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=NMlFHow4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HTli3G+r
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l8+jOc2olyXy5gcWYCxhT2TaPecEC5pD5cHldpLbNTo=; b=spHNBm79jmscnHD+DRk5mHN6tE
	VmHgobTxYiRu0SRFGgpKczmwdTJRNYr2PL2RWBVATEmpZmNxE7nl40D2yY/5GdzDr4fPZOABedtYN
	hlnl7hhmBGCcSm1eMEo8WP9CpWDRzaGpaX1FUO94PFRS7CjfhlCOpcaSq+bDyJhJoj0BlSn9MfQqP
	SgrcNxuFqbBHxZiS7LmIQvcKNoKJKwMva39uTNOaHqD6ObHIQb7CNWWpQZODegjeJylGiItQ1y4uU
	ISqDkG06ru7bkpwW6ZK7URExICCqEIEcNPWPaYm4EYACkFPv2p0l0yDUEcBWDSF79UXEMemU62YPz
	hehCYqdA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXd1-0000000BPL2-44RD;
	Tue, 15 Dec 2026 18:51:59 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXcz-0000000BPJj-2ITb
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:51:59 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFIe5sl2028731
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=; b=NMlFHow4k6c7OYlE
	uAwaClWIVNfsCvl8Y+AqXGrPZZdeDWdujXz7d6q/lCPjxf3/GdPFBJ84t4omeh7A
	RiVDol34H7eeh2Ju3y71PsXDU1bSfL/6a4CdmcOWGYGIuWX4ZxsKZN2z0Dz1ZMfc
	hHZQGpUiampqnVv0jdyldJzgfTuPCsXHbHL5YM5wJn9HdNmAKmbXhqxdT2bpPRMk
	3wBBbK45LogFRmhIC3v00hIfAV1rYSX6BxBXR1vnnJSn362GTZxXdlrlZ5IYaLsC
	emh5Q3yfNsh3JWe+tDgjBbyqVJcLDv5oFBDDkRL8oV0/TMHDEnRUF+RTDokEUvlX
	Jtehyw==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f01ch-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:51:56 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5364f562140so20663551cf.0
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360716; x=1797965516; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=;
        b=HTli3G+rOwbe9LKP5uFm3y36HTcXjiYDEO546EgryPrsOiK4qi2rMcrsXAIjkBhJv1
         whZSUX9DCb94coE06oC+/iyrXsH5/JwShbzZ3bMH7TRMZdkSVoEUhhKPhq74Hdlral2C
         89sBplJ26HA3i+TSgtfhdUStSmMWjZ3lkkVM3ZQOLApI6aphwbiJOfnxleeyCCIiLOsO
         vx4Xr6NUdoDhxJaO12yDzi8+H54yMePyNsTMX4QNCpDShLEAlg8ZLzhDlTp1E0cKTeQO
         2w+RtnlTviX7IgtL0uA0USXxeqtQSRNztulvu+baP9AVeqvHRgVVOklzwx/VkrJJtN5q
         SY4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360716; x=1797965516;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Rko58sRyorN4CmhomKj31jGT6FNAri4To+KrofFV4eY=;
        b=aLFAucZKk7BcsKVM+OIVmx+dRM33++h+bRhkND9KURkOoKghHgHHWhyyYMD0zVtzdi
         YEXmS2Hq6+fYrC/4yOW5v7zPkx/Tiv5NLYfrlqof1zLpPMKVOpWguo4wrhqZgcQ4dmeC
         FsJBH3Ik9CPqJgexcHY0Ltbnp6zGxJ0tk3K8NeMUxm/aG9EBQEnipU9Ki7dFk90zTJ1d
         /hxNmwW0lkX7MKR8E5hYgQhhm7mXEt6JPKAX8ko0IChczHdxXnTlvQ8jLVkdKbKBgVbF
         j/fOkLXg+qdefMRtm26TUNwqZUtR+d0Jq2Ye2akWr5hsLECLp6OdhZcBhkW4SZUka9N8
         NNLw==
X-Forwarded-Encrypted: i=1; AL+hErHRKF6SqLXhyB40wS+Zv92heVAqa3EBNGIltAP6tjnmb/01aD8vhoLs3my5HGu8gGVYJjEpLIWmJb8=@lists.infradead.org
X-Gm-Message-State: AB4q+uEPOX8sP83EzpkTr1BgeY7Q4LRdmgrTeADHTr21HmbeEImqYFsK
	nE1EL8NsOKL+XKtu9LKnE2W+uumHc/2bSZejFTMTCEzHeY8zTMw8g0gTirU1kHIq8eSl+qE0W2r
	cK1dTPmlDSTC37fvJyuEd1gs1imnuVc0FcvQZyXgHX8tkaY/T/qlej3LBRcxu4ljOifqz
X-Gm-Gg: AZFdTZdvDzP+MoaW1/XyZU96cPK08IleWGh1On02yevldwr53qvVhhaWyOU+/rWQeFA
	w/9IuJvTtTlFD1BQiLSB+4esHB2E3ypF1MXotITWG9mRrEdTeQ2nlPjWM/M5Ka4TvBspUWVPMZf
	MmhWD9kx4PpfKxaRFr3W2ur8xaqws3vv8LJ6REZJb3m+BnuOOIUBHyzAbyStt0uX2Q5C/Cf3OvN
	LgH/ZnA0usrYEKqI4rY9Q4kmxb5Kgrp644hTW4HNANt0WSCJB8qFOMQYxD6GtjtFIGmlzwi0TJw
	kd2Uk8L5Qy+gF6g9BVc9+cNJKTdC9WG6fEFAOT9470MoUCvTAYBK5cDZ42RWoPR2Hv1bKJ8cKJx
	MWcUL0VH3PTUrUrMp82UWJ7EBvMd+nmKMLEu9tu/N2eTbz6LJTr0nT4948mQ3uN+BGPa72H1f84
	Euype3fko4YVpPTKet6n+7QNDidgk8XL/JbBOnabBBjBdR3w/M9aEf3oYEy4qLPXvPt4+7SAP1
X-Received: by 2002:a05:622a:58d:b0:55f:5a25:9efd with SMTP id d75a77b69052e-560300556f9mr55329641cf.33.1797360715753;
        Tue, 15 Dec 2026 10:51:55 -0800 (PST)
X-Received: by 2002:a05:622a:58d:b0:55f:5a25:9efd with SMTP id d75a77b69052e-560300556f9mr55329451cf.33.1797360715338;
        Tue, 15 Dec 2026 10:51:55 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:53 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:42 +0200
Subject: [PATCH v2 5/8] phy: qcom-usb-hsic: engage HSIC mode from
 phy_calibrate()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb-hsic-v2-5-f0ecf46d43bb@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2955;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/Ds3uvu3X/CHTOTDZXTDjS1VxjcFEdBO3jNb8dcVQqM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw9h9KwYZ5Vi2G4EqdAmFHkz+NB8DMMcF1dS
 WRwjbHlgQOJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPQAKCRCLPIo+Aiko
 1d2/B/0YWg2L1F14Z5MXZ+w3BKEh5xJKjZNOgKDt9I6vUZnaBbR1osnH9Z4W/yTCmU3N4eNEdX3
 +i+CW4OdbxDcytLFFuTEG60C71u4abFLIsqEUM3VWguEQ1QToqMcECUxK7nTb5fMLtbZ/WGzK4y
 rHTNU93nilsBsMVIG3l4q+wLa2zxoZbvVWCXj1y7tW0p9cb1DlPDVqV7hGIo/npse2RQGT1TQes
 SL1Ef/t7GD67Ms4u7xykof/MAeS9k9o7NiaI/Q37SxLVnBg3WZtCSNBHyqXTi6OjHHjbI8dyCNj
 k0frPxpCCyImZyYpHwWMCfX5573IbU/Y0yhit4+GVFkuQbfI
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: HGD2tGqT8YVeY4BuoSmhS_PPz8m68oIN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX8S2+fX0X8zIs
 IbZ71FzUmi0xEutjdW14cVDgHY3pN/xitC7OvjwROsPrfuPsV4eKv6DTCwJfUU1655ox6W95Kro
 m4lwYJyI+ZTsCP8yB5bjdRkULGmIj5epQ4u42WC8Ba+Pon3WOrcgNVFw5hn+XdFvaDmtlhQP2LD
 1PMnxRQP8B7oYuIpTvqwqRQu6+myWuqoLAj7U9WxBZ4Gx+rXYiECFJHbLQqLLCKS4bGLGSOY7wh
 cZcN9a3ljUlVkJWw9xTSd4TrvCRlFIVIWuzGV1/nrh83/OMissrnhg7RGCq1xMFf1f6DJvauHPG
 0wvbMJQ2Y7/TOb9TEm63dWm0ZHVdQm1khimxPJRDLMgqrY18OkYXGr/FerdE67Hki4zs2auH1p8
 iUVHbPc79f+Rxk9ttUvwhw+bD1X+DaBPCsCva5yGchHZ9RRY3euGeGXgicO27BNarJpRKfiDBvL
 a8eSS7kiwXFTZbQ8aIw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX422qQvz4RH+1
 mhEW4l6uJU8QvoDW+9HfkopBt4Mkl47w26aRKApZXdgszOpvbx7pdY8eSyornfdFY6/QQNt/12S
 DiqRn5kAxBy2I7mN28CycM2NSqX8ki8=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b218c4c cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=0xrA-bSJ-g1zX4FYa4YA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: HGD2tGqT8YVeY4BuoSmhS_PPz8m68oIN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_105157_779025_37C6CD3B 
X-CRM114-Status: GOOD (  18.28  )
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

The PHY power-on sequence ends by engaging HSIC mode. With chipidea,
power-on runs before the host is started, and the HSIC connect of an
already-present device is latched at the moment HSIC mode is engaged:
performed before the host runs (and before an onboard hub is taken out
of reset), the connect is lost and the device is never seen. This is
why the APQ8074 dragonboard USB4604 hub never enumerated on mainline
while the vendor kernel - which performs the whole PHY sequence after
usb_add_hcd() - sees it on every boot.

Keep the calibration setup and the pad mux in power-on, and move the
HSIC mode enable (and the auto-resume disable) into the calibrate op,
which the chipidea host now invokes after the host is up and the
onboard device reset has been released.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-usb-hsic.c | 32 +++++++++++++++++++++-----------
 1 file changed, 21 insertions(+), 11 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
index 46f3a64f728b..a5bb386b2103 100644
--- a/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
+++ b/drivers/phy/qualcomm/phy-qcom-usb-hsic.c
@@ -63,17 +63,6 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	}
 
 	ret = pinctrl_select_state(uphy->pctl, pins_default);
-	if (ret)
-		goto err_ulpi;
-
-	 /* Enable HSIC mode in HSIC_CFG register */
-	ret = ulpi_write(ulpi, ULPI_SET(ULPI_HSIC_CFG), 0x01);
-	if (ret)
-		goto err_ulpi;
-
-	/* Disable auto-resume */
-	ret = ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
-			 ULPI_IFC_CTRL_AUTORESUME);
 	if (ret)
 		goto err_ulpi;
 
@@ -85,6 +74,26 @@ static int qcom_usb_hsic_phy_power_on(struct phy *phy)
 	return ret;
 }
 
+static int qcom_usb_hsic_phy_calibrate(struct phy *phy)
+{
+	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
+	struct ulpi *ulpi = uphy->ulpi;
+	int ret;
+
+	/*
+	 * Engage HSIC mode only now, with the host running and the
+	 * downstream device out of reset: the connect is latched at this
+	 * point, and a hub that has already booted asserts it right away.
+	 */
+	ret = ulpi_write(ulpi, ULPI_SET(ULPI_HSIC_CFG), 0x01);
+	if (ret)
+		return ret;
+
+	/* Disable auto-resume */
+	return ulpi_write(ulpi, ULPI_CLR(ULPI_IFC_CTRL),
+			  ULPI_IFC_CTRL_AUTORESUME);
+}
+
 static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 {
 	struct qcom_usb_hsic_phy *uphy = phy_get_drvdata(phy);
@@ -97,6 +106,7 @@ static int qcom_usb_hsic_phy_power_off(struct phy *phy)
 
 static const struct phy_ops qcom_usb_hsic_phy_ops = {
 	.power_on = qcom_usb_hsic_phy_power_on,
+	.calibrate = qcom_usb_hsic_phy_calibrate,
 	.power_off = qcom_usb_hsic_phy_power_off,
 	.owner = THIS_MODULE,
 };

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
