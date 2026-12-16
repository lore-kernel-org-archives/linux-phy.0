Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED67D606A321
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=rDObnWf0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cEGO4ddu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bBbPWgZm
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=HoQTMU2iHARTEbUo22z+T/DtZMIVes0ZWbj2wF8ntNo=; b=rDObnWf0BqRDIMbVTY/McXiugy
	jAwsAKCkIj95qirw4yfh6OTF5U0CMcEu8MoZmt3ziwYmP7cmTdM43+r2xQLCJc+r/4xXGsFMTJvUg
	ZGSvacA4IJKnbJThURGa2pltdhWfUnpa1toUp2twDeKjsBbr8nqPnXanBHzw8UpNTF4jG9nUYFEME
	unOkzb8B4vxQ1AKDZF304zWtzKX1KiQrjPeYzyhWdv5AxfwfF6KIHfd2+Tk15ZHczetUILwbhZmCX
	VhTCiVLpvPfGzpFU80Ag7WHjlD9OFPs27klsp0ShO4HGCzG7fc/c3R9hXH+o6M7ZHA3YZEWBFMo2l
	w7bNaGxg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqt-0000000BwP4-30pS;
	Wed, 16 Dec 2026 00:26:39 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqr-0000000BwNt-1PEW
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:38 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGRtq3683986
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:37 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=; b=cEGO4ddu/Ym8fyxB
	Lv1CFmkm3w67jwzdDbBSCF2plgYgIWHfTrLE94pfKiSU9mBvg24ACcV3RW+cw3ht
	YCVQ42r9AsM3RzipkULN7pR5wcdAAgv4vTBPZRjaq4YLn1BKCSXAiAcAYcrfNaRY
	PtbuvtLJUpDBki4oCZCfbLOxrj+OeazoUHrAJzAEMceNXAXz2VuBoIO9UHA57LHN
	vfv87gCRYKpzAR9KkY8Qkm+Zoulnxhv6j5PZthYSULt3ku2oB+ATmvnPIWwqfgUx
	fsnXOh/M2a7WbARtXrRBngi3CLPRCizrv/5+1U+d/iDji69t4LTu35Fv6fIq6QLX
	Y+0EWQ==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58wke-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:36 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55d7544d113so28010011cf.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380795; x=1797985595; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
        b=bBbPWgZmDiFaEm0/kyN7OjWx8PEw/c5HpVvG7u8dq2mJD+fDPLh8ipfGYYy0JQGN9T
         atxOvOtJoUfYWOLvvDyg/WLPBkFHJIyG8KgSsF4y7qc7Jf/UKftHtt5/9hKAzwBip8hv
         4TxwXn9XpRbCAdlJifCqdPVn2WB+qtXeRjelYThTWMNfm3AedS0TA+OLOTi0++FfJPQt
         Ja8y5jW6599DrUDSsVNZvPAVEpBuMTjE1wqjn6EwKLhn/eBQWOe0+T84CQVN+/QG+gkn
         gfzGaAM/QS7UVA6MKnsBSaMIp/8eysD/SpIsEuXFOxShtTfrVFvwu8XXR/Pw098xJZgp
         jjLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380795; x=1797985595;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBeq0crLEFMX1nCM5rFUFoSbV8hhyFEYtgtBfVTKOdw=;
        b=yzePYshZIrxpjp08/pe2gX1Xc3NA41cTnKwl14Utd3tHiDsGepIGj3hqmN/KAszq2p
         xbIr0H1Mr25cGzd43yMpingpCOzmJ1KL0I1eAeSH+kL+zt6mBqQUP/k2fSBhcU81ctbM
         c9G7c1y853b4xZNeyFEiCdnQ7HgHD6Ol4h/I+zV1J5Eq3vcgwei2RaMLTimBJrE1Xfgd
         yLTf4sxvJ7zrgKKTMtBHpsUFABvTIrYGRFDscX1ffWjKgcbd0grxSE97u3UYa3nvKLQl
         WubJ5Q3kduAgexsgt14wsN6ekLrrJiQFyyWjO4PloIJP9KY+ft8RlCQaDNk0W1K7xtPz
         i60Q==
X-Forwarded-Encrypted: i=1; AL+hErGRcHWOJ2FXnH2/Vdx1Vgqb3ToxgxNNnprgqWpyu7CXH1rj5o4Gvwaw3N+pkzxxaDkhzxhONARx/X4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFNoTHmPP+CqnUB0DtVs1yOG7CASNOGIbSXDRS4mI7pM4FGsJVi
	ZTekIjJdfz4liiPGRQ7EMNEKOqVmutoGLri2/ghva0EDWgYkwvieOthKzYCVTYVMFhh2MHErF/7
	/ieU7zYv0uIvBCIXJ4Ij4jS8+Xbc7oUDScMI91oSZaZIhhGNfX2ooyrMHabLb3swTjVAN
X-Gm-Gg: AZFdTZd4FY5FOwPyrC6vPD4AUYL55dNuKmgyLjeyCUsFfmIJj8sBdBrqjQqL5aEKnxn
	+trx3hGpPBLRLgbLT34Cjmf2aC0vQUVeRXIhXAT4kWrNqnTJax+1FlsVBJeaW1jPiCvgip+YOUM
	VTSS30bjhgEd2mWg6mGiw6YXW1M4oCl6j+/oakZwTKhzR+YjXaKpDoJlX+s8zPphqEZO/bkvv//
	XALAXvhwPVtf3N57plf/la2edlhNhu5Y95FgYD83inm2G4LCQkroU0y7YBBJArOk1ILxFcKugaQ
	rtWLtUvzMtzy55obpa14JPi+bb76ZDDRx3vLVmMdh2g+Eg0PiKffBmNzHWYl77IGbdJa5FoW62D
	ofRtoJn0NapbT1Sh/S7O6qH8cC/j8BTfGhaQYF+OqZFyY8Pdk+6wM2NUwoRslKodqnVzWCl90rl
	+htPk7samJ2H8nlbxBC+tcYd5uVP8mpgI3GeSpYqRmLCf219YkzJHAxK9fNcoWkecUTyrqgvTQ
X-Received: by 2002:a05:622a:1913:b0:54b:a422:59b6 with SMTP id d75a77b69052e-5603fd0a8e5mr6616751cf.7.1797380795508;
        Tue, 15 Dec 2026 16:26:35 -0800 (PST)
X-Received: by 2002:a05:622a:1913:b0:54b:a422:59b6 with SMTP id d75a77b69052e-5603fd0a8e5mr6616381cf.7.1797380795035;
        Tue, 15 Dec 2026 16:26:35 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:32 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:13 +0200
Subject: [PATCH v3 06/18] phy: qcom-ipq806x-usb: power down the SS PHY on
 exit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-6-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1580;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=qeLFgPEL/ptmbNm6lI5mYgvKYDo1jdMqKGE4RnwR9Iw=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqoqiD8/xFYSKYvZdz2losiOdppcArs5Go+b
 CZZvbC4xUeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqAAKCRCLPIo+Aiko
 1awSCACljEryZOILUrwqDhktiN581PPCawT2X7V5Xp7S6dzIiCYa4Y73NgwO1s4g5nWHrBSFcUz
 aDP7jLathA79A2hGw1ATdkC/u74IG1wtw/aR9SqDzP3fvPK5E4t51llhL+rhlol2CiXNMln3fu3
 1zc/9wRrddLnsxvHuJMHK4vTUzwutmWpzc9FwZYMW8A8en6EwgyNKnIi63oGCXJ13pfIHxWue12
 Dk6cHb7O8Ck7OsWe2HDFscUkLYwGCP/fAyRCX/DazDSEBAkrD7QzPAaASqavI41KqomwfDZJ+pX
 kUeltlTT6HKkmn1H217Yw/+Z2K66y+7RUTDYfwyyJ+gD9Kit
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX+ah29nTJeK0/
 sWlj3myaWXkaIpZVjrIYAuBoPNfnFlanKSQSMCPox9qHMzIyqEkSpKqMwlBlHkcFRfnIj5pylry
 QUj/IviYoQ4mgcgMjqBvCSUGUmn6r2Q=
X-Proofpoint-GUID: oW81wlo7RfaROA5oRIgzcmNBm8PHTOAG
X-Proofpoint-ORIG-GUID: oW81wlo7RfaROA5oRIgzcmNBm8PHTOAG
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21dabc cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=EUspDBNiAAAA:8
 a=uRVicNtDF_YUCSExWqoA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX6XWrV3numQx/
 vGuAnZDq8mEyo1SQA5/SX3AI8RnFAGlnTuQN38bzqXzSXe25pLvE5EgbnMXszfSy/+x+o3uCThZ
 3i0hfIlbGQRnHqyMnDedjo5ANHjRl8/VqkD2N+wP26Dy/j0ITyL1cBmKj5sGltNTmgY0CMOcgqL
 UYy+9H5ihNspvorbM+cl0K2ZA3o1XoimBZWooR14AAGLK/9qVcCrWn5Uk1/QgXpaEdgY//WZdw+
 ECRLRZcflvZ0M8jDdNR+zEgytwH57nWtQGyW9WWpbwMDn9RZtkF7OEdEs2GF34NSVfkk3PWR7Jq
 rLmml4a5fCUHxAOB3Zt9oiSEoUM8S+nFW9keaUVkFvOMG9asezZ5jgiWR0KVxAC9L4TdXn4qVA9
 kDLw7jCHSGSkzuCrpI2Y0imIR/xHG5RAP1sCVEISf5j/y0izfIk65YpLKiKmeZHBRVV7CUHsxAx
 3BFRoaxVIx0+sMUYTuw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162637_600751_B056629D 
X-CRM114-Status: GOOD (  14.25  )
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

The SS PHY exit sequence is meant to put the PHY into retention by
setting TEST_POWERDOWN in SS_PHY_CTRL, but it clears the bit instead,
leaving the PHY powered.

Set the bit on exit, as intended, and clear it again on init, so that
the PHY comes out of retention when it is initialized again.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index c41c53828f51..d708f06d3a10 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -316,6 +316,7 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 
 	/* reset phy */
 	data = readl(phy_dwc3->base + SSUSB_PHY_CTRL_REG);
+	data &= ~SSUSB_CTRL_TEST_POWERDOWN;
 	writel(data | SSUSB_CTRL_SS_PHY_RESET,
 	       phy_dwc3->base + SSUSB_PHY_CTRL_REG);
 	usleep_range(2000, 2200);
@@ -443,7 +444,8 @@ static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
 			       SSUSB_CTRL_REF_USE_PAD, 0x0);
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_TEST_POWERDOWN, 0x0);
+			       SSUSB_CTRL_TEST_POWERDOWN,
+			       SSUSB_CTRL_TEST_POWERDOWN);
 
 	clk_disable_unprepare(phy_dwc3->ref_clk);
 	clk_disable_unprepare(phy_dwc3->xo_clk);

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
