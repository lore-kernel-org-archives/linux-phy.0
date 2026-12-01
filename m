Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C2C0606A31A
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 21:02:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dxhNSdVk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=sgu1PGIl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hNrzeW90;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=NYMth/A+
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jULQDIsglCfY0leUVDJJ7uxOVMQghVvkaNXiqc/FEao=; b=dxhNSdVkiDMXtTFUJOMoj5iDg9
	qJHxFlWuv7ARNT38NbiiEFd3SyLURT/jRV7fDDvlFQsM6i52OoeYQ2rjr1GZo3JulvYKnRTvgfeXe
	AB+ep9F1fk0jfv93M36JG82x9bQ2AHAftCwYwptS5oYk8PhxnekYulXIgKG32kximZ1XjlVCIWEq5
	CUBPv/YjXF9SjMMLMjqDoO2ba/S1UMYlYBEZ3GEUY3AJhc38oyBTcQBpre54oYAQAL6BmuFewsYLu
	4tunJ6bw3NUI8BGFlU42AETJJupi752HkCgOPJp/LepjbYUVK8dmmGxCKaXIotuNBgbX0B6C3UVl3
	QDRVIKtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUzm-00000009S84-09MN;
	Tue, 01 Dec 2026 21:02:38 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUzk-00000009S7C-1VYW
	for linux-phy@bombadil.infradead.org;
	Tue, 01 Dec 2026 21:02:37 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=O8LeQbRVDG5zEi3yoTC4xB6kgHSNqLRsNMyLkIyw5aA=; b=sgu1PGIlSXD17lJB3g82rEo7xI
	5nEo5ZKDivp6Nnp5dvtnAYY1Wsm5gC06e1NcEl1dtVczT5Oo47nfybwvdpmk6PaF124/kcgrekGZV
	xCmOH6P9HlPsu2J28lP544JPLP2afXzr747vYFhkc/C33xa8ZWN8nFPc3Fe6fxdW7oniLrkXw2RKo
	h9d3QDwYw1aCKd762ehK+R/ooIQfceM7HwTiGqt+T8IZG+IwzAxyQ0zvVrrCSGj7ksgSNlauwDTl0
	qo2X0Ex5kgogzeJYUhVFfjn5kuOOCMcrC0NZY6KUcSd3Z6ledth1x4WwkCDRefItGNkion70ER18h
	1xj9nZSA==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUzh-0000000FzBh-1f4I
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 21:02:35 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Jbwx03372413
	for <linux-phy@lists.infradead.org>; Tue, 1 Dec 2026 21:02:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=O8LeQbRVDG5
	zEi3yoTC4xB6kgHSNqLRsNMyLkIyw5aA=; b=hNrzeW901uAhf7jkHhaIVtH2gdo
	J23i3y5OJeKQ/URJUiR1RjkRXlw03/aG5J3EmFwAnwm/Rj0cQbl8UJPevSOGDbBJ
	tordKAFqS1LiMtuFOvmQ+xMruMbZOMu6oe3DvCJvrfRbAPbsLgp94DG8P2tZjojK
	CXFb8HMJmYWeiOkEiI6k4SkacEBhzQpUKZA/G+k4tbDa5xYmJeNvvDA2C89YRvFP
	Br+cnYc0x5GeECf489fIYUtisCIvWEpNDHgr7/8AIYTLNr1iwsQnh4DaooqxGT3H
	zpKehaJw2BSqFO826tfNMMFsYSOI9mJYyYMne1Qyne6XFVWV9b+9xZU8lyg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com [74.125.82.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm08pp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 21:02:16 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id 5a478bee46e88-38355b03cb8so11323209eec.0
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 13:02:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796158935; x=1796763735; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O8LeQbRVDG5zEi3yoTC4xB6kgHSNqLRsNMyLkIyw5aA=;
        b=NYMth/A+6r04BiiMisRKon8ct2xj5vd+LGUjPM6kcFKPqp6Wig2UNsrgqcTw9FmOhz
         TkJH4jDBO1ugKWcYOotZPGi7ilajjSTG0xVFSTvRL32+tz0bxHy3xm7Qm0vnlzsuWhU5
         RHlQs5EN6hq9GujZRy5WhF7m6JfmNLK1cFN5KP3fOY+ZfNWgfmWDDn91YQyEryBpaSgI
         9+vGyk3QqFRXxRqIDmQkyn6RmxpLOQd7BSFTxd0hcRQRnM4e3HWadvNdPhD/T9Qus2VE
         fapGYdj4rgNbSboU0OnvfMoU/iVdqaTGeOu6P86lwdBTjF9HihExkn42lOKRn1iX5UQE
         zGvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158936; x=1796763736;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O8LeQbRVDG5zEi3yoTC4xB6kgHSNqLRsNMyLkIyw5aA=;
        b=mCJGbqdMsTKMs9HXL6SFOYQUMOQNqhT84NIjkotUI3qaqD7NZ/RfPh1wuEhlft/vBS
         zKiYOyTP8xz3oqWuXHWf0JERoAZs1L4eJs+M3TZiWhvSJIUJVNsrLlVl/mwczpCB+Ovr
         ei7U/qqDot1PoJonvBb/UuJxVMCpo8oh6kV536nUg/b4283jJBB6KX+F+3LZvASDeCc3
         2OSXO8c26XZGe3Rq0F2JAtGw6I8WdtSoaveXKYcTDrJKTPout/JsJrhh9A0ww1cUF/HC
         JTBXPHfrMF0pk1jOSiF9jyvXHNpltWN5lubMWolXC/1yWcMpIt4r6eG653lbqwxfu1OF
         FEMg==
X-Forwarded-Encrypted: i=1; AL+hErHMPr98dJcx8oLrQglFpQIHqBV9rI5IJrwwlBnSx2son+cR/eUDBFpQUJmq6flKEBDydSeN5qp7M04=@lists.infradead.org
X-Gm-Message-State: APuU4Z9GfiOcZeClex9cAl619we8PsIfbE166jFdU/hek5cBCjY1gZJJ
	xvSvEod4KRPa0h695aPcdYtvNI8lmlNP2bdzU7qTD+bKCGv1t7zRB5fi5yh43mycVWYjfhoOQ4Z
	Ztyiv40qr5FhCOoj7AIqzYTGMShtfhsc4qIoIQk3L8NG3R8/wxklnpgi9A6nB0CqpXsmn
X-Gm-Gg: AZFdTZcpiM1qgm4+aBMXY519ZmaFB32h8v+KZ9zFmHf7N4mEY9mhbVhvLHthx1vcqez
	K3l8Vh4bk0ezv9zbq/8QaQPKpfdlb5oN2WSxjgsjV6VUxM2Y3v0lGfqCCzY8IemkQCj3BWFoVqT
	Ik/KkErqjX/xjSpumoKfVS9rsdVdToT5fhe7oH76pdHtti1n/lH9/Ej5lm/Bl7oQsWcFNdHeYLA
	5y0z9D5OysiLAzlBIPqbVJ9B4UMx6LmnO/vUDQRNZFP9GC3hS7lLLQGRy517qKcub0UtLWNYKK+
	gTHHY42upmg8e2Z3uvcBSQS/1jED1c/lRDerGWUaEalOvrSS4QHij2jV4q7HF+4yxfJwcgwZhrC
	QJL9OU3AcnDiszkH54Z4cpQiI7/zRqtn1VUUpH3H3MfDyh729Tag5FXpsOjQAYel0xbA77u3R4/
	3cHOpL5KFruFX71lXF2ZDSOKZUAgp/
X-Received: by 2002:a05:7300:51f6:b0:384:7b4c:8564 with SMTP id 5a478bee46e88-3857131a749mr41736332eec.41.1796158935340;
        Tue, 01 Dec 2026 13:02:15 -0800 (PST)
X-Received: by 2002:a05:7300:51f6:b0:384:7b4c:8564 with SMTP id 5a478bee46e88-3857131a749mr41736288eec.41.1796158934651;
        Tue, 01 Dec 2026 13:02:14 -0800 (PST)
Received: from hu-aarunnan-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm140911461eec.11.2026.12.01.13.02.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:02:14 -0800 (PST)
From: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v4 4/5] phy: qcom-mipi-csi2: Add sa8775p D-PHY support
Date: Tue,  1 Dec 2026 13:02:06 -0800
Message-Id: <20261201210207.1049452-5-anusha.nandi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfX7TJi1CB4uKuD
 dFUqe/Djq29x8x49m642OFBhePpun7CpampJf9l9sJHK2t/WQSG6yaBWUrV+LvZ3osA1Ik0h2G4
 D/9lbydo3TKTS35HJgP2QGnPg0u9Uf0=
X-Proofpoint-ORIG-GUID: vfcCeIYKjn7gMyQXl0iAq4Ms7z7C2Swy
X-Proofpoint-GUID: vfcCeIYKjn7gMyQXl0iAq4Ms7z7C2Swy
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfX8OKCygTq9woZ
 W2xcixmGyhY/sK9fb02FO6Ws1BQ5iyr0pv6qFOGGKfdBpf56IbXwE+n7eKhgimkm0RSrEj01iZP
 E2mBn6hGX4uVtamvtzRnGcl9MPF1+Zi/TD+jWxnTiAE8fPxVa+rur1RTchl8++h6oCYiaB5QQp9
 QbL6B+o/UK6W7KERdcmSd+YGyG3jkiLnbuUBOmPeRuyjzT0AJ0yD9+wWlEY4tdA4z4jW+6nF+ZE
 LCeEnoKH2LyTrSj4v7pfFW/q/cNl4YWKUbdO+utbPe/NIcoqpcACkTKImLxiTQKDhOTHst4EObw
 MoRr16Iy8o9v7WO9Trie9fpk+OV6JJuz98f3PxWgoaAqgHQhCUFQaIdwqLaz9UzekUoy2I1FeuF
 Dh+ZcDHYlWFXZ9QDZu4ieL8s74g3l4iJ8vUqwLxrWqodEixjhGN7eZCneWZcdioPlCWlkwAPmhm
 4qj9yYjBy6hs04zASmQ==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0f35d8 cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=Pv-C8JnAQS_FgVymWDcA:9 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010083
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210233_651735_C4E8B4E3 
X-CRM114-Status: GOOD (  14.61  )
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

Add the SA8775P CSIPHY to the generic MIPI CSI2 PHY driver, 
bound to a new "qcom,sa8775p-csi2-phy" compatible
and reusing the existing D-PHY 2-phase hw ops
(phy_qcom_mipi_csi2_ops_3ph_1_0).

SA8775P reuses the same "timer"/"core" clock names as x1e80100 (both
are hardcoded literals in the driver, not per-SoC configurable - no
SoC this driver supports uses different names). Like x1e80100, its
CSIPHY core clock is OPP-scaled against the sensor's link frequency
via the shared csiphy_opp_table in lemans.dtsi, matching the legacy
in-tree CSIPHY driver's own sa8775p_resources OPP wiring.

SA8775P's CSIPHY has a single power-domain, the Titan Top GDSC,
matching the legacy in-tree CAMSS driver's sa8775p_resources.pd_name
= "top" and the existing lemans.dtsi camss node. Like x1e80100's own
"top" domain, it is not OPP-scaled, only kept enabled.

QCS8300 shares this same CSIPHY D-PHY hardware and does not need its
own of_device_id entry: the qcom,csi2-phy.yaml binding declares
"qcom,sa8775p-csi2-phy" as QCS8300's fallback compatible, so QCS8300
CSIPHY nodes bind through the "qcom,sa8775p-csi2-phy" match entry
added here.

Co-developed-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
Signed-off-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
Signed-off-by: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
---
 .../phy/qualcomm/phy-qcom-mipi-csi2-core.c    |   1 +
 .../qualcomm/phy-qcom-mipi-csi2-dphy-regs.h   | 107 ++++++++++++++++++
 2 files changed, 108 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
index 8a89ece01261..54e68f61e25a 100644
--- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
+++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
@@ -664,6 +664,7 @@ static int phy_qcom_mipi_csi2_probe(struct platform_device *pdev)
 }
 
 static const struct of_device_id phy_qcom_mipi_csi2_of_match_table[] = {
+	{ .compatible	= "qcom,sa8775p-csi2-phy", .data = &mipi_csi2_dphy_sa8775p },
 	{ .compatible	= "qcom,x1e80100-csi2-phy", .data = &mipi_csi2_dphy_4nm_x1e },
 	{ }
 };
diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h
index 2f07cd487b8d..d4a52d014da4 100644
--- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h
+++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h
@@ -158,4 +158,111 @@ static const struct mipi_csi2phy_soc_cfg mipi_csi2_dphy_4nm_x1e = {
 	.num_genpds = ARRAY_SIZE(x1e_genpds),
 };
 
+/* 5nm 2PH v1.3.0 2p5Gbps 4 lane DPHY mode */
+static const struct mipi_csi2phy_lane_regs lane_regs_sa8775p[] = {
+	{.reg_addr = 0x0724, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0728, .reg_data = 0x04, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0700, .reg_data = 0x80, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x070c, .reg_data = 0xff, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0738, .reg_data = 0x1f, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x072c, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0734, .reg_data = 0x0f, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0710, .reg_data = 0x52, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x071c, .reg_data = 0x0a, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0714, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x073c, .reg_data = 0xb8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0704, .reg_data = 0x0c, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0720, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0708, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x0024, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0000, .reg_data = 0x8d, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0038, .reg_data = 0xfe, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x002c, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0034, .reg_data = 0x0f, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0010, .reg_data = 0x52, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x001c, .reg_data = 0x0a, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0014, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x003c, .reg_data = 0xb8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0004, .reg_data = 0x0c, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0020, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0008, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x0224, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0200, .reg_data = 0x8d, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0238, .reg_data = 0xfe, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x022c, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0234, .reg_data = 0x0f, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0210, .reg_data = 0x52, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x021c, .reg_data = 0x0a, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0214, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x023c, .reg_data = 0xb8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0204, .reg_data = 0x0c, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0220, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0208, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x0424, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0400, .reg_data = 0x8d, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0438, .reg_data = 0xfe, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x042c, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0434, .reg_data = 0x0f, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0410, .reg_data = 0x52, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x041c, .reg_data = 0x0a, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0414, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x043c, .reg_data = 0xb8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0404, .reg_data = 0x0c, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0420, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0408, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x0624, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0600, .reg_data = 0x8d, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0638, .reg_data = 0xfe, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x062c, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0634, .reg_data = 0x0f, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0610, .reg_data = 0x52, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x061c, .reg_data = 0x0a, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0614, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x063c, .reg_data = 0xb8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0604, .reg_data = 0x0c, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0620, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0608, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x005c, .reg_data = 0x00, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0060, .reg_data = 0xfd, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0064, .reg_data = 0x7f, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x025c, .reg_data = 0x00, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0260, .reg_data = 0xfd, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0264, .reg_data = 0x7f, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x045c, .reg_data = 0x00, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0460, .reg_data = 0xfd, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0464, .reg_data = 0x7f, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x065c, .reg_data = 0x00, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0660, .reg_data = 0xfd, .param_type = CSIPHY_SKEW_CAL},
+	{.reg_addr = 0x0664, .reg_data = 0x7f, .param_type = CSIPHY_SKEW_CAL},
+};
+
+static const char * const sa8775p_clks[] = {
+	"core",
+	"timer",
+};
+
+static const char * const sa8775p_supplies[] = {
+	"vdda-hs",
+	"vdda-lp",
+};
+
+static const struct mipi_csi2_genpd sa8775p_genpds[] = {
+	{ .name = "top", .scaled = false },
+};
+
+static const struct mipi_csi2phy_soc_cfg mipi_csi2_dphy_sa8775p = {
+	.ops = &phy_qcom_mipi_csi2_ops_3ph_1_0,
+	.reg_info = {
+		.init_seq = lane_regs_sa8775p,
+		.lane_array_size = ARRAY_SIZE(lane_regs_sa8775p),
+		.common_regs_offset = 0x800,
+	},
+	.supply_names = (const char **)sa8775p_supplies,
+	.num_supplies = ARRAY_SIZE(sa8775p_supplies),
+	.clk_names = (const char **)sa8775p_clks,
+	.num_clk = ARRAY_SIZE(sa8775p_clks),
+	.genpds = sa8775p_genpds,
+	.num_genpds = ARRAY_SIZE(sa8775p_genpds),
+};
+
 #endif /* __PHY_QCOM_MIPI_CSI2_DPHY_REGS_H__ */
-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
