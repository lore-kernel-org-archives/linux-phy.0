Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D4E0606A337
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 01:34:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oczcJcye;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B6+8Htbc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Tz6/aJ32
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:MIME-Version:Message-Id:Date:
	Subject:From:Reply-To:Content-ID:Content-Description:Resent-Date:Resent-From:
	Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:In-Reply-To:References:
	List-Unsubscribe-Post:List-Owner;
	bh=5ZojXK4ZmKyodz4z/ZmCI85Hl2xU+1jEzHU0D0j0AIA=; b=oczcJcyefnUAb8uZEq1y8vA7j7
	E5DO/OgnZQSKvd+y7L9BuCzt6v6GLWL+QbWFxD/W1OmAFLCfEfG/uwiToNHLjGDheZxON1Hidv7Jc
	3pCCn/hOvW1rZjneAvjgi5L6Lr4lGTlUoQz/eVKxUzUOflxxEgF23KlsgdgXX/Th7OjV2npLlVCiQ
	0JZQMevT/6ob85C0I+GK/3i8JKmsX28X87zp/NijgyMUKZbkJ9z7nOOYKtnjToETPVdz4WBVBFhcx
	i4KgCtnMr5n/VId11fs/1H5UtztM8YuA5dMtECMBrMfOw1i1plkZlOXQ/kKloba0bL5OUEuW7dbVY
	lNJ0I0xw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejLc-00000003tcx-1XNt;
	Sat, 19 Dec 2026 01:34:58 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejLZ-00000003tcK-0YYD
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 01:34:55 +0000
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINRHr9638010
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:34:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=pXEt9y9TD9ZqVRkDQ+lXyT
	ldBD54ZBREgeQgajo5HkY=; b=B6+8Htbcn0kEv9KGeJ3jP7zW3zhQ/VOHVvrJgl
	3BDVPJY8n92wFdsEgLoTJLVNiWth9dlFCUXpJtkHY+dQYotGQDODKETdXG7DE+Rx
	fi/Bzz9O7H+ZFlOunrNf/i9ZOkrudP/tjooUuXgYWgPSST7bJmkhNHywmxa5w7S7
	WZQaOufJPBvQvVzuTIjF9S2EelGi/gMiccYJYIJImHi+jOwxYZ78hWl7ojC9xpDn
	5sBE4VrQfpkPl3B0yiTn9Qok2v1qshbiTz3F15KvFF7foRoClZjWOK2UbxIyPe01
	QMy7Bl0oSpR8zuo2NNbRaIvgF9NuQ2FDWiYblKDT+Kvoncew==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn2ryk70h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:34:50 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cdb86c39250so1799112a12.2
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 17:34:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644090; x=1798248890; darn=lists.infradead.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=pXEt9y9TD9ZqVRkDQ+lXyTldBD54ZBREgeQgajo5HkY=;
        b=Tz6/aJ32i12qNheaTRVR7odBlnWKYfb1Oyi3UIze6bH+qFRRmvGzWGLmwoil4mCkls
         imB6YWvhQ3M/DeIWlDxqXVRIODK9o64UHYp1QWyChxx4uDZmZaKtoopccs5UB3hTn03A
         Ac4wfM3LAx5qtv8gIsQXUE8+SEOU+KZUeta+sAPP0Fyc5AB0cCh9UgB909umZ+qyPY+E
         SXtDcEfyr2aKBIHCOm/CCwq45wHCJ3gIlSq9vgr9O3KyTmjluzMOan0TtTdplRFqzUaU
         za7NybuNY3kRNv+28AxQGd47P2zGic28v2YFraJ+lpkC+ef3aOqW4Gbv+i8ngGqlA7uU
         tY3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644090; x=1798248890;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pXEt9y9TD9ZqVRkDQ+lXyTldBD54ZBREgeQgajo5HkY=;
        b=d2rKzlITzeLSd0KNyLjaivGSPWfYdf176zaCnA6B2Hwi069epX1pK34OJgFJqPFCLQ
         AIstuGngDYUKR/73ElS3wL/se15FgK5zQJ2MwDipV5D/YUCRTEs2jU1bZmK5GwYAcQWz
         80MeNAQnse0lbWwa8Wja7TckRNt1Iyso4ubkxNl946VBu0H34OZi8kOiMNXkDgZLWP5y
         fvTLx6ovPYCQ2Qwhw8YWPdrRzDdRMuy7c+clEWvi2Fy824wvDEUiV3/11ZRob+dSE/eL
         ruKMnerDw0rgm83Ohbx+X8Szf843hy+nuDE/7yPXfYeOnjB3EqJequGYOU5UJInSyPdA
         xB6A==
X-Forwarded-Encrypted: i=1; AL+hErFHUhq5kzzqt243dN384ouLH90MdG0Mz9Y+0izDchxHeKMEJxWNrE11G1FBztBCqGgjIiVfN+SyDK4=@lists.infradead.org
X-Gm-Message-State: AB4q+uEnR+QUSqjzyM9jvCQzBA5gvmIZTkYlB+8nT/yUTGxr6fj4F4s1
	2gw8rnsbnX4F4YrJGEA9EZAbkiWlf0ciNXJ7baSlwzYVnxoGqw3Sml/psOrqtLABlXj8T72DuA8
	M3RW48odVwKip6CMRundHjHlZ/EGRLNjIS/dwSGdZNnGUT5M2ZNZ6AbrndLAggxsUYL01
X-Gm-Gg: AZFdTZdnUsc41nrTJfX94PFd/cNwenUHA9PI/yXO6/o6BTOSuOCxHmtaS5mGTUecrVJ
	9WvVjdwDEi6OmTNe8dqmaHLONlLphFF+RH7HL/l6BizriXob0xh9k7irBhJ8dghuJyApcIU1dVE
	+kG7klH1SAb7Uh5Lr6nzlBt+aW2HManGb8zkywckOxAg33cYimkvweI4fMwzLLlt6dDuoSeVMnk
	EJWB6SCsGEJATGASMCHoLSJLvZCgWhXfWyuWPRPGokmkAYCk+ASqiT+JImsMBqGupGwqyKXXYx1
	W2zYszBMKHs2D66Q0A+pybkQJ8mwZadWs1cNZQZiMaXircIhvvhLRRHiRsRCJy+issUXACghlDn
	s/kF7doPYanE8lt2lkt7XZErfARQDl75gdsfb7QlYRQ7fF2xkm8xYg+u+a//3SFa2ElmC7kUibm
	Rr5GoPdG2IhpzDpVUoBKU=
X-Received: by 2002:a05:6a20:258f:b0:423:8c6f:1dee with SMTP id adf61e73a8af0-42cb6ba8a10mr334997637.37.1797644089709;
        Fri, 18 Dec 2026 17:34:49 -0800 (PST)
X-Received: by 2002:a05:6a20:258f:b0:423:8c6f:1dee with SMTP id adf61e73a8af0-42cb6ba8a10mr334973637.37.1797644089123;
        Fri, 18 Dec 2026 17:34:49 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.34.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:34:48 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Subject: [PATCH v2 00/13] PCI: qcom-ep: Add Nord PCIe Endpoint controller
 support
Date: Sat, 19 Dec 2026 07:04:36 +0530
Message-Id: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-B4-Tracking: v=1; b=H4sIACzfJWsC/z2NXQqDMBAGryL73EiSgj996j2KlJhsako1NquhR
 bx7o0JfFgbmm12AMDgkuGQLBIyOnB8SyFMGulPDA5kziUFyWQguSzb4YO44MltgZcq21oKXkOw
 xoHWfvXRrDqa5faKetvlmdI4mH777qyg276gKKf/VKBhnhamqc22tqpW6eqL8PauX9n2fpwPNu
 q4/U5V/ObcAAAA=
X-Change-ID: 20261027-nord_ep-f6e8d7b9c107
To: Manivannan Sadhasivam <mani@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Kishon Vijay Abraham I <kishon@kernel.org>,
        Frank Li <Frank.Li@kernel.org>, Bjorn Helgaas <bhelgaas@google.com>,
        Niklas Cassel <cassel@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: mhi@lists.linux.dev, linux-arm-msm@vger.kernel.org,
        linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
        linux-phy@lists.infradead.org,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Anvita T <anvita.t@oss.qualcomm.com>, Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=6146;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=yAoleiYf0tU0yRONf7EzVHys31kHdit8Y0+okls1XIA=;
 b=wQdXd7Aj94RpqGxZEHvprSrvFujSXo40vMIuj4Ya85fE2/6rcegmUa5LTethLMrfnav0qhudl
 XwAWZn7NnwmDXquK4J8pBMs79iAEGqoZVB3F1XOPEVJgxej8f+jONpz
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: GCux1QOskGWSjR0wqBf5R1CSbK3Rvb2b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX14B1re2HGpOg
 lj33Ijl1zS5WCcaA+FUFXu9J7mU/K6w1bOip5Qizqe6WI8xgkz9P4uFsoDcm3iudCtmBn9gmj3n
 nm9l5mgWNxrBzoHzyZPNGXZS47chSh3JFF6NpGmpfGC4qZRPQ1nqRZFUaVEly2w/Mtfk5NTxRXG
 yPBDMtzy+3A78F1QJDJeZQ3WYpOL6cUtdb/6eCpPFOH0jdLeC8HjEqQuvHCKXfCK4ULk9bHW4Xq
 Qxd2r4CUBwBRdeGQhlslaGxnecOmXzL3UF8MJPYckKtM+S4qNOsJd9LcLkDceSaj0EhNpt6ab07
 cVcGjfVKmGmB3+88w3vf2Y1Wh6ypiCpUR/t+ULhNLeG4wFpt1ehKeibZzsa7xNXZFGA1oX1dmK1
 85kANXNOU1DQgBphWPF9HEtPloe2MY/GswQ3/LxAqd0FCL/bhCy9IaKzDyHAkxvDywhcAJvTkOg
 GiZMdk4m9MW158zZvdg==
X-Proofpoint-ORIG-GUID: GCux1QOskGWSjR0wqBf5R1CSbK3Rvb2b
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXzo2lmh/PVGAg
 Pv70XHLOvoarsNwV96NEwHp0GMcGD86JemjJd/3X5fVGFlcNCFJ+PTVFqv/71jHmUlup8gdigos
 ljHwsUifNZSJXXcYX5xOjv8QSyA0pHo=
X-Authority-Analysis: v=2.4 cv=B+EsQ+tM c=1 sm=1 tr=0 ts=6b25df3a cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=5Y6AVXKrw_CjE4vrcpwA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 phishscore=0 lowpriorityscore=0 impostorscore=0
 spamscore=0 clxscore=1015 priorityscore=1501 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_173453_329080_1E3989EC 
X-CRM114-Status: GOOD (  21.19  )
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
X-Spam-Status: No, score=-18.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Qualcomm Nord platform has four PCIe controllers (A/B/C/D) that can
operate either as root complex or as endpoint. The root-complex support
("Add PCIe support for Qualcomm Nord platform") is in flight; this series
enables endpoint mode on top of it and applies on the base-commit noted
below.

Bringing up endpoint mode touches several subsystems, so the series is
arranged as a set of generic, independently-useful changes followed by
the Nord-specific enablement:

Generic (useful to any platform, can be reviewed/applied on their own):
- PCI: epf-mhi: Pass the actual number of MSI vectors to pci_epc_set_msi()
     Fix a pre-existing double-encoding of the MSI count; a prerequisite
     for the MSI-X patch below to request the correct vector count.
- PCI: endpoint: Add MSI-X table auxiliary resource type
     New PCI_EPC_AUX_MSIX_TABLE aux-resource type; the DesignWare endpoint
     core reports the MSI-X table region when a glue driver provides it.
- PCI: dwc: Export dw_pcie_ep_raise_msix_irq_doorbell()
     Export the helper so a controller driver built as a module
     (pcie-qcom-ep) can raise MSI-X interrupts via the doorbell.
- PCI: qcom-ep: Add MSI-X support
     Select an MSI-X-capable pci_epc_features from the SoC config, route
     PCI_IRQ_MSIX in ->raise_irq(), and expose the MSI-X table region via
     the aux-resource API. No change for existing SoCs.
- PCI: dwc: Preserve glue-provided eDMA HDMA channel separation
     dw_pcie_edma_init_data() hardcoded the HDMA channel register
     separation (ch_space_sz) to 256 bytes, overwriting anything a glue
     driver programmed. Only apply the default when it is unset, so a
     glue driver can describe hardware that spaces the per-channel
     register blocks further apart. Builds on the recently merged
     Channel Separation support.
- PCI: epf-mhi: Add MSI-X support
     Let the MHI endpoint function raise MSI-X when the controller
     supports it, placing the MSI-X table in a dedicated BAR whose region
     is obtained from the EPC via pci_epc_get_aux_resources(). Falls back
     to MSI otherwise.
- phy: qcom: qmp-pcie: Add PCIe endpoint mode support
     Add a .set_mode() hook and an optional per-config EP-mode table
     delta, applied as a second pass over the PLL/TXRXZ/PCS blocks when
     the PHY is put into endpoint mode before power-on.

Nord-specific enablement:
  - dt-bindings: PCI: qcom-ep: Add Nord PCIe Endpoint
  - PCI: qcom-ep: Add Nord PCIe Endpoint controller support
    (HDMA, NO_SNOOP override, MHI RAM parity-check disable, MSI-X, and
     the 4K HDMA channel separation via edma.ch_space_sz)
  - PCI: epf-mhi: Add Nord endpoint support
  - bus: mhi: host: pci_generic: Add support for Qualcomm Nord
    (lets a Linux host enumerate and drive the Nord endpoint over MHI)
  - phy: qcom: qmp-pcie: Add Nord endpoint mode init sequences
  - arm64: dts: qcom: nord: Add PCIe endpoint nodes (disabled by default)

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
Changes in v2:
- epf-mhi MSI-count fix: correct the Fixes: tag to the MHI EPF driver
  commit 1bf5f25324f7 and reword accordingly (Niklas Cassel, Sashiko).
- Expose the MSI-X table region via the new EPC auxiliary-resource API
  (new patch "PCI: endpoint: Add MSI-X table auxiliary resource type") and
  consume it in epf-mhi, instead of reaching into the controller's
  platform device (Frank Li).
- Split the dw_pcie_ep_raise_msix_irq_doorbell() EXPORT_SYMBOL_GPL into its
  own patch ("PCI: dwc: Export dw_pcie_ep_raise_msix_irq_doorbell()") ahead
  of the qcom-ep MSI-X patch that uses it.
- qcom-ep: carry a pci_epc_features pointer in the SoC config rather than a
  bool msix_capable flag (Frank Li).
- phy qmp-pcie: store the resolved EP table pointer instead of a bool is_ep
  flag (Frank Li).
- epf-mhi: make the MSI-X table BAR selectable per function via a new
  msix_bar field instead of hardcoding BAR0; Nord places it in BAR0.
- arm64 dts: nord: correct the PCIe-EP MSI-X region (base 0x40002000,
  size 0x4000) and add it to all four controllers, enlarge the addr_space
  window, add num-lanes for PCIe0, and include gpio.h (Sashiko).
- Change the Nord MHI device ID to 0x0142.
- Link to v1: https://patch.msgid.link/20261122-nord_ep-v1-0-6d8839ffa9aa@oss.qualcomm.com

---
Anvita T (2):
      PCI: qcom-ep: Add MSI-X support
      PCI: epf-mhi: Add MSI-X support

Krishna Chaitanya Chundru (11):
      PCI: epf-mhi: Pass the actual number of MSI vectors to pci_epc_set_msi()
      PCI: endpoint: Add MSI-X table auxiliary resource type
      PCI: dwc: Export dw_pcie_ep_raise_msix_irq_doorbell()
      PCI: dwc: Preserve glue-provided eDMA HDMA channel separation
      phy: qcom: qmp-pcie: Add PCIe endpoint mode support
      phy: qcom: qmp-pcie: Add Nord endpoint mode init sequences
      dt-bindings: PCI: qcom-ep: Add Nord PCIe Endpoint
      PCI: qcom-ep: Add Nord PCIe Endpoint controller support
      PCI: epf-mhi: Add Nord endpoint support
      bus: mhi: host: pci_generic: Add support for Qualcomm Nord
      arm64: dts: qcom: nord: Add PCIe endpoint nodes

 .../devicetree/bindings/pci/qcom,pcie-ep.yaml      |  38 ++-
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi        | 377 +++++++++++++++++++++
 drivers/bus/mhi/host/pci_generic.c                 |  13 +
 drivers/pci/controller/dwc/pcie-designware-ep.c    |  77 +++--
 drivers/pci/controller/dwc/pcie-designware.c       |   5 +-
 drivers/pci/controller/dwc/pcie-designware.h       |   4 +
 drivers/pci/controller/dwc/pcie-qcom-ep.c          |  44 +++
 drivers/pci/endpoint/functions/pci-epf-mhi.c       |  91 ++++-
 drivers/phy/qualcomm/phy-qcom-qmp-pcie-multiphy.c  | 123 +++++++
 .../qualcomm/phy-qcom-qmp-qserdes-com-pcie-v6_40.h |   7 +
 include/linux/pci-epc.h                            |   3 +
 11 files changed, 742 insertions(+), 40 deletions(-)
---
base-commit: ede28ff70c83622a376bf51674b88ed9d8ac1a4b
change-id: 20261027-nord_ep-f6e8d7b9c107

Best regards,
--  
Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
