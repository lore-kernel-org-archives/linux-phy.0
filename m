Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7167D606A31D
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 09:02:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=fy2znvfE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FcPQ0lfr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VcD9G/u6
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=WNNyE11aDpfMJrEmIsZQgWsfG2FPEsauZg/CdV1KbN0=; b=fy2znvfEUtPt4J2IyLC93J6F/D
	4dF2tHJU3YWfRRrCDTny3+leTM6DZmSdvD5eaX3j3iPf2i2uhblZHcgcvLIk2aqFTMduokJ+47Z6s
	iqd7k5Qxv8ceIB4d3n7/ZDQEF4pEh6QJc0ZitMPbv+sgZaI6PIHEFchbU78TZRsLVYuR9fqbr6VZn
	g1WFQnK9ABw/mvWodynUxkJab+fTO8pg6dJEz6wNYPsoSzPcenHyr0P4pQ94lw3hIRw2JmVQRVqIZ
	AyxsOJpDQSXFt+u9RxXr6+eWgWnGjSpOYvcfqQv/hMXpv+UbCEx7YKR/dpsY4WRzlcKl9v4kQ74gm
	c3C0M41Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDYs-0000000BJfO-0WD6;
	Wed, 09 Dec 2026 09:02:06 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXo-0000000BJRQ-1mLV
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 09:01:03 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aGN81467328
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 09:01:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	ZtrfsCS2kCSzoZG4RtH5cD+mYQVZOwWDeniH2aDoLZY=; b=FcPQ0lfrtdAL24Aq
	Dqfx8AF7BFxlXV/Xb1fTSO+bvF5iiivWa30iButFUyqwRqMpUGhs4nNDAm1F7AQI
	ksgER5Cz9WP/lPNXw9jolMMMTGWOJ3FTr7iJpmP9W5K+d2h15JymPGPUguL04STi
	WtJ62p/KEDK4PhSVjeiEgFH6f/b9cztrFBz/15m69AkB3lUtw/z6SWVi2+NF/zEG
	eYoizQQYciz072jSWcnJuUe5CALzksnIdbiZzksU1SUJLj3B/18o+LZs2ylKGkxV
	nsnxZuoFyqULvSldw4rEvTMZFRPGOdrLa90l8zWKSj/wmEH674lFfb4qvTykSvcz
	PpsLUQ==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jererajbn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 09:00:59 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f0578f1d51so7934005ad.3
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 01:00:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806859; x=1797411659; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZtrfsCS2kCSzoZG4RtH5cD+mYQVZOwWDeniH2aDoLZY=;
        b=VcD9G/u6YvmNMXTBKI2TdUwjOVGfqgxOE4zKgKagwLUQuTNftBgpAfMWpdf2AMklE/
         ch/XDlmZOwt0psxWRjQi3XknjwAzxPZPJyW8HL5SZoFJmqhi4crhWLCE9B3r5NsxKc+f
         1gR/a6HEYZj9s+iLTncyLwv0nLw4dKKQHVhz20roTKJ7lqXT6pRvzZmz4CSVgK38bd7D
         ZUATUmBSkvhkNjQxmvHZMEjMTOOLOh+ZD4zAVP9qYAGc6TkMgENVUnXiohMJPOetNd26
         nFATFahXJk6r62uU7zcMP2OukixBoC4t6HOqjfzloq97efYPVkNUq2WQtvPEv7sWjt9C
         HOow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806859; x=1797411659;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZtrfsCS2kCSzoZG4RtH5cD+mYQVZOwWDeniH2aDoLZY=;
        b=RQQphGEW04zxOVAPzDaOUs1QAvsFDFKAalXqYBucDg+7eo32vM3D0d60Rhc7xUD+l+
         oPX47VxfSRD+JKaJDptNiGVpB7hnb8fgSuBuK7C2VhgXrrWdZrl+WT7qDFi0EFcN5GDV
         8T5jkQl4zL+OmskNlz4Ig9Pqxbsv4GS2XSimZNUl7MzMri8FLUFRPhTFPbTJT9jF965U
         C0kslgxrq+w9BAsurgamUx3VVJ963jc1foTncSga16Bv0qX+BFdwpQiAVaE3Qc1f3Pd/
         VF4qgh9B9ivSeLvVGCPlm8EdGqYqn5nTnGQNHxnBQ9DTPsWXSD87Ur3MRetAnpglhBQ1
         X/eA==
X-Forwarded-Encrypted: i=1; AL+hErGjm7ux0JHtq+bug9YXBpeUI0KfifkIFRPZ06hJJTpJfytRyMN8D/Spy6WBdTAIykcbblKWejgM94Y=@lists.infradead.org
X-Gm-Message-State: AB4q+uGDeSq9TraGPtbhDvlE1yeguLfsPxnZOCJzqZy1p9+xNsVRjgzr
	hjBNhEAt6+0L3+RRmLwKgmciV+HG72CfLR+PuI0fDKXumlC6628WITaqyZALLhaK7hM+XqZqtIV
	hvkfPRgC+U203PJ5QgE0O8pfc4UOID0IjWDxzloXIYGuoOevl4HGr/x73QyflIAhO7RSK
X-Gm-Gg: AZFdTZedQrRxvRY10ty3A1o4bszhSUZTLmOCBGbKt1+DX5qx+lSLJNmoR28HE8WDbdl
	v/y4fZqktZJkYicq9as4+w1zkL1kanoz+iyJX+PW3+S1eogJ+vCVwU4NJTIB4e84tESAZKTpwrO
	bgNCV+K1mxq8HMYfSnqVLA0mwjUgzNiST6fO+YUbrRmZDtqow3eD+V+auG+ncT1YN9VePRfdcem
	pAasCY5QPYyC07VZynXWVNjis4p8RK3gpFmPXQRUB2UIdqZoYJATw+vkuvJPU3TooQ+8t/mb/xf
	keJ5Y6w57F2K/jV4oOu0ZQ01KsbgYEX1R/1tgMfBm5+jTWL9G6olcmBVpJwIRmubpLbA//Rt4Vn
	feurIC4lIm86JxklchSLfv54gOZZ9BORXos+r+z+/iisg0DZF1EyjqJiUlMj631X1FgN7lpHcej
	9c
X-Received: by 2002:a17:903:985:b0:2ed:f9c:3e5b with SMTP id d9443c01a7336-2f42c53a0c7mr21091005ad.52.1796806858907;
        Wed, 09 Dec 2026 01:00:58 -0800 (PST)
X-Received: by 2002:a17:903:985:b0:2ed:f9c:3e5b with SMTP id d9443c01a7336-2f42c53a0c7mr21090635ad.52.1796806858433;
        Wed, 09 Dec 2026 01:00:58 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:57 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:34 +0530
Subject: [PATCH v7 11/11] phy: qualcomm: qmp-combo: Fix error propagation
 in qmp_combo_dp_power_on()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-glymur-phy-v3-v7-11-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=1753;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=ooOLxcsIy/zKtIeC3wnQ/bPNpzzPP2k7rsFz2aQ9xrY=;
 b=GwkqMbw7nonOKBuxmVYaMPP21o3yLd/eaX3oVK4K15IVzhysw1z5D5rB7SjDdA2plGKNRYEgN
 XHQTJdct0qCBDEazoAtwHiwf+vNkK7P3mbZiw8KoIAplK8E4WyYr/F8
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX0Fap2rsZjiCQ
 iYWOyN2g8BD7C4DplLcj2XxF18Iw5oN0V3ka+yLcBVLcGHc+SZ3221TMfFPecMrZCGdsOlA5CoC
 GNb1GAyMiFqvS3SMRRvTh9LD957t+9bRfTUl0X07vLSQHTNnxq1dBTDRD31lrHklfd/fnxuSnhH
 Mv87k1vhzXHnNujT8PmPl3oUhEzimT+NLERQfylQNbGTnyTweU7MbtVRrF1KeD7GP4sd+bm+vTZ
 wRE606BrfnHuk3FIm1I4Xn3t8huApOIJQYcTQPXg1cXokDlA0pbm+TyFgj517fH+ZzTaqdZYjAi
 /25rcAd8gYu1s/Vgu3PLTSKUijoLSqhElMvVNxDHPkqfmJ6ZrRvAVX7Ng4j8yB21PueLCbwsI2C
 /OQUySscObhZ8rj/agCK6WUC3E/nj/zuLiKWrsueW0QiwPJ9QBpPRgWRv4vdTwGrJ8rbbvqM36b
 rNI8QE/s8pBS4XLzjeQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX9lq8FEmafrAk
 c6dJ9ikplG+SaC0lOWPqrmaEFMxN5klPIuRc6PRmf1XDPGzkrS6HZOf55CQ3DY6RzVI7l1S5DWk
 TW2hfl8vQTXUQO+1acqQsbur9G3MPys=
X-Proofpoint-ORIG-GUID: wGCBxP8k3KSiFgQg9wtm1JsIMrJNhKb1
X-Authority-Analysis: v=2.4 cv=Nt1E4MdJ c=1 sm=1 tr=0 ts=6b1918cb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=uxOsGGhB1PPybffeXOwA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: wGCBxP8k3KSiFgQg9wtm1JsIMrJNhKb1
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0 adultscore=0
 spamscore=0 clxscore=1015 bulkscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_010102_574900_14BB07CF 
X-CRM114-Status: GOOD (  13.47  )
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

The configure_dp_phy() callback can return an error (e.g. -ETIMEDOUT on
PLL lock failure), but qmp_combo_dp_power_on() was ignoring the return
value and always returning 0.

Capture the return value, skip setting dp_powered_on on failure, and
propagate the error to the caller.

Fixes: 3ade3ede57a00 ("phy: qcom-qmp-combo: separate USB and DP power-on ops")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index c3ea5f55e944..0ffd7cc74e58 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4421,8 +4421,9 @@ static int qmp_combo_dp_power_on(struct phy *phy)
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 	void __iomem *tx = qmp->dp_tx;
 	void __iomem *tx2 = qmp->dp_tx2;
+	int ret;
 
-	mutex_lock(&qmp->phy_mutex);
+	guard(mutex)(&qmp->phy_mutex);
 
 	qmp_combo_dp_serdes_init(qmp);
 
@@ -4433,12 +4434,14 @@ static int qmp_combo_dp_power_on(struct phy *phy)
 	cfg->configure_dp_tx(qmp);
 
 	/* Configure link rate, swing, etc. */
-	cfg->configure_dp_phy(qmp);
+	ret = cfg->configure_dp_phy(qmp);
+	if (ret) {
+		dev_err(qmp->dev, "DP PHY configuration failed: %d\n", ret);
+		return ret;
+	}
 
 	qmp->dp_powered_on = true;
 
-	mutex_unlock(&qmp->phy_mutex);
-
 	return 0;
 }
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
