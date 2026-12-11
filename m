Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2925606A331
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 13:57:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=OHQbVDAr;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MZR7b1KO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eu+m54W5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=yDBl7EBxkAe5rEe6nbNYLCNrNnYjeGEm4a1l8sbLBhA=; b=OHQbVDArplc3CMfs20I/58P3eQ
	Ebo5dgmWD4CAxUAJyn9e9sxXGKlQcWQmr16/zEvIMVHthXmvE3XG7L+3rfmJJbgYArWVNnr9BVtnM
	ddR/RpTNrCbDsANF5uwXU0ruDT6qa6F9/tGnhpdvE+BdJtJSKSgBTAygxTtnv61h+nvvMxFA7p1VS
	mLO2Jr+B9iCEPHokTtsgrcyOufgBSHoxSiVsi5kVliM1J/DATcVWFo3lYx7+o/J7eiWtmNk1uFIl2
	/qyYqA4OKuT5B4t/y0o3lZgkFKDl2M54nmG8dSbakJDyZKpCAeBMx8dMN9+YLSBJV9k1jRunvJtkF
	m+H9312Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc187-00000000tCQ-2qRI;
	Fri, 11 Dec 2026 13:57:47 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xc185-00000000tBZ-0qXU
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 13:57:46 +0000
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pG8w3882442
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:57:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=an6buILJQeglFSQ7ueor9k
	intTCjaYs71TFq2/W3ThA=; b=MZR7b1KOcraeHY2WahnpPNXwevqax4J1Fu4Wu2
	vbOm1WJgK3DnANNVjjTEVjIh3h3TYjE0QEHTdrWn6WYk2UhDvLPZkDIk/52divc1
	QiVPl9vj0VY7ZoSBE2qZLrBQNVufefiGbvwdfacB3vT0udtw/uswiymMCt1Mc5+E
	DZfuyabmxt0/Knlb3DVbnlkDnpglRcPIkbQVNVMfWCSzZS2wDQAQrtEDF8l44wIz
	eNXN3EYeVm9bfJIQoItZkywODMvnS9gthBTI6xGicmuMi6hYYwkQYEP6J4FYRU7Z
	J5KSF9v9Q82Y5FtdQ9o14RKDVMaQCkjx5zzRoaxZSH8yfeTQ==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com [209.85.210.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv1j4v-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 13:57:44 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id d2e1a72fcca58-8e3cce972adso981976b3a.0
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 05:57:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796997464; x=1797602264; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=an6buILJQeglFSQ7ueor9kintTCjaYs71TFq2/W3ThA=;
        b=Eu+m54W5XbUNOP3b2VMxISbh5Iu85FcxzsXU5vZBfxUOLEye6aoqGQGnfprBEQnbsN
         1kQwSAxOOpslF34hOH1YTVBJLtoh4gRpGN/qtTL5fJe360mRtUK/pi/l3HbGwDL0VPso
         0tWrueI+5MDe+czy8MSWqgIF1DwaKdMitZfM4/+cUlTNy8fKX0CzrIvDzXPCGzPcQ6O6
         8U56zhWknNXxHmXeJSNlfY6zqrojB/YrQGS7QaK5BcsJzvy9TtktnzNNRHnit9jOU4R+
         zPmZwzDqin7lTJC0p/tFydaHQXt+mbzzKfiz9pXeMIM7Nr0kTivAOtRU/dxRiwfBs50M
         8Kag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796997464; x=1797602264;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=an6buILJQeglFSQ7ueor9kintTCjaYs71TFq2/W3ThA=;
        b=d7MgIrIphZ9r330LRYn3Yg625Ap0RfrQCwXL9dkNfkckyjy/HC/mHwG5XgJznY5M/L
         6hSLzTkBBqss5RzHYJuQnltYrqtzP1KN6Xzo+8T9Aud3HywwvqUxtpJl+4x67Pw0+/y0
         FGsKt9H19HoAst0I/h5PDJebN7jJm5pPZ51ilRdkknsdi1/qgkB2e/3QtlDRIZZBVDGv
         v3pmt7JeMwiKH5bTbEb2ZCNxlEnTR6ikQycWsltj9iRG0dKjGhc3ho/AzAtvCM2maImA
         k4c3G+LXkKybpleS/7x0hC+/ht0XxttKtPkegRXuXxMe6rou3V22NdkaH83nXNvsqiUK
         Gw6g==
X-Forwarded-Encrypted: i=1; AL+hErGE8bABSowf2H20e6YVrjqGBjVEOlhY5CVtUH+88SIQMUGOS7f9JIBQ3osM+43GacVVKCtfdOiOOFk=@lists.infradead.org
X-Gm-Message-State: AB4q+uFCYtyzsUxDTDDBIGQCrdXBw1MjV2yo11Pz+NSezWa5BiQzhMUM
	kXoS21UKm7EDjxBpsrUjVIEl2td3rSHLAuqmLndw1AZRJOgrDj//MFb4Yi2Ikv2q5y0303BQ+XX
	ppDZwcCTYZykeH0hDpBdX7AoSlHq8cMRmNnZMpfHg1fSNPdcvHhQyVkSbw7q7OazZ1JHY7fWj1q
	O6
X-Gm-Gg: AZFdTZf8FYoyMl/kZt7ws655FW+hUh+Tm1xfdUP/thzluTThx6M1GCV7m2ubkfXyVNM
	wKImzjGBlt+M6Y52OlG8Qwd/pKUoNnbpnT5bZDg4smHbjUzrKV3UfEAe4+zTveYrBrWHlpDfrD0
	DRnoP4WZCi1BXucKfOvqLd+yJHKOFmWfMo9ZHVuFOkviRlp/YP/Npkj6Ci1OMJ8VOEhkUDq1JBx
	+YuLszEncl2GebR5158vzfb/vC228wpytFyF841P9BnSGJda6odj8uDynJfH+8ZUvM1k1o6eOtV
	vteXdkBLdpK5XL9Oz2I/7iILr2rQWttBrO7cMywRDjIxdjxWRVScwZzTPXGIpyNZDUJ4wOC6PcN
	C4iBdVEXhWrBDR8jAaIbPNj+tak2KnBBHN/9AuFiGvX+GyfbaXy6ka4HQs6+d4TAfL5WUQN7g+n
	sbfPo=
X-Received: by 2002:a05:6a00:94ce:b0:8e2:75e1:4799 with SMTP id d2e1a72fcca58-8e7c942ffb8mr2869875b3a.47.1796997463650;
        Fri, 11 Dec 2026 05:57:43 -0800 (PST)
X-Received: by 2002:a05:6a00:94ce:b0:8e2:75e1:4799 with SMTP id d2e1a72fcca58-8e7c942ffb8mr2869851b3a.47.1796997463080;
        Fri, 11 Dec 2026 05:57:43 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f24576b2sm1913643b3a.37.2026.12.11.05.57.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:57:42 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH v4 0/5] phy: qcom: sgmii-eth: add Nord USXGMII support
Date: Fri, 11 Dec 2026 19:27:34 +0530
Message-Id: <20261211-nord_ethernet_serdes-v4-0-b33a962f5daf@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAE4BHGsC/4XNQQ6CMBAF0KuYri2hLdDiynsYQ0oZpIm02iLRE
 O7uwMK4kLj5yZ/kv5lIhGAhksNuIgFGG613WLL9jphOuwtQ22AnPOVFWnJBnQ9NBUMHwcFQ4bq
 BSE2milayvBVKEJzeArT2ubKnM/bOxsGH1/plZMv1DzgymtJWacOQlkrxo48xuT/01fi+TzDI4
 o78YzGMDYujVeZ1nTEtWWnkhiW+LJZuWAIt0FLzHHitSv3Dmuf5DeSve3VXAQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796997458; l=3467;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=DEfRfD0cvIif/YHVn4TfpOO50ISepOP/gg7Jq7SIW5Y=;
 b=hM0hr2fCrpdsKM3Mav5Jx7KhuEj6PF9ur5sndpBzCtSv98e+ss9GwGtaSQM2+Sf0nzB1GPQZ5
 qllISP4sXEuA18E+7EGEH0AyRHXZcYhd5dpKbzZ2JINs+0DKPctxUrY
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-GUID: RgMdjjcqXHQs34wvMv4C6axQC6Nekhpw
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c0158 cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ZKAgzfahkg70Vzmw0csA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX/k36yW3LyNJ4
 0brERBJrAeIlpHksvTtkP/zyi4gambEP8+o5PL44YfkqcCFTAOm0GhIzWkAKMs57wDFi2VtGqR8
 wtU+we1d4xjhSTaiqo/Kb2wz5dp747+CxevuOwj7gL7Bf4dBi8nM8D904GvpjflLVh62Sh2/OUU
 TkzswO1Cfs/nSbMPpZypM1tEGFonn4UGYlPkQmtsQGnbBcT5bqh6W2RGiFcQxjdtMY7aviw98ud
 fL+fTb5UXSMMceQ+C7aFHgLi941vB/JepdeQpGanO79OJoWFL3Rapp+His0guUiUfz8Q6WE6cHU
 LcSbLF8Qs3QS/NOJCR4BVkzD9O6su6nF/f7KvPDsulzuQb3u0lNH+xWheQp/A9RG3UayA3JJ8FO
 1FrUv7AE5Pe7wFwYanj6mie1XtmTqraXX8so2w1YewxOyadFr2ZmLk9hwa4Dggrpds2JVbNLp2F
 LRk3vNv+o/Vfvud8hjQ==
X-Proofpoint-ORIG-GUID: RgMdjjcqXHQs34wvMv4C6axQC6Nekhpw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX4x5vaIMSNh5T
 kevLDduKI1WegrxehsmiT462loelECiZ14g6uBrB0G3rdFywhjUujsCWJneowTjNGwGv5ziNTnX
 vyV6DHEHagleZDYufGz1tm6gWTJ6zcw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110055
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_055745_251611_6261E9A7 
X-CRM114-Status: GOOD (  17.85  )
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

Changes in v4:
- Update patches 3 and 5 to check and invoke the initializer directly
  in each switch case, removing the temporary function pointer
  (Lorenzo).
- Add Lorenzo's Reviewed-by tag to patch 3.
- Link to v3: https://patch.msgid.link/20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com

Changes in v3:
- Patch 3: directly call the matched init function instead of returning
  a function pointer; and use the presence of matched init functions to
  validate the current submode.
- Patch 5: adjust the patch adding support for USXGMII/10GBASE-R to
  follow the same pattern as the updated Patch 3.
- Collect review and ack tags from Lorenzo, Rob and Bartosz.
- Link to v2: https://patch.msgid.link/20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com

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
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c          | 307 +++++++++++++++++----
 5 files changed, 267 insertions(+), 60 deletions(-)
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
