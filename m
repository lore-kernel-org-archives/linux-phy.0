Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF64F606A322
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=eUxKPeHa;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXEWCK+P;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MlDCgPGi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=RC+LH1WhgTox3nm8Yh+FGkpXeet1++lFBQRhlVnos48=; b=eUxKPeHamex5bFub+QBuDnWx7W
	Y6lohJpIya7+3z9jx4bgfRq9/ZH6Jf+9Oqq2DbxhMws1eWHHusmP7qDHmnSbybecTXKJPSGhlP7Z5
	AEOx6JoHexCqJcJSVs89+tYJx9jv5X+yFmJH2fKY9TfTMxxNx6D894RwUybVjk6td5LQ/Rr5YXKxE
	2p1N3hZzzM3+Z0DMvGUv4o9jXwWnUQR3/gv/7oUkiSECDF9+D0DegQMCHlAGnX0JpZxW26NbwivRl
	pWwzGzVyEGsSaP1xkDSgA7gZ05qm4/g0a4CUaCKGxJvX5WqTTtVoO99AworeCbFlsJeIosmpyuh7O
	+B5LWSwg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcql-0000000BwJx-12RQ;
	Wed, 16 Dec 2026 00:26:31 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqg-0000000BwIy-33n4
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:28 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGRAx3683983
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=KpLEMwMHOPW5p78WA7IhGr
	xYp4FwnsdwZPbfXXELqPQ=; b=TXEWCK+PuFoRdOoBbuLUZHZq+nMmBL6Yp60ahu
	eYj8Q+0uJu2L3Q/mKfc94xvUcRPrVoG3xsxBHDfUMDPIp994UZkpGL5HEFmIaGDu
	pw3k3gfPVuW4dKkqee9XUy8lcSBzuEs8FeFwrNBRyWtWTGcJdxO8wwHY0TjmNLp8
	p0hXYKIssrlv4Prm01a9WIcj3qf/TMwdFbt7u+oQPSl3n6LvvgRcGuzjnyxKRLQ5
	fex/0X5G073SbBI330JLkkZO7xh7Vomx3fUduW3WTvWPwVbBqhgtySuY8XmLKCDZ
	v756mOrSBru2MdD2W03mYPRooRGLbyJOxcXzEOOBvi2dArdQ==
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com [209.85.219.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbp58wjh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:26 +0000 (GMT)
Received: by mail-qv1-f71.google.com with SMTP id 6a1803df08f44-923f23c7782so26711036d6.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380785; x=1797985585; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=KpLEMwMHOPW5p78WA7IhGrxYp4FwnsdwZPbfXXELqPQ=;
        b=MlDCgPGiQsFMuQ8m5Pn8waziINWL4DGMD8Bv8FjE1S4Y9MPw1S+JpDJCSayEFs4VhY
         p0+ZRT8hZaIwJM6UJrpJhAXX/ZBfPrPxdkvo5aHUNLuBVHIg7t6Revy9UVferyIYm+3Y
         0vbOtmLysGv6hnQzh4ZmFY+mNjD+ILQXIKSeaAOaw5/139R8rKjZzzxhMJDLXq5XJi3Z
         InxTXq/CvQQq/o61SkJxNucx8lTHitjGJsB+d8Yns1wXqVS3dyd+8gBOM/am/k9oBTmU
         PuD3tj+eWy+ul3eZSgTO+t1HoiPItzrqoh5b5iXtbqh6EsgCM1ofsA2/qRFPM0rshZUI
         /qyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380785; x=1797985585;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=KpLEMwMHOPW5p78WA7IhGrxYp4FwnsdwZPbfXXELqPQ=;
        b=2VyiL4CN0RtS99awX4xpqfvNdSmkdqClUCdT/nbORDfFRBqV4QWzF5DlYqxhz/r5fP
         9AzpOgqpN2d0wq0kJRV/V5HPSwtI7owvCRDxM1ta9kBvgmiLTL63W6uvrarrYL+Ms1n8
         lqYHTw4j74EN3811YiWb2uWY/i2B1GAANoUf4cdzKfLeIPfWVn2+3esO/7jTaUVPVG1U
         5aj3l4ZOg29D57flYNt4qMD8IIoYZ5U+1DoGEEhHtpFe7QMg78x55ohPoN1jMJPGEU5z
         ra++L/gV2q1mhYe+ypzT3A2yHtQmJDtUK0q5AlHFCWA0Xvv0eSBViHERwzFSjK8Ae/Eu
         N97g==
X-Forwarded-Encrypted: i=1; AL+hErGhC3xFG6fxlLB/1OV8zpbgQ1qW5JM3LxQ/dU7AW3Cpyyd7JN49Gu8e4s6ZpBt8wCRBWJ8QPlQQsJw=@lists.infradead.org
X-Gm-Message-State: AB4q+uHiVY2Yj8FlsKEiJ6Y7cI0y2ggo1IZOV9/00DjnQdIenRfQOrzH
	wdA0ulqoVkVCEvm5kWshDIbDtToEH5ENLuOEpERVGtRiSw5E9JT1H+ZZjH8/FawViex/SVRUxtQ
	hDFjHH2f3tS7YDP+1FgY/bvBlCIJVSzXOJ8cihVyjq0Z9I/WTngF+WPI9NmPyish45A9d
X-Gm-Gg: AZFdTZcDdBJJAQKQA8pbKwrj4D/H2x0t6vhEubhOpsTWRpf0pzh+pZmYd/4ZCJFj8B2
	lxE7mYp78dcfU9hBANx+7avfPaxBLHaezOc1x+oNRIyB4u7qnPdTveQSzdwKZac3ccJeA720ZNX
	7jQvf82oD+y/6z//+hakpLRJtn0Zle34raxvcjZ6O3THgb0PUiMF7n0WaME7tkSLilqtImbB2mF
	MRao3nOwl/uYelh7FAIRFBhPs4hvua77ixEI8VK6lZvXNsgdvmPLIiQprW8S+amTC84uU7EVKf0
	BsSGhnMa4zeUIuSe5/5gkNsYLi6LXhj/pA71l230xpwDlG8vGUgiC1+F1EA3tV4zNCazDj0HeEL
	0svgQNts/haW5aXpQdJ4ojVWYsyL2RF1aGVkYnd9a1Mw1S2bih3F5NC7kGLUFpBMlM+RqfQAlox
	dFioaix+T2eqPSIYEIgaDcS/4gzOVw4fEFWXdpksoXlsOYyYVg/QzgAvTzkM0D2hfoh0R8F0Jn
X-Received: by 2002:a05:622a:649:b0:55d:3350:d260 with SMTP id d75a77b69052e-5603fe01a04mr6848981cf.22.1797380785075;
        Tue, 15 Dec 2026 16:26:25 -0800 (PST)
X-Received: by 2002:a05:622a:649:b0:55d:3350:d260 with SMTP id d75a77b69052e-5603fe01a04mr6848521cf.22.1797380784531;
        Tue, 15 Dec 2026 16:26:24 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:23 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 00/18] ARM: qcom: enable USB3 (DWC3) controller on
 MSM8974 platform
Date: Wed, 16 Dec 2026 02:26:07 +0200
Message-Id: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAJ/aIWsC/3WOyw6CMBBFf4V0bUmnpdK68j+MCx5FaoRKB4iG8
 O8WNJoY3UxyJnfOnYmg8dYg2UUT8Wa0aF0bQGwiUtRZezLUloEJZ3zLFDDaYKN0mtABc0GV1CC
 0VBpyTcLJ1ZvK3lbd4fhkHPKzKfrF8Up40w2hp//Eaou98/f1iRGW7Z++ESijkCWpAVBS8mTvE
 ONuyC6Fa5o4DLL4Rv52AAf55eDBIaQUTFelyir+wzHP8wM7TDZXGgEAAA==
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3768;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=yP0qcjBn1EB66Gye3J90OriXmE2dykcNfDSCsWsHftI=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7birYUPU0u5imZNPp2auuzN2Uulqd1VtfE3bLxWXVNZw
 7PU8pJBJ6MxCwMjF4OsmCKLT0HL1JhNyWEfdkythxnEygQyhYGLUwAmssue/Z+Z+3xhTt85NbFG
 +1+EGmo5NzbMX+k5if2ezcz+vvWfPv32Udl2WVeoeeX+zXOTRVJkrryfYKDMovbraM2J4CPnvk6
 Je1GTWvZVIbWpXvx/+C7V/qC5Vvm8ZxwVMubrs7+4UNUwZWrGwwMshiESp842aZnweD7YH/tgn8
 p03t3Zbvd2NZT2fTfmtLnTU6cUWWFXaSF4Svhq1C93Ryu2zUzuPFODzn48WnX6iJq8G597UPykX
 dbZ8n6nHQI3x0tufeSzXNRiMpNuy54DUzPUU6qY3Xo32/2/dmb6YSFFszuOpkop0v6u57g2X3l4
 Sb87uv347gONyZw9Rs7OVlMXNyk/nr7EbRXvvljj6L+eAA==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX1A/uII4elWQS
 d+7CabZUtW1rYB7VB8VNOepTawXBG6zFBPr5qvIqssjKF6HBSCtj4063Cy65mXgiZ3qNWux5AGK
 lILJVb42fZiktGpJqaRe+/jvraU7XH0=
X-Proofpoint-GUID: 9F7VM2q1SY1iz1jgoVRpcOxBkCWTdS4L
X-Proofpoint-ORIG-GUID: 9F7VM2q1SY1iz1jgoVRpcOxBkCWTdS4L
X-Authority-Analysis: v=2.4 cv=PddqFShd c=1 sm=1 tr=0 ts=6b21dab2 cx=c_pps
 a=UgVkIMxJMSkC9lv97toC5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=PYnbXGkhdocRAQ7qkpUA:9 a=QEXdDO2ut3YA:10
 a=1HOtulTD9v-eNWfpl4qZ:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfXxeXWzHrhJgIq
 VgPaQQl3JEe9exLvTUPVck9zHfivkoOeogg8/5tjK45xRtrQsoLF/UVO2HI+pWzURcnQj9tIL/W
 ajg1JssFZvx9KNWwb4ShB87cQCp84Ic+1QxoWUC0vOOhWdZIODnl1DOxmCdaJVCmfy20xpnueZg
 nWHvgCnMs6vf2+HRsIDROzq4o24f66g1r9H2ssFyt9yh1/FTe7RpodLpc+hQcGjUcPlkpKwe+ou
 c0rRRRXAMU+28bM01w8nJVaUUGQL2DUO7u+ngR63C1uuUACuYa/jlY5NlpRcFAv0JcCr9ntF2KW
 c9KXM23hMlBqbW9y1/FHdAxLfI8C3P6Po7sa1dFUp/NJ8XqPWRsxAJll020Ah4/cNX/HsZdPfev
 eZJcPSgXMmhU1LtlGHq5kMyU/9Hv+ALNgpRX0AV+PQ5GGa6+APjtzke+auiAE8EyaTBLIAZNFl3
 3LUkD48KUMcckATu9QQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0 suspectscore=0
 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162627_213405_12EF6B70 
X-CRM114-Status: GOOD (  15.94  )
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
Dmitry Baryshkov (18):
      dt-bindings: phy: qcom,ipq806x-usb-phy-hs: document the MSM8974 HS PHY
      dt-bindings: phy: qcom,ipq806x-usb-phy-hs: add the MSM8974 supplies
      dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add MSM8974 SS PHY
      dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add the MSM8974 reset and supply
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
      ARM: dts: qcom: msm8974: add the USB3 controller and its PHYs
      ARM: dts: qcom: apq8074-dragonboard: enable the USB3 host

 .../bindings/phy/qcom,ipq806x-usb-phy-hs.yaml      |  26 +-
 .../bindings/phy/qcom,ipq806x-usb-phy-ss.yaml      |  24 +-
 .../arm/boot/dts/qcom/qcom-apq8074-dragonboard.dts | 158 ++++++++++++
 arch/arm/boot/dts/qcom/qcom-ipq8064-v2.0.dtsi      |   4 +-
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi           |  67 +++++
 drivers/phy/qualcomm/phy-qcom-ipq806x-usb.c        | 284 +++++++++++++++------
 6 files changed, 482 insertions(+), 81 deletions(-)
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
