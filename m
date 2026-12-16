Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7390A606A322
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=HVqeLc5h;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=d9CdkCJs;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PwzE0e8I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Wr25Y6raVcBJZ/aRykbPW8N1zKJbURtsxtI27YKXTAk=; b=HVqeLc5hhN6JqIDm9ajyeFKc8s
	tpFIQncLf3ejdVTFeDS2tDFD/leiw8b6dfGdmTDScV2lbiMBXnjTY7HskNHrNbMnqDruHQTKOCA13
	SYUadjSu0Xtp5Czzot/HuP5mAmH0SNBeydkdQxzHJ7LGtfyxT4wakgy28+zbIFSXtA0O6EM2kofcW
	BxRYDcv44irv9RzExEpejO+90sMPstn/SJKF9Hg/5CG4z2NSYivFGVKb3KP3BMA5S632fyN6daq2o
	EmVnR8YPdGO/ZcFN0Jn7dzNDtwaTN0cafnJxzgcujJ9nyqK6qMRcHYTpGTMMLjw8fw7guAym7L2db
	tnFjfeLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcr5-0000000BwUu-0s5W;
	Wed, 16 Dec 2026 00:26:51 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcr2-0000000BwTY-38pC
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:50 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLHQN42377294
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=; b=d9CdkCJsTNf88kOM
	pOMcb3+teccsfIvDXyzP4pV+HLlW/V/5GR0nVTWDe5f8E0TGjPRD/Q0KxU/GYL6Q
	0rYA7lcOBDJ9QeVQ78mT8GmKsUw4BgaYdATBwFWSQUnV0Kr0kjxtjts7iflfrVBD
	72qKd7UuhdeLpiTF1KxdL8peZbgqCxUc6AxAxxp0/c+DnBuYFakZA91VVNDdmnlP
	b2AnGKFF7VG8kXxrDuJr6tw08e1Se3feM7TYegemXFlZmubvmMsnPoLS+ma+VXPJ
	wFyS58IpXPEc/gLDsAV/0dn23AFvsurs4wUUyXpYNYziaCY0NISPToBCI/apDYD4
	PYKO3g==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f12ya-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:48 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9211d51dd37so31105666d6.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380807; x=1797985607; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
        b=PwzE0e8IcI4avN71xpvPFQFSnb4W1k5gXYWIR90YCUfTRbPJu825k+jLBdL+PAD++D
         b82noXcNN6zUdDBoYSCktl9vA70SJbzgfyqbsNamZCVVP3ye27SGzTcMN8wT1oUp/I1+
         UZPu1wNEdJtLlETFSJboy+QmMhTuitZuFapHr83g64hklEu75VI9pa4DfQwuKFoDuqqp
         2+KibkyeoOdiYMELTidv5zzbjcG0U+gW/rljOCtTo+A7xvv7KncKnO56KPLu7sqGvsQR
         CFwhfOatiko1yniu99dAyfoTM24tsgOjBqu+qYoo6u8YJ27j1beRP8ivvh+TjgEo6NYo
         eXqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380807; x=1797985607;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k+FftjFPBZwUrbaFGlCDaUdGkvdpbGbE9lz8My8waHY=;
        b=P+YP7CX23qcHEcnaqXo881XdG41ifBbvYojoCbQQEOy9PuRhjCETi8AZLhXftVp63Q
         z/eRKIrtND2YFxQ7zxA9xrNOVZySuEv94WY57F/ZMtddsPoQaTG96Tl4qrzOQaRdx2tY
         Z5XwAU0ekhHeXex+tjeUQJtbR7YEKo68Bszq8E8qPyX/hIoMsM8DDmwzHFg7TG8ORWdx
         4+M+F/Vk2yn/47seSKOEFnG4eAaqrQm9q53yYdEOcEUMobW1MAHmqRQWsgW1IUg9t3Pz
         3DOCK79axR4HU3umKUCfeoDseWqKMsIsKuKpA2yYMYZO+uu1vx4hRx+55Q3UGcIzn0YC
         gwUg==
X-Forwarded-Encrypted: i=1; AL+hErHoez1Z1cVBzRbDQLfqaiSJROKJkYp1dkwjWqT4u2vaRBbk+sDdR8SYkU8bNiGpjXwL7+JogTadRrY=@lists.infradead.org
X-Gm-Message-State: AB4q+uFkWlqr5+lG9jqLU/82d//zJQ8LC6LunWu7ifkDvUhXecy+WRvo
	1GDGzHyC/7e9w2zXXwl/pUKzo5ltfsLUoOk31CwuG5DgIduZ8PV7hKOqtfupfIWdC4wLTbC2hBg
	/enCSeidWAvbOPdhuPBnqSQuxZvtlP5fuAUMnEq7LQQGiW0idQmyUIzuqzYZUwK7yGCfV
X-Gm-Gg: AZFdTZdYHHzGuRqECuYAhui4m7+jO3uidcriRVTC2XuB1DEKjhFeRsTX8UHxFzqBh0d
	iejCp0sRtiGo2svPL8n3d7qSMt8Fn5dWxVQeT153qcCAYl5ZlmG5deBZxCz6OglyByHpBr5jVv4
	R7m3k162CMyDA+yxCRPGPxF2xPQ5G5YRgcXAypxXrcz/VRvGdq/baXTL0nF/3BY/YJS4K6P1WMZ
	JMQvI3VrM0YbkMSGk6jAAbBR5zZmKUjxVglaDqeULRig60pXi87kcWlRT8y0Zb7OFvVtGQyqAqe
	cc8yAO8JqaYc3Nt+zbqTX+FgNlHqtEoCd2MXVGGeykeRtzEUAzijNOzp9dCwbKq3L9G8lwW9GNT
	hEBMGIdSD11rQE2CKQeRU9RWPHNiEW7WhY7IBJfKhlijAmrxMeCO37clqZSjnEmWbBfLU3YsghJ
	6jt4SZQFHwnwEQNqV8uBMzH8JYr/OAaVYHBLPqOSbat+bG9Z1D9hsSWp7x/qdmdq7mW/FrPJgh
X-Received: by 2002:a05:622b:210:10b0:560:4203:6a9e with SMTP id d75a77b69052e-56042037486mr438221cf.31.1797380807214;
        Tue, 15 Dec 2026 16:26:47 -0800 (PST)
X-Received: by 2002:a05:622b:210:10b0:560:4203:6a9e with SMTP id d75a77b69052e-56042037486mr437951cf.31.1797380806668;
        Tue, 15 Dec 2026 16:26:46 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:45 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:19 +0200
Subject: [PATCH v3 12/18] ARM: dts: qcom: ipq8064-v2.0: use the documented
 tx-deamp-3_5db name
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-12-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=985;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=lyC/RhXq90tuneKyFvDopgAsaWNG76MGyNpf7nniC5g=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqrDqtTamcCMnWp7dyNadffF/KzaOLeVr5jq
 WwBqh721QeJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHaqwAKCRCLPIo+Aiko
 1XsaB/9x8Ihr07A6q/TftJR5W47gmwIn5ab4FQNe2KndbcRUPPDS/NWQ0n87ThHLe4e1tixEjsV
 A624zfaRL6xejNbRqDbCptWNqzpHr91FkN4G1PvGGjuJcJ4JrBKzDLrAQItlOVIQygTfQEPEE/J
 A8M6K6PBpKDMrDEHJPqBBFR+/jSLW+qmhAzh4ISRuGDvvFWR5R+aJ3D4RtnBhv55aNQQn509iAb
 Toec7hiWPyrIB6SNvYseJcHJ4cTfJ6oSqSTkjlszBDpRYi+IrMSEyuMmTxdqU7HqD5ZSvUYD9AH
 dF2xZuAauvZmaYZm8oltmRo/cBBKAc8A5SEIvi+wFUD6rE2e
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: 26rZArnvRFPspoXAYofhqtWJ5HAn-rKp
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX1JZ7WINAzX9j
 OpMctIPSKRHpUWdw98MymGHXxSNVz/lIwwzRk06KeeNiN3d32NmtiQlklzKzqrBVyBz2PDbaP9q
 2Ys7MAHmGmx2dzPJf7d3NGOuC7CtBMgrlXRXsfOkExojClEREB02tKphnwLM1L8m+KeFq78azW9
 h5+WN8SrOpji2gOjWuCmDMr+hlKp/e9y4D4yG0MLJhe8IrBI4jpLa3fk762TjANfK9cDcpS9Dsq
 XgCI2i0ldZa8K8271qDOa1UcAmwkqVA3p/Zg1nkY/2E3dQMwODTDgLBLhfjKBQd7hq/MkQq3xmF
 vMBcW8s+MMUumboqg04vsevwjptNmSRoW2N+JP+ozs50nmioz89xBB23e+96SyQch6M7JgJYWz6
 d3/W5CROrIm9MMtiPZ5uDfmi8VeYaLpdqM4jkoTjt8JVc5gSlNzQde292aJd2/v04koYxbyAlcT
 d7QZ9fyxyGKNkxfY7QQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX3WDtmjsWz9o6
 07uJk9uMlAJ2vJsaW08aiOcSdCUGDp6/noVMGw/lVmJ3D750YfCVt+MbN10xv0QJwVQdeYX5ICE
 9tvsZGWjZJQPumNgROBxKCiB5STBub0=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dac8 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=aV1aGLs9sWuR2ZrsAnUA:9 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22
X-Proofpoint-GUID: 26rZArnvRFPspoXAYofhqtWJ5HAn-rKp
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162648_823627_D83BAAC9 
X-CRM114-Status: GOOD (  13.29  )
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

The SS PHY nodes set the transmit de-emphasis override using the
undocumented qcom,tx-deamp_3_5db spelling, which the binding does not
allow. The driver now parses the documented qcom,tx-deamp-3_5db name.

Switch to the documented property name.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
index deece92f610f..a937271e71d2 100644
--- a/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi
@@ -59,12 +59,12 @@ &sata {
 
 &ss_phy_0 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };
 
 &ss_phy_1 {
 	qcom,rx-eq = <2>;
-	qcom,tx-deamp_3_5db = <32>;
+	qcom,tx-deamp-3_5db = <32>;
 	qcom,mpll = <5>;
 };

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
