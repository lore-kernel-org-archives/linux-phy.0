Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 161BC60A2602
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 11:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=3lU7bhwt;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WEDMx+0D;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZEPSBC6s
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=iQphyveiMAL3Ft99j4Oc5YYfbBbqdL+lqfM4dIjBlYo=; b=3lU7bhwtOuHrQPvjZOloqjs2hY
	U/BjT9gvmqXW4NovnX5Y6ILxbTZM4yDcFQuDfTVgkZbEk7iqp0p3dxozEoUtgQJGkBkklKfXyxIuA
	0efAdlm6MC7DtPm1/EvThCYMRK/kVEItWwF+rVfHpqEI0nT9m58dkn0goAqJGPxRAkhXNGgAxpmyN
	s4HrdqS56T7kM/AOOV1EwYVru5x3jQMzUbO41b6Cu3bFphbUdDkJ07uHlTehnGqAVUPUI0KGqqXUY
	LBF8EPK7bsC0zC85QdHRfsNS+yyuiCw2Q+Q4X1QlO0s6zzjdqyRSm8pWj3RqZze5QNFlNuBBj1Cc2
	zUtRmS9w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFqu-0000000BpLV-2Zjl;
	Wed, 09 Dec 2026 11:28:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbFqr-0000000BpF8-04k3
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 11:28:51 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9ASBwt2324233
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 11:28:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=GzVX1gJttHrEEdFTQQ9tPE
	LhD9hQE0Lu9fwn6fr9css=; b=WEDMx+0DQ37Znyc/u5WaD16URefenjzXXXUQLl
	mYH1Lu4MvaNwlO/TuLD3LFHu9G79KtlF/mFR6+QwK9ISt2YriAOihDnTSr/TJbeH
	BE+rHRDDs1rxTrdDpozryXjctjQnu21891CYLjT1yT84u041f+IADRkXNuU56LSB
	x507prQpimBflArZh3zH519t/6GZklDZm0xkJOZsak1bUHWrwvWkUD+DWNMFdlIN
	uCkni475dW6VDKhdUh0Fn41n1nAMu2YPQU1jWLxYJHkSg7VXz9q5ByTZDEg/xSdT
	6spZKWF6oRXR9QwDccAHCzzllTYDuAoHku8Ta7FhamRJEYqA==
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amh254-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 11:28:45 +0000 (GMT)
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4a7de733fa9so709541b6e.3
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 03:28:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796815723; x=1797420523; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=GzVX1gJttHrEEdFTQQ9tPELhD9hQE0Lu9fwn6fr9css=;
        b=ZEPSBC6s0LtlcUHSL8kadiwTdDRQp/VnwcNOzcfBjtMZupKfGfF/zQ17wSB5wysKm0
         JGOgyML0sUxDVGETOFZTTUKy7i+XqKbJ2hcKFhLqgD9hY/nOPDia8j2TUS4AauS8EiAF
         HCbXqp1DpuXPAPaYJeKqAd693KYyATKWYap+ZKNzFH1ZgOdvT6h1pJkrZW1VJs0NA95H
         t/bWyLYSS6WFW0F3XNzHTrkpOEnTE4LCLTPeFh0m9Ptze89MbrcZ/OyucfPOMcegCk6W
         XJU8fJKj7benEXAKUliQwa7WjseXK/4QSvbWGHPGaSa/ChbZEt/qVUrvhXjqgCKZfvOW
         Y5qQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815723; x=1797420523;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=GzVX1gJttHrEEdFTQQ9tPELhD9hQE0Lu9fwn6fr9css=;
        b=yrlimXH82IxlbfhoaiyIEvubH3kXiRk5UGI1zsAMtReBI5X4skG8eVJTLUKy9jHsqv
         aSCTgdx1iXg6XEejzfHNte4F+i68oIr3jO7ojjwzCh+FTi2SsqN1synWjPvhz7Ncb7EO
         /6/J1LLs/GSNa5O9GrrANPS9wagQXbSq/V6aa6m88hHdO+YeeyMqST3ENxQYYdwHOifN
         GtlmMpzkCBSvYhNU4s0p+HSF+VdRf/gKEa2kA8vmZiix+uzQc9kfGbA+/3mffXa6WaxP
         huBwhaoBq6hxDodypyaJx3PX25cVZO1P1qJkFaFhNN5L6WPb0tuUNSPuqgRnOG/uOwn4
         q5Ew==
X-Forwarded-Encrypted: i=1; AL+hErFAe+23yVDEeFR1HfjBfSkB4PUIZCp1e9Y3HaLjSKHn+OCjQP+9+/4cPKsQO/3Z6oV3COywIBxxv0w=@lists.infradead.org
X-Gm-Message-State: AB4q+uG8jV/ndH7ye8ttxAciDRkYyuAl/bpfezL364Hpp6AHwvj7jPho
	pP9MYWaLaE4wMo911X5fODC8LSa8OqVWWALIsCbjlC5tAKYFI84UfnpEUfk/pbjwB0Ln2NyNLJu
	npIcmD6Dv46tb0mL0Dt4u6XLNodHkWCHMoshi5qISBjLDSTPFeYs1SHu1j6JxLcsOO5F/
X-Gm-Gg: AZFdTZepI/QrDPtFQlI52YqL+He/uBDJwUiIXBTQeul5ngMEERLfkYd5yYDVA9JjnJZ
	rzTiKF2jXrFKhdCNBZYF54fjQagImR3tQ+yufbHaCxBE/h71b4kegMzwhPtNuo1wSvJub1/vO56
	TcOaSepbymODV+4Y1EA8OfXtNi+cH3j0Jx5aUwteEKmiDr8U6JNzwOasWfMeQ/CflgF8QBqb5SA
	uGxG83O/wCiYJPI7BAeUEGVGn/UC8FZkTA8R/7Z97Ak8EFLtp9jaAnVmZgpga64x/2uGwRm0amV
	qEuUg+V51PBu6J9aczeqioj87RECqm/U66OMI1j79CB6RVfEFlNmzX4zCHPqGDTd45/Dt/Ggb9N
	LNSxxsw2wsqoZUK5Ze/tlpNaZkowwmJU5yDBUd4vmnLxUPNko2GAUKoKTIAggfKD79xdNVyaBJO
	FW7SXSpAQi3OfIj8qszDBo
X-Received: by 2002:a05:6808:23c3:b0:4e9:4aab:be24 with SMTP id 5614622812f47-57f93efe46dmr1809212b6e.48.1796815723366;
        Wed, 09 Dec 2026 03:28:43 -0800 (PST)
X-Received: by 2002:a05:6808:23c3:b0:4e9:4aab:be24 with SMTP id 5614622812f47-57f93efe46dmr1809196b6e.48.1796815722977;
        Wed, 09 Dec 2026 03:28:42 -0800 (PST)
Received: from hu-qianyu-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f95dc28c3sm1412365b6e.1.2026.12.09.03.28.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:28:42 -0800 (PST)
From: Qiang Yu <qiang.yu@oss.qualcomm.com>
Subject: [PATCH v3 0/5] Add qref and refgen regulator support for Monaco
 and Lemans PCIe PHYs
Date: Wed, 09 Dec 2026 03:28:33 -0800
Message-Id: <20261209-8300_8775_refgen_1208-v3-0-5ec36ece6dc6@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAGE7GWsC/yWMQQqDMBBFryKzbmBMsIm9SpGQpFM7XaSSaCmId
 3e0y/c/761QqTBVuDUrFPpy5U8WMJcG0ivkkRQ/hEGjvrYarXIG0TtrO1/oOVL2sjoVEmK0XR8
 dBhB3kpN/Z/c+/Lku8U1pPmKwbTshPG55eQAAAA==
X-Change-ID: 20261207-8300_8775_refgen_1208-ac00b759b80a
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Abel Vesa <abelvesa@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ziyue Zhang <ziyue.zhang@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Qiang Yu <qiang.yu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796815721; l=3548;
 i=qiang.yu@oss.qualcomm.com; s=20250513; h=from:subject:message-id;
 bh=rYyIlnhP6ZANPxqeHvvPOKD66aWC/j+xuFmI3X6pm4E=;
 b=dNqgfSZqMzkC3f+a4fbrfjVaLtlBqUV19WwaIbpvGwKlAyMiNV3QkIUI5rCRmgmazuD/0fFSh
 Yq7f9O6gId1Dj+/kWfysdoMJfwcrwp8EBwB0sP6VPjBV4rPml4tAKQa
X-Developer-Key: i=qiang.yu@oss.qualcomm.com; a=ed25519;
 pk=Rr94t+fykoieF1ngg/bXxEfr5KoQxeXPtYxM8fBQTAI=
X-Proofpoint-ORIG-GUID: ANwgXP020AEIXnkGCyFiuH4_jNMPMR-W
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfX+kOw+FgVBCDz
 AAQ6wClosS+nBm5QmyR7ztEgYSlxRppFSBj7UQmzytZyS/24xD6/hntgFTAQqyw6ZwSu3LqLBK4
 NR/K4liSrP80bQ9uSeRevHr+BskHeGZBSrZtoLpYx94if3AZxPoKgeQ09J9bGsQ175jwjemopGj
 7c8qSBhrJGDazEE7Sj+hZcDs8SL9et8ib4L79Jz8vTCMFApRGfoE6PfAunJ1Pr206eTUV/ESO59
 iq+Wynz457BFtCiRxZremTpfSnr9qsld4VCXWc8qQhJqNcVaMogAe9pEx2MOW70lZ2SOBC0Ya6I
 f5U4+IiS+y2rGKer1B1Po5dKns1ZpmdV5/J4HXEa+SYCI1YhumQx7l4DjaBVGoEgHdYm1kojMIW
 cRjgxuKcfgC/0r0hWO29muFBbpoVL1MUcwl2K+V6QEyyHWq8g7AFnEgadFaPdrrQSrsV9hFozL5
 TNKOHsZVz0g3jnCktMg==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b193b6d cx=c_pps
 a=4ztaESFFfuz8Af0l9swBwA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=sEvxxcNHxONVpWrusn8A:9 a=QEXdDO2ut3YA:10
 a=TPnrazJqx2CeVZ-ItzZ-:22
X-Proofpoint-GUID: ANwgXP020AEIXnkGCyFiuH4_jNMPMR-W
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA0MiBTYWx0ZWRfXxb6zwGytDwSl
 T63XyJZ5B3rFP2xvQl0TgjZH53GzzxyCmWPXNOOZtPRJKLZu0j1D8iCyYF/4cJaxrGh4ccc9BtB
 aRSsNYWMbFWK0+8n03DjrW07+gtAFzY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_032849_179975_3A1BB02F 
X-CRM114-Status: GOOD (  15.47  )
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

This series adds qref and refgen regulator support for the PCIe QMP PHYs
on Monaco and Lemans platforms.

The PCIe PHYs on these SoCs require dedicated qref and refgen voltage
supplies for stable operation. Without enabling these supplies, PCIe may
be unstable and the system can occasionally crash under certain scenarios.

The refgen supply in particular works around a hardware issue where both
QREF and the PCIe PHY are expected to depend on refgen2, but QREF actually
depends on refgen3. This series therefore votes for refgen3 manually via
the refgen supply.

This patch series depends on patch series:
[PATCH v3 0/6] PCI: qcom-ep: Add PCIe Endpoint support for Monaco
https://lore.kernel.org/all/20261114-monaco_ep-v3-0-7fe227cdfac0@oss.qualcomm.com/

Changes in v3:
- Split vdda-refgen-supply into vdda-refgen0p9-supply and
  vdda-refgen1p2-supply, as there are two REFGEN rails (Konrad).
- Require refgen-supply for qcom,qcs8300-qmp-gen4x4-pcie-phy too.
- Drop the separate sa8775p_qmp_phy_vreg_l[] and extend/reuse
  sm8550_qmp_phy_vreg_l[] instead, so there is a single list (Konrad).
- Replace vdda-refgen-supply with vdda-refgen0p9/1p2 supplies in the PCIe
  PHY DT nodes, and fix the vdda-qref rail on SA8775p (vreg_l4a -> vreg_l7a).
- Cover monaco-ac-evk.dts and lemans-vicharak-axon-pro.dts as well; both
  were added after v2 was posted. Fixes tags added accordingly.
- Split the Monaco DTS patch in two: the SoC DTSI refgen-supply (which
  fixes different commits) and the board-level vdda-qref/vdda-refgen*
  supplies.
- Use the current SoC names in the subjects (qcs8300 -> monaco,
  sa8775p -> lemans).
- Link to v2: https://lore.kernel.org/all/20260916102023.2054761-1-ziyue.zhang@oss.qualcomm.com/

Changes in v2:
- Expand commit message to explain why these supplies were missing and
  what issue was observed (Mani)
- Remove redundant vdda-refgen-supply overrides from qcs9100-ride.dts
  and qcs9100-ride-r3.dts; the supplies are already defined in
  lemans-ride-common.dtsi which both files include
- Link to v1: https://lore.kernel.org/all/20260810112735.1326807-1-ziyue.zhang@oss.qualcomm.com/

Signed-off-by: Qiang Yu <qiang.yu@oss.qualcomm.com>
---
Ziyue Zhang (5):
      dt-bindings: phy: qcom,sc8280xp-qmp-pcie-phy: Add vdda-refgen and refgen supply properties
      phy: qcom: qmp-pcie: Add qref and refgen regulator vote for QCS8300 and SA8775p PHY
      arm64: dts: qcom: monaco: Add refgen supply for PCIe PHYs
      arm64: dts: qcom: monaco: Add vdda-qref and vdda-refgen* supplies for PCIe PHYs
      arm64: dts: qcom: lemans: Add qref and refgen supply for PCIe PHYs

 .../bindings/phy/qcom,sc8280xp-qmp-pcie-phy.yaml   | 31 ++++++++++++++++++++++
 arch/arm64/boot/dts/qcom/lemans-evk.dts            |  6 +++++
 arch/arm64/boot/dts/qcom/lemans-ride-common.dtsi   |  6 +++++
 .../boot/dts/qcom/lemans-vicharak-axon-pro.dts     |  3 +++
 arch/arm64/boot/dts/qcom/monaco-ac-evk.dts         |  6 +++++
 arch/arm64/boot/dts/qcom/monaco-evk.dts            |  6 +++++
 arch/arm64/boot/dts/qcom/monaco-monza-som.dtsi     |  6 +++++
 arch/arm64/boot/dts/qcom/monaco.dtsi               |  4 +++
 arch/arm64/boot/dts/qcom/qcs8300-ride.dts          |  6 +++++
 drivers/phy/qualcomm/phy-qcom-qmp-pcie.c           | 18 ++++++-------
 10 files changed, 83 insertions(+), 9 deletions(-)
---
base-commit: 4e8f0ff3327ed0a7d041100e90afbc19bd9b8623
change-id: 20261207-8300_8775_refgen_1208-ac00b759b80a

Best regards,
--  
Qiang Yu <qiang.yu@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
