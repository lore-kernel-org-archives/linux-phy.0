Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE3B606A32E
	for <linux-phy@archiver.kernel.org>; Thu, 10 Dec 2026 13:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rx1vlnJF;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=F4YCqc0p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UxsjHj17
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=pnK2NVaf6yQO40pTjpFWuAXWlicfo70H/x6cowIqc4w=; b=Rx1vlnJFKgissZkcDa/0eZK8la
	HJfkW5LoI0gVx24o43/jGTqzin7zT28jH49KYY7LoxqvzVvmhoj1csp/SzC3PAVkRNNaC4C6eVOQ7
	kg4gAadSKZ20yTFORsO8/5h/fcQapkG5kT1cNicbYbUU8pAWuUyfDbR2sbKmAuH8RsC6BAoMTPIQH
	xgYO9P20I1k1A6+x6CzGbpGCvC+oZt6LzO8q/63qVGTPG9cCJvLVdlTEnuEbuq+cZQ20U3COhjD2m
	c1s6pOqOD5RyW7ZR4vDaEsGQeTy2D2MrIiV85P9Hrwb588Wc9MpItyF4ouMTjS7muyVGB+n1X+pXL
	OnB8WX8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeO7-0000000FGtZ-12Xu;
	Thu, 10 Dec 2026 13:40:47 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbeO4-0000000FGsv-0QOR
	for linux-phy@lists.infradead.org;
	Thu, 10 Dec 2026 13:40:45 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAD6B6w3749601
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 13:40:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=/wcvSzk4dIZ/Jz8tsoJw4D
	z4D7G0YFwDAmxnVO5W7Zs=; b=F4YCqc0prmkAqMs6sNKLC5VUxQyI6ERSTFyjwr
	GU88OYLh+SxDTTmaFXe3C06/TTyk5WM6+8JpGUAFxGgvbepO8s91yUghUJh+z5JE
	ZSwDGwycdPyhYnZGTkd5b1WjKaY7LBWcmo2BHrRQw08mLybp9PTjLYF8wjZV+mR7
	xh7N99mvRPduBXtDgqY503YRp5BCZw0NUPDcYzfFB6hz9D+iJR1wDvguCHC9iPyh
	8dzV/dAYju2sGbWwNrPwLRtjueYNHNp+uDLj8i0kfxkMYUY6EDubbwsUJwFUXozO
	agumc66bx1MBqvE/qpIXoUIxJU3eJ+vEYnr6qyHTF+XJD1iQ==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqnphc3e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 13:40:42 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f20fbb4420so10006325ad.1
        for <linux-phy@lists.infradead.org>; Thu, 10 Dec 2026 05:40:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796910042; x=1797514842; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=/wcvSzk4dIZ/Jz8tsoJw4Dz4D7G0YFwDAmxnVO5W7Zs=;
        b=UxsjHj1706ZkHKExbEfmzdxPAKTAWM13KLkr8ghmhQ4MDIr6D8EyNInsUrrl/jc8Vm
         OBnZzjLEJpIQIT1C7bExQZWLNElX7YLHnHhk+qxQM7pPQVQ+A6YC2rZ6hn+hPMuFvewF
         +JCV59FPPYfBlJYctvzLB76nehNQ2ZGkzTJFH8dqc2B/c7kGnjE6etRFZynceO28dWEv
         8NIYfa1O3Q7aO7Sa5XNvmUj0AfFVZaMrQ/8S3/4t0NYdc2YoVI61ECWk4FXDn4PU8CQ9
         yav9+Sh0UHlWdxnS5Tl3WAL4vpCjlFlUCz4r+SsFNjYih6RXRUjD5JAJcOatT+Zga4KW
         R83w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910042; x=1797514842;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/wcvSzk4dIZ/Jz8tsoJw4Dz4D7G0YFwDAmxnVO5W7Zs=;
        b=bs6mvvcU/cY3YHdgF2XZUZZicmKel1QcpRiRyMKV14Hs+6oU5nKBAarFwcO120jZEx
         y6+R0t/1uHB6Jerd2boz0NcYS088Y1P1bpIXFiOA63IjFfzRLwbo0N+oj6VxFJDqUzBe
         VtnAAtK/8GBabMaPk5bTvIWuPb67WR9NEZTUky3MbDb7bE/wF6eaCcYXrlL8wz3bGAM+
         09hgWgTWMVOjdpA5MI7ygU9rYEJLB+xC0ncP3RNNdITbzSIFSd/IUbWOnOU11ITXWdD2
         ucR9O//hCaM4dPOXYOAZu63/jupcozldlvIxE1iXzAWqX6GX49r46HKabUMWVvX29s2D
         eJaA==
X-Forwarded-Encrypted: i=1; AL+hErEKU8XgFbnNIByI3FkBsAhH+AOfQCxCp5UrK6rJd8z4mIbrgbbSzxCIMfbJ/GBZjBMJMZ95voF32Kc=@lists.infradead.org
X-Gm-Message-State: AB4q+uFlhworg3duaV3KrlP+l0rxCPMZ9+W5GwwGOrefXqjo+RVaw0GM
	Yz0gcKe++PVpvky/Bd0fdUFah/DhDQI8VZTS4ew0IOhoJF9CnBH0Fr+i9PLAMXfQVd9z9skN+YZ
	MRpIWKE5QWmxWIN2BVbjGYQ9j/whinXPTapqoaMdXqEcJG8hwn5cMTRsPUUjG/mD0g90/
X-Gm-Gg: AZFdTZcroBC2LO+qbVxKsK531I3LsJUyxZLEmh6b0qF32OIuBpBxML1DpzJKVk9iVMP
	vUWmKuxe6yv/ClBiitPOmgDzbXQ/Is27bHCKO1HDCLO8fIzIXlFh5DQx41LswJdV0PEY0vdp9Zz
	OJhsLcXgUw/DTHlgONb46xDcyjKfjNaldq1vDYnt6d/eSV8hjlfBX14S9KO9ecMoclaL7/b99dD
	nQU5hMDE0/wOTW6CzGZM2g+XBUaYIDJepY+QMmIsGrwp0z5Lfrzy/YzF7wpf48qo5m+2rQb6SJE
	f5cgyVJa64+nfWQF3QfgVQ6nniB2VJ10FrREVt58xE605DdXJJEyoBNEaeIP/mYqiRszvXWeasg
	KTVStOi4YoS0n35P3ncHMv5s+o0marCpG7awp0FWn2DSvf+pOxPHZvC25sece4mnWXz+V+XRwwa
	sdjA==
X-Received: by 2002:a17:903:26c5:b0:2f3:eff1:1e1b with SMTP id d9443c01a7336-2f457390ecdmr21943065ad.43.1796910041643;
        Thu, 10 Dec 2026 05:40:41 -0800 (PST)
X-Received: by 2002:a17:903:26c5:b0:2f3:eff1:1e1b with SMTP id d9443c01a7336-2f457390ecdmr21942945ad.43.1796910041142;
        Thu, 10 Dec 2026 05:40:41 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c58eesm40394045ad.34.2026.12.10.05.40.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:40:40 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH v3 0/5] phy: qcom: sgmii-eth: add Nord USXGMII support
Date: Thu, 10 Dec 2026 19:10:22 +0530
Message-Id: <20261210-nord_ethernet_serdes-v3-0-ea7a25e2b89a@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAMarGmsC/4XNTQrCMBAF4KtI1qY0SX9SV95DpKTpxAZsokkNS
 undnXbhSnHz4A28b2YSIViI5LCbSYBko/UOi9jviB6UuwC1PXbCc17lDRfU+dC3MA0QHEwtrnu
 IVBeyMjUrjZCC4PQWwNjnxp7O2AcbJx9e25fE1usfMDGaUyOVZkjXUvKjjzG7P9RV+3HMMMjqJ
 v6xGMYPi6PVlF1XMFWzRtdfrGVZ3m7DrZ4LAQAA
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796910036; l=3150;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=G5jBtSpYEDLe+DfAcXo/JE9MjKhEYbMh1k3/LWoAkCU=;
 b=9p8eqLywrXys/bPEwM6GdiBwoNfBNPv5z7eiAQXupgcJp5gdQgpXZHMR+olvUZtdKA9ttWE9O
 4lEbuXjJAp6B/u/w7rYMhpts3GW2qck0/6Rr2b1AoPJvkJSDnGgdrjw
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfX+pX/wN25mT0s
 8E7pxOxl5w0sqkBuNM3grQz6dxE+cPQP+MlumGuDrGk38tVtJdPJ5xBeAmjXKTUHkUan0Ad9g9B
 /DrkfM2bU2iuksQbyZc0JqYJaag8fLWUCfySIM6v0mgorfYITxbEIRlPim1YVjnxBos6oHvYBdc
 uQJp+lfTOFw9eJsq8AfRlitqiszyKsLnvciA0gaC63ElMGIRhPU9uJjVou04No+Qs5U94uWA73r
 9KNkqf7anz47WrqJK0+olhIn6IAK+bcotpiGL27dzIvBxIDctrVp2AJa+JDH2DDr8TRkE1cdAEu
 fp7Nwdbc7D0i9wi9kPsVsgOxi6NEgFV9e67JIVbz8+N3Hs47xbeiC5SHOqyQOpZ/9AgOmlo7CiO
 HEUb22Jd27SNhTn1oFP2DdP0QejNIUS6GwgiFemBKjF3bP7DtO1Ninzwnp+ZAMasJ0c8NyGLolG
 MWgwLpcoTqMKHrznvJw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1NCBTYWx0ZWRfXwudhGeM11VUI
 MXFVw8k+g/DBUlr2Q0+o3Ri9DjfSXKjWR/mzWgV0U2FpJPTnBwP1MUxBGdpOCAqy6IIghaI2dah
 cfY1FnMKsyAsKI9pKWz4GO6L4hMuiEM=
X-Proofpoint-ORIG-GUID: 8XPuzKxbKwFe7lmzb-I_izbczIRC-745
X-Authority-Analysis: v=2.4 cv=QtbLTlyd c=1 sm=1 tr=0 ts=6b1aabda cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=ZKAgzfahkg70Vzmw0csA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: 8XPuzKxbKwFe7lmzb-I_izbczIRC-745
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 impostorscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 spamscore=0 phishscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100054
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261210_054044_296808_33268CB7 
X-CRM114-Status: GOOD (  17.34  )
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
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c          | 304 +++++++++++++++++----
 5 files changed, 264 insertions(+), 60 deletions(-)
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
