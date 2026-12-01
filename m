Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54CCC606A31A
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 21:02:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=sZAqzefM;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=Rofm1bc4;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=W5UEKQwf;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AUQ3zFLg
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=h6suq8yYGZB+bkkcP69BdSzsmP/nY/Ohs/fu1vEo7YY=; b=sZAqzefMsZ2X8zuEZArCJuXC4B
	5LLa8Z2TWC/K+jcXFQVqpxVHAmr1bNdw0WmKdXCore9vIPf9Neh58faFWp18cKY8Umqt3ZAzP+aX+
	OZAWgPaLmtcEWiDkQqpieR6NIPgVMjm6pKDEDE/vOBmtZTCgeujj/Ii3hIvu5ug7BKrWo2bSWBfgB
	9OAOnFl/PNf/dAu9TKjruw3PkCEW/jtItWkdkDh7DVPAGkb7VZ6b44QP0dBTmGHqmQLFNP2Xa83PQ
	mSU6nZhwxlLp549th9TSY7Fhznh2eOZHKJGHTbfIMqxZQO4BdQD4BrtgeMcZv11RLFnadsTTtxezE
	zocyaXcA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUzn-00000009S8h-0Lxh;
	Tue, 01 Dec 2026 21:02:39 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUzl-00000009S7i-3xEj
	for linux-phy@bombadil.infradead.org;
	Tue, 01 Dec 2026 21:02:38 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=DE3csVMrpMEctMlmDSAoeb/fSqU8yq7KmW5T8eCI2Y0=; b=Rofm1bc4mUN8CBgIO7qSU7fYiY
	CG6ThpzbH0Mk3My6ilUIW4FSN+pzNc5u3cliRUN9CP4yQVYkm2EKotdGQUx4Xidb8sbvDPDG2gHlt
	ALytkS55A6E9O3xYqOttdMBfo0okiFMApHEZkijuS1PUMjMfUs4Eoi1uywjpeRM3tdaKW/2SmJa0Y
	uxVYsOOKyO/ZgfwFW58d0qj27LEVyHwZKc0Jli1/ViY1c2R3LesAcMm3qviifM8paSFTvO6itDVxv
	1jPQOq2MuF//6Kj65wPZWprEvy2fPaY5c9PT+uYM40IhmHsV7ox+XmJ0rY+amRalOe9WckqAVgmvI
	cYICpdWw==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYUzi-0000000FzCb-3wNU
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 21:02:36 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1Jc0483372463
	for <linux-phy@lists.infradead.org>; Tue, 1 Dec 2026 21:02:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=DE3csVMrpME
	ctMlmDSAoeb/fSqU8yq7KmW5T8eCI2Y0=; b=W5UEKQwfkvFy+8tzp21jXykyqQ5
	nnWM1dtzX+kf/2+pvwE9TnxW6pA9Y4y84JyR/0N7D52p2b7ImoZPtiV9nlLGquji
	m5yTc0ftNF203XQog4oP1IDb5vGaJNrV0aeMSk6bfk/VaxXWfMDVmeck4weO9sz4
	yOOsv3IqFPE/olbrLSP6ujOxLlEcXshhKdOZ02zgyNKQHcPVzCdjQlRXCfsEA5Ph
	mMW+avApd4Ixk+GbkbD60HzS1j2D3d1CA1Wjydxt4k9k0Byl0M7+gJIKfU71kIqW
	w5+PNm08l9QrMpFUnUO9fPSqWK/nUe2uqmsuMk6pD97k8lvoaW7y5/RIJJQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja4jm08pv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 21:02:17 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-386ad819860so8409728eec.0
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 13:02:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796158937; x=1796763737; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DE3csVMrpMEctMlmDSAoeb/fSqU8yq7KmW5T8eCI2Y0=;
        b=AUQ3zFLggUYA0XCu5FFDRgTSJE1WT4SuPQfk4i74OOFegJBPxZi1WWwx5Elv9tRqPS
         JZ72Bp6WE9lvPtXIEqEXGXRBkLGV94QitDUGflUZcdCPyFHfFeqxUUdfPycamR91qfRU
         U4mma6jYpN/EC70mgcXOXUYx/KB6+cOBlXjlJ/DeX3L74yUadM2qiKNRGDltu2ScVJtT
         V1v7111SpZ+beQ5dG43RR3lTB35e3zczo6Q2YB1cLyxhlCB9rHlpSep0AFmdXU47As7o
         huIeW9vZInFnQKUbvFE8LJqJxYk6ogKCTFL0peqkj+H1aGGE08h3aUcfUlSrNcqnL3aD
         DpRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796158937; x=1796763737;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DE3csVMrpMEctMlmDSAoeb/fSqU8yq7KmW5T8eCI2Y0=;
        b=MGEvLIMpDNSBMFM8kQ6PErNaTNXfpKi+vhP+z753sktqRdE0NcOUgkp071VyTcTpK+
         dj/dGGw2l1oTwJ8KGERq92iL554Y3O1btBdRTjMzoShngDzVEYlu8r9IMBRJbT7NaXZ0
         AabYpo/O8vRk0P8sxTcx2jrZKYPKrcU5RuivTzHoBxPAnCCuKsMiu9rTF4Q3pWwElFpw
         69IzgVObcEInbQKq9aOxPzZywOzrGEbmXCeMw6yvX9yQhw9KwRJCpWN0XjRLwMRviaU7
         OR6lq6a7V2fCJXk6TFAntnttBojY2o9uPaai3wsqz1LtTj9TFmjYYIDxnBZbAhiCs6v7
         0edg==
X-Forwarded-Encrypted: i=1; AL+hErFUD5kgdFFPV8cvDyBmXO4zoI2VXVTAmCSJ2KaPdTfsbS1FmBzDt9wsQLqZ4FoJe8AlKSRp2m17d9A=@lists.infradead.org
X-Gm-Message-State: APuU4Z/P6+pCBtHUTfOlTSMlQnozXyk2sTsGx1xtm3DFrPuggm87C074
	dFiRS4s8RjaXUqKgSiWolc8pnPmn04sYGvyQdXj6eiXdgzhnxmOkEqRVTOZYSJEsglEJ69mT+NP
	UrCrMDmn7KllMhaAl1RKEFp3CAWHOiaNfUOWz211R4sOCj6DnfOWou41M45EtzZ6TZrjA
X-Gm-Gg: AZFdTZf2PCvHPKMS5X9vXJ0ETcchNryOljAVGqjWzr/KDYKPTNixTETCIln14O24/bO
	OKe4HCKGALiMXOBJchsFIar19PlPBYO2FpTKqAAqVz0aARf6jOKtg2pIe9AsyvtkoR/OC/2Hg4w
	plgeroajRLnXtgfuc7o8JIr0AYk9b/RQ1jX0yoo98WWl6HkTeGA2AyfXKSD93HKbcbLEDJSLgdc
	Zyl64nbtX1aC1JST2mkoZsK/+S0oMS/f6a6oivc8yvTC/EqtNEsUN9tv4Y64ycibHicy+taDRHu
	Mv/EZ6uI+eCYk8QppM4+ID6K5kokrtLAwQWTUM1P99xWcnFkiPM27HhZZLgB7FgXt/xit5sSXKz
	4WnmQltppJQvN4LoUPZICgzSLN6gE1SVZilr9VOdz73vrPbiXDsaYkFVAcYKO9Dyv6jDEx8ZCu8
	pk9Uf+PYrS6OLPDu3tGVl/DykjUuBj
X-Received: by 2002:a05:693c:8083:b0:377:678:2309 with SMTP id 5a478bee46e88-3856ef47a98mr40385743eec.15.1796158936712;
        Tue, 01 Dec 2026 13:02:16 -0800 (PST)
X-Received: by 2002:a05:693c:8083:b0:377:678:2309 with SMTP id 5a478bee46e88-3856ef47a98mr40385704eec.15.1796158936007;
        Tue, 01 Dec 2026 13:02:16 -0800 (PST)
Received: from hu-aarunnan-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38566cd46c5sm140911461eec.11.2026.12.01.13.02.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 13:02:15 -0800 (PST)
From: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
To: Bryan O'Donoghue <bod@kernel.org>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        gjorgji.rosikopulos@oss.qualcomm.com,
        hariram.purushothaman@oss.qualcomm.com, akapatra@quicinc.com,
        jigarkumar.zala@oss.qualcomm.com, linux-phy@lists.infradead.org,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
Subject: [PATCH v4 5/5] phy: qcom-mipi-csi2: Add sc7280 D-PHY provider
Date: Tue,  1 Dec 2026 13:02:07 -0800
Message-Id: <20261201210207.1049452-6-anusha.nandi@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
References: <20261201210207.1049452-1-anusha.nandi@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfX6obzwNOGe7Pm
 mQOAgt640cchCOs7DpWTPIhwGtaq+ew3oUZxVsyVbP/HDDbjeYDMDL5rQQTVnSqhDuWdyWTXqbE
 tT3U7LPUD6L2mA5VUiW3XxOUpsy08/M=
X-Proofpoint-ORIG-GUID: 42xSUFOuDmeu1vxpRnHPEolVX8eiAvlv
X-Proofpoint-GUID: 42xSUFOuDmeu1vxpRnHPEolVX8eiAvlv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA4MyBTYWx0ZWRfXybxx7xYr1R5V
 wDSwZpB12eAO03XPG5NEyf+uioJAX+dxnt3fkKCE/+2ApiyMCFlRMal2BYFsy8PKtrJQkZ6i4gS
 uhQJjrHGFuAlABkfHZ4P7Lw5y4QzclYN4I7XSWZxGeD8Wl2V7iLD3kyJgvsqOYjqj1PV9f21/3i
 1y2JRyrfQafjweEKkWDGwxo4G0l+fnIxdREUbKlSpne25ekG+WChuamWfzDDXiqtRSMAwSy3MKd
 Zv8+GGQ6vapJzIOPt0dgeDUg8dli5Zr6tp0su9B0cpIpXtOthRS429Sdsvx7+enD04LSTc2QLS+
 /bD59FlSVSodDMHFUIQDb8Ctc/LjFmZVOcBPRLJQU8Tj/3x8jfrt3Iki3O9XuaxvNPx1GeOEWBW
 8rv3EnfOotvvAMRTuSftu0za/ZGjl/LKV3v4hvq6X15wUrL5Cdr4OTV97cicaALZim40MNsXgvy
 mn1s56GFRMR87eQYoYA==
X-Authority-Analysis: v=2.4 cv=KYBHIgYD c=1 sm=1 tr=0 ts=6b0f35d9 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=J7uIxhcJsKj9v4NUIuAA:9 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 spamscore=0 lowpriorityscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010083
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_210235_209764_BC890D6E 
X-CRM114-Status: GOOD (  13.33  )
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

Add the SC7280 CSIPHY to the generic MIPI CSI2 PHY driver, 
bound to a new "qcom,sc7280-csi2-phy" compatible
and reusing the existing D-PHY 2-phase hw ops
(phy_qcom_mipi_csi2_ops_3ph_1_0). The soc_cfg declares the core/timer 
clocks (matching x1e80100's and sa8775p's clock-names convention for 
this pair, both hardcoded literals in the driver) and the 
vdda-hs/vdda-lp supplies.

Like x1e80100 and SA8775P, SC7280's CSIPHY core clock is OPP-scaled
against the sensor's link frequency via the shared csiphy_opp_table
in kodiak.dtsi, so no_opp is left unset here too. SC7280's CSIPHY
has a single power-domain, the Titan Top GDSC, matching
camss.c's sc7280_resources.pd_name = "top" and kodiak.dtsi's
existing camss node; it is not OPP-scaled, only kept enabled.

Co-developed-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
Signed-off-by: Jigarkumar Zala <jigarkumar.zala@oss.qualcomm.com>
Signed-off-by: Anusha Arun Nandi <anusha.nandi@oss.qualcomm.com>
---
 .../phy/qualcomm/phy-qcom-mipi-csi2-core.c    |   1 +
 .../qualcomm/phy-qcom-mipi-csi2-dphy-regs.h   | 120 ++++++++++++++++++
 2 files changed, 121 insertions(+)

diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
index 54e68f61e25a..091b8d7030d9 100644
--- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
+++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-core.c
@@ -665,6 +665,7 @@ static int phy_qcom_mipi_csi2_probe(struct platform_device *pdev)
 
 static const struct of_device_id phy_qcom_mipi_csi2_of_match_table[] = {
 	{ .compatible	= "qcom,sa8775p-csi2-phy", .data = &mipi_csi2_dphy_sa8775p },
+	{ .compatible	= "qcom,sc7280-csi2-phy", .data = &mipi_csi2_dphy_sc7280 },
 	{ .compatible	= "qcom,x1e80100-csi2-phy", .data = &mipi_csi2_dphy_4nm_x1e },
 	{ }
 };
diff --git a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h
index d4a52d014da4..9edfa1e4aeb8 100644
--- a/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h
+++ b/drivers/phy/qualcomm/phy-qcom-mipi-csi2-dphy-regs.h
@@ -265,4 +265,124 @@ static const struct mipi_csi2phy_soc_cfg mipi_csi2_dphy_sa8775p = {
 	.num_genpds = ARRAY_SIZE(sa8775p_genpds),
 };
 
+/* sc7280 5nm 2PH 2p5Gbps 4 lane DPHY mode */
+static const struct mipi_csi2phy_lane_regs lane_regs_sc7280[] = {
+	{.reg_addr = 0x0030, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0900, .reg_data = 0x05, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0908, .reg_data = 0x10, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0904, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0904, .reg_data = 0x07, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0004, .reg_data = 0x0C, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x002C, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0034, .reg_data = 0x07, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0010, .reg_data = 0x02, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x001C, .reg_data = 0x08, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x003C, .reg_data = 0xB8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0008, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x0000, .reg_data = 0x8D, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0038, .reg_data = 0xFE, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0014, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0800, .reg_data = 0x02, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0884, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0730, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0C80, .reg_data = 0x05, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0C88, .reg_data = 0x10, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0C84, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0C84, .reg_data = 0x07, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0704, .reg_data = 0x0C, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x072C, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0734, .reg_data = 0x07, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0710, .reg_data = 0x02, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x071C, .reg_data = 0x08, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x073C, .reg_data = 0xB8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0708, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x0700, .reg_data = 0x80, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x070c, .reg_data = 0xA5, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0738, .reg_data = 0x1F, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0714, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0728, .reg_data = 0x04, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0800, .reg_data = 0x02, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0884, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0230, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0A00, .reg_data = 0x05, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0A08, .reg_data = 0x10, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0A04, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0A04, .reg_data = 0x07, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0204, .reg_data = 0x0C, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x022C, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0234, .reg_data = 0x07, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0210, .reg_data = 0x02, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x021C, .reg_data = 0x08, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x023C, .reg_data = 0xB8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0208, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x0200, .reg_data = 0x8D, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0238, .reg_data = 0xFE, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0214, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0800, .reg_data = 0x02, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0884, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0430, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0B00, .reg_data = 0x05, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0B08, .reg_data = 0x10, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0B04, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0B04, .reg_data = 0x07, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0404, .reg_data = 0x0C, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x042C, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0434, .reg_data = 0x07, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0410, .reg_data = 0x02, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x041C, .reg_data = 0x08, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x043C, .reg_data = 0xB8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0408, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x0400, .reg_data = 0x8D, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0438, .reg_data = 0xFE, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0414, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0800, .reg_data = 0x02, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0884, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0630, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0C00, .reg_data = 0x05, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0C08, .reg_data = 0x10, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0C04, .reg_data = 0x00, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0C04, .reg_data = 0x07, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0604, .reg_data = 0x0C, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x062C, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0634, .reg_data = 0x07, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0610, .reg_data = 0x02, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x061C, .reg_data = 0x08, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x063C, .reg_data = 0xB8, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0608, .reg_data = 0x10, .param_type = CSIPHY_SETTLE_CNT_LOWER_BYTE},
+	{.reg_addr = 0x0600, .reg_data = 0x8D, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0638, .reg_data = 0xFE, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0614, .reg_data = 0x60, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0800, .reg_data = 0x02, .param_type = CSIPHY_DEFAULT_PARAMS},
+	{.reg_addr = 0x0884, .reg_data = 0x01, .param_type = CSIPHY_DEFAULT_PARAMS},
+};
+
+static const char * const sc7280_clks[] = {
+	"core",
+	"timer",
+};
+
+static const char * const sc7280_supplies[] = {
+	"vdda-hs",
+	"vdda-lp",
+};
+
+static const struct mipi_csi2_genpd sc7280_genpds[] = {
+	{ .name = "top", .scaled = false },
+};
+
+static const struct mipi_csi2phy_soc_cfg mipi_csi2_dphy_sc7280 = {
+	.ops = &phy_qcom_mipi_csi2_ops_3ph_1_0,
+	.reg_info = {
+		.init_seq = lane_regs_sc7280,
+		.lane_array_size = ARRAY_SIZE(lane_regs_sc7280),
+		.common_regs_offset = 0x800,
+	},
+	.supply_names = (const char **)sc7280_supplies,
+	.num_supplies = ARRAY_SIZE(sc7280_supplies),
+	.clk_names = (const char **)sc7280_clks,
+	.num_clk = ARRAY_SIZE(sc7280_clks),
+	.genpds = sc7280_genpds,
+	.num_genpds = ARRAY_SIZE(sc7280_genpds),
+};
+
 #endif /* __PHY_QCOM_MIPI_CSI2_DPHY_REGS_H__ */
-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
