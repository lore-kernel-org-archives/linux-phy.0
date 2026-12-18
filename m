Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72118606A32C
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:10:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=40yy0Bae;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AY1iKUpd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UsbrIA2J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=x4sU8Pj0KeacY38kQdRPxkdZSPKg1naRVGfPAwgsrmk=; b=40yy0BaeMoLGNfKBZ9caDUTKlh
	qXcpfJrwkndNneAnM1jQde6aX1xHvQxJ/gKWmmpuKT/q/eQ/9WycMwSnTVTVPQPec8M8y5jzvMed+
	e+0RrxMFoXHHThB/HJjZHO3QlAOkdul7CiEcreCJmlmtkBvd5HobrqriCFuxuOt6G+BzWD2mgcsHP
	HuEE1a2hJxFz6W5QfqOgCXe1hTQjdtKH4KkxyNfVYHD6umBzjrgKbz15j4Py7kNbQF89yK1y3yNVA
	uotFDQiqj+5pWumIGwgACm70ygWVln7dFplMSyOY8nBesuf0/2RYMFiXbXlH8ZMZyJAgxT1WcH0Gy
	+ErCj/6w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAI-00000001HqW-0m1j;
	Fri, 18 Dec 2026 06:10:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAE-00000001HoU-41M1
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:10:00 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bKdP1305359
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dIQILYZlPZqxifPAt8MtzegK0dffdn+o362LxLi0jCE=; b=AY1iKUpdd5DS1Dgc
	zx5Q8pqS+GkMRXRlb91KbXZP5O4WbDI6uRyefw2k38i2tMKmAW1kLDfJ4+URDEbF
	vdVvbOKyQCBcgRM91etyLP2hvDNuMlggVN3L3vY4O1lqhq9nUqaVFlZudVVpYuLg
	So5RPOdyBI1sdJ7NHa3MkP47uy+WvNfseOqjCe3Z+wPGATZYezz0w/W0W6HApigc
	i2iaK28gMxYHPzdknwiBZFjQ89kaP8DgddLjeADlVGnyrbIAgCqH0GnSOIWDWZod
	SXzv5mg98uSeBK8Vvnw73R/H3xgCtxUo4AFcVgZV0dXtQbu0/GXTWl0gR2FFGSf2
	qEP+AA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a145j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:58 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-921d32919a3so42370096d6.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:09:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574197; x=1798178997; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dIQILYZlPZqxifPAt8MtzegK0dffdn+o362LxLi0jCE=;
        b=UsbrIA2JIq1YaO706KG1QvRxIBMjRlBwTflicN8VbzpGYiALaj2QgZMC59SGT5m8QH
         1aZt82BZ1DZpeMDST7CNtZx6geRL/MZHml9wa+bmioku9n+jBa2VVWe3NympHJNfHLor
         x5QNDYhsaRXRe9XkdA+qAvr1ntedUc2ctogYzO3RvMNeTfJ42JYvQwaiPvZkQzccSUBT
         MssoD0DrkljOeEUlrpOIQ7Zlo09Gaw6cyVixDiOTRIDTrKTeShvjI7+fpJktUnwgeY/C
         qpWqBscNZZRF6CpAfRbI3DO6hqUM1J7Kp6uYUnffDGRVaiy3f9tkWXPzzNz7xEzoKjtX
         KIxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574197; x=1798178997;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dIQILYZlPZqxifPAt8MtzegK0dffdn+o362LxLi0jCE=;
        b=lj3X1Hv523B5q05u+21255MG/PSLn9xmPLsPuKHcIoehiPlzESHbJENkgYABa7OkHp
         K/l9UPMDews0hJi3H2tOavSs/1KFDQ3+y5LqCs0gpwfm9u1E/gmLNtKgyNq5VKrwswER
         4Da/i9eCkyVX49hUvb/CCYELZ1lv4XtMrjBDgSjV9+HhhVSRrKwitxnphoGVEUoJCW9B
         m5p6D5lOW2PG5QAZGOmc8PXDMGTxb82NL0KqOGu4jiuGQBj/0RSkHhFJ6mfuNNikCB5J
         wa66SkQ948RABNrHexbRu8Cs1V7egB5/31OYHYhjMc3oAsuiEfBoGizkWm3IV8BNniue
         8DaA==
X-Forwarded-Encrypted: i=1; AL+hErHpIXAd+TAOY+v2dFpr+EgRmtOcRxhvHaBb6TlucoR0UwxKMXFXOneDMIZkHcNMb5lkOTR6X2T5A4E=@lists.infradead.org
X-Gm-Message-State: AB4q+uE9hVpzB5INjG7jaYhoENHMZRKfMdQdh3j4QTastAKDlchYWEyy
	aD/XN3yo8iLQnadQKMN+gilY1ZZn194dj2Xm7kMcACFKNyac60yoRWZ/2WM7trS2Iy8vFcD61LG
	PjiEV6kRFb3sS6au4tM7syVbfzvH7KK9IsLzjDpfZ5+A+JseybChFqlicyCGCxPwsHHfp
X-Gm-Gg: AZFdTZdDPI74eQ0+c5IYlplu3OrRVP3nLn9NqCkNApkxY3I6O9fsoMJeUYAYh4U7sNC
	OHrk16iIr6TzZUuOBmiJi0lG4p9M9G507FEBCClt1cYNlp/0dXj2H8JGZJ3IwwUf533KRoMXnM7
	K3yQmJ1KOPLZ1UqYcIC77W4glvjrVL4VroS6JT0JOpy91EHWabWJ7+zXjQIYi148MbhnqEmNgfK
	FJPwSwGZ6pEXdf7Am7zUMEPtfm18305ODVxJLaoVn9v3G0z1y7kgKdOX6gtht+FPO/Hfy1yZ1zS
	+58f7XLOReXHGDRxqzY41rlM0izWF+0aBknkuo01MuNpx/0mkXCf2EGOGJPxjjPOjvYVnSHNfxZ
	5PG1pbf271HUFpR8Ee9kbQm0e2i0bZcBiDrRIkmI2NKNMvuy6rCQopxWYI7HrUOm9HwClXNcDsW
	MYerzJriyqF40Frb9VJpondgxQYvAeVpACyx3ArE1uddd5k01XkNP9g7OFqY1PhkIgugrKA8oG
X-Received: by 2002:a05:6214:f2b:b0:91e:a12c:df21 with SMTP id 6a1803df08f44-92453386475mr94021486d6.33.1797574197460;
        Thu, 17 Dec 2026 22:09:57 -0800 (PST)
X-Received: by 2002:a05:6214:f2b:b0:91e:a12c:df21 with SMTP id 6a1803df08f44-92453386475mr94021246d6.33.1797574196962;
        Thu, 17 Dec 2026 22:09:56 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:54 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:28 +0200
Subject: [PATCH v4 07/17] phy: qcom-ipq806x-usb: power the SS PHY down if
 init fails
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-7-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3236;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=EXylQshO3wxabKdWX6iFo10v0DCVCzMTtItka6YQ46E=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4euFYlJCvRt5bDLXLjkrUeBRX4SgC6jsh9w
 mMNlZdwlvWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHgAKCRCLPIo+Aiko
 1VKMCACei58Qh3M7MhV6LiYRnjSFzGhEtgM6t9qkjMKWYvsEnclJoscL8kRWAn69sVu+07HE+zQ
 LSQhQCMyYchh6Qcn8sSP/hMXpvKco+SodbD/HH3Fu+ZYqZIVaKuMz+2BO3GSCKG8etSn4DacwPB
 xO2NkTGqf+aIf1Y3M8NGdxvssETYzTNG04m/93ZjEmsvh8G3akT+aEAakfKEu64zvvooDmRUugk
 bJZBotPx8gmaUPlJQWtl2XOqUlCaeajIjG6YsjyqzLXBvsNlO9N4bjEOyiYB2P11IskdR1JhVkx
 FSxrhT9dv+nwQOB/9FDzKvREcKLmpLz7OnOuLpm2N6Xkvz9C
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ce36 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=6aNcIduoA1qweQH8xVcA:9 a=QEXdDO2ut3YA:10 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX/fw5tzsZsHok
 aSHsUYbjgl83+aZHiesNcmvBQdzSzPzZnOSaX3wkzUfnjEqSaqg19ieL9bz93ov1W2jj74P8R7S
 Y0TIB38wxAtJJ3tx0cYU9P6+0phPddwp9ei4caXztdkcvX1VOh2CkqSht+RKLcEGxv8tT+5M8r5
 BpRfD3/3js8j/3nGp9RRc5EyEdx6zA+A3DKyV2EBDVksb+GRRK+crjGsdRzcAc9WQ4FqtnCgLpl
 ds9Rlunve9cZo8E3gPf+4EyOBErKr+jrclFu0BX508ZIpdm4FdW8xtNACzZdB70y9+gxYWUDx1t
 No7Z+mh8SzvvcoApxdsQwgIQEtwzk+/MCU+uLsm5zrjRejl3S+hehWfxjHVixqrboZOrcNMsrRz
 UPnj50ptt2hPz2hs0Ek4Gxg4igEJqFUme9MoTNBLu9T7PC2i0FJU1Kukght5a0TBxM28sUozN8u
 tGR54VRtM9V6sUG6PhQ==
X-Proofpoint-ORIG-GUID: q-jKFlZMRXStzBOZwFMKfnGMEvjPkd6I
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX1KWKTVEb4efL
 T8ET2kRHVkhyCXJlows6WFFfxtsYdNV16lD4iFPleofM6xN6HIVcOJb9Q8AApUNThmggOPeoYpp
 2DIsujnby9668yyYddts3qOB64QpOIo=
X-Proofpoint-GUID: q-jKFlZMRXStzBOZwFMKfnGMEvjPkd6I
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220959_032118_59ED57F5 
X-CRM114-Status: GOOD (  16.62  )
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

When accessing the SS PHY control registers times out, the SS PHY init
returns the error with the PHY enabled and the reference and XO clocks
still running. The PHY core does not call phy_exit() after a failed
phy_init(), so the PHY is never put back into the low power state and
the clocks are never disabled again.

Run the exit sequence on the error path, powering the PHY down before
disabling the clocks. Move the exit function before the init one to
avoid a forward declaration.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 50 ++++++++++++++++-------------
 1 file changed, 27 insertions(+), 23 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index ede53e1de00b..a228be0d5977 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -298,6 +298,29 @@ static int qcom_ipq806x_usb_hs_phy_exit(struct phy *phy)
 	return 0;
 }
 
+static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
+{
+	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
+
+	/* Sequence to put SSPHY in low power state:
+	 * 1. Clear REF_PHY_EN in PHY_CTRL_REG
+	 * 2. Clear REF_USE_PAD in PHY_CTRL_REG
+	 * 3. Set TEST_POWERED_DOWN in PHY_CTRL_REG to enable PHY retention
+	 */
+	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
+			       SSUSB_CTRL_SS_PHY_EN, 0x0);
+	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
+			       SSUSB_CTRL_REF_USE_PAD, 0x0);
+	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
+			       SSUSB_CTRL_TEST_POWERDOWN,
+			       SSUSB_CTRL_TEST_POWERDOWN);
+
+	clk_disable_unprepare(phy_dwc3->ref_clk);
+	clk_disable_unprepare(phy_dwc3->xo_clk);
+
+	return 0;
+}
+
 static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 {
 	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
@@ -422,31 +445,12 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
 			       PHY_PARAM_CTRL1_MASK, data);
 
-err_phy_trans:
-	return ret;
-}
-
-static int qcom_ipq806x_usb_ss_phy_exit(struct phy *phy)
-{
-	struct usb_phy *phy_dwc3 = phy_get_drvdata(phy);
-
-	/* Sequence to put SSPHY in low power state:
-	 * 1. Clear REF_PHY_EN in PHY_CTRL_REG
-	 * 2. Clear REF_USE_PAD in PHY_CTRL_REG
-	 * 3. Set TEST_POWERED_DOWN in PHY_CTRL_REG to enable PHY retention
-	 */
-	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_SS_PHY_EN, 0x0);
-	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_REF_USE_PAD, 0x0);
-	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_CTRL_REG,
-			       SSUSB_CTRL_TEST_POWERDOWN,
-			       SSUSB_CTRL_TEST_POWERDOWN);
+	return 0;
 
-	clk_disable_unprepare(phy_dwc3->ref_clk);
-	clk_disable_unprepare(phy_dwc3->xo_clk);
+err_phy_trans:
+	qcom_ipq806x_usb_ss_phy_exit(phy);
 
-	return 0;
+	return ret;
 }
 
 static const struct phy_drvdata qcom_ipq806x_usb_hs_drvdata = {

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
