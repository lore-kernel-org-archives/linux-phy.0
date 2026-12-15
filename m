Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C948606A32E
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y6wBPoqY;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AdkH1ItG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Al+UeQ4i
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=/W1vuhtLVssLGhjcTKW5JAGmO0pA7pBHlvoLylnxuEk=; b=y6wBPoqYvOZIq0gqBndKHnDQ4K
	3ZNo9wGqePR7RO/ygagYGGt/xLp9SXktmC528/GsSZO69BlJ4VWVCY3qfYM50QOYL5fV/WQtePC+7
	ELnqXlQEndZt/RhbKyI8vm5sdgmR8GU13ShhKE5Xfc9jEqBiJCw/+xQ7ckAtMXZSk+wKbczonU3A8
	2KP2NdUr6VfGQkkaWYFwxH6ZI6mX6IyZx7QJuXukGNqhK93u1z0lTVjY1VHuK93KKd0+d1ymK61cT
	RZX2f3r15x66d3PqYBkZUMZmkNJ5YXBtp37dex83wT0NT4WvhwGGV4gkAVZ5tu8520EFCdcs8aNSN
	ymL0VyUg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7N-0000000BFWS-0JV7;
	Tue, 15 Dec 2026 17:15:13 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7D-0000000BFT3-21HO
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:09 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwK101406946
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=; b=AdkH1ItG1Ro2ydNe
	evSHafZeDB4J1zMwB8rkEnvflzMumMfTZDUJkV6KrDiBshmshUseQk+R+L1wfIA1
	YL/fBEOnyOLQobebRkq/w9n/nldrPr//3eokq8hSQ6dCQfX5Po61cwrdU+qntXbA
	XIn/tZYigX5530kfeTymWCUD1QrPs7tKUTF9c1yX3U83e1ncCPgr/BKL/proA77m
	cfmvaJdJXcNfgAXXWPMlxmvOVjjLavNK5mNhxtmTZRzAIBhxS0xFxan49xgtJ4BV
	uIS5WotF9HWUuelg8LLpvRjDFWbRTCnl1j3uTaNkgEUBC3aEYLLuhZSR83Xck7WB
	Lxzu8w==
Received: from mail-vs1-f70.google.com (mail-vs1-f70.google.com [209.85.217.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0b1r7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:15:03 +0000 (GMT)
Received: by mail-vs1-f70.google.com with SMTP id ada2fe7eead31-7d2cba05824so627961137.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:15:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354902; x=1797959702; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=;
        b=Al+UeQ4ic0tEkZ7xa1dTQGxw9I218T3Bzl1t5vk47abh5GikAbmkFH5suARK2xgLVT
         o2Z/cWQ2OmqRKXAaBWhCucpBdLjQpSiqXhgcr/zWul1HUUgw9sDhe686g3E39dcyhDRe
         qHz615pWRef7HzBWhO5l7+JLxMRsQCtncxcEmUoVrSXnJ3pkwnKyMlF6Fw0ZTB+7jIgL
         AXYEEsgPdchDbVN0hMc6JDTpg0VzAtSzoKJOSKPw2RcEzPEEb9WRcsV5yxxN023rfOz+
         h1RRM/kd2hyVTiZ0/q0qVfygBIA4et9QvKOxtOYLM9Vy3EYt/oaNm8I9/PvORVlK65/X
         LC7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354902; x=1797959702;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aEf0OKzsbDNCncoDBltqq6CpVVvVqXdCGG1AnYnZW4c=;
        b=ozUQPE6mHcnxvSILT/68Z24hxQurGjOSCcZPN8+E3QBG8cBqbK+1Be/y8KroxiV8b+
         +jxsZlXd/FXDBI7EX+FVwaA4q8+0CAGyqKuSf29ifVZhmS99fq3rdmplJeOp3DIGwjkU
         Ttlz20URFPKPX6aWLKq7lOx9LBGDYFQS2QHo7xsC1qLVEd/ULp5Dg4XHf1ZjQjCIght5
         DtTPTjfenFDUdeqg+onUmpTZPb/jZchJ+edhvKxYCVTLAMPgFws92/A9XMnqdskSOJtu
         0TWnVit8AEZpTRVp40lOgZIkD0TQXbGvBq/encTRij8q0WsAJU1tm2TWrhtRiCDdpaEw
         93Rg==
X-Forwarded-Encrypted: i=1; AL+hErF0WQi0MgHw95TlyH2jRQ/rkZdp5mECaSxAk1RAgmyzXEYogzirQWafH77DNA1QHkoo30alp0mzv2Q=@lists.infradead.org
X-Gm-Message-State: AB4q+uErxjySkCjYAvoCzw9JAVFxxikXmRGnxovFhFXxpr4PQ1wv/gQJ
	FZQCiZ1ZagR8nusVdrpO535uN6SsPf6X2WzojbNHhXXt+YIlu5+l8rsazln2m69n7Xhn4/Hm1+s
	HPZJk2PZHpSNudcvSgmUBl+c7nMFJ8A4eigtNUA0QwDPdNNLU7hKx60s9uoLyo6EMxK+kUu/BOt
	K+
X-Gm-Gg: AZFdTZfjn/XKlogLqkFkxdjEL78gsELt1v7/svTjle8A5SH0REfpP3iY5tsFwFGGFfr
	hJsTfYYoRQRD9GCSILj+XFQysbJs5BNGvVh3vuALpluP9O+bsCwPwNg5K81LWzYmx9Aijf1dgZ/
	LJ/zqxfQIHrQLApuJVz5PYcWdRYri12R9PZ2is87VkAu+eBnBzeI6is4JhTl7ZRSwlRv5F1XylT
	BZ1OOZ4YIQUdZsBKwMasXWPrUIopK5fGYCFU9EPbOB6eE3Vww6TdfCNl3/iCC+tINRAXpUKRIJy
	zZGEeTCQmgyL48lHW3YGITRys9Yd2ZaxHQkPBfyStCBvJaioqEow+0gjWbxxKhY+8lrCnOfzl1G
	YktTXt1WROXOefi5A2q9QXeBWgTgH9E48OEnyja9YTg1FjilnqDXtLfRLloXLsKYvp2PHUxklJs
	Mrj1xYHW9AOaCR2uPi1BE5CQwHmkEDl4aDOwa3rHfoewT/vurxAkQfVANtGQpU+R6ruGcc0CKQ
X-Received: by 2002:a05:6102:32d2:b0:7db:b809:81fc with SMTP id ada2fe7eead31-7dbd026d0acmr89799137.32.1797354902020;
        Tue, 15 Dec 2026 09:15:02 -0800 (PST)
X-Received: by 2002:a05:6102:32d2:b0:7db:b809:81fc with SMTP id ada2fe7eead31-7dbd026d0acmr89758137.32.1797354901607;
        Tue, 15 Dec 2026 09:15:01 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:15:00 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:14:43 +0200
Subject: [PATCH v2 05/14] phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1
 field masks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-msm8974-usb3-v2-5-355309fd8af2@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3748;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=wAXlpGxTsdLJjafYhYuNbVjlVVvZM5CPDqBbpmjG8RM=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIXWFFH7qJw9Y3vU6Eqg4KuaKVq862h9RdtEhS
 R1FrT4D63SJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayF1hQAKCRCLPIo+Aiko
 1a8iB/4v6+ABpvq2JBogSwN65cme/JwwBCqpESDWcFlmg9cCd6DT1mf19wK9NKsaeUvrusnu8Qi
 QsdNpwPfu1vRSfFAePFuD80aOZTspiuI74lFUVLny8nepBQb/MUPSgLoaiMG8EMlL96bV/Qika7
 iQ/sCQG6YwG3HdCD63/OusB3IebjKmifNip67xVkQXyB55mpPLUEpM9P9j8j4pDONL1jgL82C/C
 D6lB/rfadAr4OLkfO6ZHeioqSBeV3Upa/OU/otd8ZQyIK2WDD9cHzNdcvoGURIq3RleHstdGvWJ
 J69QbkrVZOrBe3r+A8JbP0iXpKqGwUgYLvrJDUjS2ZUMT6WS
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX5u4in6zbwSSR
 viZEjNA3EHoJe2qTOfYZYZn77YcGrAhDgZSjjPkKa3A0jeCghmLwi28CMJlmXhUzUaYuEvtGSFz
 l+XaFyjqZ91dS3CzF3QMUwELK6oq6dLwdqqWFLruspnVtde7V/ZVzwC/ztnFEoKbcm/R6DvIEjT
 p05qhK3hayOtesXbl2f0HU9B4QElb0sfVfLWPDbDLCTNFA7N6gi9nTTB34LzDDylQBzC4CRXay3
 uYNtzui56jKAnesKviIhW+AtPVvrACzHDehlLPjoHhaViq8TgeyIbOGLo5hV3dcXRo/sjKJvgF+
 OQVjrlP/8ut5nXoqItBsjTrh5J/UbBWefcVOnbfnanzvD5OMz63nkGBT1EpNWNDQg+sZtnMshMB
 kEojwh10LMP7aq/RvpbdW0crjyCxzr3KBCIj70g5b6wwoYvb3z6sSl300PzJ6UgsPfHFT/jf/9O
 ZmDUzgQFkXN9ZabPTfg==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b217597 cx=c_pps
 a=N1BjEkVkxJi3uNfLdpvX3g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=mTUWZjoPrKRc7TSpsEkA:9 a=QEXdDO2ut3YA:10 a=crWF4MFLhNY0qMRaF8an:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfX5UjZtciFrfvF
 P9sXe6LcnatP+9uE2mM0kaeD7erZk8RCJKS5n/eim4otp0sLnZrD0KEpdPb4A9yX7K7RcBsDLkb
 flf2ctlS18IoPG1JTTzs416YBxhrFeo=
X-Proofpoint-ORIG-GUID: dUX28JQlaTsE0POq3MAfuixbZeySXeh3
X-Proofpoint-GUID: dUX28JQlaTsE0POq3MAfuixbZeySXeh3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091503_754373_F14BDFD7 
X-CRM114-Status: GOOD (  13.81  )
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

Each of the PHY_PARAM_CTRL1 field masks extends one bit below its
documented field: TX_FULL_SWING [26:20] is coded as GENMASK(26, 19),
TX_DEEMPH_6DB [19:14] as GENMASK(19, 13), TX_DEEMPH_3_5DB [13:8] as
GENMASK(13, 7) and the [7:3] field as GENMASK(7, 2). Since the switch
to FIELD_PREP() every value lands one bit below its field and corrupts
its neighbour, so the masked write-readback in the SS PHY init reports
'write: ... to QSCRATCH: 4 FAILED'. The readback check is also handed
the whole register value instead of the masked fields, so any bit set
outside the mask fails it too.

The field at [7:3] is LOS_LEVEL rather than LOS_BIAS, which sits at
[2:0]. Align the masks with the documented field positions, rename the
LOS field, and pass only the field values to the write-readback.

Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
Fixes: 260f99591c8c ("drivers: phy: qcom: ipq806x-usb: convert to BITFIELD macro")
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c | 28 ++++++++++++----------------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
index d708f06d3a10..e3b1e7a1666f 100644
--- a/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c
@@ -63,16 +63,16 @@
 #define SSPHY_MPLL_VALUE		0
 
 /* QSCRATCH PHY_PARAM_CTRL1 fields */
-#define PHY_PARAM_CTRL1_TX_FULL_SWING_MASK	GENMASK(26, 19)
-#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 13)
-#define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 7)
-#define PHY_PARAM_CTRL1_LOS_BIAS_MASK		GENMASK(7, 2)
+#define PHY_PARAM_CTRL1_TX_FULL_SWING_MASK	GENMASK(26, 20)
+#define PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK	GENMASK(19, 14)
+#define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK	GENMASK(13, 8)
+#define PHY_PARAM_CTRL1_LOS_LEVEL_MASK		GENMASK(7, 3)
 
 #define PHY_PARAM_CTRL1_MASK				\
 		(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK |	\
 		 PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK |	\
 		 PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK |	\
-		 PHY_PARAM_CTRL1_LOS_BIAS_MASK)
+		 PHY_PARAM_CTRL1_LOS_LEVEL_MASK)
 
 #define PHY_PARAM_CTRL1_TX_FULL_SWING(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_FULL_SWING_MASK, (x))
@@ -80,8 +80,8 @@
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_6DB_MASK, (x))
 #define PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(x)	\
 		FIELD_PREP(PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB_MASK, x)
-#define PHY_PARAM_CTRL1_LOS_BIAS(x)	\
-		FIELD_PREP(PHY_PARAM_CTRL1_LOS_BIAS_MASK, (x))
+#define PHY_PARAM_CTRL1_LOS_LEVEL(x)	\
+		FIELD_PREP(PHY_PARAM_CTRL1_LOS_LEVEL_MASK, (x))
 
 /* RX OVRD IN HI bits */
 #define RX_OVRD_IN_HI_RX_RESET_OVRD		BIT(13)
@@ -412,16 +412,12 @@ static int qcom_ipq806x_usb_ss_phy_init(struct phy *phy)
 	 * TX_FULL_SWING [26:20] amplitude to 110
 	 * TX_DEEMPH_6DB [19:14] to 32
 	 * TX_DEEMPH_3_5DB [13:8] set based on SoC version
-	 * LOS_BIAS [7:3] to 9
+	 * LOS_LEVEL [7:3] to 9
 	 */
-	data = readl(phy_dwc3->base + SSUSB_PHY_PARAM_CTRL_1);
-
-	data &= ~PHY_PARAM_CTRL1_MASK;
-
-	data |= PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
-		PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
-		PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
-		PHY_PARAM_CTRL1_LOS_BIAS(0x9);
+	data = PHY_PARAM_CTRL1_TX_FULL_SWING(0x6e) |
+	       PHY_PARAM_CTRL1_TX_DEEMPH_6DB(0x20) |
+	       PHY_PARAM_CTRL1_TX_DEEMPH_3_5DB(phy_dwc3->tx_deamp_3_5db) |
+	       PHY_PARAM_CTRL1_LOS_LEVEL(0x9);
 
 	usb_phy_write_readback(phy_dwc3, SSUSB_PHY_PARAM_CTRL_1,
 			       PHY_PARAM_CTRL1_MASK, data);

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
