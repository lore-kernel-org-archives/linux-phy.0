Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39F39606A336
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 17:15:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Wvvh34Mn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DwOLxR4d;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DBCdARqp
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=mdyHmHBr0xU4y4AdeUskSBOsl+9q3MRoBid7EwyWPKE=; b=Wvvh34MnHtOfz81VVHqrJsDlZ+
	29rNv/QoVEhN9tNKThEtCM/mM/6QfVMTWHUHJuJbLztwBpN6Z6Uvf0d6iERdiYR1f+slomMnM9xLw
	N4wUp0k1008PWebqme7fKJ+gCG1vZPPPyrdaorW4vH2CIxwDr4Z66Nr4b2bup00rWA5xp+oGGFycG
	Oph9sn7/n0t8IIlxSjzAqVdtbtAANnSz6g2NOvfttgoYDmlqONwEA6/Jf5mx4fb69tr4SpO4qSEQI
	+Ko7K2mOCi1RNpy5ur5xYYZTNP4PnRM7bkPuFoaAocChiEzYwudXq+KKJxAMfoOxnXkFNqpIU8Y6P
	a1TaHpZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW7A-0000000BFRo-3pT8;
	Tue, 15 Dec 2026 17:15:00 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdW74-0000000BFQ0-01F3
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 17:15:00 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwopY1802387
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:14:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=3T6YGtxNC73jkp0+bWBV3G
	VU7FxPSVCgxwfo+Uw31Q4=; b=DwOLxR4dAj2ba5eAxwWsRds39A8jsy2HD8cWgb
	HTeZNbrGPtedZ6qm6DCvpe/aFXZUmmKbGxCayCAs2lJ/vvU/aD3MUJPiEBDtOLtv
	C4HhZEibdN/7ZEHLlvyoqO8QDdd+TA7oeUbl8IzgFP9c0KJKg7S4mwYSEU7NYFcA
	Ae/GcdNFVZ7r47qxelRKRM/i59qajav4au3nFvrcF9IuLam86/U97wi/om8ikJSZ
	5OQxPFYYm7BekCI3lOzggJSz/CSKCLR4lzqA28vT5+c2hTGva0K8gSMon3HIWgb3
	eMg55HFDqR+/+z9aHFdn2KGvbnqLu5EEi+UwXzGn/QO2dpOA==
Received: from mail-ua1-f70.google.com (mail-ua1-f70.google.com [209.85.222.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuf40m7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 17:14:53 +0000 (GMT)
Received: by mail-ua1-f70.google.com with SMTP id a1e0cc1a2514c-9997828d6c2so213578241.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 09:14:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797354892; x=1797959692; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3T6YGtxNC73jkp0+bWBV3GVU7FxPSVCgxwfo+Uw31Q4=;
        b=DBCdARqp0Dohq6RbdTasJixJ5rNhzgMdWWJ3P8E4K9R/EeNwQD++Gc/ZU6TlgzsahQ
         hDazN/sOV3Jk975/rBQvJeCEmFgOaA63yMYQwNu+TpU8JixRoCdFTGiQKnwk0Ay+e6s1
         OG0Dd9ks43LAMlblERHNGpqMvflbp/dTRG8OrcQRG0KTZP0aEFovt+0UmfFjgwMBbwn9
         r8CksmVi/PUZ26G/0L4SlOQYNLN+hmnA+PRlB0PSTPSBXyTNGEuHehE2y/0oZnbf2NUh
         ZRNFr3bOzp3ZLZRI7MB8kqgXlobbWLISihPuZn/HiJMAZ/HEdihBVAIMjSK7VXoqhdwx
         /S0Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797354892; x=1797959692;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3T6YGtxNC73jkp0+bWBV3GVU7FxPSVCgxwfo+Uw31Q4=;
        b=AAgqAHS/M7olXN+yuY6m11QCgs8plvL86yVRUgPUntVjab9gm01PyOjsAi55NOWbLI
         XAlXIWPvtM2VYhjttf8qihS/Mi0yf03yJxtR+tkDojsK29MB2bIxsOLbj+cSHqiWByV4
         YV4MJShVfe1iFq4yN1FTrJhsvi5ufq7iRNuzs/SZXVdxHgbueOENaVh0CPSpINL68rcc
         2D0eqIxXhIfOAORMBhrU7r339X0P87U+oKmyby0ASZTQsFkAv3m2lPG/rUO4dMuoG+dR
         eGvaSlvuleZB3rr1N0vCiMho67kQksEOBi2Soad8KlltYcZ5CAd+mHkgr1IelO6WGPDw
         9Esg==
X-Forwarded-Encrypted: i=1; AL+hErFjHvqRjLHfmgEc/4pUQnht1EfMw5/OxyIBuD45yzCrSC63mPPp1GXtQGWQVXRtJjO/oZzJ/GV6X88=@lists.infradead.org
X-Gm-Message-State: AB4q+uFKeBKHe7aX09NQxruTWn03APWUkrn33v1QM834DHmzRj9FYiFS
	GH9NR5Z/gUuxMf6cieFpc7XgMPL6iLdiueA+aFIi5D6RIFx78xx2oKZ+z4qEQ0BoJZQ91Cc4AwT
	018ImyQW4SQsS3fQFq5guxCCuhMkoxUldL3PoIom9e/yHPmUPMDa1i9ciNFtBbhKUL1DE
X-Gm-Gg: AZFdTZcQ59jA+XneJBQE2mGPMqZAKMlV2gihkBgtIshEeoLvX0MiQBmIAznRJrm14L0
	FKMyCIsOmR5Vpf1SZHx8XKkoXXV/TLC0qIsLbyd94numiA36f+LVKhRLyZgXzDrhFl/Jca3wO6m
	uj5jcXazbqt0vyf6sQeEY2pUi4HnGgJZaijeEIUEXvGvrX0xCehfKs3fB5TEoNfRQW6xq+OQvNa
	egmO4m3vqnQOlLA+aMvUdk7KGBzoE0mmLBxa0C0D1oQj3VNNGLINyY7EJ2ZQnzRFdikSFaxgx5D
	CxUaaKRQBNjDjNQYNNKSoQYq80SXYBCEUCu4bOjXyEe3ASYYpHycSomWrF8kW0ZhToFi7TUkssg
	fOW4MIkrjWsBx/k5em18mmyGYVfKWEw9rAB3CH8tvp3mWxP5aPXF0vELrTlYCQ2Yw89xoUT6d/M
	SBH4iRyB9BGfWeB6szSzX1Lq1nT38QYSoiiS9asIsIChXKncR4BP1Hv59Ca0nMzC78DcODDHUP
X-Received: by 2002:a05:6102:809f:b0:7db:94a5:9bce with SMTP id ada2fe7eead31-7dbd0391d49mr64830137.17.1797354892264;
        Tue, 15 Dec 2026 09:14:52 -0800 (PST)
X-Received: by 2002:a05:6102:809f:b0:7db:94a5:9bce with SMTP id ada2fe7eead31-7dbd0391d49mr64812137.17.1797354891731;
        Tue, 15 Dec 2026 09:14:51 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c540272446sm599808e87.10.2026.12.15.09.14.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:14:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 00/14] ARM: qcom: enable USB3 (DWC3) controller on
 MSM8974 platform
Date: Tue, 15 Dec 2026 19:14:38 +0200
Message-Id: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAH51IWsC/3WOwQ6CMBBEf4X0bEm3UGk9+R+GA+AqNUKlS4mG8
 O8WNPHkZZI3mZ3ZmRF6i8QOycw8Tpas6yPIXcKatuqvyO05MpNC7oUGwTvqtClyHqjOuFYGMqO
 0gdqwePLweLHPre5UfphCfcNmXDu+CY9DiDvjL9ZaGp1/bU9MsLp/9ibggkOVFwiglZL50RGlQ
 6jujeu6NAorl2V5A0AJPIjWAAAA
X-Change-ID: 20260810-msm8974-usb3-8591395891b9
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2986;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=xtphT9ZJ7OOWBW3JH05ayxewYQj1psZMQMcBBuruk5o=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7ZiaQNToSx35MLQ4PIrbuVPPS6vVY9jOFnt98pTsO5N0
 vrdQo86GY1ZGBi5GGTFFFl8ClqmxmxKDvuwY2o9zCBWJpApDFycAjAR/xb2/z5Js5Ub9R9dbd7P
 oig0Yd5j8YZjNaUPNd8XsCV/us0a8uDFHwcheb3T30Wi1LeeWXBexkRlFnOtCEejvXBZUJG2pfT
 8h3qh86Lf+H/LCjJ4ZBi/PuuVpuwFY+lXKyo9q53239Fa9kp+2wWhFOsv9R/nX2Pi/JeTJ/3TXW
 tHlXadYQxLe8o2XakVU3ZETos5qFbfMjfWo+Ma3y/1JykeotdKF87ILZRt1z5wyfPvpYuSmmtnt
 J9oYPXbs13t/azWtH5L1ktaIT5KQIcef/TjuCq/9PuF2qZHr/919g+83CRbLXhRpJKJfXKNuGff
 iROnuye03ru7kPkwY9UtlV2vZ883Z/576mp6WmIlszAA
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Authority-Analysis: v=2.4 cv=cuoOAF4i c=1 sm=1 tr=0 ts=6b21758d cx=c_pps
 a=R6oCqFB+Yf/t2GF8e0/dFg==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=BZTAo4Ok7zK7zmiXgmoA:9 a=QEXdDO2ut3YA:10
 a=TD8TdBvy0hsOASGTdmB-:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: Qs8AVciZjjKbbZTK6WQ_5-LUmRKzntMs
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXyNL5o8eLQsgf
 5hbmoZ8AAqRt917599nQrAj97l0cymy3k7UPVOYiHAQpCUfUN64GSZ1Ta+3avr9eQFmB1CSDC8e
 rJ8anLE8PDhFWQOvGGNn+vJNjkDuqbcmcuZu4TQ7tg4pd+gJyfU9ZAKwNbkcpVnCO+s0ahurk2o
 1SCtmpx6lWx911Dq8NZPl4FPwxLyM5VDKOw/xB2+n1LA66cRP4AETpkqf0WTxojkFZkiZxKKbiN
 7V8GfVSRlVTAPTfS3GKC0oTepYvahe42fmBhEvp7mpSYLLgPaBbIE6RLYErBu80X03hKhoeDgI8
 uTMDyFF8n0BUTz+V+0DPrUVOQ66boEofb/xtbqXzYIkLplLt9VVHuVSEezRg68lO5wBh8+ExgOB
 zjk69cGf2wUesX1jO/w0hQw2uMhcsZuTiumz8SLlaVADpDrJ3RYfu1DqWbE5GwW7cqQ9Uzc9vCz
 CrvKnQqVckD95gYE2Sg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OCBTYWx0ZWRfXzSuEH7WQC385
 gzqnnUl6gmBUvO2PFN/DrxcSRYdTlYytOvKEcKFQ1QPVVzVxZ1D9nJrBfN7UAi/i/CULq8y9B9O
 s+gPMcvijm+hflklwZ2yZTWXawofenY=
X-Proofpoint-ORIG-GUID: Qs8AVciZjjKbbZTK6WQ_5-LUmRKzntMs
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 adultscore=0 bulkscore=0 malwarescore=0
 lowpriorityscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150068
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_091458_216814_8690AFAD 
X-CRM114-Status: GOOD (  14.98  )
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

MSM8974 platform uses three different USB hosts: SS DWC3 and two HS
ChipIdea (normal and HSIC). Enhance qcom-ipq806x-usb driver to support
HS and SS PHYs used for the DWC3 controller and enable USB 3.0 host on
the MSM8974 platform.

Several fixes in the series change the values programmed into the PHYs
on IPQ806x as well. They were tested on the APQ8074 DragonBoard only,
testing on IPQ806x devices would be appreciated.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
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
Dmitry Baryshkov (14):
      dt-bindings: phy: qcom,ipq806x-usb-phy-hs: document the MSM8974 HS PHY
      dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add MSM8974 SS PHY
      phy: qcom-ipq806x-usb: fix the SS PHY TEST_POWERDOWN bit
      phy: qcom-ipq806x-usb: power down the SS PHY on exit
      phy: qcom-ipq806x-usb: fix the PHY_PARAM_CTRL1 field masks
      phy: qcom-ipq806x-usb: fix the SS PHY lane override field masks
      phy: qcom-ipq806x-usb: disable the clocks if SS PHY init fails
      phy: qcom-ipq806x-usb: don't ignore errors getting the XO clock
      phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db property as documented
      ARM: dts: qcom: ipq8064-v2.0: use the documented tx-deamp-3_5db name
      phy: qcom-ipq806x-usb: add MSM8974 HS PHY support
      phy: qcom-ipq806x-usb: support the MSM8974 SS PHY parameters
      ARM: dts: qcom: msm8974: add the USB3 controller and its PHYs
      ARM: dts: qcom: apq8074-dragonboard: enable the USB3 host

 .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml      |   6 +-
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml      |   4 +-
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts |  61 ++++++++
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi      |   4 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  65 +++++++++
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c        | 155 +++++++++++++++------
 6 files changed, 246 insertions(+), 49 deletions(-)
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
