Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8839606A33B
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 06:09:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ovn5J/ee;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jos9MAR1;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=F2RkADGP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=KVj9zS5ONxvgRnfJQzniXdimXI6Poa1d7kaUNW6q9Rc=; b=ovn5J/eeGhK4FZ+tJHh5o5fe56
	cTJA2qWOiVPhRCNxp+lcW/rXjaf50l7sqZ3mIf1bP8FCz09BieNu9YPrCIR03KhQELg+y+id4w9a4
	XMcXn3hNruPPC8Ty5TsOk2ZdZ9UIf1MgY/zukzg8eA6Dd4BifizsG3m3CW3J5oeNfUDtHp1WovPjB
	lGHQEIh4Cj69iIbk5731UvmyU8icdbB8+8fGJBKRLW//RwmMS9smN2WsWe+2uh3Kte/hLLoUTVsC0
	6nAdFyzJblwQJdZqHewd9LodiZulPqhfKwi2njAfmLzTURFLkVZEtf0txXX8R3IviCCpNo8cswXUY
	bpxP8SiA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRA5-00000001HkS-2wKU;
	Fri, 18 Dec 2026 06:09:49 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeRA2-00000001Hjb-0nLU
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 06:09:48 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3b6KG1305238
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=M8BY41HYiooUgUrNJehCCy
	k/LFaGjI1TC84zeMgD+UY=; b=Jos9MAR1NLTsU8mk7/5cVmul53Lyc/1rCKIIGx
	+ahYyMvkVkXbj8sQTsm1Nmb6QT7kqMoSihz/fwnawUxI8+0qOItOyWPVxDcxh6b2
	bXciim6JQDsvdtXCJgL1M6wLEHK4Rwv+VkFeOJVzof1K3EDUnb2MV/o43kmxo8i0
	/xmoRN3TdrXgc2MMP5yiX7KBQa/d+2dHRnXr2yun5CAiPtYx+aFD9rwPoZQWvFPy
	aHdtht90Pd8xkoYBY4nScbLh1dM8UvLeOK3QYyNQlxQvruDTMxRXfFJHL300AqD+
	vPOW6Oawqr8mh63G0sapdkSpxrKIBVmPsfsK0LkzjWufqBMA==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a143t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 06:09:45 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-923f23c7782so32740306d6.1
        for <linux-phy@lists.infradead.org>; Thu, 17 Dec 2026 22:09:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797574184; x=1798178984; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M8BY41HYiooUgUrNJehCCyk/LFaGjI1TC84zeMgD+UY=;
        b=F2RkADGP1wIYEqUpyuT+D/O/zlNF3F6BMAyIaxmEsK1zM1GhgPQ5TGv6u3zlP5hp95
         AnBcWbqH8TR6v9Vxya7kIXmftHgZKnmMyLjLoj0hzTOGjRbvqR3uY79KMYY+bMn87KP2
         9+nYRx+FW70C9yAfElTsb69SJCQahEb/Caffy1p9w/g8A9hQ/qTLcV/B2VUSB6ELO3zx
         eqVz7sYOj59UCKShXLxIkJgXsP0U8IM4abv3nnHsq5At9nKtuCLInx91m5S6Iz+nIiqw
         Rbo/8EU38Gvnb8tyMoaHpiHD/ES6UU5cxVM5A2SqWDrA/McTCHhSfy8jhKLVEiHWmoJ3
         Wdcg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797574184; x=1798178984;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M8BY41HYiooUgUrNJehCCyk/LFaGjI1TC84zeMgD+UY=;
        b=nkTg3/8fXtPpTaEpDCkHJM3HGxAFVSaCfRvcEyxBhGiakulEzW2XvtBeMlk+Gq1F6Q
         c09Hh8v+p5wFD64adydUIMTGnz3yeFLBFIdcRY9UXJdGmJiUJan82TxFa7qxRNLI9dsf
         Cn78sgsxBPzBAOz8Ky+byY8cEkFgrj4z8bMt2EVpAG/ZTLuS62PMFNxQiLjJKspRONbU
         4vbBdjgDKYHQ64cF3BgSB4Dy0OriMcteEWQB5VePd6cP5b5RCQDJ6J8mgl8bWxaXFJkL
         t3st1pqcD9jBIP+vj0XNNXklIUwwEkWU0R4oc7/vtki8azfeAKlEIQBHz9Rsr9qrOibf
         2Ybw==
X-Forwarded-Encrypted: i=1; AL+hErHpKAOfcnGwBU2PeSwG6lnyZBX21+n+X1UIXOMO8uyME/od6IvMk+L1MrHc5NjaRUmCwq9Dk9CB544=@lists.infradead.org
X-Gm-Message-State: AB4q+uG8wOy9NidhyEN4kCIypHMxvSgtRB63aXbXBCju2douexzkjZ7o
	M3U/OTVFIgFiKykxyiOo8Q/7XrItHAWpng6z+7eRw7TrQimGsXy9TwzUoZiLPoOG5G15COxPbsI
	cdTEUYqArY6szEIxEVpUvOt5zcOdJvU+Z3GwWieF4mBkBv93J74lIn1vHgfVWIg9aA5KD
X-Gm-Gg: AZFdTZffPnUkyLpuZeHmCipHI6mSWs1nZI7sqCG3z/YuDZJ7NMtcUziE41biRKHiWVH
	uRWxCWcIVI+s2SebxAtu1gJfVW5FO/kVnglrFZdeirjp3vaAb2WCnV2c+4HbGE9Ol7uOp9rbxTV
	d7rUTnSPOAdd85usvjpMDrQsj1+nCrRr04OsK3qhpGHJlzDbY1SNClL5pWZFZmZZCSZd3DT/Hju
	JOUAo2PG49ExsoWQnJ3NuosUBsdxjkNcpewqZt8cJcdWJj6n5b2h4Ld2fPUa8+SfcsLBqt8QlDA
	1RDuDneOOrpou2ZNLHAVS2OBJt9sSHGlzPvITWK32CG5qM+s0lUjiOKbBPcuD0pkHOj1+A2lu1p
	hOuiPiOLkDpMgxDdAB9439F9vnfE6ztqKwpPJDzX2V4ix6tWl9ftp/Yj2stYcF4YJpB23j4vTYX
	F0fN9LKwcNWGcSo1/+R4QoQ6NH65Bfol8WrHUGUBZoaQXzvMpbYEnLGClANWzRbAxx4oJKNrBZ
X-Received: by 2002:a05:6214:1945:b0:91f:2208:b68d with SMTP id 6a1803df08f44-9245336fd80mr90524516d6.28.1797574184327;
        Thu, 17 Dec 2026 22:09:44 -0800 (PST)
X-Received: by 2002:a05:6214:1945:b0:91f:2208:b68d with SMTP id 6a1803df08f44-9245336fd80mr90524316d6.28.1797574183871;
        Thu, 17 Dec 2026 22:09:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043ea42sm2219398e87.78.2026.12.17.22.09.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 22:09:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v4 00/17] ARM: qcom: enable USB3 (DWC3) controller on
 MSM8974 platform
Date: Fri, 18 Dec 2026 08:09:21 +0200
Message-Id: <20261218-msm8974-usb3-v4-0-c57330e55b5e@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIABHOJGsC/3XOwQrCMAwG4FeRnq00aaOtJ99DPGyz04pz2mxDk
 b27nYqK6CXwh+RLroJ9DJ7FfHQV0XeBQ31IwYxHothmh42XYZ2yQIVTZUHJiivrZka2nGtpyYF
 2ZB3kTqSVY/RlON+55eqRuc13vmgG4zkR/alNd5r32DZwU8fL/YkOhu6fex1IJSEzMw9gidAsa
 ubJqc32RV1Vk1TE4HX4MgCBvgxMhibSypVrm5X4x9CfxvTL0MlALA0aICrI/jD6vr8BIMrw414
 BAAA=
X-Change-ID: 20260810-msm8974-usb3-8591395891b9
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=4596;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=c8ad0yyqO544jheXTJFrvkdD6D3nuLSc33b2wj2DCZA=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJM4Yl6W1DJrF4oVPNse5cGeo88PGIaLuMebKV
 29GADvLhmWJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayTOGAAKCRCLPIo+Aiko
 1ZpqB/wMi9GgM0ccu9OTi3L00tqv4EOhO1S6IFZDQLW5mN/rWG/7vs5ZMG5G/pOTandt1b1qXzU
 lD7ECf4CiwAtYLfaNdE7fzj85alDk8ZzHOaHaZmj/cbvDSTB3iz4pIazbXBx4V2u9R7jNMVURyg
 iKxiY8SzDucj8ubZdH1DPKkeJOVxzSFDVwsZ8r3COLAByeBATtFXhNn4Z/Gyrb1ewHZLn3Piv9y
 7H/CuIKwhLQ3KIRfGGP+RRtE0IHwUGDRsAKUR9Y47aWYbgWWRodjY15S5sP3nPM492vrerC3vB6
 g50+dBN3pseR2NroyvQXMpyhJuzhWv6+ee3HnVgUlisW2Ju+
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b24ce29 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=N0B8I9yPEnN452NmqRYA:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX+MKkDO0jhOVm
 SSsSZ5PtpPHkG773WeLoUTUrLVbzs96D6EV5cBeo8ZkAb8vivnBb9Q4OCyG5YKYXI9X5IZFrqDj
 okOG3AZreeuWEqyd7bHPgxZSLHLyQ/wlvOhT0kzDtWFMmGuSIiA+Xu8RX4iCuQr7SxMRfaI8Cjs
 u/tV/QyQZWOIs2Gkmd1MV/3qAmyIu082C3SKNtpwRKfj/W8kkLyJwteXCfP9IOyUelvPTc2TCNb
 1bkg53J7FBwFXX6g5puHwijBjt+K1UhqJXPCDtROp/J4iJVb+dTmJXVARPxyNDknokUeGqQeMsy
 7I0lo4Nh6fCWRkq/MJZWrrAfIHAfB/qhvQ5GanhEOPrbMOXLyjMVONDN1Z0MhwlVe9+EaZA8v00
 6ieSlKFvw2qGM9bMQSAom4cZKg5X8bB+F8p4fQfPCgZVPV36z3XkHg3+EuomjxpTEQgSuVKS3UF
 WjmhhN1471nx9w5Xf4Q==
X-Proofpoint-ORIG-GUID: -SnpaNoAmgu2-axDPE41LNY4bfL1bfzM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAyNCBTYWx0ZWRfX3o9wcKaGqjk8
 27M6K0itx9NLEdV5/3Kk5UHEcZPOV9+98sfQ5pz5B0rwXarkXLlHRpwvMD8LJztWqs9BAsIXTO0
 UDvVm44/5YY3XzS6Ruagn1UAJuFGLR0=
X-Proofpoint-GUID: -SnpaNoAmgu2-axDPE41LNY4bfL1bfzM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180024
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261217_220946_244366_22682560 
X-CRM114-Status: GOOD (  16.98  )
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

MSM8974 platform uses three different USB hosts: SS DWC3 and two HS
ChipIdea (normal and HSIC). Enhance qcom-ipq806x-usb driver to support
HS and SS PHYs used for the DWC3 controller and enable USB 3.0 host on
the MSM8974 platform.

Several fixes in the series change the values programmed into the PHYs
on IPQ806x as well. They were tested on the APQ8074 DragonBoard only,
testing on IPQ806x devices would be appreciated.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v4:
- Squashed the supplies and reset into the binding patches adding the
  compatibles, dropped Krzysztof's tags as they changed (Krzysztof)
- Added VDD_CX power domain and performance state to both PHYs (Konrad)
- Allowed the PHY reset on IPQ806x (Sashiko)
- Described the MSM8974 PHY clocks as the QSCRATCH register clock and
  the real reference (CXO for HS, diff_clk for SS), dropped Konrad's R-b
  from the HS and SS PHY driver patches as they changed (Konrad)
- Added a patch enabling the QSCRATCH register clock around the PHY
  register accesses
- Allowed load setting on the L6 and L24 regulators (Sashiko)
- Configured the PMIC reset GPIOs of the USB3 devices (Sashiko)
- Did not pick up Abel's v2 tags on the SS PHY init error path and the
  SoC USB3 patches, both changed since
- Link to v3: https://patch.msgid.link/20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com

Changes in v3:
- Described and enabled the MSM8974 PHY supplies
- Added the GCC_USB3_PHY_BCR reset to the MSM8974 SS PHY
- Powered the SS PHY down on the init error path
- Sorted the USB3 nodes by the unit address
- Moved the PL2775 and AX88179 nodes under the SuperSpeed hub
- Described the Dragonboard Type-A connectors
- Dropped Konrad's R-b from the Dragonboard patch, it changed significantly
- Link to v2: https://patch.msgid.link/20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com

Changes in v2:
- Rebased on next, dropped the applied DWC3 binding patch
- Used enum for the SS PHY compatibles (Rob's bot)
- Added separate MSM8974 HS PHY init instead of changing the IPQ806x one (Konrad)
- Dropped duplicate define and forward declaration, used GENMASK (Konrad)
- Stopped writing LOS_BIAS on IPQ806x (Konrad)
- Programmed only the PARAM_CTRL1 fields set by the vendor kernel on MSM8974
- Kept parsing the old tx-deamp_3_5db spelling, updated ipq8064-v2.0.dtsi (Sashiko)
- Added fixes for TEST_POWERDOWN, lane override masks, clock leak and XO deferral (Sashiko)
- Added CX power domain and required-opps to the DWC3 node (Konrad)
- Listed one item per line, added blank lines before status (Konrad)
- Dropped review tags from reworked patches
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb3-v1-0-1a47e1185524@oss.qualcomm.com

---
Dmitry Baryshkov (17):
      dt-bindings: phy: qcom,ipq806x-usb-phy-hs: document the MSM8974 HS PHY
      dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add MSM8974 SS PHY
      phy: qcom-ipq806x-usb: fix the SS PHY TEST_POWERDOWN bit
      phy: qcom-ipq806x-usb: power down the SS PHY on exit
      phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1 field masks
      phy: qcom-ipq806x-usb: fix the SS PHY lane override field masks
      phy: qcom-ipq806x-usb: power the SS PHY down if init fails
      phy: qcom-ipq806x-usb: don't ignore errors getting the XO clock
      phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db property as documented
      ARM: dts: qcom: ipq8064-v2.0: use the documented tx-deamp-3_5db name
      phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
      phy: qcom-ipq806x-usb: support the MSM8974 SS PHY parameters
      phy: qcom-ipq806x-usb: enable the MSM8974 PHY supplies
      phy: qcom-ipq806x-usb: reset the MSM8974 SS PHY block
      phy: qcom-ipq806x-usb: enable the MSM8974 PHY register clock
      ARM: dts: qcom: msm8974: add the USB3 controller and its PHYs
      ARM: dts: qcom: apq8074-dragonboard: enable the USB3 host

 .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml      |  54 +++-
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml      |  51 +++-
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 172 +++++++++++
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi      |   4 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  73 +++++
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c        | 322 ++++++++++++++++-----
 6 files changed, 590 insertions(+), 86 deletions(-)
---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20260810-msm8974-usb3-8591395891b9

Best regards,
--  
With best wishes
Dmitry


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
