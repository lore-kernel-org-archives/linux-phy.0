Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5C3606A334
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 13:40:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0C4DP1A8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MnNxUuiG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kRamPyHE
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YdoPo25cyFnmqhmUdcncgn+UQxrkGQ007VAfHXICFHg=; b=0C4DP1A8lqzFSFW3Of0TJd67/x
	7+C6EE9YuiFxLSOrVCBkAMeyYrLFuiUuC70njq72ed6hBmk02Jf3uPgKN8c9Seo4SJcfWdGgMtxjR
	E933FWZv/cBsSWK3+QHNvWHfnt5lS+oMSZn/XPiDwY9atTnkgZWOsqf7xROEsori9dKo3+9mriVPl
	mlPF9Uy4XL7yV+InaabpQ58Ht2Ua0K1G9dDlWYjhMxiwgri6p/+fevbZDlKYuAHD3AxVeZCzp23K1
	AzvLKuaaFVsGACR79vhgNv8jRWXoXTeTQciWYrUibctm1EiSWCpXO1/wXIwnl5WmpMZ6Ak614QxC6
	Q7wMMB9A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeOD-0000000FGvX-315f;
	Thu, 10 Dec 2026 13:40:53 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeOB-0000000FGuz-2a8u
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 13:40:52 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA9sGtQ3562734
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 13:40:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=; b=MnNxUuiGvs7tOWoo
	sc38gvVKBNg1HVyGwtuwiy3I//RN+EVcRVLpyniO92bSxu2uDCGYhc7l4J6SBG5k
	jIqFn93wxBZoVzPi1wfBwB1sbkq8qOYfJo8MxcQd7MsM9WG4q75MiHWjBzVUb0ux
	nKT+c3LkaIK6UImbJ8PjFSsjr80vVuDthXjfQw+fkN5fl3ywOwoA0oTO2c7yH8tm
	8zhTl24GqK1msAWyou+RqOiZQHzOwyiobZCS5vCvsqir4WWhEhqWpCBnapt7KMWw
	x26ssZdgj5WIeXAPcfBUlPfEyej57kKKmzqVW3VJsp25e8qzO0WTtOp2XFWeo/7L
	jdP9Ww==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpujv3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 13:40:51 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce13fef9edcso498082a12.2
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 05:40:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910050; x=1797514850; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=;
        b=kRamPyHE+HwbwahuZb234W7NeOuAMZOgPx3B2AewJPgIgk5UpT/odMRXurDQiwS33R
         47YusrkDDSZSueir19m78+F7bA4cz70l7k90gfyp4HeSBiyQeYK9w7atriqjT1B6zBsV
         fuqPGdfJJJpS2o4y00XbjQ9T/s4vuCvMx5ufTvdrxAMDHiBPF4vNsOBG70l/SVUFFnhT
         KG0uU+OShqxSPI6lkoSLI0HhNvFkZt4ip9Mx1NatKQkiJ6M/KfzKnUW0TwispAxv7rG4
         O09CqdI04UCaQ86ym1cSeg6TPKXETHG1yXdcYBXQE8zwRrnAQTH29dwzxrpl4ZD4eYDb
         Xevg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910050; x=1797514850;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=;
        b=O3QsbH8bR2S4eijdZQXuNWfuUYBMeURp/B02NCpWxHM46Y5jQ4OAXTj6+J2WOMK9Qn
         I7WEwDkoNnMaBhisZNDxCxOZh8LlR4amiwdK7CR+YfurPBseZQxIj8CJ18G4T6P8bGYM
         8whPOhA9U0fjPb/qGD+rYvkMEJsoHtWjmBwfPf7no3OL/6FyuEkDS356bYR38cRMBprt
         W3d51lKz6DETovUgQ3E5GzG6a32us8z95eRXap436+IReag1XR1scyfKw/DfLRw5kMgy
         /TLeKIeV39tCcz7yyQwhIxLd6EDzE13EjaT3lsaR7w8xOz93CO94wpW5r8V4le114yuz
         HExg==
X-Forwarded-Encrypted: i=1; AL+hErGBjZMbIDhxXclVcuofvzb6PMW1Tc1dRVMNm92mYIhOSka8IpJbA0T1LqoI8R+YYrPbomHz6Fkhh50=@lists.infradead.org
X-Gm-Message-State: AB4q+uFw+oWlrZ3skxqsCMOSC0HBCb4sO+4chdUcJSPBJQ0EYSDCcnxi
	MKe/nDQ8RYgk9vUucpryUJRBSUpf0sVl/frpwNOK2bDt8QtA2V/JB901rtEST8ybpLbNNqLa72u
	ziV77CLYTIpxDs4h4th7lWDnv7BbAuxILKdy3wMvKQbBapNeArFUEkuzwIqTtMUu6e9+3
X-Gm-Gg: AZFdTZc5ewGyif0MieZonp0lC6g528Zvd1Kq6tt+BDTrN+Txe5EukMRsd/mTWGlp4aG
	bTgCs9vO4Eju0FIWEnPly9Jf/GdX7vym340aP3QcXpvNrhHM0zS2CR7Jr71i0wYy+xU+fVhLtvg
	y7ESVxtmS8Ah84pP8jqZHcYJVTBdTCs+fdkD6CrrMm4skQJnDugitsYQzLL3UQO7lY27Wc/Mgc9
	Aw6St/rJGnj+14NmmzpSwmMqeXydX2HUhfMQBOBylcKiyHgSzUohCx60YsZQlK/KDlVsDJi5Usl
	PkAS6rxH3YJj8/xQi7LZKDOpJ97TsJEWFCiFaqsD47UZHrxjRYYa949p2KCsTUkRlLJuerKcIWy
	V7c+cr76T8/38vj03oorB9cINw3Muk1X3SdaAoGzJ/u//DDG5jtiAXHDMXuDWlUAzkx8OtCOqK4
	8i7A==
X-Received: by 2002:a17:903:22c3:b0:2e8:18ca:5f46 with SMTP id d9443c01a7336-2f42c559480mr61128135ad.14.1796910050391;
        Thu, 10 Dec 2026 05:40:50 -0800 (PST)
X-Received: by 2002:a17:903:22c3:b0:2e8:18ca:5f46 with SMTP id d9443c01a7336-2f42c559480mr61127705ad.14.1796910049789;
        Thu, 10 Dec 2026 05:40:49 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:49 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 19:10:24 +0530
Subject: [PATCH v3 2/5] phy: qcom: sgmii-eth: rename QMP v5 initialization
 functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261210-nord_ethernet_serdes-v3-2-ea7a25e2b89a@oss.qualcomm.com>
References: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
In-Reply-To: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=2240;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=VmGWo3Dlmc8JcJoLpY9irmW9KslYEHkDodxI/FJfoB4=;
 b=DkXBimsfRQ/1OtcO2iti8y8GhYKpIr+n3TGFGcigJH4pF+zFr5MQPTNTJL+IzRpJgwCWAFC5m
 yJq8UpV+XY0DO1/mDbaOvDiPgiA4Gq3AvB7/oBz7S9zvfHIzvuiwMsW
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX6fWewJAUBNU5
 sbnR/UxwcHjvRiLGh2gD+f36vPDBcD1zA+6IjDg6XLigeW64+fGtG+b8JOSoscgAhJJKJpCHXJ5
 edmSqHwH75h+HJBfViUyHjDJPyAzUGs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfXyXRYtixvv9ny
 7fnJu/HH3MeGFD+31JH0l1NfywTpJpoa6DS+T7rLuNSjmUFzgk+HUTK22vNxUQV0J0zqYI9lMFV
 n8qWWYj4BrB9uUViaCrSrO3QYQHw+L8QilqNhGz4g+8of/3NElSe/1CQG5DaGQG4Z5H4SNeTA77
 nCANZVSeg+VgpSlJU9hH1cHNztMB6nzVmvWGENBcqEiFGgAxTmG8TlPJk56ci0R1d6yTJK8IWPN
 eZWWgLTxp+fgPGepFTzoylfJj5W98OBLVNYac2hgdXwk9xxqfLlFuHU+Dmv0Q1PDCuR3re4y+G3
 L96ylP9jHSYRbKozwvlMTkaARxMMkmMmnmxYiflYL0PiGCFFyFqQtTk875pQB9tYSIeDDnKvFB2
 qj8dQZR1mUqqW6klqzTwjZu2t/LboVKNL7JtTLOFZDoIMyf/ZJ+XcDrMLAeJRYEJsuyk/1j7FTk
 FA0zAQ54VbKCaokUMbg==
X-Proofpoint-ORIG-GUID: p31jUi0JDlb04ueYz880vfclSZ9V4nZs
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1aabe3 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=zZWccB1oIlK9ZdiQghMA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: p31jUi0JDlb04ueYz880vfclSZ9V4nZs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_054051_672876_45D6EDD5 
X-CRM114-Status: GOOD (  11.85  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The existing 1G and 2.5G initialization sequences program QMP v5 registers.
Add the v5 generation to their names before introducing the QMP v7
sequence. Update their call sites without changing register programming
or mode selection.

No functional change intended. This is purely a cosmetic change to
prepare for the addition of v7 initialization functions.

Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Acked-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index 04fc3e80b496..196e9f057387 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -41,7 +41,7 @@ struct qcom_dwmac_sgmii_phy_data {
 	phy_interface_t interface;
 };
 
-static void qcom_dwmac_sgmii_phy_init_1g(struct regmap *regmap)
+static void qcom_dwmac_sgmii_phy_init_v5_1g(struct regmap *regmap)
 {
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_POWER_DOWN_CONTROL, 0x01);
@@ -129,7 +129,7 @@ static void qcom_dwmac_sgmii_phy_init_1g(struct regmap *regmap)
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
 }
 
-static void qcom_dwmac_sgmii_phy_init_2p5g(struct regmap *regmap)
+static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struct regmap *regmap)
 {
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_SW_RESET, 0x01);
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_POWER_DOWN_CONTROL, 0x01);
@@ -236,11 +236,11 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 	case PHY_INTERFACE_MODE_SGMII:
 	case PHY_INTERFACE_MODE_1000BASEX:
 		/* 1.25Gbps mode */
-		qcom_dwmac_sgmii_phy_init_1g(data->regmap);
+		qcom_dwmac_sgmii_phy_init_v5_1g(data->regmap);
 		break;
 	case PHY_INTERFACE_MODE_2500BASEX:
 		/* 3.125Gbps mode */
-		qcom_dwmac_sgmii_phy_init_2p5g(data->regmap);
+		qcom_dwmac_sgmii_phy_init_v5_2p5g(data->regmap);
 		break;
 	default:
 		return -EINVAL;

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
