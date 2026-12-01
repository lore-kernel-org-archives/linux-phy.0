Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 890C4606A322
	for <linux-phy@archiver.kernel.org>; Tue,  1 Dec 2026 19:59:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=5GEY8CGE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MteXlLuH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LD6pXmSf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=tXjz3uh8eck0Ojtfu3RRZwFfOa9gJadB6MG5f3W7D74=; b=5GEY8CGEOtyUoLV/xgyhJIpASD
	pIoO0YrTGuinkRIg6OvYVTjldmIQLEMtsywjm9V1s/4VSqgveNECkRYE5pHdpM/R9q3buIolnFJKF
	a8/r89mvXIzIbr6xsb2xwlOvYuS5eTKHniA9v+2XaGry53a/rd3K+HSxbUPpXR2qVOoVnpZFo3xPN
	u/R5FU4IXAP+XHvwc9zeaU9fwg+XAfe/swgX8WPfMiJTGfxg2gY5I5G5FV4mMbI/ScwcDOChjratV
	VucwymAs+m7h0er9GzKrNH2J9mLUNA0h1gxak6YfowLvYlIKVk0FDNSSsqaWHou9g7xs/tWkeaf7R
	QyOEWKLg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU0x-00000009HjP-0ULm;
	Tue, 01 Dec 2026 19:59:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYU0t-00000009Hiv-1yPX
	for linux-phy@lists.infradead.org;
	Tue, 01 Dec 2026 19:59:44 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J1WfG820430
	for <linux-phy@lists.infradead.org>; Tue, 1 Dec 2026 19:59:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yDwfu89YnHCteSs2Osc6xG
	4v4t4RbAFsdfzcZEa5OU8=; b=MteXlLuHGwRS0KMet/DDgOeEOnSSER1UrbK30M
	pc79e5jXC1Lm+eOPgS/UVugej63bt9yFUMxl7shVgpvPOq0FMy0Yh+KClzOEW8CN
	saS/oGkpV6JdE8y5iJPX9WK837uCuRGGwdIMMOUzuM2PHwJTCC85JhDWt9ohoW95
	Q9cdzBMUysThegRESl4V6QQUrHfn2UwQQHslN7I7ozzpIr7WZwtwjEtvbRArwnli
	UqgIkE9qWj2K3zVwinW97PBahkWtDlTtjTeWbgB16YSFcFi6H2C1AsNVecC0gPUO
	bjk5Eg3V/N1sM5OowB//JgPmmBNMZvns8soQJ0Z8GefkTUqQ==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9tng323p-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 19:59:42 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-3869865a304so14326248eec.0
        for <linux-phy@lists.infradead.org>; Tue, 01 Dec 2026 11:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155181; x=1796759981; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yDwfu89YnHCteSs2Osc6xG4v4t4RbAFsdfzcZEa5OU8=;
        b=LD6pXmSfWXjzCCcj8M1r5OPRyXsAVxr3Y5kqm8TpAieYJXKiVi7mbzAQT/hbp6tRF3
         qCIi5+tb9OLvdCsxwlAt23ciMNohcFZ9ryWEeHUF4b/jEFvM4V3ynM9IL6uTry2SlBPF
         MA72QxdcpYjsjywr2K4mKUrxY14mVcda9UUpcp+MiAaBt+APZ90eJhZ7OxdkpoACdWB6
         Mwn6mqkLlxrj2B7YRfyXA42SWLRiLYU61/goSC9fm0gAdDGEOP5qpiuMoJ6V6DRG2f0l
         rRqnkQaLMTlOdg1HBtmZMQoUX6/pSI74nU2yuo929oU2SKPEVZa6dxdoGEXIdrx3uOR8
         c3ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155181; x=1796759981;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yDwfu89YnHCteSs2Osc6xG4v4t4RbAFsdfzcZEa5OU8=;
        b=gtzWz8EtjIFvQ/5v36z1ADpzwRv0KsfGpsDp48H3OKskLaDoa1te3FhNnOg0jvtjT4
         ktmIKv6ZkXM/Dv9YJ8Woc0jiGEBW2jxUAxdPUfnOYMEo7kG3nAg1Qi1Oww/6n4vljcZx
         1R9fI8Vu2iFTeCmUUJZ4JfXoiDzjmOLLcrvmfkl6k6BnCwHkFjjfqUDcjjLCUHdGH3Ln
         g64ayoGYFsPhqH6nSb6Df8O9ylYQ4o69kcxrpc2suc5fqpOUg5jyGfrGi25O2D+o4yuB
         6+RZ+M8QtwKVxvLe42Om23KZsTTr7jqQ5DYkdj7Pjzr7apfi65FVnEOzUbbrgLsHKVOW
         L0zA==
X-Forwarded-Encrypted: i=1; AL+hErHs+6UsIbnXvEjU4Vvnv0b+kTBsDTp4tFayfQEmXdOn0V3IxpcbACy0pxrhsjuhtye7zWeoMWsu7uE=@lists.infradead.org
X-Gm-Message-State: APuU4Z/h2ZZEfiQp+ZlQwkMZ/VERA4BZlY/2KkHWasRMj0dR0Qd9dJCf
	kpPWnAEZcQqse3hff/Ngs5wrKreF3dWu5WEPuXF9BgW+Wpw/Rp/4rn+HUQ/+Y3/Dd//+ckvDLeD
	Ba1glrRgjSZACvtUYcV0IyBNn0RK+wCL0WTfcWm5nHzCN+EGsD4c4zDwOljBetSxOavNJ
X-Gm-Gg: AZFdTZfccvREg1GaNxpWjQbHtrMC74oVyIJhmAWgPoWgp+sDjiB1M9IdNNmUsaMdiQc
	kFl21w14L6vkD9Cul9N022C5M54UWDzhOvmp/cIFc1Pp0roazeOKyRynVU1X2eZPHPQe02mAzb+
	LTMO9omRAgjZcaIb9R3zkwc/Bmb17U/1oWysFQiqspoxxPeFTp4oitk8tUxSjDIPgdEzWSTcWIT
	9mrNLBIWJcxJuF5FHct0p6t0ck6ZWed0sS83bxRM+HQrSpsbKGpP3S6LRPNtRhob6+h9Vg9qmn0
	Ga2nTI9i/URVWs4Y+Ez0OsQwEahDfkUMxC2UaE4pgR9QOeLWtH3IhGyhr3FymMmJw6l+KSC50Gh
	X6DLe/bH8vUa520bv/1e+bsq7R6pFvNyYPruq6RThkn8U+pGd7NQWmZlVduV0ql1FyVPD34XU0Z
	JZcJU=
X-Received: by 2002:a05:7301:3f0a:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-3857180d3b2mr57868372eec.38.1796155181311;
        Tue, 01 Dec 2026 11:59:41 -0800 (PST)
X-Received: by 2002:a05:7301:3f0a:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-3857180d3b2mr57868340eec.38.1796155180655;
        Tue, 01 Dec 2026 11:59:40 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47473879eec.4.2026.12.01.11.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:59:40 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH v2 0/5] phy: qcom: sgmii-eth: add Nord USXGMII support
Date: Wed, 02 Dec 2026 01:29:10 +0530
Message-Id: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAA4nD2sC/4WNUQ6CMBBEr0L225K2KFS/vIchhLRbaSItdpFoC
 Hd35QL+TPImmTcrEOaABJdihYxLoJAigz4UYIc+3lEExwxa6lqedSViyq7DecAcce547ZCEPZr
 aN+rkK1MBT6eMPrx37a1lHgLNKX/2l0X92j/CRQkpvOmtYnVjjL4movL56h82jWPJAe22bV/nE
 /i1vwAAAA==
X-Change-ID: 20260923-nord_ethernet_serdes-c486f715f383
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796155176; l=2666;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=7LlgsKAx7UoRAdjHs/20h3rMZjBOJoDqvgdEA1BWB/A=;
 b=fzZFIZP56FcOqpChoVK4lEFAmMkprqns+IibSxD1JFb0yXwPL5fjT7LF2AnFU1SYlj8qNriDh
 fKo+qYLd1GUBcWKseqOHo1E2riDhMYH4A0XGpHNtJDxIyOmnuDPa6Il
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-ORIG-GUID: LdA_oWgAxwbZjjEusbfoodc0vN9GQLah
X-Proofpoint-GUID: LdA_oWgAxwbZjjEusbfoodc0vN9GQLah
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXwmP88fAqS2Vu
 Ky/b9/8cSzdfIMxOM3bEXS4uVV96lgKSTjsws4Xg6+dutqscCJybGVLAar0vYzv20KAP9AaDRvp
 7Kle53mo3uySC+KMnvAWxGkvOQoohoNeeXAWrSOcRhRNyCPIFuqFCXeYVyLA8e0TizKiq6Ls3hq
 tOCCJQTAhnNTDmIe4xdLZWTdMT0YlkvfdAimDQke2yHvQLO//sQgWphkztpdg+P2eDVP2rLlu6/
 +sgZXjBpkJNoCxqRjfsvEW3407a6+tYZunkSyZ04mopq+U/20BKBV0XFygZi0RMlbVGf9Py1nR0
 yRd79NJrnqEhZ7UG1ieE4DMVKJDIA1lhoxJK2f8Wl8USR0tHlnGTolL6YqI+h6ITCKxfqyESpsN
 p38HRlmer8bxw6QCEO0jqIgsdkkB3gRvMjlspWQk8hbiZiWERhhE5rcNOPqun+em4CijfphZfnF
 U40AKZfa/ptt33ZXVNg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX2IEZx0mdmwwP
 5fyngMIAJlHKknCxW69YKx58q1Tc3PDtPOEcCESWzUgZi3OPRyo3eu0PiS85uootluDuovFdPEk
 Uf/HSanG9ZGkrEvpQ5MxnzimESrdur0=
X-Authority-Analysis: v=2.4 cv=O5ysLx9W c=1 sm=1 tr=0 ts=6b0f272e cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=JHkl9XYySt3rgwjAjG4A:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 malwarescore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 priorityscore=1501 adultscore=0 impostorscore=0 spamscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010079
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261201_115943_520483_4CAE4DDD 
X-CRM114-Status: GOOD (  16.11  )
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

This series adds support for the Ethernet SerDes found on the Qualcomm
Nord SoC.

Nord uses a QMP v7 SerDes block, which is an updated version of the
SGMII SerDes PHY IP already handled by phy-qcom-sgmii-eth. The driver
currently supports the 1.25 Gbaud and 3.125 Gbaud configurations used by
SGMII, 1000BASE-X and 2500BASE-X. Nord additionally requires the SerDes
to operate at 10.3125 Gbaud for its 10 Gigabit Ethernet interfaces.

The series can be broadly divided into three parts:

  1. Add the qcom,nord-dwmac-sgmii-phy compatible to the binding.
  2. Prepare the driver for PHY modes which require different SerDes
     programming and readiness checks. Existing SA8775P behaviour is
     unchanged.
  3. Add the QMP v7 register definitions, 10.3125 Gbaud programming
     sequence and readiness checks required for USXGMII and 10GBASE-R.

This series has been tested on:
  1. Nord Ride SX platform, which has a MV-Q6223 switch, running in
     fixed link USXGMII 10G mode. It has the QMP v7 SerDes block.
  2. IQ 9075 EVK, which has the QMP v5 IP, matched by the existing
     qcom,sa8775p-dwmac-sgmii-phy compatible.

Changes in v2:
- Group standalone compatibles into a sorted enum; explain why Nord
  cannot use the SA8775P fallback: Krzysztof.
- Rename default_interface to interface and fix alignment: Lorenzo.
- Rework the series to separate out v5 and v7 support. v5 only supports
  line rates of upto 2.5G. v7, with its different register offsets and
  programming sequences, has support for upto 10G: Mani, Sashiko.
- Link to v1: https://patch.msgid.link/20260923-nord_ethernet_serdes-v1-0-f8ac1c487882@oss.qualcomm.com

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Mohd Ayaan Anwar (5):
      dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy: add Nord compatible
      phy: qcom: sgmii-eth: rename QMP v5 initialization functions
      phy: qcom: sgmii-eth: select init functions through match data
      phy: qcom: sgmii-eth: parameterize readiness register offsets
      phy: qcom: sgmii-eth: add Nord USXGMII support

 .../bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml |   4 +-
 drivers/phy/qualcomm/phy-qcom-qmp-pcs-sgmii.h      |   5 +
 drivers/phy/qualcomm/phy-qcom-qmp-qserdes-com-v7.h |   2 +
 .../phy/qualcomm/phy-qcom-qmp-qserdes-txrx-v7.h    |   9 +
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c          | 288 ++++++++++++++++-----
 5 files changed, 249 insertions(+), 59 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260923-nord_ethernet_serdes-c486f715f383

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
