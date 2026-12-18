Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 70678606A32D
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 07:44:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=y6z935cg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ciE5b5y0;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VUOUc2Cn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=aoRCIxPHu2njJsN2sXzSa4fNsPPo27dm+pis0YjRyJs=; b=y6z935cgBSVO2l2Voff86JOYfY
	s0Rds/wfLm0p4Tsq6qyInnixvCcrxkPth/PFu7C+QfsxboKzOPq8fC48UcpnZTD6L1QZQ5ybm+FGY
	msIIiYtb4YF7JemwYIP3V3x039f6sKtSbUI+6YsICgCP0Ye762djkD73KAx6svibTXBGQ9zd/P88f
	sslcabvlU8D2WSJJxlWuOkBTOcWI2S55yt2WDPgIsD8okaddi1yu6elcnp585b+YlePvYeSe21Tdn
	rboRLJdc+CFlzsQsnGHqbReWstKCBynxdzwfR9g/5iGmSLF9biQs4HjrzwlUinxtzqvqPc2zepe3m
	+oRiqh/w==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSe4-00000001UlT-2q0N;
	Fri, 18 Dec 2026 07:44:53 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeSdk-00000001Uj2-0EGI
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 07:44:39 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7Q0YC923039
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 07:44:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=I7Lma3QDf+yJ3fXIZQUWLx
	r1nZ9Mb9caYgDGULshrN0=; b=ciE5b5y0BTtwIByJYQyfAXH8lxdnddLNCjLpYq
	RV7h7F3Vb52OBvHwECrgvYDON2LsVBcuFarOx2d+GhLi+cnWN6MizA2Y3p3XELJQ
	ksTDJfr5vnOrezON9fLdN+vK3Vkerl/IlxYsZOp3WkfCVVLiGu5YUsY7iGyiQ+4R
	hwfZIecRCJlECjigTG2MFLpScm1lKL4F5wmj4RCy7yi2/Urelo/c15AW/puucDhL
	A3DN+5y//VZaD6fS75XVqKs5lMCeV+n07OHPFl1uCDlHiZK3KeJuDSbOJutwGmjg
	6jsyAUASPTL79zwQI0zkZuzOHbuWQbAQQ1WqHzFOrr1h0kbQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp5htft4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 07:44:31 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0651873abso18218475ad.2
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 23:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797579870; x=1798184670; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=I7Lma3QDf+yJ3fXIZQUWLxr1nZ9Mb9caYgDGULshrN0=;
        b=VUOUc2CnYAYSJcoeiy4IFNobnomF/ezNOBHb1kdRoxx7OFLgGFZGNEjV3HYMcYUWlX
         QZ8Z7o7DEfCP1vkq5Sh2bdlrgcQyanBuDzZEGgEB2d2aKEkq/SbOaBTfeuGA/CpvICJj
         vps+bunVHiwFzCS/Fi50dH0oniGcS6Mtf46mBFHUfko/AlmuedQJLaJe2hKrtUKWxi9B
         0ev+uSiFqEHm6p/O+6QtEY9y9zlXQu6GXckDE/iD3WpAHXHC096q5R3dtGQXm8EvAQDy
         VGyHgUEaz43S4pyjKfwt9eI4gvh702rETjCaRY1OcvD6u7IgSrAlyx0VglEnao4FRlVR
         Bc3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797579870; x=1798184670;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=I7Lma3QDf+yJ3fXIZQUWLxr1nZ9Mb9caYgDGULshrN0=;
        b=sX8UG+I07uttBtAfkyGDiVak5qOPC3SxgXH2RztFlaWCwv3GBauisACh6YvqHEw5mG
         dvwPOLnpt79BCnuhIFEQ8q5Ebc0dfnm8W92J0pBKZ/THZJ0R2S2efuRhL7jPJE1OOZvF
         wHUQ0D4zECNodxp2CEMJKAuZeuK2QmUwHjrQPnE6ZCibsM/FKwPO+267ouiSM7z4Mk3d
         VM7zF+HTUF9klxzcmdfiATYUceiefAKzQgwgSY/SRxX+jklARgJk/OPE/+sYnSJwN5R+
         oFkxDpmRaeWQwWgONy9WZleDTGSS9tj8ExyO7MbxBbNxsgXNZdjdCiz+hABrzFPe2cMp
         qedg==
X-Forwarded-Encrypted: i=1; AL+hErEubNxp/f2TIw/jbWJH0jv65fn7Hj8rguT+iTCoJK6x9Z2LZbaFduxp54LBlnPLqk/qiBjvgtUpXeQ=@lists.infradead.org
X-Gm-Message-State: AB4q+uG6if6LuyISRVc04j3pvORY6yimwZqKV8GNyT2Cdh9AZnR2tF7e
	Da7eMXDlbeI8ys8YdSfD8m4womuNqHdTgCOQcmBUXm9mWbNdYoP3YA0bPe7+G8EXMdEuQjpvzhe
	UnRfJ50XXX2fn5PTU6z88tH+tFrUQ9N2KXOtB9K1pFsjJiUVgKOGWZKR7oOlkXFT53aUN
X-Gm-Gg: AZFdTZdIHWT8jPGl7FRPfRhW+F+mixFmTofk8oCi2qhBcnZjNO1hMNdUiKbzSN6+Tf2
	acNdT4IkgxZb31Zako3xzeTJw9ui7Tadr+bV4dHjlTbEajGdaCxPv0bdKmXwXXOCxf43KcFaBjs
	d8Ivc+7cwaz7unqXVjymOYVObBakCODp8bi5whyWQC0FIo7d/K2aOUYAE/MMAq0uSAzEGLUad1A
	UgGryuQCtt4915C4bBbFdovluGxq8n2+a2enNjqidYay9Pyr9yew1Ib01AFJSDU7CU6vCWjdr36
	grwkTNaupzge6UC5wnlPvgIZ08XlA/IAuizVHOnQFmCfpl+XnnYigfl4W8sIuqH73fGuUjS80Vm
	f22LROljedT4cnUW7X9/Kd7jHpfRWrloE4nsDoOLNLRiOQtDa8PWcWVBEcmgMpG1TA4Z7FERQx6
	Hy2Z5ilmNWmktDRR9q
X-Received: by 2002:a17:902:f64f:b0:2f5:35cd:fd29 with SMTP id d9443c01a7336-2f56b44dfc1mr12850645ad.5.1797579870432;
        Thu, 17 Dec 2026 23:44:30 -0800 (PST)
X-Received: by 2002:a17:902:f64f:b0:2f5:35cd:fd29 with SMTP id d9443c01a7336-2f56b44dfc1mr12850415ad.5.1797579869910;
        Thu, 17 Dec 2026 23:44:29 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f54d44129esm33757075ad.59.2026.12.17.23.44.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 23:44:29 -0800 (PST)
From: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
Subject: [PATCH 0/3] phy: qcom: sgmii-eth-scmi: SA8797P SerDes support
Date: Fri, 18 Dec 2026 15:43:50 +0800
Message-Id: <20261218-qcom-sgmii-scmi-sa8797p-v1-0-c16e2ca405b7@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIADfkJGsC/yXMwQ6CMBCE4Vche3aTthJRX8VwgHWKa1LArhoSw
 rtb9TLJd5h/JUNWGJ2rlTLeajqNBX5Xkdy6cQDrtZiCCwcf3J4fMiW2IamySSrTHZtTM3OMDjV
 i78WDynvOiLr8ypf2b3v1d8jzm6Nt+wCOLKCbewAAAA==
X-Change-ID: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        bartosz.golaszewski@oss.qualcomm.com,
        sagar.cheluvegowda@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
        hongmei.xu@oss.qualcomm.com, Jichao Zhu <jichao.zhu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797579865; l=2088;
 i=jichao.zhu@oss.qualcomm.com; s=20261021; h=from:subject:message-id;
 bh=Aln3wf2Jczvjp8BrgEZEy3QXWOhT3VX40odiJbPMyxQ=;
 b=MJzYb5gGZbYd1jIWu8ZhJZw0a9ruOsdPnB1a28deSeA0xQW9LUGYcrI91/9x/Mo5fEnx1ZfVQ
 yGfYfhbYtNWDxYDnfsPcd4E87xS8Z4JZGWsd0dR56kbiLWrEANZiTGy
X-Developer-Key: i=jichao.zhu@oss.qualcomm.com; a=ed25519;
 pk=1s8jEyvQad1T6Qyynddcck8l8aRFphzV1wjxMOmG4NE=
X-Authority-Analysis: v=2.4 cv=L/2I0OT8 c=1 sm=1 tr=0 ts=6b24e45f cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=j0S5Nvny_TmOyr5gw90A:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-ORIG-GUID: TxL3eTeoGargEDujNpTuRv-jFXFbqeMJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfXyHtlHHFRS9lq
 /zGqDmX1fbPQd8Vz07WTfqwhCMVuX3/2CmU5my96pRncDuCMIK7a9CCEU1H9F2Hq4djtnsm7C7M
 5mL/b4KGxuLUtkiqpvIZYSMd0Qdf7Q5Bn4WXDpLHIi66hjPFOVC1O1d8pVHKQZQ/f3B1AMuqTWO
 SDhFTTWk6MJbAM+hK5l8biNGEavz0/ic4qw/9P5FOQzzRowPUYj4CwBQ00o1ELJHYNUV94Ci0m8
 91+iquwN9KEBOC+BlZB57QSWlI+wKDuzgyUCHvqqGqumZKkj4HAuiIseoinFGR/x8OfAsi5Cdh/
 W6w5ufs17vfkPrcJnxhuduU7QKJcRC2lyeBEe6myyAoml/95/dVmycfsgo3gMmXRAbdcd7D/W4Y
 LQqQnAq4wyngE8e86+IyV2LdaMlNxIGF4aPzgWlw2k4F4IvHTxWHokh7guhODSKtO660on9I5+V
 UAlVnr8y7P60EkxL1CQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAzMCBTYWx0ZWRfXxM7oze5VJzQ9
 e7gKQQ8ZK0iIrAaCtkcKqOl8VQSi+z3ExbnA+/1kB0W3YtFkIYAeYu8rriKSf3yEMjmeFdfB3/E
 EPRytHhvxyVhMhSReIVFWfWFS20PLHs=
X-Proofpoint-GUID: TxL3eTeoGargEDujNpTuRv-jFXFbqeMJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 suspectscore=0 malwarescore=0 lowpriorityscore=0 adultscore=0
 clxscore=1011 bulkscore=0 priorityscore=1501 spamscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180030
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_234432_236061_CC6786F4 
X-CRM114-Status: GOOD (  15.91  )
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

This series adds SA8797P support to the firmware-managed DWMAC SGMII
SerDes PHY driver. Unlike SA8255P, SA8797P supports only 5GBASE-R,
USXGMII and 10GBASE-R, and has two SerDes performance domains, one of
them used only for 5GBASE-R.

Patch 1 adds SA8797P to the existing SA8255P DT binding.

Patch 2 moves the driver from OPP to the performance-domain API so it
can handle more than one domain, and describes the supported modes of
each SoC in a table. This changes when the vote is applied and dropped
on SA8255P; see the commit message for details.

Patch 3 adds SA8797P support. set_mode() takes the domain and level
from the SA8797P mode table. Moving to the other domain while powered
on isn't supported: on SA8797P the SerDes is connected to a fixed-link
switch port or to a PHY using a single host interface, so this doesn't
happen in practice. In USXGMII the lane rate is the same for every link
speed, but the firmware scales its bandwidth vote with the level, so
the level has to follow the link speed; this patch also adds
set_speed() for that.

The users of the SA8797P modes and of set_speed() will come with
SA8797P MAC support in the ethqos driver.

SA8255P keeps working as before. Tested on SA8255P with SGMII and
2500BASE-X: networking works, and the SerDes vote is applied on
interface up and dropped on interface down.

Signed-off-by: Jichao Zhu <jichao.zhu@oss.qualcomm.com>
---
Jichao Zhu (3):
      dt-bindings: phy: qcom,sa8255p-dwmac-sgmii-phy: add SA8797P
      phy: qcom: sgmii-eth-scmi: switch from OPP to performance domains
      phy: qcom: sgmii-eth-scmi: add SA8797P support

 .../bindings/phy/qcom,sa8255p-dwmac-sgmii-phy.yaml |  45 +++-
 drivers/phy/qualcomm/Kconfig                       |   1 -
 drivers/phy/qualcomm/phy-qcom-sgmii-eth-scmi.c     | 283 ++++++++++++++++++---
 3 files changed, 295 insertions(+), 34 deletions(-)
---
base-commit: 495f98f8dc61da7c5d9ad11ac7d07ee2cd2154cc
change-id: 20261203-qcom-sgmii-scmi-sa8797p-ff0e4efb1c1e

Best regards,
--  
Jichao Zhu <jichao.zhu@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
