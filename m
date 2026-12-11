Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4259F606A680
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=tOQHPcn1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VN/0OzWS;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=J/t98x75
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=YdoPo25cyFnmqhmUdcncgn+UQxrkGQ007VAfHXICFHg=; b=tOQHPcn1YbWp4G0GW0U+H2U474
	IZ+03CT48NGFEt2lZieCAVo5l2xcnl5s0xlaQX1wg2BC/cjxjLVpT8hkufs82iB22SCYJMbzvF/IF
	/myDf1D9UMT2mGGZVboekcPbofJ4d2lvJf5QXsMKKYwV/lL4N08JYUsZY2sbAORHkbPtrI4ZWD8C+
	SZ8ZaQhhSt+d+ecez1zz4yFAUc8ZJALdeqA2sefnxXhqZQ5NnJ/xstPPqbY2rGpYCmb3nyBYGLheQ
	PfCnwEiBUi09pilhpelBZAmbJB0DxT/glzfzsKSHq8U4HiZIOpX66k8yUkHkCNZmW24jphZBRzUcQ
	AHKHqUGQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc18H-00000000tGJ-04gP;
	Fri, 11 Dec 2026 13:57:57 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc18D-00000000tEp-41EA
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 13:57:55 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pYL42019707
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:57:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=; b=VN/0OzWSwrqYGRCP
	gHq8ZyJ6mYAgDXDilRn5fX9R7HHopsMQtXKW/stnpyo00K7QbjOH4L42jR6uh8Pe
	d7zYZtWy+U+B1Elc/v2j/11PQWy/f4QleY1v9JJpRAxTRK9rXSyoTGL1hyHENI0o
	uTVtGJo2HTpUgb5zIFW9c6SGRLjw4OlkCPp2P9BaJzEE6nkDZWdCf+97+TSsmKla
	Lqgg8rd8/LgSpLNjx8fIsJtSa319TjypI2ySBQVVe3+P7rGYcSp7xXRKuvIV8j5w
	IZ0eT3r2YjaQVyNI/pZ/atLgqpDKgTdqs5hIRPaCiiE95Nd917B3p90UyS8Vd1PJ
	/h4wdQ==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2h1uhq4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:57:53 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8b930598cf0so2124826b3a.1
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 05:57:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997472; x=1797602272; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=;
        b=J/t98x75/kb2anPDgIo+cYfVnA6oXjbN3XCNpkNxRs6j3JPCOYGDKMumA7PAG4J+rR
         +pGZE6KZIOOjMZ/smSkMaa6g35AYcn50kU1dC05beCMhpZaflTUf6juM88Y657TOgPyl
         AKyzU2KEEFyNjZSJLVxugnQpP3lsaYldXthkHyUlR2JZtBjhp8do3Fv09tNaxaxmXM1q
         9Ktd+FHqXHcbU6jny1VyljtHT6IV9JCmyz26EsylUfzpDmVLZxi0v6n4GeowaKAdbCfX
         RHMvpUntofjGyFIMimawgm0BXZYWKQRj/4kOE+Wl1xPeLxD1AvLNSAuMExmGfDyf/VNq
         oflg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997472; x=1797602272;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=y0AcmW9vGAj/kV0QCs2K3qP5wAVpMyW+sRs96LegKQ0=;
        b=P1Fwwx3XpjtBbBsjfsgPOnLdyeT26+XZ250rbz27PSpjmzn8Hiusg6G5njuWOpTRF6
         vQrDqbnN73xrj4fPYxC74f3J9mnPqErG3+LbKKkLqJjPgQDYXGfsTqWVuDPgmb3ZA9W0
         r887Rl2YKXuwiATDTkM8h+5W8GvSXREzoFzrD40YiukR+niAtdhJSsjreQ43PCjSTMok
         IYg5788WNmrKu/PCWxIzpLIKREJxuSBId6AHWcIuMxyvoZiKMVTwOM8yDMO7yFE8BKdJ
         zcl/rpeomOCBIC8gfuTk8QuwbwiZNwLo9KcH/+FrYJ2gfDKeLw5HdOcR89wfazFkKWfw
         Qzcg==
X-Forwarded-Encrypted: i=1; AL+hErHYKeVpXPSC+1LnGfeeUsvIoqeYppxrQCzbI5DdgNhFHu43WMktkcWvTyOuyuG7HkCGgIDWASohLDA=@lists.infradead.org
X-Gm-Message-State: AB4q+uFOKw+78m7vJFUkL+ySr/ybbP8GQSjKpn6PTHb2NgBuYwHRLarM
	T4dJ8jzyJ3Zyfxz+W47uGe/IwjdgahVQnvpk0y6sLwnupMXm8a9F056z7Oqf/RZhSN95GPF+Odx
	eTkS37MSfl3L5Tj32fjQk6U0PDk8eQF6LFvrXLyRxaoysPejtJUxQyvFE7m2OB0SYf9/Cc3r36g
	aY
X-Gm-Gg: AZFdTZdKBjJQF/Z0p6Q+L0TMH2C4zyfDCbTfZDwgETQBYPxj8VVTVCX30p4awBTskSJ
	sSOYPQeo5lchybtAIXGbi6/4oNZLjrjtM0GrL//IJ6NThQCfl0GxduZhNszxYVrbAdyL1l/cM6h
	7H3SU4EP9XpYc58SA9nR2oQKg/NQkCSS86K2ChNDatT/e4KWRuPXQBjesc/wZssYfqbO18fmqer
	Qh+Gfjp6UwNv7ZPGGSZYBinjXZ6H0Ip6Z0IQJfoXeUoHnsXWEWEhmrHmU/XdxvV4GKitXwhZj7v
	285ahQTwirMObwNvYhDSgyfGzQ/ULoCwgC4wy32YrRecl3JgR42ThVeaRhhop0FdfeezkDHfaSV
	akjDnduVot0arMItQoacZE1yPNqgVMgfMv8QDbidu2bJHD9+n2UCtpR7e0iYizGe6dAi21+QK/f
	rSFjU=
X-Received: by 2002:a05:6a00:1ac8:b0:8e2:6033:bae1 with SMTP id d2e1a72fcca58-8e7c8386e50mr3069870b3a.28.1796997472125;
        Fri, 11 Dec 2026 05:57:52 -0800 (PST)
X-Received: by 2002:a05:6a00:1ac8:b0:8e2:6033:bae1 with SMTP id d2e1a72fcca58-8e7c8386e50mr3069839b3a.28.1796997471548;
        Fri, 11 Dec 2026 05:57:51 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24576b2sm1913643b3a.37.2026.12.11.05.57.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:51 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 19:27:36 +0530
Subject: [PATCH v4 2/5] phy: qcom: sgmii-eth: rename QMP v5 initialization
 functions
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-nord_ethernet_serdes-v4-2-b33a962f5daf@oss.qualcomm.com>
References: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
In-Reply-To: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796997458; l=2240;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=VmGWo3Dlmc8JcJoLpY9irmW9KslYEHkDodxI/FJfoB4=;
 b=0cyDhI0ngDjhCIQQyzxeyQRVOldfkBfH0cqZaGyPv0IF/wb7mPZFVF95q42MKSMmaoAemMx22
 9lbS+5Vfie4A5mCD3rQMK49eOmQUyUhLHdDBLHb6YM8ccx+fSXXjaK7
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX8CagTj43g+Y3
 ixfUeWcABsThQg0/xWpeSRfFLTAAGTYVQm24xZC3Ox6HLfxZapkgQKMhpWWEgeEWN9RSNkDRJhH
 Q57qKf58FG9rYcvMOs1YG0j1KvMQHYVWcDuSUKAPVfSxf0CSd4kAMBaJ4W9Vh7db3Jzi3cvqy/f
 jYLJKtYNGF0mWDtDnrlbcCw6jy4LborSzbDibcWe2Aasl0aSlel9dsScN7lyJHG9O0zAua+clKL
 BQfgMzYRPxWAbCL7VsAx7Bw1m+L3qOoQIX61bFUTQIrAO2X7vbIEJWkTTyK9dlg4qNw65UuBhoh
 4ZWFfs6EJ/aiBeZECZ+B/9QsgLF5WRSAZDNYuzZEfVJk50ZmbvDW8euv84aRdo9JTz9cy4Iflmu
 LIbhyYR0xBySGM+O9cN2XrIWI7lmKZETSfI19JTU+3IbBwlwgyiU6mP6ICnIDOM3EFhs4sveKC1
 eE8oV9ZqTU8i1dUsCwg==
X-Proofpoint-GUID: vrMi--v8K3Cc6cDcyoI-iCIGtzXF2tr8
X-Proofpoint-ORIG-GUID: vrMi--v8K3Cc6cDcyoI-iCIGtzXF2tr8
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX11XFchbk2IMy
 DgVdTRPoo03Hn2sd6qWSJvwnDkuyCVzy6UQmRqKE73R72jItd2ROQgDaSO8IrDLL1TeKmTVAp/g
 wAaE7D68BzFJc6kig6qU7QEk+97M7M0=
X-Authority-Analysis: v=2.4 cv=MoLHeGae c=1 sm=1 tr=0 ts=6b1c0161 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=zZWccB1oIlK9ZdiQghMA:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 priorityscore=1501 impostorscore=0 bulkscore=0
 lowpriorityscore=0 malwarescore=0 suspectscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055754_282288_901C8F40 
X-CRM114-Status: GOOD (  11.45  )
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
