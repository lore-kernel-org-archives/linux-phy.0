Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF15A606A32E
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 20:00:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eHzSU6t3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZVGeH6wf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SGeTD777
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=A8UpLz0S9X4t1LNC4B1l53ZI2nYCyRUASWD4ptMv2h4=; b=eHzSU6t3fPABBmN6rqS2riLCtG
	2Pwoo517kqVLgqpYuqFrPN7ZBWq38dMOSyL+e7dD1ncahbT70Z28SQT40tqR+oWyb8KxyVG0DLZI0
	joJrBmf/RYPA9THDgbhGRNdFiRtGfqIQCG5ifc+JccfKvT8WmoIx40kHySyj5gdknQQtu/efDv6sP
	Vu3pyJG6e3gXZP/MU7ujU8UW5sSjG3Z1guGCzVibKwqfmeEEsrwkZU5U4FJYaluf6Rkdv8RdoX0/X
	L1Iob0umvUBvYqsOeWuEvJY5StJYHH2PotKGuRA1ftw3GsMrPW6MPl0M4j4SaXnateydJQJdC4wao
	xxtDabTg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU1F-00000009Hpl-1jTN;
	Tue, 01 Dec 2026 20:00:05 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU1A-00000009Ho3-18cy
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 20:00:02 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Jci672727210
	for <linux-phy@lists.infradead.org>; Tue, 1 Dec 2026 19:59:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	mMOX8R8JcusPutKqGYfB/6cUD83x1HAWrkFovtN9Vjk=; b=ZVGeH6wf2i1TfhSh
	6Im4H7TKaJQWRFWekEpMWjNSzRtw1Vm0jFnmW6S9uZsa/rkSectLXZfEAt95YFba
	ijnj2gc1suQO4N8XxhKtcjL6flrbPnd8DI+p0nua8pkpbNxGMf0GnWT4LU3sWwmQ
	tpUhyev8leukE+NB2ZN+PUoY1v1dGVwrcQuiKFV90fpo+dyahibPumassvtbSXrs
	tGKEKydl/gl1ld0LbGYErvvZbTW54uM5Hz02xg8oXgFZ8BpDzGTKv2WeioO1rNxB
	oEFvFU4NS9d7zy1O6JImsp4xDK5HiFaAMa2ehFj04DY7pTytDtsWLmRaC3bHyjF5
	jTRSgA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4k082b0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 19:59:59 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-30bcb065bfdso12013006eec.0
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 11:59:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155198; x=1796759998; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mMOX8R8JcusPutKqGYfB/6cUD83x1HAWrkFovtN9Vjk=;
        b=SGeTD777IqMUJqls+boAsf9L9wTGlV1X5XK6sPbxpPJ463Kr8MgA0wpd19v/DjpsaO
         WXQ5pdQIaJqVodfbgAehUdKqfGdrwtM4zxm8y8NaZtSOT4oqLYWrF1oeft6ud3DjiziO
         NukIW3KqFE2Pt6qHrlqLw1CQMW9vIOZTSJrwcuvCasHhFJJDR3tSFOM04QWbXGSCLeag
         V3MyvJ0zYUkfv+k42VrB8RTH6Ke3qUY0qImIM/Jpzj7W/yvix8pprmZKTW+VvkhVMxbO
         vN86WasaZMIDBlHtGTjsVGxRMsXBBasEF5JIJ2FbNJ+Afb3BbrL2icEA2L+2ohp/QR7h
         htTQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155198; x=1796759998;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMOX8R8JcusPutKqGYfB/6cUD83x1HAWrkFovtN9Vjk=;
        b=QeKAn1Ysndn+UYKqhrsvQqJQnS8nRipmydTIadWB666jQQOeKUM12HY0Clv/367M41
         PA1u6QiIdOzs8E1MjCiwgTG+vu5Z5vgYPGSV0sZPuaqS1AHtS5IBjrTHXHamfNpVzNPA
         nUrjuy2OwsI1p+TqUY75qltrFo5N4iGZYhro9Q56Fh2bkSw6yy/hMopS32h1pnJ7dfUD
         coKdK5NKgkxqHotdbSjtDzVMb87KnH+ZF7+gtfuueEnoVZEaUcXTJfy1PeCtcb0SfvZZ
         AxD6bFcVaIUx+1UQMdu4bYDkygpIFz93295SZN1CN9vI9OEXzXJ/H7t13EIA1OPg3RgV
         mbrg==
X-Forwarded-Encrypted: i=1; AL+hErFl00p9QtrULBndGOd8fXimLfrz6ploja+ayXdq8nEmPAbvs+XvOuvwarWyCe5kayD2rapt/XJ/gYE=@lists.infradead.org
X-Gm-Message-State: APuU4Z/C+DZGtQ3/goKOEClpbDeGo0qPxP0LrsbEjpZNrc2i9ciq9o6+
	m/mInQF6u5DVkUZAMT/qy/NXguu8vwU2T6ZHy2VakEgHEiAHVJtEPwtsoV7UGHaFM4FLQrxJAoY
	qRmydBgdAbKtSMwWT52Tk6G/VU4StB3p18j33Ufq2RMTav++70BK8Opdo3wmIHmY7tCtx
X-Gm-Gg: AZFdTZes0SjUrLK6YrxR7zuGknVXVJmpqtumApDrvjVOAh2flvXxuTCPIIH6oOrtbsl
	PGgSfQs8Re6r8E9cl9akPlGA8R7irvfcCTkIQQzsvLTcrb0FaUT++0xMkA8n4QBQLz36U80QPsx
	lZezTTYTHIujzhBQnK2uGoYKK5X0EypNReyvn86cgzSdAPpO7VP2shQKU2cFfFuUHvDuKX1rXqy
	wBvBTu/+YwM0NxFpB9Y7v0BdS4y4Wh6+C2u3hRjD1kiwifDlCEyJzlvzRk3L6WwdsTXLZLMhZ+w
	UxAcFLzf4iZQaoqcsWxaMYYCOMR08I+LN0Kz2nv7dA/JheQohL4s/kj3AlWbN3V6EBbZ7+V3pyi
	5Q2dHzSD6CvrVqPD7Co/By06h86GJR6+mQQNbZIhkvyIPmYQkHA8dCLBYRnUXY3HB6T/bjnMAKz
	06kyw=
X-Received: by 2002:a05:693c:6010:b0:385:2057:eb95 with SMTP id 5a478bee46e88-3857073f2a3mr47846622eec.31.1796155198251;
        Tue, 01 Dec 2026 11:59:58 -0800 (PST)
X-Received: by 2002:a05:693c:6010:b0:385:2057:eb95 with SMTP id 5a478bee46e88-3857073f2a3mr47846583eec.31.1796155197589;
        Tue, 01 Dec 2026 11:59:57 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47473879eec.4.2026.12.01.11.59.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:59:57 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 01:29:14 +0530
Subject: [PATCH v2 4/5] phy: qcom: sgmii-eth: parameterize readiness
 register offsets
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-nord_ethernet_serdes-v2-4-95bb41a719c7@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796155176; l=4958;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=MvLeSNt0oPWMmsvbAb2GekK+9IKo3eumJe/q7SxefjA=;
 b=t53RwkLPgqnvPPy+9+vqNHjxsoXajkK1s8lCFsxZ+qJ6Dj9hAaSckyJ4baMhout+VKtD4uhvs
 YsaFaNJl6POBezM539lWSrd1TmiF5Eaf1ykPJJyFe8MA/6vq0Bs/uTs
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXwgSf0Bdfd67A
 NZmRO83I7HKPbeioLXiSW+ZMXl9KaNCU6bArpOnetSp7L/a3UARFOAFqGpagiiWi3APrp4/F8dA
 n1wUOBrabwRj2JfxqG+7DPiSBuHHMv7JPaxGnujw0uh7W0VNWcYzZIB27wkGF4v+Mawa3tzz36L
 bGMUTJf8j2NnF2yQy0ZHn2YcGnuCijnwYw/Ve+3R7BPK8KWogDGwLeUhFyPeK6p9pidhWwhPdrv
 geaZJUcUAMu5zSiUdg388Q+xK/xq9QGfkzk2X5jdZ53WVONKfvtfz035AQ512SjvUDfhSUabxHa
 AJ7x3fQ8Xhm08oaRnDLe0FeAn71GQ+mg7DECOE4SUo8S+I5USR9LFl0W5rBhJdhXDvgQ1opASIe
 vCBASthsdP+gib7ejokhNayzVPeQLqFmU5qCdqUdKKwnbbZNsXyPuzSr+hDTpv49tuQSQnNzL4w
 RW4y+5JCi2WXzFow1fw==
X-Proofpoint-GUID: GX8tJVZ3idFhUbQ6AZhWjJk5FO2Ev_1a
X-Proofpoint-ORIG-GUID: GX8tJVZ3idFhUbQ6AZhWjJk5FO2Ev_1a
X-Authority-Analysis: v=2.4 cv=I+Tw19gg c=1 sm=1 tr=0 ts=6b0f273f cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=cQKIQBoqQgeLGVT08DUA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX0xI5GHwCfz4n
 LRRub59uAcXJBboWqmevnUM0mNQLlJnKJI1Gm5a6I/FWrGMWZk8ma4qOUndBmOUFUrFuubS+2wg
 FZLFYTAOAhkTKYSbvqCZX363l99qyrg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010079
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_120001_191938_40F796BC 
X-CRM114-Status: GOOD (  16.53  )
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

QMP v5 and v7 use different offsets for the COM ready and common-status
registers, while the Ethernet SerDes readiness checks otherwise match.

Move the polling sequence into a helper and supply these two offsets
through match data. Populate the v5 offsets for SA8775P, preserving the
check order, masks, timeouts and error handling.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c | 92 +++++++++++++++++--------------
 1 file changed, 52 insertions(+), 40 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
index 25e49f2b6824..2aa32870dd69 100644
--- a/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
+++ b/drivers/phy/qualcomm/phy-qcom-sgmii-eth.c
@@ -39,6 +39,8 @@ struct qcom_dwmac_sgmii_phy_match_data {
 	phy_interface_t interface;
 	void (*init_1g)(struct regmap *regmap);
 	void (*init_2p5g)(struct regmap *regmap);
+	u32 com_c_ready_status;
+	u32 com_cmn_status;
 };
 
 struct qcom_dwmac_sgmii_phy_data {
@@ -49,6 +51,53 @@ struct qcom_dwmac_sgmii_phy_data {
 	phy_interface_t interface;
 };
 
+static inline int
+qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
+				 unsigned int bit)
+{
+	unsigned int val;
+
+	return regmap_read_poll_timeout(regmap, reg, val,
+					val & bit, 1500, 750000);
+}
+
+static int qcom_dwmac_sgmii_phy_poll_ready(struct phy *phy)
+{
+	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
+	const struct qcom_dwmac_sgmii_phy_match_data *match_data = data->match_data;
+	struct device *dev = phy->dev.parent;
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_QMP_PLL + match_data->com_c_ready_status,
+					     QSERDES_COM_C_READY)) {
+		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
+					     QSERDES_PCS_READY)) {
+		dev_err(dev, "PCS_READY timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
+					     QSERDES_PCS_SGMIIPHY_READY)) {
+		dev_err(dev, "SGMIIPHY_READY timed-out");
+		return -ETIMEDOUT;
+	}
+
+	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
+					     QSERDES_QMP_PLL + match_data->com_cmn_status,
+					     QSERDES_COM_C_PLL_LOCKED)) {
+		dev_err(dev, "PLL Lock Status timed-out");
+		return -ETIMEDOUT;
+	}
+
+	return 0;
+}
+
 static int
 qcom_dwmac_sgmii_phy_select_init(const struct qcom_dwmac_sgmii_phy_match_data *match_data,
 				 int submode, void (**init)(struct regmap *regmap))
@@ -246,20 +295,9 @@ static void qcom_dwmac_sgmii_phy_init_v5_2p5g(struct regmap *regmap)
 	regmap_write(regmap, QSERDES_PCS + QPHY_PCS_PHY_START, 0x01);
 }
 
-static inline int
-qcom_dwmac_sgmii_phy_poll_status(struct regmap *regmap, unsigned int reg,
-				 unsigned int bit)
-{
-	unsigned int val;
-
-	return regmap_read_poll_timeout(regmap, reg, val,
-					val & bit, 1500, 750000);
-}
-
 static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 {
 	struct qcom_dwmac_sgmii_phy_data *data = phy_get_drvdata(phy);
-	struct device *dev = phy->dev.parent;
 	void (*init)(struct regmap *regmap);
 	int ret;
 
@@ -269,35 +307,7 @@ static int qcom_dwmac_sgmii_phy_calibrate(struct phy *phy)
 
 	init(data->regmap);
 
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_QMP_PLL + QSERDES_V5_COM_C_READY_STATUS,
-					     QSERDES_COM_C_READY)) {
-		dev_err(dev, "QSERDES_COM_C_READY_STATUS timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
-					     QSERDES_PCS_READY)) {
-		dev_err(dev, "PCS_READY timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_PCS + QPHY_PCS_PCS_READY_STATUS,
-					     QSERDES_PCS_SGMIIPHY_READY)) {
-		dev_err(dev, "SGMIIPHY_READY timed-out");
-		return -ETIMEDOUT;
-	}
-
-	if (qcom_dwmac_sgmii_phy_poll_status(data->regmap,
-					     QSERDES_QMP_PLL + QSERDES_V5_COM_CMN_STATUS,
-					     QSERDES_COM_C_PLL_LOCKED)) {
-		dev_err(dev, "PLL Lock Status timed-out");
-		return -ETIMEDOUT;
-	}
-
-	return 0;
+	return qcom_dwmac_sgmii_phy_poll_ready(phy);
 }
 
 static int qcom_dwmac_sgmii_phy_power_on(struct phy *phy)
@@ -448,6 +458,8 @@ static const struct qcom_dwmac_sgmii_phy_match_data sa8775p_match_data = {
 	.interface = PHY_INTERFACE_MODE_SGMII,
 	.init_1g = qcom_dwmac_sgmii_phy_init_v5_1g,
 	.init_2p5g = qcom_dwmac_sgmii_phy_init_v5_2p5g,
+	.com_c_ready_status = QSERDES_V5_COM_C_READY_STATUS,
+	.com_cmn_status = QSERDES_V5_COM_CMN_STATUS,
 };
 
 static const struct of_device_id qcom_dwmac_sgmii_phy_of_match[] = {

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
