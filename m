Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4F95606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3raR5EN4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IdN8xDCt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QEeKv4sq
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=3I/aKpGpO7SgCUBPUBmqXveYjodS2bb+VCRcu55hBFw=; b=3raR5EN4KCXuUbvAjP2pGaz9Va
	whJ+Y4kCXcplbgWZjfpgfcHsCe1n/6afOfPKxZQoea98iXhaMwtUpWZ6XtgU6mHPnL0F3M7Go2y+A
	n0JJllxf3Mj+MKJ3lNISNuw35of/rQNUf3QyupOLWJ8aejUlZl7LqdYM2DzTjE5fTAl8YWfQarTVq
	QhPxVgVSTUjc0y3cbt2WqfRtYpWUsQ+CxxcFIMmK1lPRJtAPP3xgvsPWHby8IZ4GNCn718OtByfa3
	qj+4tqe3WOP6lqx+LB80BvqIG33EKwVcqzJI6JVwmwXfoEF4tdg8RsCgv3N1kBJ/PcTZpr0NS/df8
	Yea2Vv/g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqq-0000000BwNZ-2bW4;
	Wed, 16 Dec 2026 00:26:36 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqm-0000000BwLG-2fQZ
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:33 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLHAiA109492
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	dyVGJRIl8EqxLeMxoISCmR3OSDXgvdMWsMUE8w0PbD0=; b=IdN8xDCtsUZuRODl
	Yr6Mh/Xug9z5Yjzg0V47ONFO/k2oGM94/3ATqqaJDsn6c2yHXxKB2R9XyufVFuKx
	Gjso08kGzr9/BpbdD2+F81tzdlu3UZv8jpCqiz0EEsuxLfaTb5Iz/fdhHWuP7NFL
	PpJFskMsX8/vtdcDNj8+AJVsRt3P6gWc0EAmoNtgZuxN7+7w6+aiUD7CrFX88+LM
	iBMYMh4bxCIJubu9yfBTBTEiJ3g2Sv1HwfpkO8WlwpJSp/FQmQ6v058bzUzNJy3Z
	8y5rYLdwMCwh++szeSC7hmpzMKVGuxml8S0KUM7lYJatIsdpaCoWnf5mTnsjgsL5
	uDZCpg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3xy7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:32 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-5602a8d7ca4so23566911cf.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380791; x=1797985591; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dyVGJRIl8EqxLeMxoISCmR3OSDXgvdMWsMUE8w0PbD0=;
        b=QEeKv4sqcxLKujhAQWP5QXkgO+LZYuryL9M2QQsSPNeH2t6xN5XZTnhawSNcavLFHk
         gtv8GO4rWkGr2+6rIZ3qHRH7n2a1zEtm9dh0WBGTRc4BZWtLu/7L/03No27ahl4ir+qs
         /DcKmdL0B9oF4Crnjka44U3bXfiaWtZdVqG5IMegUspkJNV/b395To/uD23ecSvyGyr/
         omuetOi6/14j2GCralHdDpYf7pkxBWE3DUYBn5fKaIHGCs0gvjAFAb7VyLktZXU8s4yp
         En2Xi7yCMmdxk7ndiEWaiEkNGIeUjqbQiFLqa/ytzW/3d7u3i37RC+5BcvdT6RA7T3Ax
         o3HQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380791; x=1797985591;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dyVGJRIl8EqxLeMxoISCmR3OSDXgvdMWsMUE8w0PbD0=;
        b=kzo0vJ3IBhQjlNhCuhSpTKwRddk9H+1uMsbm9+KswgFGRklTDbHknpkQrVf0gYTGSq
         SdS2uLlcLbEqaw+u7m7qsaEzw3qEy+RzXCrSSQ5IX2AFaaPmxROaqAJUU5MNqylo4nlU
         d22z4gVNh4J+4aGC5JfiGjpugYFxOlT5NBGlHywEXpvEzzS2W6LaHssogTH/FQ5xaO2k
         +va91w2lM49STkVRytUdw10psxlPIgwkt7x/+J6OnlrhhuS0Od4kIcIse9g0DGVYW7+Z
         1xHEJb+5I7g3wafPhoFiYPiqX3+zjM0gOPwqDgo7uqwLIF6cw1xXS66aGFc7d7e/vL/Q
         6IRg==
X-Forwarded-Encrypted: i=1; AL+hErHa8GTVlXVIamVWra4Dwh0RRifPi4I1qTpMlP5AxC+lJ2QOHpL6vJ+C0R+7LTr3PtCzB+n/+TDY5nM=@lists.infradead.org
X-Gm-Message-State: AB4q+uEsvH8qyN/tf12VZLJhDztpqgBSbPtHP29SNUSdomJ0hR0bFAJR
	ttAB+s/vP5N/7cTA7SBl67hMD+H9/TGTunvO9kkZOPT6DD8hZfqjRkrO+vh7uAay56KMzvSuUkS
	Ck5bGyIzepOiISd41/cxhk3eiID+KiLH7kmPaonyThkwjiawh8wDrLtA321OLpv0BvNgn
X-Gm-Gg: AZFdTZcvx1WF8kKcMbJFf1Zha9tRGWm3q4LliVpcq1rovkTAzpwqlfkRxEhP/U7bDLo
	tMwSbFSb51nUWssioztSqmF9RIF296E2LKOK7hu8tWwEp7PIooduYkmluQ+ZRl+fJUufHu3maVC
	fyBEoPt13VxQTPVhdtnwXgnoAAsVA71R6Kll0hN/NAa9KeKxq5CyBI4Q5GWYHAYjkjzBHL9ZQQE
	yV04EsI+9X/CkzThWD6t0dTNkBJV03Tf5e0WCLlXY2aMLUQ0QiMQGk95dmLc7rgyoObe2b/T+QC
	XbLDUXnf8ZgcbMDGrTB1VjlCQdIY3OuNTa4Hjwdc3XQ7deWUFJYvaJJzFBPAkVRiUe/4ldvA/bH
	vzXbg5fissR8OEHNsezUZWco7SCauoBdXqwGFzJW8tpuTyK4tQSc6dw4eWuf0TM0ZmnTmIj4GTs
	/yGbGVISL0LzAOswfkLHdmp179cPALNJrPgn7dqCBT8uoaMlnUMSRaVNAFK3ZBKhxFEHw7HQWg
X-Received: by 2002:a05:622a:5d1:b0:55d:3682:d238 with SMTP id d75a77b69052e-5603fe01a1emr7352921cf.16.1797380791048;
        Tue, 15 Dec 2026 16:26:31 -0800 (PST)
X-Received: by 2002:a05:622a:5d1:b0:55d:3682:d238 with SMTP id d75a77b69052e-5603fe01a1emr7352601cf.16.1797380790705;
        Tue, 15 Dec 2026 16:26:30 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:29 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:11 +0200
Subject: [PATCH v3 04/18] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 the MSM8974 reset and supply
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-4-22f424155c58@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1613;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=IjpANmTie0Ukm6uvP6M+wKNryzMBpS2XIqZv514/CY8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdqmm1uiwNtIF2K1TmCTyXAy7KrwnNMaKgFx7
 VojvH+dwBGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapgAKCRCLPIo+Aiko
 1ZDBB/4p2sDHJ4M5xTIlD6b6+CcZxvsyboaGL4PwIQhcPJTKvb24tEIIEX/Kiro0XtpQALpeBJP
 JahrMcTROPV09DAilLLiVwq+G5XuSOPweUfEAeFdyATGO0gQ6gZWWM1ocd755nMUOZ/fyDWRIbB
 J4sQ8gbOSgI5Yt1/Jmp9z3VPJu61ZbPQi8p4vXt/FoU9Q2XjsEk6WbbyPybb8zMhyYJYUztEAys
 V46C0EO7tG7fy+P2l0hlW1tryTD2ZOMu+z5yLHlUoD+djK3gyd/9IrQyPDH9/KwD9+8FZmgioAY
 8CjwH/utNDlN45uD1ZAwyVwRFggwr2FS9pCUqz1gPk52BF5k
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX5N25zegTz8AS
 dxvG+s7n7hXC1lEGyCQUQm0SCBvG877DdWJW/g34b7vXGy3yXl21YZIhBwCbeW8x4quhtge1GwX
 fKX3JedJSvUxHNCDozEL7vnKQ5GB3GQ=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21dab8 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=LEMT2X68svS8ouk4hoEA:9 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22
X-Proofpoint-ORIG-GUID: leyhKGEZO6lXvw1YxJ6fgOJ8vuXYn5-F
X-Proofpoint-GUID: leyhKGEZO6lXvw1YxJ6fgOJ8vuXYn5-F
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX+LzoVV0ADazl
 Fi5HjXoACMPZv0uG+4Cksx4njy/8ZC29agSRQG0rsvxPPlAruOzOU22gUi7wuqu8hB3zpjOHldd
 OBCAYaFvmWCAXOyF02rFFqg6ZUj9uePGcVMya3QQffIHIK7m7NIt0ULZ68zMvI9cAgs3ypC8QAI
 43n48tdwaq0BPDuzjVpfekVafEy1wkybdI/MFcqaUhItLstYnNkcISYqUgsMT08bUTtoIhEzDO6
 8bnvWI+eipp1zUpj5ACNzD7n/dSTXoJM9Yn15XwzAjwH336MOdK1z5MgkKRTjjbcQ4hUc5cwAbZ
 2yOfOM0Be0yK2iw4bcHvNoze2o5AKXNCHez6DjmDZwj92JeA7VN8Mhw5B5TRuJC+ZOV0xHQRwJP
 LyuHGmfmuPo9vKZ5t3IbwEtjs4Rrh4EVpJXobeoC71ZT0TgXtIRJAmv7gJvFx7Lxmj95exCN/ci
 DlSMIygGhKpx8TAuWGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162632_687964_32B3A6AC 
X-CRM114-Status: GOOD (  12.73  )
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

The MSM8974 SS PHY has its own block reset in the GCC
(GCC_USB3_PHY_BCR) and is powered from the 1.8 V analog rail supplied
by the PMIC, but the binding can describe neither of them, leaving the
PHY to rely on the bootloader state of its block and on other users
keeping the rail on.

Add the reset and the supply, required for MSM8974. Neither is used on
IPQ806x, so do not allow them there.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml        | 20 ++++++++++++++++++++
 1 file changed, 20 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
index 67f86521c580..d535f36010ab 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
@@ -36,6 +36,12 @@ properties:
       - const: ref
       - const: xo
 
+  resets:
+    maxItems: 1
+
+  vdda1p8-supply:
+    description: 1.8 V analog supply
+
   qcom,rx-eq:
     $ref: /schemas/types.yaml#/definitions/uint32
     description: Override value for rx_eq.
@@ -61,6 +67,20 @@ required:
   - clocks
   - clock-names
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          const: qcom,msm8974-usb-phy-ss
+    then:
+      required:
+        - resets
+        - vdda1p8-supply
+    else:
+      properties:
+        resets: false
+        vdda1p8-supply: false
+
 additionalProperties: false
 
 examples:

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
