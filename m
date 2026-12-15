Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BEB4606A324
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eacKl5rG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WPl2CExS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=V8Q4j/Op
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=MxAXDq442Npi8X4cDKRwupW8oeP/sgIunHgyUv9HnXU=; b=eacKl5rGzh4XvzXugbKS1bfXIJ
	fWuVHLEsBvps+RNiDnTr+DcT2dkGdzWvV1Vs+rLVWJddFuCx7DBL0vrBMrvjaR79ccO4gc9yTRyHk
	zDlcQj51+Lbje7YjtfKat9NsE43ZLWvlPaP6Ax3dTBpsKrTleoKL1F4zvwtvN1DQNjZOyo3qQNBRE
	/MeSlgd99Ug6iM3NTUXecOdr3CgCeBM1B+ezbcIdXmNniwAY6x01ZkO9bo9NuVDXTJsyc8pgCuQ9H
	/Xoi1bdkts4DpQQSVhPlNa1VtoksTcla4qTHtyniB1gEcOW6uVvP8a7bwQmfyYOuBoNBtcv3kybO6
	KurFwhPg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7k-0000000BFdl-1CQY;
	Tue, 15 Dec 2026 17:15:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7Y-0000000BFam-0SYt
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:25 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwSaN4031948
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aIdLoDKPtfajQL7bSQG5GNwOLlr/AhfefwOucpF5Xos=; b=WPl2CExS3IuCS1AZ
	ZmhdUNeJMAmftJjUmp80ds0P/RqpZBvgzfpjRXHfJUpOe0z0xOftliPwpKVOezbH
	LEBa4KoWLgm3b0/SwVG/uF+aRdR5dE/p17kvmUzLaSVAcmCrLYR2riqA4OmbPJxf
	R0RI7kD5OftmNX+Az2Tq1D7zU9u1df26OrW1xqRHg04Yuhlhq759q9oE3hE1K3UV
	Kj5C+5yF9jnThLGKKTzjGLZPs0zS0qEnlc+OrbMsiwFWm0CIDYbULLiggkhyB41d
	Z0trLBuRBqY3Xq3MYzzTh8q+tWifoXMeKPiuMcUKoOdxN2+bzVWrqt/J4TBnPDE0
	gEFeTA==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjvjabmcx-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:23 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55ea8213ca4so9781531cf.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:15:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354923; x=1797959723; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aIdLoDKPtfajQL7bSQG5GNwOLlr/AhfefwOucpF5Xos=;
        b=V8Q4j/OpGyvHnimTSjdD5/8UAKFXjxE7AefzqHEJ5I0UCFTjHxk0xT7R9eTO4srsxj
         v/Y7l+fyzBBBiFi1BkI9DQrkwnQZQyi5cI/8FV1zRX9gxT12HPVeXrkmFY3cSdozRu45
         B8K5pjv1oWPJAHrGm0rx1PNvPSMETvZC6yj1+jtqG+Ln1mkmsZ5TsOBAsaKVziY9EwYM
         SefYwr/truBDo1N8lI7+p0M0x6BnMRLXMmjZgnC1OEY69nFACoDfYJtyvNMXwkOK5H9y
         Y9715N4zNE5LP0fqAbG9L+/MpEywlvOT2Ug7JRfV0UJ8d/RoQkHnqwxn7WguJNPdaOg7
         gyRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354923; x=1797959723;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aIdLoDKPtfajQL7bSQG5GNwOLlr/AhfefwOucpF5Xos=;
        b=Z6S+oBsUsl5fMoihyoeYDmPP57+BnUi7DkWj04/T0r+DHMg2JUEG5zHLzDTPdMSvhw
         2egUEsA2490jhKVL7yYEO5YCnbQ5h1JBqlFtBnqJgQ0oqTS/jLJOCDvjWwUanz+KpJxE
         cTgn29UuOwqTCq6HWFVwvUQj99rgDAUNmCmZl+j/cPHh49P6EgsbGyzBxtiW0c78wc5z
         BANXFRtjlnLweBiqFBpqzX9tb1RM8mUWZZCqKkfaMS6HUg4Is1TsMy4mFBII3NcpIEOh
         mPNH4DbUse1rQp1qq1RLjtXbqSwOnFaqhT2nWrFnEs5EvGGNAzGQvtNT/YaW/BZchycQ
         ddog==
X-Forwarded-Encrypted: i=1; AL+hErE5ueSITIWk17i2ol3ZIeiaZD+SDhxdYLhXo84rWimWTj4cp1Et7yyvhQkc9GIj/wSUNmDOGz7bu04=@lists.infradead.org
X-Gm-Message-State: AB4q+uGWbXpkVWA3KQ5KvDcE1ABgj2BvMjJoqiorlE407JM2Vsb0TBk0
	PMXOlb/whO6ZYRn4zuMYS7eCmYhfEv/CkSVPo5cRErn97iQKVTD94h4hrtY6vdfBtLK9o5h/SZk
	9xXJcy0DVNpws3aMt7qbPwB/FsMsOAt7bb6eu6rQPulr1T4ZXgTerS4+VR/UXXf8ZB0bu
X-Gm-Gg: AZFdTZcHSgMSpNszjmHMVT8cHzUrv8QtyMyLk6GwIawlYaXTwKk9wdOza0x625CFFlH
	mrY45YT9puV4FAbdft31Nd123fF2r616+PSQtmjZF0/E7Y/ZeZKThqbF8kFR80AD18Xja53l140
	TJ4OVsXFwLS4ELy+bE6RkToZ3Nt94CZQPHu2LomGiL8fM1NHWolDH0JVm0uvzvqe9Yy7PsfhJpD
	EpIXaU5dOM2R4lKX2ssly30aheRWxorPhxMjU8h4lh4tEVe8c9ZQlVnBzCo6LmFTAPlt2V8XHin
	8ZUYR7LOxLc7wjRoSPMZIpEtZXS93WEUs/KgVLxThRtm+Lv4/Jdu9g5tNVZJvAaFJLn2J3xQcnR
	ufc3+S++vOkQtwFzVqCg07dkalyc5rhPF2qEh2KDS78l+L6v9of4D4UxXKT1HX9gMGyHCONDiPY
	EDffrlOgm4Wb7opYIRAgvoleXAnfy1fqRfF5tI8YzUyk0aPkjP4fvLtvLiZk5NGcQmhM711WV3
X-Received: by 2002:ac8:5708:0:b0:560:2144:8d6d with SMTP id d75a77b69052e-5603dd31adcmr38201cf.75.1797354920527;
        Tue, 15 Dec 2026 09:15:20 -0800 (PST)
X-Received: by 2002:ac8:5708:0:b0:560:2144:8d6d with SMTP id d75a77b69052e-5603dd31adcmr37421cf.75.1797354919889;
        Tue, 15 Dec 2026 09:15:19 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.15.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:52 +0200
Subject: [PATCH v2 14/14] ARM: dts: qcom: apq8074-dragonboard: enable the
 USB3 host
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-14-355309fd8af2@oss.qualcomm.com>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3000;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CFiaR5pRZ6CwwZig1L7so30gQO2/KerozmlNkRhMVmc=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWJlQIhP6tcNY59lXroK+biosiIQq4qU92LQ
 6t4oSbymBeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1iQAKCRCLPIo+Aiko
 1UGWB/9UlpHpwfjb8S+S6zhQVDeJ15YugODywLAAmfnR1Voq21QpADg5LjylXDVKLQDgAOXaEAK
 AgSR4CUTQCbxymIAcZ2ntK2qDGK0csgnpOcmhq1H0+GirnPW5UlnWKCMEUv+0Eqr1MMRTnQqClj
 K2ng+vXhsfeZxTRLdv4X9rZzQ4FYsXo2HCT+GKLLG3ejbc2wGDockLek61LgR6klYp05U9qciYJ
 kASowU3kpqh8wtQNy+Xly9cFvqaqBtEZ8OZp5d23iIsB4Z5G6f2QXbIOJi2PQ+nac02XXmNUe6I
 2Xy8lLfvOL3cdrVjJs1XEqZldb1Gu5erRWppBhv3CTPZ2upA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX+slAl+ei+XpI
 9IBakfWHbNbyccJ7zAbgj8M/w8dz82RDHG/UxNJTh+AY1d5V8Gy1YHEHaCCcjzv86AG2fL90pRZ
 jMCtdPsINbUXQCer2UXY6N6ADOonROY=
X-Authority-Analysis: v=2.4 cv=ba/+w+PB c=1 sm=1 tr=0 ts=6b2175ab cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=Qmj58Mw3lRqonrIqtZoA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: KyDFN5Dk3l-jE5xhlaBvsrHW7eLzEcww
X-Proofpoint-GUID: KyDFN5Dk3l-jE5xhlaBvsrHW7eLzEcww
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX/UHWLkgNFtz+
 KLecfQXvxco/kieUkK8CkTNl61jOE1EdfLfMRDBWrbooJjJ3kCMCqPf4w9FGRHANlkXTINz+umW
 JkwPXfVnKUuHnV/DCL8zVpsSmqI24tmtlQ6slcKzMZmNmMfam4+ku8A4XaV6LmN2cTirJANwSO2
 ZLUh/b7ruow0QBhlBRTFIizBSuiWcXuCPL9lSTd5zyir+ESoOKltHcJIfhjHLbJxCNbxYnMw79P
 MDkhIAnjDpCWmKPzQ4+8JhbHNZJEmWuWK2dvGSLPvIyYqxKkgYo5BGUzvu5CoVCVw6XHz1bHS6w
 aCxmnPwBsd4RGA6Jnzui9hFlTcZSUduer9A+kbyGf+jrXAEAgNAmAH5SUm3MKZaZo/u4+wISwe7
 yo48kpCrf9jAiICooxrcJjvsrh+N2B+G4eJlyinHKzVCohD0uUVxwAVN0petGvWRbMPsimi3yXX
 /vEMb/37W02zqfqQn+w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 lowpriorityscore=0 phishscore=0 malwarescore=0
 priorityscore=1501 suspectscore=0 bulkscore=0 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091524_193658_D4D5068E 
X-CRM114-Status: GOOD (  13.09  )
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

The USB3 port of the dragonboard drives the onboard TUSB8040A hub with
the AX88179 GbE controller and the PL2775 USB-SATA bridge behind it,
but the controller is disabled and nothing describes the devices, so
their reset lines float and their supplies are unmanaged.

Enable the DWC3 controller in host mode together with both of its
PHYs, and describe the onboard chain as device nodes under the
controller: the TUSB8040A hub pair (with the EEPROM-programmed
0451:8041/0451:8043 IDs this board reports), the AX88179 on the DN2
port and the PL2775 on the DN0 port, each with its PM8941 reset GPIO,
all powered from the always-on 3.3V carrier board rail, modeled as a
fixed regulator.

The SuperSpeed PHY is required even for the hub's USB 2.0 half to
respond: with the SS PHY left uninitialized the hub connects but never
answers enumeration at any speed.

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 61 ++++++++++++++++++++++
 1 file changed, 61 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
index d3ae6c6a6f83..083fd8fa0aea 100644
--- a/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
+++ b/arch/arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts
@@ -50,6 +50,15 @@ mpss_region: mpss@ac00000 {
 		};
 	};
 
+	pwr_c_3p3: regulator-pwr-c-3p3 {
+		compatible = "regulator-fixed";
+		regulator-name = "pwr_c_3p3";
+		regulator-min-microvolt = <3300000>;
+		regulator-max-microvolt = <3300000>;
+		regulator-always-on;
+		regulator-boot-on;
+	};
+
 	vreg_boost: vreg-boost {
 		compatible = "regulator-fixed";
 
@@ -477,3 +486,55 @@ &usb_hs2_phy {
 	extcon = <&smbb>;
 	qcom,init-seq = /bits/ 8 <0x1 0x63>;
 };
+
+&usb3 {
+	dr_mode = "host";
+
+	#address-cells = <1>;
+	#size-cells = <0>;
+
+	status = "okay";
+
+	/* TI TUSB8040A four port hub */
+	hub_2_0: hub@1 {
+		compatible = "usb451,8043";
+		reg = <1>;
+		peer-hub = <&hub_3_0>;
+		reset-gpios = <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pwr_c_3p3>;
+		#address-cells = <1>;
+		#size-cells = <0>;
+
+		/* Prolific PL2775 USB-SATA bridge on the DN0 port */
+		device@1 {
+			compatible = "usb67b,2775";
+			reg = <1>;
+			reset-gpios = <&pm8941_gpios 10 GPIO_ACTIVE_LOW>;
+			vdd-supply = <&pwr_c_3p3>;
+		};
+
+		/* ASIX AX88179 USB-GbE controller on the DN2 port */
+		ethernet@3 {
+			compatible = "usbb95,1790";
+			reg = <3>;
+			reset-gpios = <&pm8941_gpios 9 GPIO_ACTIVE_LOW>;
+			vdd-supply = <&pwr_c_3p3>;
+		};
+	};
+
+	hub_3_0: hub@2 {
+		compatible = "usb451,8041";
+		reg = <2>;
+		peer-hub = <&hub_2_0>;
+		reset-gpios = <&pm8941_gpios 6 GPIO_ACTIVE_LOW>;
+		vdd-supply = <&pwr_c_3p3>;
+	};
+};
+
+&usb3_hs_phy {
+	status = "okay";
+};
+
+&usb3_ss_phy {
+	status = "okay";
+};

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
