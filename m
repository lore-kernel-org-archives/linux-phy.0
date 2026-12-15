Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 942F4606A31D
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 18:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=0tUta9ie;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DeuI6Ukd;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=e2CXtaWQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=7XgY4aBY7Z/+7BtLg3jFDj+zJQSq9qD28bOnZYjSdjY=; b=0tUta9iel6zrtys2VeoVebx+r/
	o9jX1//oD8hWo0BmNP8exGZWAhdnfMfkEDXwKKPwtqKp5dgcBN8PNJOUvT1XkixH24T7uVanOXgzx
	TDiWE8s79uchbSUoxGIJC88BCkXye0FxSMYQlVriM6bCBHiCWcwI/cRSakuiOMRvK5pldq2M47UUr
	H7gehplcUbATnYsbXFKcxZtJqhKGg7Ji4bp73/FVb4IxRR1LiFLhRSHLgJFv8/mm0ykXUDSqBe/Ic
	OunnKUiI2yS1HoLe13wbIexsncVApLWzO0fTjWPm9xjgmI5+LGtNNOKw1lDEmjWuvz+FcplQxNtiX
	zKvPd3nQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXd7-0000000BPN2-0KY3;
	Tue, 15 Dec 2026 18:52:07 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdXd3-0000000BPLc-1WPo
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 18:52:02 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwZOb4032109
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:52:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=; b=DeuI6UkdhqsxbyQ2
	pBDIdJhKy1FHniCCZR+gGZjbabV5LLF5PejGd1vfmbLDnkGiTOpFdVAxjvWZ7hPv
	I+g8aBX8+eViRIIN19QqY8EacGs8QfFvjH1jLbHeP2KpE0tkBRF8TAVeuDrUBCI+
	sGjGw+wWbxc6MUm8ZqRIvQgn8lrnlmkEMCROA+AS9ypFz02li688yaPgWEHqu/Fz
	ckR3xHYWbhxKIlrSpl+VxNXASEJltTEepl1sx2xTFaNtnkhCqb+0JhLFpaN2HZff
	JekopIZEaCzzHa/0t5V4ptx0ZoZ+w176s1Ce1PMT9h8O9040oMeZ38/Wlypl3w4w
	0EEPGA==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjac0d7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 18:52:00 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-5363763b556so17493541cf.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 10:52:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360720; x=1797965520; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=;
        b=e2CXtaWQO+MCFdLk91OFm4TYVRA7UTSs6QiSUCEeMTApZKOApU2rfeLaLl3BCGKXyi
         wBmVxmsUOnCuPEIHASGtgxwr2QDSenYDZVVf6eX8kvv0Cluv1seQKPYh0VvANZZ/VnZr
         WWdpcKY2bMn/Owi9C7d5tpVCBKihUHlSmfhjRVZmM94lpp1zxEbOxGEoTfjR4wokPMSz
         uBTnydZgNx4ANGoVNGC2SkSY76RN2prCGWn0xh9XHEAJ46SzlUyfO4K2ansVVb/Fl+yM
         2cyiDotZHZY6D9vgnhV1XKYYAbCeL9ajRpE1acskEAXclhQ8mCDCxd90izjchPS2Yn8q
         rHDg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360720; x=1797965520;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=eA68OnAmRMwt6Oa7SIgH4rseOSK8cOsV7tBxmJKNmq4=;
        b=Ri+Gp381uSmRb7ZaQWNGx0oyDIGQAlXByhDlQRJq+SimhMPiycN8aRQT4gdodmcivV
         LqP06iiT2pUPeP5ZGZuqN6c9aScZe+TpfM/NWxo9xZfFXlrYUMtsAhpEGGuVY2yHfu6H
         BaQM+CxP60xG2ShMMVKXqkhIGZI/jGSDStXSYPjQKwUFCzxb12/a0MPhJKKA1aB47JqG
         XgbhpsW/RBP2SPiS6z6lLBUeJWRs3xO2fr64b1zlwSi7frBcaFTIKtBL+YRIwf0rC5bl
         0ubnEwXFQUShZasfK5gPLppxh6RHEKKmg0r50rvd4JmlEmpEbiUOLvzUCiF3Bf5yUG7I
         GUsg==
X-Forwarded-Encrypted: i=1; AL+hErHP/MaJ2CdKte6nj5bJxxtLJZg1oPMdDJzVxBlTEtWTJatHo/c7PFerWkard3Q++yhTQBm3qY6ovZA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFgejLeJy19OkX4hx6pw7VKhdfqnPOAxt2UZd/l9ylhFDvDLyAx
	/HTex8FjszVI5yzoSLTLKTUJzKFnnv/VniCTvyQx5NDHMDsI2O35KteYeEoXP2vNEYD1h+JW2RL
	2dt4S2xWNLRlA3vg8hO8jXuxFw6PDDY8IBK3Fv0Y9JDioOoBR3ehoz//uqp107VVf+co2
X-Gm-Gg: AZFdTZeTODMi4GTM5goYKtn4+Zc6+EAjcRv1uQCzCRKHkr6ix/DEBg9VJgpKWFn5QrY
	BMaJqmJ2gOJ5AN/AwmZdz/5PpsNtj9S6PA2OkQR3tyhhoUGKmKpKRxOnZJjBKS33gYo0boYS+El
	iwH7XkcuFU0d5G40wswyQ+NIU8ZKpvK/c9LABIZKhTi8ei9v5F2O/gnFHeo6QZwdgFFa6odpm16
	o794wa8rQcYaptlGZuxJCcCEhtoZTxBgkz08AN3TfitqlrVtW7xLS7P9HXZ50ZDGS6gWqz4UiwZ
	hh1DUT5Yhaz3zsLEqyGucXGvUSJdPFolCo/QH4aP2qe201e13effoZ1qRajDSXchA4MEijkyTnr
	lqo7lA7IwdOhOROt03t5qPm1TaRMwDee54iTX0fSvsgp8uojo5/Nk1aPRc8lZ41t36DbVJzX7bD
	X8vLPq9suIUG4VNR5k6KcNn3mLyFR4dxmPrFT6/ZGH9JfLUkT4NEzSspUJ8VFxPje3JpPlZ/NT
X-Received: by 2002:ac8:7646:0:b0:560:2144:8d5c with SMTP id d75a77b69052e-5603dd2a4a9mr3980341cf.71.1797360719762;
        Tue, 15 Dec 2026 10:51:59 -0800 (PST)
X-Received: by 2002:ac8:7646:0:b0:560:2144:8d5c with SMTP id d75a77b69052e-5603dd2a4a9mr3979831cf.71.1797360719193;
        Tue, 15 Dec 2026 10:51:59 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:44 +0200
Subject: [PATCH v2 7/8] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb-hsic-v2-7-f0ecf46d43bb@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3343;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=MZjPOCH1WK7uz4ZHwyK5vabvVESnMhNHdS8z8qMJAdc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw+LOnHoNsmgCrgD8qm8iZ1La7Q7D3I8ukup
 nkNIuLfAU2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPgAKCRCLPIo+Aiko
 1bmOB/9kt/vsOJUZWYVZoeG9QmdKj2GN5xr1D7JaYzsWlW+ADuW2MOay328Vde6NV0MtceC0nHb
 T5ILFILohMmPBmU1Hqpl8qgohMVyrtIfTPxnrych6Jzik9H95NNTPPF9IcgDX/KqP+l0snKhLLK
 Ri+jgb3LXFPdeJoe3j8vhhXUovW6VuGRAZIg4JAPQQc+fjREzi5DiS+FKb9fHDpMT+s01kaiTl7
 nMrQ3gZRq4vJH2KPdKhY0LL0Fv8y+iO7A0RniBmdz2la4G0HO0m/HxtKlg/d5JU0rpMxXk7QoBx
 RMsT1wcDAF22TksUu1ZQttLUuA27QF92+qJ9mjnYZSdD2zNq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX3IxX/dUWPrGL
 4WD+j/58k7AZJ5XJDfKBZa4vG42c8P+ucXvQS3A33GQa3i4dcOtVf3Of4dbt/kngk0z0WZmbKFj
 GJTzUnvKYRnxgxMe+Hr9bISq1AO2Wpo=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b218c50 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=5Fa8TnEhGjnZuDuQp3UA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: 8WMt707j1CrOEFsKYsY1z8M9oj5-GhT4
X-Proofpoint-GUID: 8WMt707j1CrOEFsKYsY1z8M9oj5-GhT4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX4+rcIYWHWYDU
 8ePVJJMWIIgZfH5Mpelf9jpSqhbuagSIS2ZMPrnkDXiW9+upfc+cthyTJxM84iDt9xH3fuGHdV7
 eJtUDjjk7bwEE94G1t8vf/e3tfuOKj0F6VEONqCd3jCwXKjoBtMb2LlQoyTlCmqaz3K5s2/qlkg
 yxjVpGn1dxdvLQCWOFk1cj8ndhMQLYC3mpdhf//Z+87GGFzGise1bHbnph0185y9U7iYUfPEK42
 zEbob6KsFOs2GqsQ7b4n3psqLvHBKfvCuVb/O06w3toKHHnjEounTMV8Q5JNBJm4MXtew56CbZ7
 DxMq21MQkXgkPlY0SOSx4+pG3Fy1wuQh0BB0WDefHuaEn53JR7eXnSzgQrPc9qNtLXMsy21Q2XZ
 CoUWyR6Nsxjod2vtF/w24rAoddnJrJTcNDoB+DBb9irLF4UWiTUhHApnL6/mAZlt82SEnVnSg5E
 Ugx9PXHtBl36JYA1nMA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_105201_448028_30647912 
X-CRM114-Status: GOOD (  14.05  )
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

The MSM8974 HSIC USB host - a third Chipidea controller with a
dedicated HSIC PHY on the special hsic_strobe/hsic_data pads - is not
described, leaving boards with HSIC-attached hubs or modems without
upstream support.

Add the controller and PHY nodes. The PHY is a ULPI bus driver present
inside the ulpi subnode. The controller requires the VDDCX corner at
nominal or above while operating, as voted by the vendor HSIC host
driver; the vote propagates through the USB_HS_HSIC GDSC and the GCC
up to the CX rail.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index 4c7a46e92d13..6cdfb92ca729 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -779,6 +779,50 @@ usb3_ss_phy: phy@f92f8830 {
 			status = "disabled";
 		};
 
+		usb_hsic: usb@f9a00000 {
+			compatible = "qcom,ci-hdrc";
+			reg = <0xf9a00000 0x200>,
+			      <0xf9a00200 0x200>;
+			interrupts = <GIC_SPI 136 IRQ_TYPE_LEVEL_HIGH>,
+				     <GIC_SPI 148 IRQ_TYPE_EDGE_RISING>;
+			assigned-clocks = <&gcc GCC_USB_HSIC_SYSTEM_CLK>,
+					  <&gcc GCC_USB_HSIC_CLK>,
+					  <&gcc GCC_USB_HSIC_IO_CAL_CLK>;
+			assigned-clock-rates = <75000000>,
+					       <480000000>,
+					       <9600000>;
+			clocks = <&gcc GCC_USB_HSIC_AHB_CLK>,
+				 <&gcc GCC_USB_HSIC_SYSTEM_CLK>;
+			clock-names = "iface", "core";
+			resets = <&gcc GCC_USB_HS_HSIC_BCR>;
+			reset-names = "core";
+			power-domains = <&gcc USB_HS_HSIC_GDSC>;
+			required-opps = <&rpmpd_opp_nom>;
+			phys = <&usb_hsic_phy>;
+			phy-names = "usb-phy";
+			phy_type = "ulpi";
+			dr_mode = "host";
+			ahb-burst-config = <0>;
+
+			status = "disabled";
+
+			ulpi {
+				usb_hsic_phy: phy {
+					compatible = "qcom,usb-hsic-phy-msm8974",
+						     "qcom,usb-hsic-phy";
+					clocks = <&gcc GCC_USB_HSIC_CLK>,
+						 <&gcc GCC_USB_HSIC_IO_CAL_CLK>,
+						 <&gcc GCC_USB_HSIC_IO_CAL_SLEEP_CLK>;
+					clock-names = "phy", "cal", "cal_sleep";
+					#phy-cells = <0>;
+
+					pinctrl-names = "init", "default";
+					pinctrl-0 = <&hsic_gpio_state>;
+					pinctrl-1 = <&hsic_state>;
+				};
+			};
+		};
+
 		usb: usb@f9a55000 {
 			compatible = "qcom,ci-hdrc";
 			reg = <0xf9a55000 0x200>,
@@ -1701,6 +1745,34 @@ tlmm: pinctrl@fd510000 {
 			#interrupt-cells = <2>;
 			interrupts = <GIC_SPI 208 IRQ_TYPE_LEVEL_HIGH>;
 
+			hsic_gpio_state: hsic-gpio-state {
+				data-strobe-pins {
+					pins = "gpio144", "gpio145";
+					function = "gpio";
+					drive-strength = <2>;
+					bias-pull-down;
+				};
+
+				ctl-pins {
+					pins = "hsic_data", "hsic_strobe";
+					function = "gpio";
+				};
+			};
+
+			hsic_state: hsic-state {
+				data-strobe-pins {
+					pins = "gpio144", "gpio145";
+					function = "hsic";
+					drive-strength = <12>;
+					bias-disable;
+				};
+
+				ctl-pins {
+					pins = "hsic_data", "hsic_strobe";
+					function = "hsic_ctl";
+				};
+			};
+
 			sdc1_off: sdc1-off-state {
 				clk-pins {
 					pins = "sdc1_clk";

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
