Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3F42606A691
	for <linux-phy@archiver.kernel.org>; Thu, 31 Dec 2026 15:20:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dxBgXqSa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gnco+RaG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZgnwHf2J
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rxMH698/XORZ1tQQiW9Dv7B3UzFTObwx/qbRO5psXHI=; b=dxBgXqSaknu5KoGPIyhfZy8Orq
	GTNf1oTCEIYfy5/DHhYlxI3wehG6sk2VYsZsocIb3JFAltdXpHDnfRSdahPu35Cvlu5GzctzXwtpy
	GrfvrIUeh4ufSiyt3Om6ya/joPrNoJgwaz2rsOymfq9WxTfe5voAnp1bKGY61EKnPowxy8ID1iAXB
	YXt9NGVSin9RCOvQXTV4ous2Xsxb0iA/W5vFg6BeyoBe9R1/aNwFwuIko7p0tX7VY+anfRwkDkjRF
	94m50PMgUBpJhJRIgTjvMy9T6eDVU3k8YgNPiPGWUKptRal7JWex1VnFRJ8qQTMO9ct8Ib5w/+SiK
	w7NDH0tg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxT-00000000FRX-1h8b;
	Thu, 31 Dec 2026 15:20:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.3 #2 (Red Hat Linux))
	id 1xjHxP-00000000FQM-3hYq
	for linux-phy@lists.infradead.org;
	Thu, 31 Dec 2026 15:20:49 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVCg0R63144283
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=; b=gnco+RaGEFepkm7h
	SJegYzYlq2NC4//0j0P3HzDXNty5VFNgX1vsxWnacl30x+7kUmMNF8O52UAI2UoO
	zE/chm3YYutmfzCyrID1YAMrUydYaR8JoTV5bru4BRzi8QsqvEaLTpwlBEVhrhOO
	cjj5GQB0YXay/eUFvuY1WL2GotbWtUZ/EImrr/j9L97HZYTN0FpHtDmK6V7fEkMR
	WE9z1Afc85+1/VooFkCb5B/F0fkfHeb9kXhq6s224qJASiJ2D3UdhpLWMyOqqfRs
	DPhn/TgmoK/znyclMUAgPPNUJO8hJdUUnr5977+vg/Jkc4x0ID2lCPLpS5x87ymD
	S4JACA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jw3m6u6w1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 15:20:47 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-9525571f5ccso70748085a.3
        for <linux-phy@lists.infradead.org>; Thu, 31 Dec 2026 07:20:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798730446; x=1799335246; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=;
        b=ZgnwHf2Jj32zfGZ+gj3FwW8AavcEUU35SUgsa8cdt2cscUFapK9ndeBKtn7xNuVNBh
         kIJ6ofmXrKSLswzkzQbAitt+m0bCvCoS629No+D0OrI/su7fGYLN5TF2i7KaNeYRDzKu
         PAPl6WydB/8onvtDECBL2k02XdBtG+ettHaVHqvHkSkT+FRRemcuYmFXqfqDm2Nfuxzy
         CBpZXk4+CckcjTkSuY076b7hdvEMq1LHj6HviY2SuVngQJQFIuXJiqh/kKBb8ZJBM76u
         McbP/JakzPcfJ2pLUwqBkUqErqYzD5Lql/FWkPE4ieSgTMFXPlVk7O3SDL7NehBN3kZh
         l/gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798730446; x=1799335246;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C0Y1WBbOIX68nJvhclb+pAiLXXeq9ln+u2bO/RP1U1k=;
        b=Lpd6/pq+YRyTOGF7zHX6r5bds7lEJ+ONHG2cBI0UF8/MLSwXlMgKpZyHfjjo6hNzfh
         +kgmS4rb5Hw3yKt+T4hoKWcIU+nuQiM22C4SrpRmSVQP1UsUYtjL4t4mdMshxz1R+NJ6
         NCXsn37yx7h4VmU+xJJOxXGE+ekY7w3/sTr6N85bioVnfx5zmcD76L8+OpaBfGR+8tUX
         lMMQJXLW6lFPJwMK7XvVhUqTPcA30Ic0JmQJ+YfHP5kqIajITm3gOFO780mjZ0lW0uGd
         Qq5ccX4ugMphPMTZAD9tglRHTSEtiipK6yY8Va/7fObZXSM9NM36a9IXJIKU2ebJDgsu
         TTBg==
X-Forwarded-Encrypted: i=1; AL+hErHjW5pmk5gppklfPahHuY16H1tkKKk7nX6DWpV1kukFWfpcIAZuG1gGOZDre/5Wdlw9W+EpzOsMHH4=@lists.infradead.org
X-Gm-Message-State: AB4q+uFoPNKQCQbcXpjIoJ7BGiq3idEk3pdhOOIyqEqk2gTNJTOoLYb8
	MRZ1NmfWnGXvpMuFFHXAU+uLYYNAukiPGcdTAmxrGDJIWsjxyQNBe3myyU0rk8DHUJ+F05Aip7C
	Nskl3rdQ36uRVUjldXS68SUdpMC6ZqsSUdiV7rEqhBnXk/Uz1w4735uw9iEY6PbgxChXQ
X-Gm-Gg: AZFdTZcH+nqjuMJPSzn9s5Gdn8Dn429J5dY8tQwvOrecnThdjzgORBdiA/hT5XhWlPU
	0t+BEKvrIdIh+W/hIlHMHovPCjf02lK/j6GIYHGHaZuPkGh84t9/Asr6dmUqFJJsE7yu7y63V04
	e7eTlYEyNX1IHqxDNcgO5jLFu9FpFykZllYhwA8JutCxulQ+TCcrQooU/UqxqI7Lwamr1dWC6C/
	icugnkffK+vdIgB4oLUp3DIsff9kncVdwBcoofUNVNE5hATewchOVgDAqiyVC9GYPZYfoOYX+Fs
	b6t4sewYV0bdmd5uLls/nAq3mNtKAYp1OJjITb5R8JLgYahQMWia7GWKgj7/GUAaED0INsSxTju
	NoA5ZjU5ajz2v6LeTe+L93ShVc/icMlqtTWk/3Gy00mHEUq6WytJkntqCXvRXB81Kw2Oub4wc23
	bkLdbqlXrKjD9e7TpQYYE1K06MRgKD6OJfpo79pirwho3CbYlmOLrhlOX9Lp+PIEuMpHzlBS/G
X-Received: by 2002:a05:620a:c46:b0:953:2649:e493 with SMTP id af79cd13be357-9562ad922b8mr5408447685a.33.1798730446431;
        Thu, 31 Dec 2026 07:20:46 -0800 (PST)
X-Received: by 2002:a05:620a:c46:b0:953:2649:e493 with SMTP id af79cd13be357-9562ad922b8mr5408441885a.33.1798730445897;
        Thu, 31 Dec 2026 07:20:45 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3cb86e62c4fsm22841631fa.36.2026.12.31.07.20.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 07:20:44 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 31 Dec 2026 17:20:19 +0200
Subject: [PATCH v3 6/7] ARM: dts: qcom: msm8974: add the HSIC USB
 controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261231-msm8974-usb-hsic-v3-6-d48dbdedb45d@oss.qualcomm.com>
References: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
In-Reply-To: <20261231-msm8974-usb-hsic-v3-0-d48dbdedb45d@oss.qualcomm.com>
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
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3401;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=acFL84l3kFbNaPOpgaFzNqpqPoY7uPWXatv1UytLK3A=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNnK9246BpYcGk9XAd/w0B+a4GA9zZ2tU2auAM
 nU+0UywHX6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZyvQAKCRCLPIo+Aiko
 1S58B/9wolGqlE+XBqshkZt2HZnmhtnMsra5mThBOYHm+mRcBysagXTyhii/+dGb/p+Xl/UzGzJ
 px2Uf8xkH+ZO1Ss6KflBhj6Qty0e1PUPl4fYIz5sYE1qnN9OdpZwJX6iJ4SjNqqp5IAvLolcC5n
 8hcHu3JamUmQLaU04hUkm1GVsrF1ACJnMEY2vl4LTAqqLk2NEefn01963JUE7dLP7RRBaKaU7w1
 ulOsHiOzrjkkl93VjiECI8NTc/2lkyF90xYlOc7YYH/vo63cwSzV9JdhumofPmGuoAMIHp6AI9C
 IykKzfofmEqsQ9/Lh7lHIC9OmCrWYC5t1d01uAiXqJpQpwQl
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: pfrWZtDVo_Skwj-KCkvNZpEfslffGfin
X-Authority-Analysis: v=2.4 cv=G/uJgNk5 c=1 sm=1 tr=0 ts=6b3672cf cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=5Fa8TnEhGjnZuDuQp3UA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfXxOmniVnQXfRA
 5zY7vHOr4n/pOGADRD2sNHOFnglD6x6NTqkQYMCY2fKPOebTuk5Ca8NF0ADnpo284RXETqZHqme
 1ZAF5/hIdeMJcHSMHhtQ7tiQX6BafCU=
X-Proofpoint-GUID: pfrWZtDVo_Skwj-KCkvNZpEfslffGfin
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA2MSBTYWx0ZWRfX+wMnj6lQ8Fvp
 NSa/T7boILnSkiutgqGb5GfxznVgSflX/i5X4KGHt0rdNG/OWBpVTQzlZxNImp2rhpUoqKwX6oe
 djIOGILKn+yAEcYbYqwhE2W6pebGG9IhiUArWQw/w8NRA+TMsius/BAgMUGd/WPVhol6pv224HR
 DkuoCY+0TooDYScghhu2+IfaIcWvM/x/6k++spLOykpXEntQLwWsPlmJ/NkBeLmPwtCDPyiwH4T
 DfCXKp9PBgphWG3tBBCylvm921hNwBTJHq3FksB6ZBdRXTdiwWuWYzd/ENbdlj862QqnIKfCJCC
 pBGR0JZnZV3vXaRMDJ8IuR1bAuWQcLIsomvfZ5q1uOK2cPpmTpfkkC4ux4lFbx2VuM2QSksTTIq
 0XAkLcHKwkM3pgnaoZ0NXZcRszAkPS2Fz5N4eipyRsf6STFO+X8mgai3SM81OC2q4lGik3/pH39
 56n+t625Lo+QFA76YbQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 phishscore=0 bulkscore=0 lowpriorityscore=0 suspectscore=0
 adultscore=0 impostorscore=0 malwarescore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310061
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261231_072047_939825_DA084F85 
X-CRM114-Status: GOOD (  13.64  )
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 72 ++++++++++++++++++++++++++++++++
 1 file changed, 72 insertions(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index c7854ae0f2f9..61ec4ae39a97 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -787,6 +787,50 @@ blsp2_i2c6: i2c@f9968000 {
 			#size-cells = <0>;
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
@@ -1709,6 +1753,34 @@ tlmm: pinctrl@fd510000 {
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
