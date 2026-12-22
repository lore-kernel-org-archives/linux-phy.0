Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64AD606A333
	for <linux-phy@archiver.kernel.org>; Tue, 22 Dec 2026 08:51:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QjvXOu7w;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j5R6yqe1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=KNQec8Tx
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=ZUR01AjBc+7w3jbLakR0XXirCAxQFHvhvromm3+m9xo=; b=QjvXOu7wy5HNart7/aHZquLdhY
	6v46n7NPHsM84kSjPn1X90zYVvaldqTD3rigJ4vyg9WrTP3BYs2wa57uTEASNSVJ0MSo0WsNMPnMx
	xeSOUNBpvHwCfIzfrswF04c8GULyOP6vKTMywRGnv8J+ZIKEIR+NuzofFWqlnon1MYndWNvo8g6F8
	5wZppIGFrj9qZSTvhSuzGw79shu+9tjEEeASubFxNkBKXB2Za5qi5DJJxlZLGtbFkJTWz24JZGYOO
	IpAjRX7zg8RecSFcNLprs2opKH027RDSqXWUdQsZZu/5pjudtmHY+NZYZoy1YS2V9gAc2enE0fRPg
	iqP59RMw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvas-0000000A9Qy-21ln;
	Tue, 22 Dec 2026 08:51:38 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xfvaq-0000000A9QI-1N7N
	for linux-phy@lists.infradead.org;
	Tue, 22 Dec 2026 08:51:37 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM5V4ti106585
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 08:51:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	o56aHiupDlaQMCWJC0rWqRf1WjlrZaVGcCjZ7G4rc90=; b=j5R6yqe1CaspUmWT
	KTW1wt8iNHUFkSM/7KEBj/5ZbFuaan5FutY9TD98sqosPRSUTATqILPCnmRgvApn
	MXruLYbxKJqFn95X2ONks+R3VUsiEQm4J3Q3DQccK+8rrCel0n7M3RoOPesf8uGB
	z3/M95SoIk+ZFFC0C1IbOSOId35LAyOVIVYSTM53x3URTj+O9/80cjrRjSj5isbZ
	DC4clU7sntQuhoX4wUOTs7Tc7rwEFmW9W5iXNhQBjxCuiuOeZ4+6PPXRxubItKfd
	eByzX0Uj/CG87Ca1THomUQ+MGxY8xIewkGo6ng5No/Pq3JKl14ZlMZmbiDwyqlFm
	XyDOrQ==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqj5t8w7h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 08:51:35 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8b5e3b5daffso858578b3a.2
        for <linux-phy@lists.infradead.org>; Tue, 22 Dec 2026 00:51:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797929494; x=1798534294; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o56aHiupDlaQMCWJC0rWqRf1WjlrZaVGcCjZ7G4rc90=;
        b=KNQec8Tx6BrTmV5/4qLs1Og75ujlJcbJoqA5Zr7W3aVCsq3OpOOTI5mzVgf9zHaUqk
         atpfIPQtikXCpe5h3ONGZon10xnqRkh1zChB76rV5HScJaUZ1PymuRwN8XPl17l2Hlg1
         UTizBcMrG4I5CYL0zlDK357v0fh3hoRWt/tZlqUbsCldYzNghdjqZfddaK33u6R5NpLm
         HWcKWJDqsvjbkMhqrq+z3qOxLlo8cmzYMamJkl/uHXKQ9du2zgmGq+r0JpCiAjnj6nC5
         KtT2Cak+Oek9Od43rBLF9zvf1HvxMpTZ/TnTi95JZQXCcC4cU/Kc/8vTmOTVzD/i6ouh
         MtUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797929494; x=1798534294;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=o56aHiupDlaQMCWJC0rWqRf1WjlrZaVGcCjZ7G4rc90=;
        b=0+SSR894B2NwBdNrTeRmcZ1PQL9xm9n5ql2bjeQKjgtNS2TwgE9ixQI4ST3/oQED8h
         rnWTLdDuap+KtsEqYiXUF56SlGr52hYViqEPhSjl8odoQRK4q2rphynawKbBRQ2t3Y8y
         LVjVLXJhNmMWhgxBM0qbxhRSH+FMMA3NgaRSmBtygQuQbY+amjpJ6iCRCqgcctAVhiE9
         t5ccnkVNhRPiyt442e1myFjnNMe3XnWnVAPk+Y/aexn+fmOy2KyfoszqrLAJo6dWKZWu
         2x+gz7rhD/dfXVLTIZsvM7ypy9kotUzzVSk26Y7hEMgi7JejCaWj/pRMh9aIwoUxMoIE
         vR0A==
X-Forwarded-Encrypted: i=1; AL+hErGus6WGqXBg3z1apIQ/Y7QRHRIwWAZDR9nvICtO+FlsQDyj5J/MnYBfBZpV/70BJiTnQiCSIZT6qVw=@lists.infradead.org
X-Gm-Message-State: AB4q+uErznLZQ3EeO08COwHxyZcuJ9Rwb8MCzE4EsSREqK7haqYA9nqi
	6GZcx8lcfv8WZWBGCtoOS4G3YmpJ9D296Px2vp1H3qBDDhUuA/qJAsn4iGIoTn5QzStvagF+E1c
	U+1rdDQEu3uhxbuK29Xp17yJGYyxBi+3A77MTIXDAOU8ZO9Y5g4fP1c/xRGPwskVbUmzj
X-Gm-Gg: AZFdTZfMW/Ozw8WE7afvx5xo0zmBbLF/wfl2YHMU/bn+pgNeDuwWMUa3gpce/1ecXSM
	4wy5XzmoAuIj9OOC/B2pu4wlQvY4untpmj4/9CLzGv/iaHuEdAJSymcmT2DVkBagzxYmZ+yT1m2
	LsPmHDPcX9JkTeHGTfpDgk3ydINeGby3AhU2+nGKJXfIeKz3hA+MNZ2lsK6+o7rdtkWTHRPMSic
	pg6IIt3L5q5/7mP4jI/N4nfvYm2iysyXtnKMrsgr0vqZt9tMSh2rtxjuDefgav/KSXglnA6HWcG
	U8DBaAn+zulU8LnumTp3X/ddlCbHvFAAnCLwke1QxDyqQj1lj7aRFR5az/+LiOhTfiZaXz4nIKb
	ltEzzjBhTiEATQftynm0eVx6KkD+EY21VRtGylEOP3UofJoQdRuyOt42WTljTY+OJawXhGLV/qw
	hXSJrX0I3rquEzuQCyRxUIx5RK
X-Received: by 2002:a05:6a00:f97:b0:8f2:458c:4995 with SMTP id d2e1a72fcca58-8f274e39607mr1373396b3a.52.1797929494401;
        Tue, 22 Dec 2026 00:51:34 -0800 (PST)
X-Received: by 2002:a05:6a00:f97:b0:8f2:458c:4995 with SMTP id d2e1a72fcca58-8f274e39607mr1373384b3a.52.1797929493991;
        Tue, 22 Dec 2026 00:51:33 -0800 (PST)
Received: from hu-hsreedha-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24626cba8sm7938876b3a.35.2026.12.22.00.51.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 00:51:33 -0800 (PST)
From: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 14:21:18 +0530
Subject: [PATCH 2/3] phy: qcom: qmp-pcie-multiphy: Add vdda-qref supply on
 Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261222-nord-pcie-vdda-qref-v1-2-3c60d7d560c5@oss.qualcomm.com>
References: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
In-Reply-To: <20261222-nord-pcie-vdda-qref-v1-0-3c60d7d560c5@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797929479; l=2009;
 i=hariharan.sreedhar@oss.qualcomm.com; s=20261127; h=from:subject:message-id;
 bh=E/syu4Vv5X4xkqpB8di4O4GhQTaWKJurqoOmiFP+928=;
 b=mquSfkM54ALIB1xhCAsXtt6nAOS+k+MGyFoIiGiIDEa3/tBVAQjP09WGWTlmMtHl1bF/D1pqD
 MtW/OwuCRi3Bxa6ofgvPBxOgC2W7JxiaxK2XfiajV1HYn+8iKHxGIlW
X-Developer-Key: i=hariharan.sreedhar@oss.qualcomm.com; a=ed25519;
 pk=IQIpQ+cgN/94LwyXI6ZP0PWPyUZmrnRMQYkbY4j7yhs=
X-Authority-Analysis: v=2.4 cv=XewcX455 c=1 sm=1 tr=0 ts=6b2a3a17 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=sbxl5yTq4FlzGBm-19QA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-GUID: BEAJobNGYtstoUeSuJnKMz5WSYj4DIFn
X-Proofpoint-ORIG-GUID: BEAJobNGYtstoUeSuJnKMz5WSYj4DIFn
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfXwMFFRCy1CibT
 EljNEITY3omCJ+qaihIjWXvdbIz/DOaeM7QT2Y/7mzyVC2MdEbSmopAhL1UnWe5UW0wBtPCasD8
 50qmRUYUZaCr+oo8xnoNuyyGH1Cs0RU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAxOCBTYWx0ZWRfX9OXLDzUO9tM/
 S8SEdZy0egw009482NXyVdEF2bNbX1HiAS4JzqrfCJPyQfvLprc6J4ZDYbZawL9WrwziEXN9VGj
 pdtKpoAoc8t+VqgrGem4bVimjav0XBNw5DmaJjrBmpx9y2pDArpaZPxBpwUmczZ1K0lfJQI0vex
 dvPTOnAUGNmm4+ETc3FqLj95H+G8i2GTUyCVhngWlUOlJ2kYEvKIROfU0XQuX2qAxIm8OCbQ/7k
 d4wYila5otKR6ZZBNk3bitHY+zHpsdAnd+FdHd3CuHBIhZYTHRkZ9v5/Zts3PI75sTdefgNMYjT
 CIruooVXvwWvZAkGWbx9O8/kuDoEp0vUaBWptiVwzVuHQ9kqnbRWYK6wX5Wrjtj7ghgv89UIqSw
 vfGM8n1rbKJn9yxWDM4yQtFItNmPtA8/b2H2JvytaZMfKRaGLHrvM44TJHkBGfPBhSfWQVrnyxM
 3mt6vc5Osb5aKcHi/9g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 phishscore=0 clxscore=1015 malwarescore=0
 adultscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220018
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261222_005136_491348_6017513F 
X-CRM114-Status: GOOD (  11.98  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The reference clock of every Nord PCIe port is routed through the shared
QREF (refgen) block. This block must be powered for the refclk to reach
a port, even if only one port, such as PCIe0, is in use.

Add vdda-qref to the regulator list of every Nord port configuration so
that the supply is voted for whichever port is brought up and the refclk
is generated for all of them.

Signed-off-by: Hariharan Sreedhar <hariharan.sreedhar@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
index ccdb7748a9e1..0bbc02459074 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c
@@ -277,32 +277,39 @@ static const struct qmp_pcie_match_data glymur_qmp_gen5x8_match_data = {
 
 static const char * const nord_pciephy_port_a_vreg_l[] = {
 	"vdda-phy-a", "vdda-pll-a",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_b_vreg_l[] = {
 	"vdda-phy-b", "vdda-pll-b",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_c_vreg_l[] = {
 	"vdda-phy-c", "vdda-pll-c",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_d_vreg_l[] = {
 	"vdda-phy-d", "vdda-pll-d",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_cd_vreg_l[] = {
 	"vdda-phy-c", "vdda-pll-c", "vdda-phy-d", "vdda-pll-d",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_bcd_vreg_l[] = {
 	"vdda-phy-b", "vdda-pll-b", "vdda-phy-c", "vdda-pll-c",
 	"vdda-phy-d", "vdda-pll-d",
+	"vdda-qref",
 };
 
 static const char * const nord_pciephy_port_abcd_vreg_l[] = {
 	"vdda-phy-a", "vdda-pll-a", "vdda-phy-b", "vdda-pll-b",
 	"vdda-phy-c", "vdda-pll-c", "vdda-phy-d", "vdda-pll-d",
+	"vdda-qref",
 };
 
 static const struct qmp_pcie_offsets nord_pcie_offsets_v6_40 = {

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
