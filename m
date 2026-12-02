Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2126B606A6AD
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:03:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1dGHSsMH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Cld+nF9R;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Rqn79bVp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=uOKmNLHVEpXO1i3d79KytZzg8VFqdKwd9ak8CH9wRPw=; b=1dGHSsMHFWV8i33+hTdskuJoSk
	ha13vWZUlFCgO3zk0YoZUTsMfCfoeSXE/FlpQeRfF2Pb4P7ctQJXBojDzBn651dCpZgiwN1XW9cNX
	m6nDimsDEVSHlgs3EL3qEY48vHOfeSKmWU1Dmt9RwNv2XmykmwXp/6Qmbd+RZrJcgWCbKBTPSWJJE
	CvVoh05gQ27ewShQnqJrvNT2/2ONsFxa5IaswZqeN3Z+A3Kj0CzbZL2RizMMOKdFKZuHB4EeXUyJe
	ZprjN7AJJCKJUnwCnH9ZyskTs7hlTTp6JBYnyTuhoS+a/a+yVZyc496QG6QFLMOMwrrITJ63ZlUye
	8uOZ8cfQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAy-0000000AzwY-3V8p;
	Wed, 02 Dec 2026 10:03:00 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhAv-0000000Azve-3KO7
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:02:59 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p9rD018892
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:02:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mC/AJY8vhXIytRvbpqLTjmUc4zWCQsXQ8k4kdgGEMjE=; b=Cld+nF9RiP+V2yGY
	WTohoLFeljf0hl1qePqgsJ3tjM7WcZq/9Isp987G6bFymakpfjjg3Mao46hK4eQC
	0tyFEznrrk/Na4IZ/zlTvYFknG1FD2YVjblmSdhEJooKHogkaIIT/U3m7xudmIl+
	GnsAk55jXgOg1Z3JZLpvmOt4McKEgEbB+9XK72cP9UF7b2EMR/OT9mu6R8zhnawQ
	i1e3p47/7oQA9znySWVB+3jo7wgmVxpaMbfDLHPUsWZfcArLu8Cjpfgj652JxbJV
	HTkPu+vu6wvgsKWWewnWuAfzAEvn3PNeF6284DK3VFlEKabGr9BuM0MOeEeVeIY+
	u09xpg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k0axgj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:02:56 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ca6405c20so230172791cf.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:02:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205776; x=1796810576; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mC/AJY8vhXIytRvbpqLTjmUc4zWCQsXQ8k4kdgGEMjE=;
        b=Rqn79bVpEfTaL7Ukxh3bGDZ+usJdZsbrZ0cq4q68LNV1qwdNcjb37xMPA1KXaxOKi+
         jrqh9RvXqb85dwlgYDRvXXksQv0lao/j2zXpzTtockL0OtKOg1q7uV3+kSQ5ZlzE93zM
         yb7yL96+BJe4/JdeiTKK4ZNrL+sEDYYnVUoqZrXTW0j8Gt0WpZapfcnCVKM0AaDPNSxE
         JcLhZoSqYvHXnL2PjKAs8dXCwMcue1AYOqwwaj9GiOwjuzAjb74omQP9pWUtnHPpGwyR
         qpxsZ4zr8Ch7R3epZDW5RuI7/TMpCGr1L3mIOFR4LT5EPY50sfsbfiv6HnENDOr3CfJR
         NCHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205776; x=1796810576;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mC/AJY8vhXIytRvbpqLTjmUc4zWCQsXQ8k4kdgGEMjE=;
        b=0yhv/DuY9tRx/eD+T2wJxAkzQcB9T8jucyqWjq4tgn3lCnanHan2A4Hs+7duUQioY8
         qt9Nj9jyAgsy3PoXhZqYcnm10g3N2E1/PDoMN6l7nhEEAZSMsWz7V8Zv41sii6NRdSX5
         XJqejEU0CzFk8jp51sZPx0C8XhP08/cC2jU6Ix/0fXTnvH5/aNKRaKwuhMrsi0r3Tmn9
         iIzPNgna9H67B4UJWxpmEuoJ/Leur6VLrQDd4LEdaucbAf/Axar9gEfKefYq0WN44PhI
         HxuQOmgujffae4oRk9dIvh3SsvyFaH1GeAuOwrDDrOPCUa4Q7ZLpNBSWTQaDvnsan8u2
         pfoA==
X-Gm-Message-State: APuU4Z8JSWM8AeJvoHj/6C4e9EEdWfsbcae/6evAB1cN55YxZ4ZIA+xD
	oexttd9Dh+JNnOo7BPazi/fVn2s19zpybbRgAvNDJcJ10ThldXssSTtAKa8IzQIqgY40+PIm8Io
	R23b8aLoaJ/TmweA479AmeGqxw/YMT1zHpAYRvbl/QN3VBi/pzfkxXS9aIis2QodKb9w5
X-Gm-Gg: AZFdTZcjqXQgJ8kmvBwM4w/QIHM7qHqJd6bV8WJx5L3xsEATBH2yjTFr/9G3K2Us9tL
	3Ee2UYHs3n37ksMihbP8IPSGbnXYxyJ+1E+Ip3nAoi+VGwcgp4DRP91mtDihEIVifDDU+ZR0iT9
	hOtuDWuYPayojDS0wPQgMlgZJw8do31ZTOl3+cezfcyTlQ2496N/g0F4BxZ0b1mYdNR1cPBDd4z
	TdvYkcDTc69byC5X481c7iFfP9l08PzeIG8ehVqhnLtmR4U1MOcc9cODwoaSeoLDIY29dx+B7AO
	weE8Gr5XZW8Sf2zk3FF9myWsI9e5MhDvUKRevzr35nAKJNIbfLQdnYcntDXxGLm001IInu3Dke7
	JcR8fEOrz+aQMKkyXgHdzsHC8JaTLAyJQx4sJeof8aJtxoNIlSxPAz1rMWUX9GW+0D+Ku6UbV4A
	36G4ERx10OiBHjyW+z/GQw3HMOxuxn+JMXQga3kBwzWg==
X-Received: by 2002:a05:622a:2517:b0:536:723f:5de7 with SMTP id d75a77b69052e-55d6fbfd50emr732179671cf.4.1796205776197;
        Wed, 02 Dec 2026 02:02:56 -0800 (PST)
X-Received: by 2002:a05:622a:2517:b0:536:723f:5de7 with SMTP id d75a77b69052e-55d6fbfd50emr732179011cf.4.1796205775728;
        Wed, 02 Dec 2026 02:02:55 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.02.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:02:55 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:54 +0800
Subject: [PATCH v8 22/23] arm64: dts: qcom: eliza-mtp: Enable rear camera
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-22-a07210023c55@oss.qualcomm.com>
References: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
In-Reply-To: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2839;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=v0r4w79UTrWWZ3URSgJ94qWQwvSxzLTnBL5gAJl9zu4=;
 b=Pm9r3iVjLcVs92+LVRyuWZ12ox6E1eHL4BZMC6bvcqCesMKSYmWcN6Nzgsf1X7uXMnyb46dkJ
 OIA8XB3rGgLD9/UVxJYTlWJo6Ou3jNoevel5OwFkGla5OoMdoet0cF9
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX+pXTj6V8FTmQ
 T03v3tTfO4ChvDSPw8afTAs/4+RnS0dAoF98d8j67tcM/ovgraqljv/huWBohbp04zxOHG2RIku
 6XcEgP6P41f5TpRFXCo8SlkysGXJff+R7q8/d4gs3w5py7oaoRp/NX4NBzLiIMHqT9/xvpatwyi
 vfL3wi5RmqXEaq/IdWIPWqnm9a2vKOr41iPUKntJP+Hx6+R0sOlgaYpMlCV2fqMq40J7M9rpl/l
 FtlC2euxCaIQxfinEykO4oGeoIxmqX4S9t7eg1iz7bT79a4GiR8+IJWsHJpxkd1mLRn+pgCJgXD
 NLBH6nUVuXrMrpKmCPJqZBvx4zMNjfMFB6+nN1nal31S9olQkfVQOni2sgj+241OU2NHaclRNGx
 /HKxHwJYyTC72rASqG/ch79y//OhtUEOLFoplPZZzWkaLr6IE/TRJ3+7sYbJBsqgzjCmS8QU3vz
 AaIk3z9xMSMd7lE20+Q==
X-Proofpoint-GUID: 1nbdljpdNoPSFirZi-5fxdLackk4M_1e
X-Proofpoint-ORIG-GUID: 1nbdljpdNoPSFirZi-5fxdLackk4M_1e
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0fecd0 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=BJzQFPqsjXKbumD06ycA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX27owtjr9zxAn
 CaIm2gXUfwrp2Q1JE9Zz3mS82h3YPwMUMYXw/eqF+TZj0Dn/AgfkLL90WHqTmIs1SaC8OUfGx6I
 S4vh/O+pMscV5/pPR9mN+/xaBHdSfWU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020257_973607_AE9C949C 
X-CRM114-Status: GOOD (  13.27  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable the rear camera on the Eliza MTP: a Samsung S5KJN1 on CCI1 I2C
bus 0, connected to CSIPHY2 over four data lanes. The sensor takes MCLK2
at 24 MHz, is powered from the PM8010 regulators added in the previous
patch and is reset through GPIO125.

Also enable CAMSS, CSIPHY2 and CCI1.

Reviewed-by: Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza-mtp.dts | 71 ++++++++++++++++++++++++++++++++++
 1 file changed, 71 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/eliza-mtp.dts b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
index af7450fa2020d29a4ce98eb958dabd0cd8c61860..c0d3e67b66a75200b7b390fe7a2457a42573d3a6 100644
--- a/arch/arm64/boot/dts/qcom/eliza-mtp.dts
+++ b/arch/arm64/boot/dts/qcom/eliza-mtp.dts
@@ -6,6 +6,7 @@
 /dts-v1/;
 
 #include <dt-bindings/gpio/gpio.h>
+#include <dt-bindings/media/video-interfaces.h>
 #include <dt-bindings/pinctrl/qcom,pmic-gpio.h>
 #include <dt-bindings/regulator/qcom,rpmh-regulator.h>
 #include "eliza.dtsi"
@@ -538,6 +539,69 @@ vreg_l7n: ldo7 {
 	};
 };
 
+&camss {
+	status = "okay";
+};
+
+&camss_csiphy2_in_port {
+	camss_csiphy2_in_ep: endpoint {
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&csiphy2_out_ep>;
+	};
+};
+
+&cci1 {
+	status = "okay";
+};
+
+&cci1_i2c0 {
+	camera@56 {
+		compatible = "samsung,s5kjn1";
+		reg = <0x56>;
+
+		reset-gpios = <&tlmm 125 GPIO_ACTIVE_LOW>;
+		pinctrl-0 = <&cam_mclk2_default &cam2_reset_default>;
+		pinctrl-names = "default";
+
+		clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clocks = <&cambistmclkcc CAM_BIST_MCLK_CC_MCLK2_CLK>;
+		assigned-clock-rates = <24000000>;
+
+		vdda-supply = <&vreg_l4m>;
+		vddd-supply = <&vreg_l2m>;
+		vddio-supply = <&vreg_l5n>;
+
+		port {
+			s5kjn1_out_ep: endpoint {
+				data-lanes = <1 2 3 4>;
+				link-frequencies = /bits/ 64 <700000000>;
+				remote-endpoint = <&csiphy2_in_ep>;
+			};
+		};
+	};
+};
+
+&csiphy2 {
+	vdda-0p9-supply = <&vreg_l2b>;
+	vdda-1p2-supply = <&vreg_l4b>;
+
+	status = "okay";
+};
+
+&csiphy2_in_port {
+	csiphy2_in_ep: endpoint {
+		bus-type = <MEDIA_BUS_TYPE_CSI2_DPHY>;
+		data-lanes = <1 2 3 4>;
+		remote-endpoint = <&s5kjn1_out_ep>;
+	};
+};
+
+&csiphy2_out_port {
+	csiphy2_out_ep: endpoint {
+		remote-endpoint = <&camss_csiphy2_in_ep>;
+	};
+};
+
 &gpu {
 	status = "okay";
 };
@@ -657,6 +721,13 @@ &tlmm {
 			       <111 2>,  /* WCN UART1 */
 			       <118 1>;  /* NFC Secure I/O */
 
+	cam2_reset_default: cam2-reset-default-state {
+		pins = "gpio125";
+		function = "gpio";
+		drive-strength = <2>;
+		bias-disable;
+	};
+
 	disp0_reset_n_active: disp0-reset-n-active-state {
 		pins = "gpio12";
 		function = "gpio";

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
