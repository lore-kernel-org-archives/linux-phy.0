Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 041BE606A33E
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 03:46:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=qzr8UUvP;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbSMQTg7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MUckYH1o
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=9UDZRTsc48d6WqvkXNxcRjce0UbFRNoRnHL1bTSWas4=; b=qzr8UUvPioYomHzts+iyp1uA4N
	ruUW3eB+o3Ja6c0nr+MW1Sw0jHNuwjU8WYMiqXV4rUq7vDreEieM4DQs2vPVQUYHVfOLp6SF5XPSD
	Zj5IXORSq2AW+hnba88THbNcpFmcCPlj3H3/mh3eyaO4F0bVaAVjNSD+6eeXHxuaR2QIiu2kPnrtR
	0LYeQoLqc/pUMVx6ZOf5GvCz0MlFy2jVDQoC52ZpI3iKVG2uOxvQVWBuWKdsoXMUXXZInh3D5Bf+t
	mWx2s1bZ50O8m/xRIaip2jzeb5xfdD8Yj3mHbbsoXuZ3p70l7ebRMe2xgzaonL2G498IMHU2fOmjF
	OXNGhihA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xam9j-000000086f1-2MIn;
	Tue, 08 Dec 2026 03:46:19 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xam9d-000000086Yf-07Ja
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 03:46:17 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDJOW1775830
	for <linux-phy@lists.infradead.org>; Tue, 8 Dec 2026 03:46:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=5uj86q7F7LkX6mzwDRRRgl
	cmI3knE4IgAb41eRt0U5c=; b=MbSMQTg7JM0WAt8B6S7azij0gEe9oRhPHVysMp
	QWnVDb7sgpY+2TLrsBvdxux84YzwghiDwB0U3ESEM/9+FhLP6hGUmRio2ll08ChT
	FVPMoYZz60wa/t1JZY1GDuaC+3gRUm46nW5iwB/gT2gb5reeG8yl8J4s1kLw1J+q
	ZwYw4vf4I1HVHxOa8XCQoofBIeZtNpfkoj23dNHJvn7i3JkiAmmaf/mrMIr5fYVj
	CJuulBKPqTGJY+VfQ7s9BnM137hiGOqVC6DbnHqUEgfh4BYnCTOQLo2t5+GLiBbG
	0am2vGZ1yL7SvNaPE1ODEbo3V7CbZWNJ8hfaf8cNEbQ9yGeg==
Received: from mail-pl1-f198.google.com (mail-pl1-f198.google.com [209.85.214.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je4hm969x-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 03:46:11 +0000 (GMT)
Received: by mail-pl1-f198.google.com with SMTP id d9443c01a7336-2f14314e32eso2854135ad.1
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 19:46:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701571; x=1797306371; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=5uj86q7F7LkX6mzwDRRRglcmI3knE4IgAb41eRt0U5c=;
        b=MUckYH1oWMqSifUAPfqnm06G/QIfpUv+90jdbYFZdw2cA/i27sOcRm5cGqhrvRePPk
         qVgBta/g0HTfyHegbgsjrRIPzCvZK5RGZGX+RG+c6dwHnjw4LJ3PhS6Tg7vn47HBbe7B
         DbXs6xHA1w0q88m1z1kLzVtRilU+2E2/NesfLzX/yqeZbFJnUoo2fG4CJ2cEGDoKHatI
         GRYH9QGjkJeWI1Cw+JUpSqVWCgRq2+6uyAoEyjW/l+tEAAKWnv2Rb/tQl1aosNfNjY3z
         fCc2GSFR5bBY302vEflkjHypndhU/JMJwhNcJS7OtwTgTvIl6bNXWGnP3ENmZC2RsTqy
         w5pA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701571; x=1797306371;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5uj86q7F7LkX6mzwDRRRglcmI3knE4IgAb41eRt0U5c=;
        b=rAi36ANnq5Yc2XhsP4rHuXRuasOolADa8oAuWmvUvGRjJmBoN886YrbdiFRi/asDIn
         FSV+pIwZhIFgaMnr+TE/eioqwFI5yfMAgmPNOsDkBMRwxLkLrdB/0o9TFtYz/328w1Q6
         +2Ba5ZWWjD6nZ9eEe4VKQhTEsPGPDswoUmSncOOPf7fCPbtk5rowf6pdMSo4oO63JUCR
         HDguEMhuittll0ueDx+x4plsl+QyUOWkK0wv5X0H7cdMNP5X2Yq4F9rXrOd6674EF9Zw
         aC2oc4mFtb7EdyKdM4BnzwcAmuBog9CBqPLV0Q3wqKYG64QqPMsHNmRjWIf9J+31dgk2
         ibNw==
X-Forwarded-Encrypted: i=1; AL+hErHCsO8vPeFYSsxBib46ha6kGXaev6a2G9gV8H3SbKaV96G33oPxeGvnzikVia5qxBRU1gTpqkg4fl0=@lists.infradead.org
X-Gm-Message-State: AB4q+uHsMUC27LfZ1aVzNIbF41Dv54Y0dCQF+9ZWlm44+/ln11iCs/Yq
	quJxRDs741VHhxXnUEFWi1w+zqwqnuFwrXHe15Zin+8M1ws8zNxVs69QwGOZ87gD/n02ltAg1hu
	OyUdWhRZCbiV3KhMFCm89Uy1MLCn3p782tBEQzz3AvQzya8W4lOPWIDxQqv4QUDi3g8iD
X-Gm-Gg: AZFdTZf7Rk5xAPhiFTNk8Mu3S+xWhqdbV/CrbhPLvD4RSydNh3CP1aOsXYa4zOVO63Z
	+/iun+cZL563bpp8y0OGzimb87RANtslvjiOHFnKjxtNSCunHXOt23/1KSX/ClVXiqajs7SbDjK
	wlJ8HNJDAY2yCEho9YSvQVP0XWxq++E+E6Y8n+RQMGwm8Ed+NJcDlCxxi/eTX2k6Q9ac89sVLfQ
	SCq4g0MYVsJSvCGpcmpdpA7Ym1R/7iDuBsws7exJaAyf2coScKJOps9xo7a3fZoxwtUSgIv6/d/
	xu71C6fOKGUNfoqfClPhPYm37qoJ90CKlvLn5jcdYti7n/RjHX014QcWxXaz7hHst2B4xkZTpY7
	1osH1gbXeSGn0wND0HQkk977tOlakK8w8PGaYnjN+ulliqJV+5kQxkn1uMSGHpvN/aaYFBSbomr
	yuQXeU
X-Received: by 2002:a17:902:dacb:b0:2ed:b7bc:d2a4 with SMTP id d9443c01a7336-2f1ba24f971mr131373515ad.62.1796701571174;
        Mon, 07 Dec 2026 19:46:11 -0800 (PST)
X-Received: by 2002:a17:902:dacb:b0:2ed:b7bc:d2a4 with SMTP id d9443c01a7336-2f1ba24f971mr131373335ad.62.1796701570728;
        Mon, 07 Dec 2026 19:46:10 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:10 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Subject: [PATCH v2 0/9] clk: qcom: gdsc: Allow USB and PCIe GDSCs to stay
 enabled across suspend
Date: Tue, 08 Dec 2026 09:15:51 +0530
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIAHB9F2sC/3WPyw6CMBBFf4V07ZBOxYKu/A/jopRBGuVhpxCN4
 d8t6M64meROMufMfQkm74jFIXkJT5Nj13cxqE0ibGO6C4GrYhZKKo2oNIxcwmAdwaViCzzyQF0
 FudnvrS61yqQW8XbwVLvHyj2dP9nTfYz48FmKlpjNio+2BR4HSlngLt1ilknMAWHwhuMXoUmvx
 545vY/mZvu2TeNYNKVhgmXhwiHp6BHgi8rFYm0ch94/13ITrtpvj/xPjwlBQlbsjCzqurK6/tW
 e53l+AwtWxe03AQAA
X-Change-ID: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Thinh Nguyen <Thinh.Nguyen@synopsys.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Rob Herring <robh@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Ulf Hansson <ulf.hansson@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-pci@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Prashanth K <prashanth.k@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=GdSCDgXL c=1 sm=1 tr=0 ts=6b177d83 cx=c_pps
 a=MTSHoo12Qbhz2p7MsH1ifg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=0qTSn6B3-eQCO6aYgLkA:9 a=QEXdDO2ut3YA:10
 a=GvdueXVYPmCkWapjIL-Q:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX5maYsC6gDpPb
 YDJUGMv+YTQFSJ2aubiUBGbB08zot8PROPwwhLqErHjtiUE8chDwENqcQPMFW0T1w80VVYHHxGo
 u0A1krzoOkH/TLbVEUL0WvaYrLq+/6Q=
X-Proofpoint-GUID: tpfnvA4RnUDZ8zZ1g11iqjv1t9I6VWgE
X-Proofpoint-ORIG-GUID: tpfnvA4RnUDZ8zZ1g11iqjv1t9I6VWgE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX8rs32yXSOfd3
 67oa3gqCQv897NnnwQqLiisy/HcEcLl3t80JdvzFtnCpRUWDMgu0IcE03JYslWVoxSxrNXqF6uo
 kKeN5+aoF8LmkPeIIwNHyiByVItK/+RKw6qeosKOEFUZsEMVkgU1+//ySQjN0UOZOoG/XGl5Orl
 gErOeQCc2a493YgJ8aOaLA2eRXWxBfgoXSnphdbThCFpBDqM9WPQZKfdsDuliKHVMZoaI25xW10
 7DQUacN34iEWM/CXXv3Pu7AGoqKtGBEQHIbkhp+YKnINUFd1waUh4xmtHhGaadvM+SkXJfv6gG+
 rgLXBOA6jokXKNaLI/rV2rIkmP0nDca0CgcZQxnlY+MCOnCKkV/puGS3WXC/qdfKjJmRrQf5/bJ
 OSDJCmP9FOiANPEMxcmfuTkjw4zgNQM7sukXStvZ5PSD8SHKwD/OuKYBSN+ip9iKd///t8J47DC
 HGZd9gHriphAWLrUJIg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 clxscore=1015
 suspectscore=0 impostorscore=0 spamscore=0 malwarescore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_194614_835357_A5DED667 
X-CRM114-Status: GOOD (  13.62  )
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

USB and PCIe GDSCs on some Qualcomm platforms need to remain enabled
across system suspend for certain use cases, such as USB host mode and
PCIe non-D3cold. These GDSCs currently use PWRSTS_RET_ON, which keeps
them enabled after their first enable even when consumers no longer
require them.

These GDSCs have a HW mechanism to stay enabled during suspend while
allowing the parent voltage rails to turn off, with HW handling the
parent transition to active voltage rails. Use the existing GenPD
hwmode interface to let consumers request this behavior only when
required, and clear it once no longer needed, allowing the GDSC to be
powered off when unused.

This series adds the set_hwmode_dev callback for USB and PCIe GDSCs on
Qualcomm Glymur, QCS615, Shikra platforms and for USB GDSCs on Nord. This
also updates the corresponding USB and PCIe consumer drivers to use
dev_pm_genpd_set_hwmode() to control the GDSC dynamically.

The clock and USB driver patches need to be picked together on Glymur
to avoid functional issues, since the existing RET_ON flag is removed
in this series. This approach can be extended to more targets in the
future.

This series is based on top of below qmp phy suspend/resume series and
depends on it:
https://lore.kernel.org/all/20261203054827.511437-1-prashanth.k@oss.qualcomm.com/

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
Changes in v2:
- Included set_hwmode_dev callback change for USB GDSCs on Nord from [1] in
  this series[PATCH 5/9], since that change is dependent on this series.
- Addressed Sashiko's comments[2] on imbalance in hwmode during unbind and
  rebind in usb dwc3 controller patch [PATCH 6/9].
- Added R-By tags received on v1 and dropped R-By tag for above USB DWC3
  controller patch since it has changes.
- [1]: https://lore.kernel.org/all/20261205-nord-usb-gdscs-v2-1-a7902fa88247@oss.qualcomm.com/
  [2]: https://lore.kernel.org/all/sashiko-outbox-236076@kernel.org/
- Link to v1: https://lore.kernel.org/r/20261127-usb-pcie-gdsc-suspend-v1-0-485a08ffdc6f@oss.qualcomm.com

---
Jagadeesh Kona (4):
      clk: qcom: gdsc: Use GenPD hwmode to keep GDSC enabled across suspend
      clk: qcom: gcc-glymur: Register set_hwmode_dev callback for USB, PCIe GDSCs
      clk: qcom: gcc-qcs615: Register set_hwmode_dev callback for USB, PCIe GDSCs
      clk: qcom: gcc-shikra: Register set_hwmode_dev callback for USB, PCIe GDSCs

Krishna Chaitanya Chundru (1):
      PCI: qcom: Keep GDSC enabled during non-D3cold suspend

Krishna Kurapati (2):
      clk: qcom: negcc-nord: Register set_hwmode_dev callback for USB GDSCs
      usb: dwc3: qcom: Add support to keep GDSC On during host mode bus suspend

Prashanth K (2):
      phy: qcom: combo: Keep the PHY GDSC ON during host bus suspend
      phy: qcom: usb: Keep the PHY GDSC ON during host bus suspend

 drivers/clk/qcom/gcc-glymur.c             | 46 ++++++++++++++++++++++++-------
 drivers/clk/qcom/gcc-qcs615.c             |  3 ++
 drivers/clk/qcom/gcc-shikra.c             |  3 ++
 drivers/clk/qcom/gdsc.c                   | 21 ++++++++++++++
 drivers/clk/qcom/gdsc.h                   |  2 ++
 drivers/clk/qcom/negcc-nord.c             |  5 ++++
 drivers/pci/controller/dwc/pcie-qcom.c    |  6 ++++
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 14 ++++++++++
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c   | 15 ++++++++++
 drivers/usb/dwc3/dwc3-qcom.c              |  4 +++
 10 files changed, 109 insertions(+), 10 deletions(-)
---
base-commit: eb481524da4687429ede41ac4609b0c1877345ff
change-id: 20261126-usb-pcie-gdsc-suspend-7a99c6b62406
prerequisite-message-id: 20261202100815.3144017-1-prashanth.k@oss.qualcomm.com
prerequisite-patch-id: f5c948bc3aac2330508bf37163b76ca4f81a0643
prerequisite-patch-id: 72edffafbf4a4622bddd0f4c28ecc3864601bc26

Best regards,
-- 
Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
