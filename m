Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2282606A333
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=4vF0UOM4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jrGCyn7g;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fzW74q6o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OZJNXNhcCORx5OvHc95QxsglBtJG3VZkgtsiBMritGw=; b=4vF0UOM4vH5SXD3WzlpBEpWuBf
	itDUtI0AWBD23YZsIUB9wousx3TUq07xYs/Cq1vkM3+9NbQcfa5pmmagLmdCDmy3Q5x4ACg8dobLE
	5Vd1D0x1RcRoDt9xOAOPWmx6Ek/iGS7cPLCPEOXu9sJLfJIyVUShZ04WpN7sRa1OEgptl8tza6mpl
	kDkV9nOk0PfY78RjvqY3x0OJg6BSZiLIC80EZNUqDdHHj4AfeF++K/Mpp3lQxovqCpQ/4Ouaf0+Yv
	/o6v9R+Mz+U7sMlYZgRRS8AwgEh5t57SIi93o+zD2ey2DfuBbINBxbcAItE4oyC1QdfEKbNbXXGiv
	Fax0wnDA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8Q-0000000AyFG-1Y9t;
	Wed, 02 Dec 2026 10:00:22 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8M-0000000AyAw-2bJq
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:20 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26qCul1566360
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:00:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=; b=jrGCyn7gva0KmTEu
	TmSe18jsP4GrdvVBwrOV5c8NwvIuHVv0q4UgvARg/i6mNNgsKOcJ7vO2mP1nsYGy
	MEwKkZD0tukQOizD70WOIKC5Dz+mAPhZwhAD9ePOe1+eiidQsp9rZTqwq4UyWCQp
	mbWBcKoaNF8V52EccPGW3qCzNUc2cM7VT6ANodj3sE2YXpt0ex4pDQIPIIbl8cXo
	OE5QEPV1TZScGDQMsqr5Y9KxRyfwYJ4iOz+XJX/B79FEyJjDSPK9wwXAiNHtTXyZ
	HlS7tDsLnGdH98U7ljHvh37ei/2hYc/da2p6mfgGmMZ+ceWAo+gF5/3cPYG2dFJv
	NXnGeg==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com [209.85.219.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4m8awxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:00:17 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id 6a1803df08f44-9210ec7cb34so165886156d6.0
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:00:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205617; x=1796810417; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
        b=fzW74q6o6oKvg9fbe4ls4jsa01vxnlcbMy4RATw+snSzmmhYjEWQChf8YeI4puIJ3L
         yq1AzEsFB1jO59KbMN08KbIznnM/k6RzTDCM2a5AwkpEMW7QeEbptajJbQfyNmj9X3zt
         gbsbINYVgJpGiHw7qIX+48AIKOnsIw6X/fQO0eO0pDyduk9nRwCmtoYk8hBjqMIrA/Yr
         XIZ5fwsU+DSegfkoj/X3IaA7m432qyapqVFWiIW0hw3oKFV759CgOci6xGRQZ3lOvARl
         Zxp5f5bZrxu3qX+7nOXZhxA7OJaOHNqgIbc1MlYUm+LZsrMBo7VzaYjTTeuN0rZl7cam
         kF9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205617; x=1796810417;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FBk6xYZWP02QiScjD8TXFxj2kEmMIWR6pMDHT2tlO58=;
        b=L8DyXUlbxs8yS4ire5CITgRebQpXMWVY/lAjfGr6B2axBepZqGztd0jK/vMm3zXYD+
         SCvyF/3XLylg2r++1EiF9IRAdbupOneq6tDXl9tMf6bTxmmUlSv2rlPXb6q/xZI077Lv
         V1YFSBtkELaiVZE4fwbm94Iv0teiaUSX6ugx/CUsOFgPBN/LO0VQtqozjGGrg9LAGKiB
         Wq6Dk7Aq1zNIRLB01EX1p0KFEP6dpwIdQunHnc6VqALZMmighPMhdELQ4Hh3V4Azq4Z7
         zuXSibF5zW+b1DR2TszN19BVDw40Uv+oKh6b3FKwXhWDwKGWaq7Xdnzzml6fN8jv0kYL
         /XxA==
X-Gm-Message-State: APuU4Z89EgO2V9s/7NXPydX4k6tiFsn5a2zUhcU/LdcHogRsP44G16vn
	xBvNFK+4sfA5p3z94jAw6+aawOUVXZ9SNXy/vGbcwoW553tfZVl3JIZmRgfZHVdZWOTPYkkOtcm
	ThhbNmxdrGKfystzVdOFCc8kzLu2TVd6LC8/i6OfJSX/mZY3RJac3DPst0sEIM9iYuINA
X-Gm-Gg: AZFdTZeLOS6YDSK71B9h1SBhUdnIZ8+caaI89w7tKaMG+BvPzNOxpEvMDZ7yAOHD2lh
	s2sHKRCZohF+lUipZ5EQ/oVRGrNJ20MKq932udsyBgwmR3btI+IRoy1/Jk9TkG/cClZsT05ajWV
	d8RG7DssgUyB84rJBSlxTyjJ24m32WoTnEUg7Q75vogdKejaCbmeuIv+oN6oQjCfP9s8eOX4FvF
	yfEMOpgPYLFoMX4piM7DohHCvdDvhlmWOqWu1gNcdBghvvMQFt9UyQgIvaCClU3k82M0JnYZ5g5
	0Qw1K16P8V2rb7i5S6Wbez2iNOBF13RzPqLe88BiXVxdZAIM6AYRdGkkLr6wlq7wjxn74lRjqUv
	CRh5DMvHNYAh3U3XyPgOcAoQQCtDjMZN88qGgxsHOT7hBACJIiIPpfOXAArVTKulZ4izLSJkGDE
	G6rNQ7GjXtnEVidR3nnY08HSNyfY8FGdU36j5HetuHdQ==
X-Received: by 2002:a05:6214:5243:b0:920:fd83:6976 with SMTP id 6a1803df08f44-92134b3f391mr750027936d6.50.1796205616713;
        Wed, 02 Dec 2026 02:00:16 -0800 (PST)
X-Received: by 2002:a05:6214:5243:b0:920:fd83:6976 with SMTP id 6a1803df08f44-92134b3f391mr750026816d6.50.1796205616132;
        Wed, 02 Dec 2026 02:00:16 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.02.00.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:15 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Date: Wed, 02 Dec 2026 17:59:34 +0800
Subject: [PATCH v8 02/23] dt-bindings: phy: qcom,x1e80100-csi2-phy: Add
 Eliza CSI2 PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-2-a07210023c55@oss.qualcomm.com>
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
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=1652;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=SpyN4bB/niwBFGAqhdOlRIa1Ze6fqvGRKP0ZRLx2ZUo=;
 b=qOK/ouMXIaZXKoCg1pOYdihG2//Xz+FsbJoa1oVM9lE4GbYg3vjUeANaOEG9N89WCaAkqZ8WZ
 Rd+cWcrYBFRBoUIut3h8mrFBAjClessMxMay217Xu8pTqDc/G2exs3E
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1z4zjVqUAUIu
 h9psoFlcFnno+/ThXGoivYge55d7JsQz+9CEyMPHW9DjgJm4kE6SZ9jKwIRW2nXXFXz3+dOzT3J
 Jmvq1+NCmHzscbqnZKWbPZoEOIXv854=
X-Authority-Analysis: v=2.4 cv=P6CvFSAu c=1 sm=1 tr=0 ts=6b0fec31 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=EkbDzaazYXS0S9PKDw0A:9 a=QEXdDO2ut3YA:10
 a=pJ04lnu7RYOZP9TFuWaZ:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: BGqqHI2_o7iGNOLmaBs6HgryaGng9uDY
X-Proofpoint-GUID: BGqqHI2_o7iGNOLmaBs6HgryaGng9uDY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX8pMD6atVIYv/
 +yR/PJMuzNjWmUdypmUj+uu8gjRd8smVju3xqmdPQS6TZBbCByIVKqEvX3StLm7f4eOkBjz4V5p
 Ygpvlg2RbsIaFNAUWSPAzL5uoIDWGXtrx4v6/LggY0XvOhs13xdUv0Z/U837ZXgCyyRcP88ucr+
 GRLpSVDv4q5wqDwmPsLpZmH/ngJjjmqcGkkWgzfphK5WmLjdbV6c64Q3f5+ru1Se+WFUtoViB5h
 7/9i/6DPKFIjVgc6ziHNJKmhOWSCLHbjJbEk2Merv4p9DY1Ht9eQk7JlTf7rRtkgt1v0KRzQCCX
 /t9y/jBkpXtD9RImuSbAQSeGUzJNeHdbcuXpq95qdj85Nl+bUFxIvLnsP307JvOLM7lPo/6UWTA
 IZNQnbKBtbbzXX/Yr67aOV0Tv131RLYJZyQYlEVUR2mjN1Db+Rpqmd45I00aHYm2If//R+JG5R2
 ISM1lLJd0DRPsYuYAlg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020018_846832_FC42E0FB 
X-CRM114-Status: GOOD (  11.85  )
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

Add "qcom,eliza-csi2-phy" falling back to "qcom,x1e80100-csi2-phy", as
Eliza integrates the same CSI2 PHY IP.

Eliza has no MMCX and MXC rails: CX feeds the existing "mmcx" input and
MX the "mx" input, so only the power-domain descriptions need updating.

Reviewed-by: Bryan O'Donoghue <bryan.odonoghue@linaro.org>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
index d410b8fb9a13ca26ddb99ffd22ffe08e0288140b..42718bdc58baf9558a327d2cd72aa16adec56e5a 100644
--- a/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,x1e80100-csi2-phy.yaml
@@ -26,6 +26,7 @@ properties:
           - const: qcom,kaanapali-csi2-phy
       - items:
           - enum:
+              - qcom,eliza-csi2-phy
               - qcom,glymur-csi2-phy
               - qcom,sm8450-csi2-phy
           - const: qcom,x1e80100-csi2-phy
@@ -53,8 +54,8 @@ properties:
   power-domains:
     items:
       - description: Titan Top GDSC - Titan ISP Block, Global Distributed Switch Controller.
-      - description: MMCX voltage rail
-      - description: MXC or MXA voltage rail
+      - description: MMCX or CX voltage rail
+      - description: MXC, MXA or MX voltage rail
 
   power-domain-names:
     items:

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
