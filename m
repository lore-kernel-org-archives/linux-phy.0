Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37752606A334
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:09:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=xf8sUN+k;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=KibxsVhk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UbOB8ORQ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=X7uU+eftlJz3dc1TnA2XN8LBHr6JdmS1TpPlJz8HBaM=; b=xf8sUN+k5tBd9MYr+191jkRF7V
	kVxYEJL37WiFrEwS2T9L0wj8Av90FCh6T1bsnXX9Afw8fGHV13rhKPtD/eaV1ywqtGFzu1BMXkbrP
	PTJ0qJFrTvkLr+oWNQPRE8NckhnLPdOz6q/4NTtr7XpVf4XetCq4+n7XD9RjCArWROfvLYctBdtrX
	8sgVSH2Be4dJX96Porb+ZlWGpzjv7AzVeVjWljkzdYe1T6LRBgaUqogmF5W2MT0eNh231j9iPJrYd
	faIAn/81CpqIgWU9TPh+wgXemLi0FyP47nUpzOoyi12Uch8C0lu3sjZ/5mLDxrTm/N9lwQqRMeXIj
	7F3Oy0lQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAE-00000001Hoa-42F5;
	Fri, 18 Dec 2026 06:09:58 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRAA-00000001HnG-3yKq
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:09:56 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bGwE392043
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	jkodmIYKrZKI4Wh2h373A02G8XtQ0Q8OqztuUinuLfk=; b=KibxsVhklhE4HPwB
	FdETNXNvQdhQvYSF9xMhWJ7i9p9rvEsOiqfpfByMxATL8fLV18v8sFGyS4bG0lkt
	0eXyCCPG9/AGNQcbRV1ozzfmzCo9NuilcPVyCDTgsIPnK+d82zrt3OmQr9XnsIYl
	sWI4QxQdO817+zT6KNC5j25Bq3l0kAPKF8N7cu1Gp7TZZ7rmHgwizl+LJ4KhsAI+
	sbW94jcKgpsanSpKtBQs0/gsB2ks53senWegcZJyF0gqmDI2uhSZP/Q5bVe31SFE
	OhEd7uwkz01kqVpWvAInMbsxk24VwLtxZm5rNDcX84lNLvSqtDgjPUQF1tG+6+Y1
	48eBog==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5ht4us-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:54 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-93f3969a2a7so281776285a.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574193; x=1798178993; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jkodmIYKrZKI4Wh2h373A02G8XtQ0Q8OqztuUinuLfk=;
        b=UbOB8ORQwUjgYR8kQS0hRIat3gwx0kEQbfiaFIRRdLPxmKD2WqJIVZBKMNc0VqafV+
         BPQjWtJlV0d4onGnAoghYfafm99hUG9McpUlKy/RklgFahlzHYgNuUfEu4LUGDApwkdr
         V379yMsCBZXXpR/sBckwgqfpvK3BEBq/Rc19OSMQks6Qr6b7W5Vf+WYIegy1FLYrIXhw
         K9KGLaLXnl9ORCbLQszLOP1hVwzZ8qoOKpGQNtbRrwChoZBfHgC3H/7zjF7e0ki4ZwUL
         kcdU2OnrqyLCrEq4JDFrLL7bj4X6fSGOIEj7gGoDQiapqlYv2RjRePs/00yYmXw37n3n
         wsRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574193; x=1798178993;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jkodmIYKrZKI4Wh2h373A02G8XtQ0Q8OqztuUinuLfk=;
        b=IhyGgqdfz/iepdw4PHs4Tnb8/g/JrUDW7TPlvaCirrBckg8t/nASVH3C+xxDDpIOre
         h4M4lKs1kWWmWb6kKio+QoDCBdl1gV6Dhc6CNu6vdFCv8GSRaaDwzQyYBAGieCtCJTL1
         cLqrukdEQiJUKgHBayWEj6+f+kfHFCwXkLuzgt1bGIm4U8SZtOT5zJoGE9uBDiL9BRhn
         JIPG6lW46faB2VXqQdf8+n0Fhw9ZcDc17td37h4Hu26qgVu+Zl1A30D2Fhx5G8eYI3r9
         SGPqnKrO5ZQd5jUijXxYgD5RFssOScGBh2IIWO7IRgkiOWcS836zWEj2mCB0TBzozweB
         LxlQ==
X-Forwarded-Encrypted: i=1; AL+hErHz1aBR6cerxP+R611NCqs0Vdvq0uNmQVGyWsrHm1bjVAf8QV70UscxwbuRd5VxB22XAWNtCFUxn70=@lists.infradead.org
X-Gm-Message-State: AB4q+uFoLbYvAYLfvO/wrklEWqzcrbg8w2D18eIy0OzorVJ6ICRSk1yA
	alYi56fmGZk3rhDdBwA7k+ftYGUbH9dauqk1Ptp+rsRVUaznYR5XqtzZM8QnIV6RSwoPMtgVLlQ
	ELr0FaO1CzBJAReOqusK+LV7AnPLJaYyOaWKspuDJF3hy9ANX/EIhmxXNJXNQMJqg+W2W
X-Gm-Gg: AZFdTZfa8XgEK4VpLRDkrYYMTMozyB4/ECdqqnBJyOPskAZ0/7YTJD87c5QBZ2Ehvlu
	oiKJtNfNMh5j2+fsduI5cr/r0z9b4uoap8vUgL91mSceNEIz9FKw4sMVOhw8ZffwN5V32xycRvd
	8M3LdcRjRnyfem9w1x6jgy9+Kt7MoyIjVA30F+3OtpAbCO+t+rfRmski8o90F0opu/f88/AoIyr
	oZNgKWtoMbtigQ1ea3LiMHYixJSipr1CmX5nt/3JpALar8Q2A8TBkh2wdOchV4QWbvXpU9g+XCT
	2fBGmxuhc9Es4ykxE0B0a8IQ05D+Rgx+i9gg0Z63WfHSvQ4E/STEuERsZFxPIZA8fm4wdF9v8gs
	HNkSOXKXsy5bClMCI3Iw0FabOc3cXerv+ZT/o2+0vrxt7Ngo6mId8fBlTr/Obm7unCGqxXtNOIV
	ODF9eq65zVkVbg64LmrQtdw9F2uSFcX9RX/D0hOZKCAZzfS/LKbzWFChMYmUwlr92WXUlPLzoB
X-Received: by 2002:a05:620a:1a07:b0:93e:c12c:43ff with SMTP id af79cd13be357-94f13b3409bmr835100185a.76.1797574193422;
        Thu, 17 Dec 2026 22:09:53 -0800 (PST)
X-Received: by 2002:a05:620a:1a07:b0:93e:c12c:43ff with SMTP id af79cd13be357-94f13b3409bmr835096985a.76.1797574192847;
        Thu, 17 Dec 2026 22:09:52 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:51 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 08:09:26 +0200
Subject: [PATCH v4 05/17] phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1
 field masks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-msm8974-usb3-v4-5-c57330e55b5e@oss.qualcomm.com>
References: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
In-Reply-To: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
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
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3809;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=b+lBFMdY6XoHFyFJ9e51+C/3zxfi9+l2mJj6scBmkIs=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4deV25bXW+Vxxg114ZiOy0Fs2hXboCGrY7D
 or8TOuP/7mJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOHQAKCRCLPIo+Aiko
 1TsaB/4rLeukssxG/ofzsw6oZITkLufcWxn5lXP+e7vY7NErrsRNg7u1ZsNoqLdrFJJFtxpXLjS
 MpDjpIusSABcEd7YDwnxVMKRJ4HyFzAFpBtkSKeMaQV6RJHGO/y1CTXNeF/e59T4K/DCI1igYC9
 v2SvWKkqrha15pm1l/j84VgetjRxqTuA+bvm1IkXrHH2U15yF9fXLV1/3d3sXm44gZfnWnBfWXY
 LPZ4KZJmQLjIMHU7/JjUOeq7Ai4eDTvpyZYEn0megTGBsATbKiRybfWVaSfiFrw2J2nv7bL3j9a
 y8pDtPNOAAXx94O8eP7ASIcHToyyMHM+UIe71GGfMRGG/Vx5
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24ce32 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=mTUWZjoPrKRc7TSpsEkA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-ORIG-GUID: hMcBR9_S83wGHXMS6kXXm51LVFsYQsf9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX6mk03q2Ftd2a
 I97AAbjTXBP3lJ17U5qSuPc1PNhWGQM0cusMvTRlyObQ381c4XRo/kev692V+7y/jAnMMkQKajR
 o6laMZcy22wvKv3NlxnSWGcL9TuAdYs7dcvrQod9PSER1w4l4p44IOphGDmQZSGdmvrsZzd5tY1
 N1/X/J96E4YhiwCUxCwVGHlUcHiR2Dk8d8ktapLB5sz1eu9TBokO2vgz2rVbOM13qn5BKLDaSvQ
 sSKsLitnR2vBpGudODIcxDsdmZorYJ5kvCQQGX1JpJTzKFAqKUdOEV7JlP5vDAtqDmKVVjN9EIO
 ehbcs0t6L/6WQb8fIxxYagAt1C5wPF47NdQ3haU+dVxlDi8nVdjOQp1/BqcJHFUBKFLm8wuzvJx
 54iEOaiW/SvG3sWyECyFj1sitv+yyZ9OIKPso+2XPxtgbdEfdh5w0VZmnJNSZyfcFp08S1cJk/F
 74aayh+NYJFkBTFg4DQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfXzm0lGur6D7il
 bLPinGTE2pUHSzo7YY0ksGDhLv/+d82NLhPu/BFY5sbo6fLzUxpV+ZZOmKT1caKXDMySbDQ0kZG
 a2EWN2NpwNS1T3fHSYtq3U2hpYp/O54=
X-Proofpoint-GUID: hMcBR9_S83wGHXMS6kXXm51LVFsYQsf9
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1015 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220954_995810_11D81D63 
X-CRM114-Status: GOOD (  13.05  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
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
