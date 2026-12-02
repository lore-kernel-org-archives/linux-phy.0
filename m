Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22DF3606A6B2
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:00:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=BoC3ZNTk;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SH6MccXw;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Nvrcocez
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mTPn9PjoNtWmY8MbUN3eWw9n+ErXPdUPI5JpYIh2fLQ=; b=BoC3ZNTkzWRhTmwRSrVE6oniyW
	oJXgPmA4jaeSfBULB/2f9hCWm8dN9I6A2E9GRzaMZAgG/9NjbT/+Q7R/aMkbj+FRXkZRaWEyVLFt9
	O1G3q7mV+5kp93f2zQq/OZnyggyn/iKSqd0GqHwnlQtlcwRkGMpNSH7ftDqIcYUpgTgXb2YEiGOdx
	26YI7rkwKEm98GThG+OhquuYC3vRHiO0xc9UdO39/MN71P9XMrIXKFrqylCFue0fEBdon4bN83maE
	8uKgY5Kz1vYuAw+01Z3eAT3L8w4uyWdnrUc7etXn++m6BuuTGRmFMIXXep5Z451241sBrlzCiN1Fn
	rY2sJWtg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8G-0000000Ay4t-3cKW;
	Wed, 02 Dec 2026 10:00:12 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYh8E-0000000Ay1Z-0twX
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:00:11 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pe1U4111531
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:00:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=gKbOBGS8cDdD26ko9jXGEv
	EGhJMHeelCB45f/c8x4PM=; b=SH6MccXwSdrn4h9va9d5wdIrsJf/dpNF62j+Qg
	iUzULXMmdBM2nOLM5zK7DEoK8X+9g4oFN9y5whwlveANmb4kctOfbK4zYqscjjnk
	QEQDHEoJfe5FDxW+D7M5syQ1CIWaZbdqJFDyymUaECEs7ocm3al384SFnr6UKHfp
	sfZH5J5x8bwhzNhCEOjHRyvM2QWjN686V9DtHQR6OpZC4mM0ak4n82rcNk7z902+
	aRoBKbhCkyVkvBiGX9YN8Fsiw3M5oudmzbA1DBhUtUbt1nwkrDOIz2TTvHsaAoqc
	nGJDXwjROR/RuW3viKZRYVok5Nmhf+lEy2141aNOQVTH15wA==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkpxb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:00:09 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-386177b0516so6696942eec.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:00:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205609; x=1796810409; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gKbOBGS8cDdD26ko9jXGEvEGhJMHeelCB45f/c8x4PM=;
        b=NvrcocezQMSrYrNoVy7mLj6o3MEoMdWhPyK/K6KRQjT6fNGSy4sonLGEa9PIuGU7+j
         602KhQP77aIGyTLTSFBtQfBQrrIpPidY/fD2YoF70jTG34Y+gPDC5lfh+rdLdhdvkXeH
         Vlfk9xIJP2IwaNxpclRw1OwPnyxS8Ug/vMEVyhtfmys4B2QNYUhpJEq1D1fgM2SV88xw
         LEw37bQ8SgM66lb5jhO/r6xswvO8F05VBK6EUkqfkSixOfxTr3fP6cWCZCULNh5IxnyO
         kMNQTABxTfTeYE+NAYypLrNvaUwPTQsnJyaU/gDUvcCAweZ10467izmoATclOOs7CGyu
         H/rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205609; x=1796810409;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gKbOBGS8cDdD26ko9jXGEvEGhJMHeelCB45f/c8x4PM=;
        b=xWSArVQmFB+teMh6M9fKDXeWcqJaBX6rX7FyynK27N+iFd3LG2Zpt64CD8660e3Ovz
         IaPjFcDBndY25boi6oAFCKV5Q4tV778077uu1mSf3wtvKJHRuxWsgC6/NxbIwRCpen7e
         vu2p5lyGniLIyRggNuZ/HDONN7rziUPFZ6l5rXFOm1qB4DJiyTssVGJhIaCzEUxByr7s
         iB+JX6oxRRXPpjDjVIjE1G+7eMuAcuWPySZOM8be6BikIgqbPUOdlXFcUDATA87uNcJ/
         FQxvIykKe+Q6E/e7MxMc1LbL308wCJKEPtXlOAUbhozl8qk6TcsH7idCq8E+Jv4hGMyQ
         z/tA==
X-Forwarded-Encrypted: i=1; AL+hErHr+SPhJCGjmHQcuqGqMZ0OR2HXcrBVTX9P/GrrecjEK+Ob82/3ZrnTxu6LO2CKZKCIS1caXULG0oY=@lists.infradead.org
X-Gm-Message-State: APuU4Z8qsN6TwykCYXdLzdU0+oI0o6SAMqA1HZmr3VzTon7gzwWjK+7x
	/rXlQxYOsICaXEFM75KgK94fzYl9QV9AC2NSkL0brjvkePF+4lPnAcIk5AvLrHoPyDgjIjpSY/g
	KSEGH9MH+BPejQYYJQm5glvmuHJ+PqU2dHHfVtHrm7oeAYHW7wuEf0vOTagAL+MJqtZrz
X-Gm-Gg: AZFdTZc4R7JLsMiBUmOFGnyogSGF5w9DWGJ+/VaGBdkMEoQKx60CmagMDw6j3JAcNeh
	PcuyN/vYcOBWj4MsEwsnjFfv/MgIRmCiMxSWi97WVRW+atMHaQSbR6PP6+CCtar65E4OjV8vUY5
	hx/y9cD6Eqej9WVTfTRuN52yNea3bLBSRaTkJtESunh8gwffzEg0bs2i5SpiI1fSEoseTdjNA2Z
	uBWOHJogNj65ca/pOs/efXvJ6sakXop5V4i9qmW198H6xtMGv7m5ER/JfolfD667prANLB2ji+d
	eG1Jd5wm8kDT4JEX2lZhOamdcdYigrrDoi90fpmg12YpPmFouSbt9Frkq/FdTaN/BY9CX2aLscz
	9WjWv+lQ2ufMVpo8OffPtDyAAvFaC/gZQ6MW2S7pjHxrwc3a+B3/amr9YfrJjFAoYecDK2rqBEq
	4uykflg2ibb9BSvEz5hG4=
X-Received: by 2002:a05:693c:4146:10b0:387:1be3:2c1b with SMTP id 5a478bee46e88-3871be47e6emr6619620eec.15.1796205608821;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
X-Received: by 2002:a05:693c:4146:10b0:387:1be3:2c1b with SMTP id 5a478bee46e88-3871be47e6emr6619549eec.15.1796205608116;
        Wed, 02 Dec 2026 02:00:08 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386ffc4ab65sm30896170eec.22.2026.12.02.02.00.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:00:07 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Subject: [PATCH v5 0/3] phy: qcom: qmp-pcie: Add vdda-refgen supply support
 for Glymur
Date: Wed, 02 Dec 2026 02:00:02 -0800
Message-Id: <20261202-phyrefgen_1202-v5-0-0b2b82abf684@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACLsD2sC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyTHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFbkFFZlJqWnpoXD+Yap1gaJaeaGBgnmloqATUVACUzK8AGRsdC+MW
 lSVmpySUgU5RqawFX9EnzcgAAAA==
X-Change-ID: 20261202-phyrefgen_1202-3d92ce403a59
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205607; l=1937;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=fOxPw+h+lE/V/cGUMgzvafzSaVJcaOcSeLLRlhAxlkc=;
 b=s6ODKSadGCSTOkqAoj+uysMn75DV6uojdw/vxGWx5xkAah7mIVbq92MAwJ633eQnKTMv8zpe9
 WWAG2+WNIjjDtPoQXR9+9r2nvQ3iCzdpwmF44uEwkRuCHwAZ8uME0YA
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX9/cu6dApbbN9
 w4ZzRtGjFLSpEzY+RUzrmjk2uCn2AX8ZFeazXu6LkCN4J6doICFSRZI+/m81QnW9G7ES4AFarLG
 fohEse47mGvNaZijM//xTDg4RC1MIaoLHNmfUTiVYekvCgKBfU/evCIbeGIvzqDgicQvS2PPzwu
 f2PnqruhOJ1XhKgxyTc/h+012avrcpRKisQ78dYo4HQvNOeLivC0mFqS+ZYWL6t03Gtl7dBHDUG
 zlMe4/dkt2XiNFvfC5BoNpJ66dfCF8D3gcJd5BndoWtiWy71QFZStQws/lzcHXjHV2NxSJrIb9e
 SAybFFVTv9C9VLTbkND684j+zfMVjpy7NjJc4bsD5Yp3ublq2zUbzISeNJML1lQvg0SijXHKzao
 Fmq6efGv4aLjyX+LoEU3eEkk0owRCEZWzx5gPapnVYLqO+jl/LMFEd+hL+XplKvyLrLMLulfaNP
 z/63fJSA2K1mv/GRIFA==
X-Proofpoint-ORIG-GUID: J-U9v_X8pF9OWrN3C3ktjhW8U-0krsl3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXyOBUltqUeP+d
 /H2k+JSLm5/q8LcplOoRpM6v7I70H2wp3w5fEq3XNITPSl/edaC+mru6gYGErJATC5UG3P+AOcs
 G72z4vyv1MY4XfOksuNvR48PuaFPkoQ=
X-Proofpoint-GUID: J-U9v_X8pF9OWrN3C3ktjhW8U-0krsl3
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fec29 cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IXTrTkLk_8iMRye1LOkA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020039
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_020010_267899_2DDCA3F6 
X-CRM114-Status: GOOD (  11.29  )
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

The PCIe QMP PHYs on Glymur require both refgen for stable reference
voltage and qref for stable reference clock. The refgen requires two power
supplies: vdda-refgen0p9 and vdda-refgen1p2.

This series creates a Glymur-specific supply list including the refgen
supplies and updates both Gen5x4 and Gen4x2 configurations to use it.

Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>

Changes in v5:
- Rebase on latest linux-next master branch.
- Link to v4: https://lore.kernel.org/all/20261104-phyrefgen_1104-v4-0-ba508fc6ab40@oss.qualcomm.com/

Changes in v4:
- Add reviewed-by tags.
- Link to v3: https://lore.kernel.org/all/20261013-phy_refgen_1012-v3-0-f28305289499@oss.qualcomm.com/

Changes in v3:
- Add vdda-refgen-* porperty in all glymur and mahua board.dts.
- Reword commit msg.
- Link to v2: https://lore.kernel.org/all/20260623-phy_refgen-v2-0-4d15983bf91d@oss.qualcomm.com/

Changes in v2:
- Add dts patch in this series.
- Reword commit msg of dtbinding patch.
- Link to v1: https://lore.kernel.org/all/20260208-refgen-v1-0-87ca84fd78b3@oss.qualcomm.com/

---
Qiang Yu (3):
      dt-bindings: phy: sc8280xp-qmp-pcie: Add vdda-refgen supply for Glymur
      phy: qcom: qmp-pcie: Add vdda-refgen supplies for Glymur
      arm64: dts: qcom: Add refgen supplies for PCIe PHY on Glymur and Mahua boards

 .../bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml         | 16 ++++++++++++++++
 arch/arm64/boot/dts/qcom/glymur-cob.dtsi                 |  6 ++++++
 arch/arm64/boot/dts/qcom/glymur-sip.dtsi                 |  6 ++++++
 arch/arm64/boot/dts/qcom/mahua-crd.dts                   |  2 ++
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c                 | 12 ++++++++----
 5 files changed, 38 insertions(+), 4 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20261202-phyrefgen_1202-3d92ce403a59

Best regards,
--  
Qiang Yu <qiang.yu@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
