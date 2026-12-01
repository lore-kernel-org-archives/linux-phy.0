Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 808BB606A31A
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 19:59:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3W9fpUux;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ul/1iFPU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=iB7/QK2R
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=l/Z6wK72+9jUZ7VNRYal5pCLh7M5IyD6OhfMWVzNI4E=; b=3W9fpUuxQq4c37WwuAflYQPL8U
	5NRTXABCsoMKuERych8km87z250kOiAAdXt4/mhGRSfaivi+XP6tzp7xYVvqW1wM5lPqthTS+LiH9
	oNy5Iws1mPQUzETFy6Otm1zf/iUQk9K1n+aTOooTKDWtj8jBGSnp9RxAA2tmh4zpFDnnkO64s9RXp
	aZgrTKCoWFpVLg9VacXrGN9Ihl4Q1cnkp+09L1OpBha4m476WgqvwusR0B7jbfe0P/45pO7pY96lF
	JJEXUmc78fvrF1ObVg6I9vS+I4KHay+ljKAyb5fFf9tIq2otnZCWA3VXrXNPJsQD+sgx+uPU/308+
	1zXlev+g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU14-00000009HmJ-15tr;
	Tue, 01 Dec 2026 19:59:54 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU11-00000009HlW-3WV7
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 19:59:53 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1JfYEw079661
	for <linux-phy@lists.infradead.org>; Tue, 1 Dec 2026 19:59:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	MyfWCuLtRgqWKmFUv6tVoOXIwpxvSyCWbZAdteRmOK0=; b=Ul/1iFPUi8AyNahK
	Ln/1Fk9QzO/kE8G9wjGqgr/uhZM1ZvqZ1WotQ40Q/0D7yEqKxFILN7TIgE/g8Jp5
	TosUyogmjZ3O2nAmvVi9rnXp2bpU00vD3gs06ckGZdRAsYr+ML89XttJFLX14ksj
	SetVjXz4TFFhq711o2kanMtuKC7ASEelrW7tDLSfLJA5u2M9MKIKNOBpmsetosOw
	vUO7P/bV8QsuB/YX7z9zUmFdMa3fYShTfjxbwrLR35Ci3qduJzk/FalkEgOBBxGH
	Zmvecn/0LMz3pXzd6uBhYUh9hvsHu6HBXCmTotbUkYISFEYu/VMWMRkgZoKgUH1b
	/RsBkQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m88245-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 19:59:50 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so8243970eec.0
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 11:59:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155190; x=1796759990; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MyfWCuLtRgqWKmFUv6tVoOXIwpxvSyCWbZAdteRmOK0=;
        b=iB7/QK2R7SHVdpLaaEuGpA4MqqLlUG/y+8yyJlhxojYbzcid7c9HbjQu42syWccVEB
         dlK+zSAc6LC2xKF3mNlDhxrljF3QBwel/AUuqMhl0wcOgnoYLg40QkCl0HRAPAQ+KWWi
         c567uFUOsZRblwsaf3PZt4d6kveBUmvHRUI9l6TuLoEQ35qlYago6s5qHexjA5VvSD88
         L026sU2rlDOoQ13rx4qNWe+R7ysT3GojTQbkwiKDG5ygemNMEJbytRqKdkWzXQ1iBUnr
         VAO0G7/7J+SX3vS4qaNDGyvUakrZl+kKlW7K8aOTeRfZhKdeOH/28Oh1TKj5leeRq83h
         SuSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155190; x=1796759990;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MyfWCuLtRgqWKmFUv6tVoOXIwpxvSyCWbZAdteRmOK0=;
        b=bQ8FhEq3QYuRsSZj7BpMPMhotrQCSb1SPkj+oPxnyqqxNXDxMCjb+biY9XrgeTgO3G
         EA/k1Dy4gQqEh3d6sxTyZoXy75p/KEXdxYp2FZ8KQbyrKSsnDFgYkntHFceg1GUC2GF6
         HdPtHdabnaCG3cjo3VpLsRhZRZsEm3RJThhLJXVj7rt+8hgEFSaz8YdJ2Uu2UqAM/Y27
         +Rep6NihnFgkkJN/Z2z76bjaAuYBvBgd5hLeAhEwAUpbxSFCJIPe62bDN5lkm4DPW1hM
         TCj3hZ6BRTtJRXVcmVrmYKLtaUdzCf10QcKR9l90ThggqRm9UhTWNZ1lofNxf0VdEG1E
         HAIA==
X-Forwarded-Encrypted: i=1; AL+hErE68nYv2pr/AHsKmXqQU5cHr5MrLlIMZttz1a9MDemmnIsp/uwzU11UFQJwpdcgXy/jKQta8ap+31g=@lists.infradead.org
X-Gm-Message-State: APuU4Z/dLE9CWB0g0swAdKdbCHsg76fSqba/DsuykmvP9U0CxlCsA7ON
	ttT9dXoXkk75W+dOgLqEgH6xkuPp75iPv+UcjBznkvqg2kLu5aOdJ8Y11xrPSPvDDkwNE3rQCZm
	RLPSstt2HQ+/N/IILEbjXG7uNGs0L2WxsW/PZqv2hzHoa7uKiJUzrKxiJvfOMHRkcjbZ/
X-Gm-Gg: AZFdTZcZ32dk8C3g7OgYgpyzkqKV8LipI7TVanWuoaQsUxg3jGu5bJinye8wtJzJbLW
	7eHkdlq41ui+1Ub59h3g0lEbqMqXelVA55frUblGRLVav+tvJ+tep/Y3MZNW56kiuy6LHwa00bn
	mNNxLp+rXT7w5+fu3hnJNgxyVLs8ekIlpIs689a5eaICaW5FHlNdubreSOcq2kbvIH1W9A6hrHK
	T4eVULtFANrlbQ36sDjDmBhXiaAH9yeAQmN48bB+cGpG3NpFUO6771aMrSSQVByvU7Z2R3O1TQ+
	aC0oYzhVj9VNw8ukuoYEAVE3mTXeSWy7Cy7+runkWyT8Sdl5rVMbfTowlgerrM3y3j/Vh19wZYy
	pTcyto5Q6bwN+MNo/O4S2l0Z7XnQ0MC0Ob5grAr9jkfpZuquDDvaA9eMlHHgB0fdTYD5hHHzMuJ
	dquBQ=
X-Received: by 2002:a05:693c:87d3:20b0:382:8358:9e03 with SMTP id 5a478bee46e88-3856ef457c4mr41003611eec.17.1796155189562;
        Tue, 01 Dec 2026 11:59:49 -0800 (PST)
X-Received: by 2002:a05:693c:87d3:20b0:382:8358:9e03 with SMTP id 5a478bee46e88-3856ef457c4mr41003575eec.17.1796155188928;
        Tue, 01 Dec 2026 11:59:48 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47473879eec.4.2026.12.01.11.59.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:59:48 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 01:29:12 +0530
Subject: [PATCH v2 2/5] phy: qcom: sgmii-eth: rename QMP v5 initialization
 functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-nord_ethernet_serdes-v2-2-95bb41a719c7@oss.qualcomm.com>
References: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
In-Reply-To: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796155176; l=2103;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=s1Md/hs09KvlOqZ+oJrsA+w+yMpd7Ev94i3yw7llyWI=;
 b=OJwLQHfOLWkx9rXjRS5AMGAMKhjO0VqNuQ/5kmg1QarY7UziIEXVi1oE+Yc8alA3zS7TluhVg
 VxTr2vrpq0TDE6KYP7iN7Yz516oR/6POfWQEZGn8TXBTljfCdgc+Gm/
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX4pCLQL0lvDrX
 NklCfGwdl9zv+vk0mGc85siyfEvshqxNkG34iV6rn5sRntv8eMNvrIHLTBq8ecRgvdMwgBJolUt
 aQTlz+NKtxn1QQoRQwPb7EXH8ZtDpD8=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0f2736 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=zZWccB1oIlK9ZdiQghMA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: q1kvqfNkjJCM0TuPt6Wl0t4AULBbrPvP
X-Proofpoint-GUID: q1kvqfNkjJCM0TuPt6Wl0t4AULBbrPvP
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX9PMJHmTYcSib
 TfzBaXBmw+jUhc6OxLjC26ZLBjKUKTFUZq7vHnc/T5BACRRPJfUsnjQqBVHSz/2gjmyKlqKQ6b0
 rwN4bwhy6OlwMkzfYfarVyzkX6aEhjW6i7PvWvFUag70yjimaBLdVB/eKq9AFgBdSQxhMrq2psR
 XqBaMFAwV5QYTKnnbwzUxKgi3ClHPb0KvW6dyzyDjdIcFKEKJ8Q5uBJpdnyxo2DEv6dAAZcL72X
 JWwPL+SyuCtnzj78n0kfDR+0DgtFcWwKHbdITFMMqiKSC2GdB3p+HHPINRD+qboPUgPQSKFqvQ+
 cPc4wQOf8TagdTTmkX71WT/RFVfZz1BAiS4KLMQ1TMqINoqreF6PECViIhqJt2VduH41yEC0AeB
 HmYvbi15ol9RN7/FaonG8HRafKKbCPAZh+NHX9YoKyby+MEYv5VJ0ZOfJlC9K2zhkpMURSH8PSA
 he9XGTrV4GeC+roIFag==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010079
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_115952_001977_B2E95982 
X-CRM114-Status: GOOD (  12.64  )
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

The existing 1G and 2.5G initialization sequences program QMP v5 registers.
Add the v5 generation to their names before introducing the QMP v7
sequence. Update their call sites without changing register programming
or mode selection.

No functional change intended. This is purely a cosmetic change to
prepare for the addition of v7 initialization functions.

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
