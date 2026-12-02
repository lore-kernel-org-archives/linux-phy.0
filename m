Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B905606A68C
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=O3yE6U07;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=irIp17Of;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jMZ1ZVsu
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=RD+7tSQidrXhc1tj5XXJ9Xk1thOQL8r9aReMk+H6BMY=; b=O3yE6U073FifBLB5opXwSDEwZw
	Ipxy02QufphF/Z6bwBIJaUh7vYze+nxPESOOlyzsev7QQEii/RtY7nagnYIdSbJyBMK+uOSTZbs8Y
	sLDMpai1vcLmT8nh0Tnjy9HFmBP8J7y30Nq16b29sqEPvxqZU6dmxqw1Gdry/Zgaoe+ejfgiyb/u3
	cTjDqcEPOfO2dqFq6o196EqBQyMDpBVPtX9PDu4zw1Hb3iHz3KAPoXN0ixO5+A95o54wjF5Kx8Aws
	oTor2uUiHqwCBl37lDqgfIEYk0TJMU0EOpHeThUDeITMW264d4vLUT836MlaIcHgbpvUy9+djX4qC
	A+KRjrUw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8w-0000000AymX-0lcm;
	Wed, 02 Dec 2026 10:00:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8u-0000000Ayk9-13CE
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:53 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pJ2x672453
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:00:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=; b=irIp17OfV5TfK5Ag
	nT8YyT4os1dVtH3lP+PulltTOXA1LB1TSlSHt0iV9atE4E2uBnbxy1lEnusheoxS
	HQGLyEsGz3EaC1kkOYGqu29dC3Jl8JkUqZrWTLsEMwA74himkEgrEGRCgUsrWk2O
	tYM2W27vnihuGpFuQ/y5hUhS2B6bz7mh6DG0/zjj6Xk1UHPVmjITAMvsmKwvGnAC
	My+HhTf6d02RWujcDuvilZId4Q+TXzflM+fXkAnI0HLWvkcU8C7mZYzI6ZD216up
	q/eepm45sBLkKYu4tLHdnjs7omUT4OWv2+xzWuHeT4H1e8AEOD+T8CgSJeO0H19N
	4XC1Iw==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com [209.85.219.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm2y7j-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:00:51 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-9210bbc04abso244081496d6.2
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:00:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205650; x=1796810450; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=;
        b=jMZ1ZVsuVMWOca4VGvZlA7IluEr0LOPmbKATZFcDzQIBXNI3uzSsQd9f0VPSxu6MPn
         VrdOYwlJk11GTBpKFgP1NN7bereELSwKcoBj7mwyte0xxZKZSPJIwLRi61t6NppzyjtI
         NfU2+BJm5Ua95Bpgr1gxR4bHy3WtCi5nHCCy6sm/ZchFGas/6Z4d3ya6BwBqjgt8trhL
         ltYqnpkCqJRuvMHyIqcfPpRomGU41kMgQgbGm76mCaBRmw1PzE6ulfF0vH8MnrNIoxIS
         yzdmjdgDnoCx+TONM03WGxjymL6NKpaOlMkphLEtFIeX0xlzzXBjjNMHsqWymS4HIIxB
         m6pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205650; x=1796810450;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9JbJp1Avnf4YNSpv4M/eAtrSpFrjZvuQjLIQhiZObf8=;
        b=Gd1gMod8Brv6fbDIniJlhvCikAIYDOCUrhXnodLrstUF5+DSgOcN58Vb/Hxv5w2sGR
         5RU5N5e48SsEwPJEwn9cT6vtawnJcKOG9GgMqLxVZ2r8m5atto1M9HNKGr4CGcpIT9t5
         5X+NIxC7NrTvgnk/v+6EVxSVaxZAxHk3BA9EWZQeRMuzLl16dT3snh5fuF4c1FkL20SC
         W911ysDSfO+kRhMgMbVmGrblw2ElkazwrnP1Qw70MyUj7itpQHrXwIfxYHxXoff74RMY
         tkNdBpjreyabIGu+revTK7K8GnZLxl9KooTw6KMQeA2jYVrNaM5Dn8Sw5PzWDImXp6fG
         v5og==
X-Gm-Message-State: APuU4Z9V++zxir3M0Vn4UDsXqVGGD7vHseP6Bk6efKBN9uCPTAej5fyN
	zpRky6/LG51nMcTt+lBHr1/BeMu8xmxBpDfgZ0Vrk60arTsRotGu0e6EQ5TzVp+DD5gyMvPzk4c
	4DU1n3pLbKoCb6/fxIZVwvutYOBC2hFOkFco2/rlQQuMlfR+D3JqLFfOb+d5gYvHvGO6D
X-Gm-Gg: AZFdTZf+hBXKE7z9nZUOlyPB9N+TXfQ/y0Jsp69dCDoUi4BbwbZJflEmNXcuovcfRSw
	OxdvaMy2JU8DzIaSyqmbDQYHicge/MyVtaycnx9yNsmMs5w1kHbNg737H4RQ6F3zP2l5X2tsNWx
	D4bwpFUC6AdC9n04H9FGydIWnRZBeKgNFC9kPh4OPHFYGbyydSYjPVIXGEimWlg+hz6fE3wngks
	3DbivXyp3MbMEcomFaWSUQZsz+FO7Gjl55mmlfy23eiCZoJd6BF0BGBI+LyAWsdBGDGXRxyhpWV
	Saf8M0Dl53yqwnb3DDshHU3g/jaDCTXBMbTknJEktMR3nO2WNy+JHXbNlPfQYRCMgUTSp/ozyIq
	/hdpO0wKfR2R3MbghTYGddSTwaWeHRpKyaGXS8DU9jH8OEI6382ToRKNXhsXAvT5mDwnPeFwoNb
	3jIgW4nRyneuM6ZnBQLGztp7NTG/09ItKO38ljwwbXFA==
X-Received: by 2002:a05:6214:20aa:b0:91f:b96:10a5 with SMTP id 6a1803df08f44-921347636e9mr778173186d6.0.1796205650468;
        Wed, 02 Dec 2026 02:00:50 -0800 (PST)
X-Received: by 2002:a05:6214:20aa:b0:91f:b96:10a5 with SMTP id 6a1803df08f44-921347636e9mr778171776d6.0.1796205649774;
        Wed, 02 Dec 2026 02:00:49 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:49 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:38 +0800
Subject: [PATCH v8 06/23] media: qcom: camss: Add SM8750 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-6-a07210023c55@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=2844;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=25Y6GEh2QvCgTg+Uu6wDnjY2aCdq/87bTVSwBB0N9eE=;
 b=o8Pq/dOipX9GaqzUyK+wimxDYTB/LJWdEFlI/N4mDtsULUQdXuVUGxEzmcSDYqm7+E6nwoR7L
 eXIlqe+rV2IAXR4fFVAaY/5uiMnEsivBn9j1QkWaH99eKzB9u+5+7z/
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX0l7bl+x3CmTG
 UbgM02KgwtaRnnE7KQ+p5KsKEQnSJxsaJmTmAWaiOiQGaaIS7aLjftE9qPTpTBvnE2AnlL1yQo8
 +WFYQQENA76wdntrxeaa3BP38d4mLXw=
X-Proofpoint-ORIG-GUID: ktgdBkDFWetmPOyKDM5aEi_po3jAquf5
X-Proofpoint-GUID: ktgdBkDFWetmPOyKDM5aEi_po3jAquf5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX3w6+TvdUn+1P
 HfvKDMxBGOQdBjALZMUsMyNP5sSzbebBvrOFWz7FPsZ99U+Qj8X5TWw5I2epR5Jaclzy5k1gOLr
 cVD6+u89OeUNxLfroM+LTAqdjwEysE//I4bOXX2py7H+SDLmBfTYmUKrtHB6Ez0oNITiI86HyWi
 PPbtFoSBUdr4cuVnhodFrqRWYCbvylttpE9xBqAG1EHv3XpgwPZhv3PipYp0PS3Wotx5bboU4X6
 dABmOKldCw15P3bnLJtAqrMuhFXWiQKmih7q4CJabYbXDF19ZpyMTwRnWZM2Yr/PV6SL8UGS7/4
 0SFicDEiozIORFFf4VS8NExLZoFxQijptdDH8aUfjAveil7Sb0Mg69/M22g9BQHYRRRm1+9jjhA
 ubUVY0t1VTtWH+dpzvzYwp8XK+Kk1ynTyiY5s0v3wQjRZ74RIA+xabReUY7XS0UoazoIBHjkzX1
 isecjy4vLNHWhT3Ufqw==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0fec53 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=KKAkSRfTAAAA:8 a=phh4jVAsEd3m1Lm_wzAA:9 a=QEXdDO2ut3YA:10
 a=OIgjcC2v60KrkQgK7BGD:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020052_469664_CE0820DB 
X-CRM114-Status: GOOD (  15.17  )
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

From: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>

Add support for SM8750 in the camss driver. Add high level resource
information along with the bus bandwidth votes. Module level detailed
resource information will be enumerated in the following patches of the
series.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Signed-off-by: Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 drivers/media/platform/qcom/camss/camss.c | 23 +++++++++++++++++++++++
 drivers/media/platform/qcom/camss/camss.h |  1 +
 2 files changed, 24 insertions(+)

diff --git a/drivers/media/platform/qcom/camss/camss.c b/drivers/media/platform/qcom/camss/camss.c
index 3a5b7c665d3a913e06489e985348b38af97c2f39..b0a1ff5ec1f913a5af447855633e5dd46a39de9c 100644
--- a/drivers/media/platform/qcom/camss/camss.c
+++ b/drivers/media/platform/qcom/camss/camss.c
@@ -4529,6 +4529,20 @@ static const struct resources_icc icc_res_sa8775p[] = {
 	},
 };
 
+static const struct resources_icc icc_res_sm8750[] = {
+	{
+		.name = "ahb",
+		.icc_bw_tbl.avg = 150000,
+		.icc_bw_tbl.peak = 300000,
+	},
+	/* Based on 4096 x 3072 30 FPS 2496 Mbps mode */
+	{
+		.name = "hf_mnoc",
+		.icc_bw_tbl.avg = 471860,
+		.icc_bw_tbl.peak = 925857,
+	},
+};
+
 static const struct camss_subdev_resources csiphy_res_x1e80100[] = {
 	/* CSIPHY0 */
 	{
@@ -6403,6 +6417,14 @@ static const struct camss_resources sm8650_resources = {
 	.vfe_num = ARRAY_SIZE(vfe_res_sm8650),
 };
 
+static const struct camss_resources sm8750_resources = {
+	.version = CAMSS_8750,
+	.pd_name = "top",
+	.icc_res = icc_res_sm8750,
+	.icc_path_num = ARRAY_SIZE(icc_res_sm8750),
+	.csiphy_num = 6,
+};
+
 static const struct camss_resources x1e80100_resources = {
 	.version = CAMSS_X1E80100,
 	.pd_name = "top",
@@ -6454,6 +6476,7 @@ static const struct of_device_id camss_dt_match[] = {
 	{ .compatible = "qcom,sm8250-camss", .data = &sm8250_resources },
 	{ .compatible = "qcom,sm8550-camss", .data = &sm8550_resources },
 	{ .compatible = "qcom,sm8650-camss", .data = &sm8650_resources },
+	{ .compatible = "qcom,sm8750-camss", .data = &sm8750_resources },
 	{ .compatible = "qcom,x1e80100-camss", .data = &x1e80100_resources },
 	{ .compatible = "qcom,x1p42100-camss", .data = &x1p42100_resources },
 	{ .compatible = "qcom,glymur-camss", .data = &x1e80100_resources },
diff --git a/drivers/media/platform/qcom/camss/camss.h b/drivers/media/platform/qcom/camss/camss.h
index 734023839abe9ec6a89b1a5c2a0bd5e545846c0e..18ff09834f57092d9fa7498aaa16ae154ae99e94 100644
--- a/drivers/media/platform/qcom/camss/camss.h
+++ b/drivers/media/platform/qcom/camss/camss.h
@@ -96,6 +96,7 @@ enum camss_version {
 	CAMSS_845,
 	CAMSS_8550,
 	CAMSS_8650,
+	CAMSS_8750,
 	CAMSS_8775P,
 	CAMSS_KAANAPALI,
 	CAMSS_X1E80100,

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
