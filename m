Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5E1D606A331
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 01:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=hiFCxjvx;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=LEZQGBvf;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CB6BEiVH
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CHLz5GTQ5XsfjjJqtMeMMkfa5YZN3nk8u2lhZ/HfMEY=; b=hiFCxjvxa+ZIfB5HtGIEfRV4jR
	mNPeCHvXrTHVjgppCqGTgr9MEfnVjv31wVxE9Ed0kavgh3KsrkwWjnMND6wvt8bOFGO2jQJHK6XjR
	7PvBa8wepXu5bv9bIu9m8ggf/bPXDOc42oZOVWEn1vNpMZe0Jqf8J+PQhqT6Ww8KPz+TvuQavw28o
	8l/exRcVkYRFw1+jQygNV80aGjWmo1j264Uz2/sbfqYO9Hd/FrHBFGkqHPXew7bDyLdbLdj0iBmrg
	zJ71xzX+14sjVxj+a6Rz3mpMfsd2NWRSk4uiYwmgnZqZzDj4FkcbKFQbxP+3uZ60NPokn7I//rjIG
	qO4+fjYw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejMq-00000003tr6-3ZcD;
	Sat, 19 Dec 2026 01:36:19 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejMj-00000003tpf-1s9C
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 01:36:07 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQmkx862791
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:36:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=; b=LEZQGBvfhYnvWder
	sjFcZm1Jtrz3bXMog9mJgY6FXi8xHQfIzb/XXy72RpGjzRK+AcdPO9VpvwxChis9
	eh3OZzLNU0N8REoS0riyhffvvuuiHQLvjzXY0e1Ixr/D1CsTAi5XcTI8CGapPmrJ
	dNL2hVpQgxP7t6UPpFR7NPoEif4TOYHPNhta7DqX2ee0fU9TSZXIxuFtirdsW9vP
	jSHwhDEiuJ2pqUCg5lJTMyCwU6IC+74pXx+iIxT+rjPR43dEpZKPbOO40LmsnfU4
	0Y3S1Lnq6SM3eylZ4DH9FzM6PVxqqvihf2nYTF1fhL7gB3qwUwRPXHifnKtT5XLC
	3p/6nw==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmyfbc489-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:36:04 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce3e6d577ffso921884a12.1
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 17:36:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644164; x=1798248964; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=;
        b=CB6BEiVH8E2zgEChHK1VUfSrHDMY8aIdI8tSKku1+muA89ZppZNMl0PrKfeGjMp/Xm
         nnuO3O9X1ZP52xhSD44IMHMJYXemEmKdWtkYLqRSisAbX6ygydLByYBvmyD1iOU8W2AN
         VkVpSPTcmfCWY18PndpWUrUw/1CNkhNjKcVBFYz2gwsBdZ6xaCoOVYIBqh7879w6DzVE
         EjmQakc2QmIqtLfBYNqxpJmRR03OVBz5sXHUhP09pdDbvF5QRUHcu1eIGdn1/4ZF/Jma
         c0obYVeBnWZFaJCN54t0Ug5Y6wSHaijFTkSejjNxY7+fAQYlctm+ZJUU2255ISoj16GD
         hbgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644164; x=1798248964;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qcdRy3ORBABT9R1OO65t3hrdRAgRbU52/WHuvE9s0MI=;
        b=ztFQ/ToumfJ368erNeqUZrXYregAkSuZPVHEltS25NNoMzuFAdGbr4oiiLa14SWKIB
         avfIEclDsS0ykHUQg2ixJLMj/HtJbtMOhbKyVs6+WyrypAmQbgDMXmQvF0UmITLCW4z6
         2VSxspeeAc9Vl08LnDwF68uiV7jQCPBgOjb2WsHKPOvxMcsrAqPdRdOG2NR2GaXkYiL3
         IBkkwKCe/xb0UyaiRiE6GP3pjukaAgW73NJAI1Gd0LJrsrtCgSSj+kTq5+u+hekA/tPs
         i0rLt72sWjpH6TUgECa0VnwGrGFJCU0O3Afgsg/Na0p+DyB/0v5SbIib5NMkGwTU+LVw
         1tzw==
X-Forwarded-Encrypted: i=1; AL+hErHf1rhNeCJWl+hDkDJUr4RWq/oS4P89erFLmTeK82vATjwyp8TF+EDpareCtRKdJZIhsdKfizREDWY=@lists.infradead.org
X-Gm-Message-State: AB4q+uGEE1tvLW1RzLf2Z8KNfE5TWukQJhinEOCmQjpoW/QQqxIw/LsC
	pctWm9vO8L4Iz5BZeGWerClxdAjbJu4NvcqoUJbLf4t21hjPoyIgN9gc1EQuvFXHdte9WcV2dSm
	Kov+aB1AjV/RsloC4C6RTECAIQ/c/hODhZLkXlraYXuDb30wYtnhZl6/hSJq/CGCRuTEwTpxVj0
	bO
X-Gm-Gg: AZFdTZeUWI09f/kCsx0PlbKkglXqnmTZ4dj4NJTxnAEb7T91TXJURPKlp1K+5q1aj5S
	th7XQHgytOdMQXkIgAL1wWxTbgJcfaidQ0Wk09qDGPVoWW/SBy4cclrT9p5cf7BmP7GDzVFxaL+
	sh5ipNyPQ/D2a1sCio28BskwJPf4SGvxlTtZ+wYZtjYgs+38PKFlcoKgchrME9XpttiqkYPNWKo
	fmZ0AnQLJFds3wzoLVJ+0A1Sa8tSaYfEpfd6uXVcPgbomUjrPeoDmpa2qVTtoek07KJrqslBMpZ
	74OrFccgPbabCW/0yEvVm6LbD6/7GW9xtB1QKH9Clvnc1RD28Z1p0w9QZyDZJyB+KpW1fGH/vLl
	LALXAKx1UyJltkUQVE/PWm8PLPZVntc+sbphtr6WnI6nj8fEVCq0+Awr0jv6B1AsjTMl55QePlN
	e4+15JxgKSuEA6wfqzUhU=
X-Received: by 2002:a05:6a21:3b8e:b0:424:545d:6ef with SMTP id adf61e73a8af0-42cb08c66c0mr355569637.0.1797644163610;
        Fri, 18 Dec 2026 17:36:03 -0800 (PST)
X-Received: by 2002:a05:6a21:3b8e:b0:424:545d:6ef with SMTP id adf61e73a8af0-42cb08c66c0mr355540637.0.1797644163079;
        Fri, 18 Dec 2026 17:36:03 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:36:02 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:47 +0530
Subject: [PATCH v2 11/13] PCI: epf-mhi: Add Nord endpoint support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-nord_ep-v2-11-1e2287dffd23@oss.qualcomm.com>
References: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
In-Reply-To: <20261219-nord_ep-v2-0-1e2287dffd23@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1839;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=Ci7R0f2QMi+3pLashsiEDyLrGds6Vsiq95aYnTndp2A=;
 b=WvmWyFSdADCWQP+A5C0NT1MYOa2s1BKHkO1lhxjZymTYcl2gwlDhv4rjsSQHvDsrfmSys9uwH
 W3MDkqd1QSlDaqaglHMh5o40g+r9z7b0QWYF+KJfxqneeIplBuA44Ur
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: C_2w_7gDLkmVTNlorcf5vgxP_0NA4q6T
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXz/p5dgvJ2KiR
 jYbWsEFuUlAbZNRV0xLnBXZKncFIV8CaSHZag0BmgebC5pN+C7hZ1oDE1FsYyirFEBVjK+Nb2uG
 teNEiY92viCjl0XR+qzQxTx/XaH0InI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX56pZMbBopPru
 ukIhboopOZ1yMiew7x4JV3cE+F9TvWSjRnk/S5wIxqeiYWtGB4RWHDqy/8W6QKTnhoc2R8/qP5h
 YbRWY558f10ey3kTQIiPZulktRtQ969lX8vL+sPKKXWuBa4qovgky+2eGve25ZU0mLppTbqYf0V
 cIuFSf4izEj3s9ENKptoxFUYh3fPsN+KNhvrHqh6D1LaliFwRUzdvZ4ae6OFqvVs1Xq/MsK6WPF
 ggmGy32/9llmiPSbwqo2Bq/wiB/RuNfJpVq16s/o4Bkvyv+3xpPvyl5TpOpuhPc41PYKbxRNN/H
 gWBw1YKBpuZ91W4Bg+0Lev6+uwJ4pFAr4SlRe+TmxqHWanQKRzqvUFHGNGLkmApveMfw+mnbnZf
 JHlDQidVt/yjU5rMpKL0FltZblUy5EOhU6Jq3UEHTYhYP0bNxUDCljSajaTLyblXFAV9w8NmyCi
 6JFdfTziMheoroVlxbA==
X-Authority-Analysis: v=2.4 cv=GuHXaU1C c=1 sm=1 tr=0 ts=6b25df84 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=-BGyM8POLA_osPWRVsoA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: C_2w_7gDLkmVTNlorcf5vgxP_0NA4q6T
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 phishscore=0 spamscore=0 bulkscore=0
 priorityscore=1501 clxscore=1015 lowpriorityscore=0 malwarescore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612190006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_173606_419415_B29E7713 
X-CRM114-Status: GOOD (  12.37  )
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

Add the pci_epf_mhi_nord endpoint function info for the Nord platform. It
uses the v1 MHI config with the MHI MMIO on BAR_1 and the MSI-X table on
BAR_0, 32 MSI vectors, eDMA, and a Qualcomm vendor/device ID.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/endpoint/functions/pci-epf-mhi.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/pci/endpoint/functions/pci-epf-mhi.c b/drivers/pci/endpoint/functions/pci-epf-mhi.c
index 351b7b5315fe..e8491ddf3823 100644
--- a/drivers/pci/endpoint/functions/pci-epf-mhi.c
+++ b/drivers/pci/endpoint/functions/pci-epf-mhi.c
@@ -141,6 +141,24 @@ static const struct pci_epf_mhi_ep_info sa8775p_info = {
 	.flags = MHI_EPF_USE_DMA,
 };
 
+static struct pci_epf_header nord_header = {
+	.vendorid = PCI_VENDOR_ID_QCOM,
+	.deviceid = 0x0142,
+	.baseclass_code = PCI_CLASS_OTHERS,
+	.interrupt_pin = PCI_INTERRUPT_INTA,
+};
+
+static const struct pci_epf_mhi_ep_info nord_info = {
+	.config = &mhi_v1_config,
+	.epf_header = &nord_header,
+	.bar_num = BAR_1,
+	.msix_bar = BAR_0,
+	.epf_flags = PCI_BASE_ADDRESS_MEM_TYPE_32,
+	.msi_count = 32,
+	.mru = 0x8000,
+	.flags = MHI_EPF_USE_DMA,
+};
+
 struct pci_epf_mhi {
 	const struct pci_epc_features *epc_features;
 	const struct pci_epf_mhi_ep_info *info;
@@ -1009,6 +1027,7 @@ static int pci_epf_mhi_probe(struct pci_epf *epf,
 }
 
 static const struct pci_epf_device_id pci_epf_mhi_ids[] = {
+	{ .name = "pci_epf_mhi_nord", .driver_data = (kernel_ulong_t)&nord_info },
 	{ .name = "pci_epf_mhi_sa8775p", .driver_data = (kernel_ulong_t)&sa8775p_info },
 	{ .name = "pci_epf_mhi_sdx55", .driver_data = (kernel_ulong_t)&sdx55_info },
 	{ .name = "pci_epf_mhi_sm8450", .driver_data = (kernel_ulong_t)&sm8450_info },

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
