Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02A97606A32D
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 01:35:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QN2LmBjO;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eFonx6F3;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fhG/XX65
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=OCr/hFKv8olUQfByDXO9K3LbHW76R1bxrPLISYyooXk=; b=QN2LmBjOhth4aDZmrFcEjvSeJX
	1NRrTVAOUxS0OnARuQREbFAbD0ZzE/I+UovDnIXfagMFWULbrLHeQNV4B+5qqC+J4sdcy0qpUNekl
	knCZl/NsGsHUc3G0QB4MebdBiZSW167s6IKn8VUX4Gsy3vkZTGjAfywLm1LxxKgvbQo84JABj8RV9
	w3RHLEnVpkjF3XPOTUjrfKcPwnmj4DTsZ7c37zTY9xKCDPeV1DVNu2aq0mIejybNzjH37UZ6JVr+f
	H0iQXM+ys/RkqymoD2mFvHb7vZy3fx61AUxclucESBO1UtLQEtlOdUM8Oy8+9QYP3bsrCe4A7Wqh6
	04HDONZQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejLm-00000003tfc-1kYK;
	Sat, 19 Dec 2026 01:35:08 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejLk-00000003tes-0zfz
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 01:35:05 +0000
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQvSA1129493
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	fnTG86friahI6SBkUZYQabmLoSu0YR0+oqCYyOMzLtA=; b=eFonx6F3RTKcvhrg
	5ehKgA/kdrUcMl1BySMjWziaggNi2n2bgTIG6q+JN0s+6MslnIam0BJC8q0KL0Kw
	Lw0sElWZH5eAjL+DtwPywXdmlKl0sICPtA1LLrBz77fznBN0J8QHPQRWXJnL22ps
	wtzr612cpGD4rDKqsQPRSYE13QEEhE4AhwopH1hK2fbylrVnYPrE/AnnYZMMLzQN
	B/LqzrcIjM3EAR56kcBOsJg2tfEXvaruSteSRerQ29vXwIUdD1AnGhSv8g1QjwCf
	vKxJS+wFD/skIWYlIl5VT+Nq9H5C6Q9nW3yoNN1VaBHTCg/Up7+eG78PEPe7Nhdr
	ccCmEQ==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnc8m0qxe-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:03 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so1830932a12.3
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 17:35:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644103; x=1798248903; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fnTG86friahI6SBkUZYQabmLoSu0YR0+oqCYyOMzLtA=;
        b=fhG/XX65buw7Cg5dGOJSz1tzDrYyIlMgBAAqR/uEHgz1M01kQYUgCbqnnUVhe/Ji0W
         tQCL7AoA4N+i4GaAKxe3D25jhaWEHyaxBGntCc4ZlXtOcmRqzh9FRd7LWqU8+lILSRi3
         VeKwWBRk7xB5zpQrxuf3ibWMZ9uD4KU17bRvsV7h/M+6Pgcm4oHymq5+JpFYIfWtF+wz
         Uybd3TAWTba51gZZ6RHJvMtjKJVO9c0UlbM6dyO6RaK3pSVc7HKZgYsAxuxi6Tj2oaav
         inw4V1vVz3kRRV5KrBUlGBrR9kUMNdseG3turN3ogHGrWgshGSYTz4LXLIJcI9XJTK9c
         hdSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644103; x=1798248903;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fnTG86friahI6SBkUZYQabmLoSu0YR0+oqCYyOMzLtA=;
        b=gGBEPdnfZGSWGKoxByCQqDuRFR8K30iqX+r5IUlPgM26iMYWs5rELt17qcegu5kQEM
         uj6aEpXtMW0M+1JzRt459JjnVLJEjI8oLmmy7bA0l8i+cYN+lA1M0FHgpUyzeJQNwSCY
         EWbalEDCjI/k2Zd6FyQaYxLoi5fJ7MBn7VBQmuMG5i9N+Tprz2VXDR8E3VznwojssF/6
         RAyYQg1qDYt5BZgPePr1fdna6kL0g8b5j9bztefBVxNefR8d2+AW3EuhVj4MrYIl7oag
         cpNPaf5v/y6Zpqu61dFvjiw+sVKUsQMTvhfOPmQC1S4BgdjkZ9wpiARNLF1OaMG8ZjpB
         s8Hg==
X-Forwarded-Encrypted: i=1; AL+hErHSJcRL/GYBKShpx/sIcKiF3gQYluMeK2Hrmgi9ItGnUXy+bXAyq0FKOGMyRMnOTgyeJWj0yw0Kvtc=@lists.infradead.org
X-Gm-Message-State: AB4q+uGzURuc59WUqk3lXGvdu+Dp6VN0oJCpgF2I/E/UeO0o01SQ5j6d
	T24YcyJ4b8bPE6UGtq1zB6EbalkxtDIJ+EBpt/4TJKsaT1NpgANE12uXB4TlHhMBLc5HdaGNSWi
	p4sQisQ+TAhSpqrMtP4W8v3KIevOJDdVN9x2OXFhh+4EBA5dbZeHkWnC4QT6R56DJkGFC
X-Gm-Gg: AZFdTZc3dXNHOZQIt2V1Zxmn3jKmp4xWyhyRPddDwmK1w6hQfYGAGon3fR93Nu6lBWp
	Kb1EwHq9LlHJhs223udYkbTsj/C1/ntaC7OksE8O14zcu8HPquF0lPLzbHEApJedHLEfh6lto3F
	x1gKoWlgInX1tgISgH3lFcI/sW/PsVcqDnIaI3F7G2RtGUxCBBQE2PgjgBL6t5CNXPy3BTC+Dx5
	6RFwP3JC6F1xTH6qGlRYHVlEb2303ePIYh88o9bSglMHm6hF8siCSg+nuSCdrwMFEJWz1uO3pCB
	W9oOjTkeOElYN9c6y0hwj2BcwPwDO+2eH3W1V/7ESsLHk7ZuTFfkrP5iRvpt0VHtOO2cSeDIlw8
	1/TBX0FB1uGHPaIMbL06iKZnu9/MOQafZPah3Pm5ppSomUN6FOgf4VUB43uHD6R+fEm89fyCOO/
	HHMaRDTqPUqU8R+oFJrf4=
X-Received: by 2002:a05:6a20:a10d:b0:40d:5157:fee9 with SMTP id adf61e73a8af0-42cb3a93974mr410509637.3.1797644102854;
        Fri, 18 Dec 2026 17:35:02 -0800 (PST)
X-Received: by 2002:a05:6a20:a10d:b0:40d:5157:fee9 with SMTP id adf61e73a8af0-42cb3a93974mr410479637.3.1797644102288;
        Fri, 18 Dec 2026 17:35:02 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.34.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:02 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:38 +0530
Subject: [PATCH v2 02/13] PCI: endpoint: Add MSI-X table auxiliary resource
 type
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-nord_ep-v2-2-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=5670;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=u+/qwCqVMhvMxqUq5lQZ+ZmqmEH64Gg58OD1VjhvR/M=;
 b=neBaQJXtas/bl4B1cJRz7fhT20LMf3ImVpXrkhWgUvu/NMALspchNNI71g9Rzgf3iM45ZMt5r
 e0qJuYWTgKCBZFeR3J1zZ36In5zfFdb5Eh5mwQtpIvtMC0g8sahOZP4
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=Pp8G/AM3 c=1 sm=1 tr=0 ts=6b25df47 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=HZ-n1za_h4iqRz3Hb-YA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: 1y7LL6HV_nG7vLaVCRDSDaZM1L-OHIwG
X-Proofpoint-ORIG-GUID: 1y7LL6HV_nG7vLaVCRDSDaZM1L-OHIwG
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXwuy09Xlis0lZ
 0XG9hvEfUjt3f8fg/n64RVEzp1qwNehhZaR31iuCNyJKGNLZaUhNl5V+2BjFQQoHg/DXmmjWZw6
 WyH86d4HpBxsCInq5KGtnjPEBVuRSU3Hl8SdeHjzvHF4Ux++EgeXxbL57nrrs1+e1wpfKpJMTFn
 2uBbwAbH/HQfLOoLtDLXX8Rib+QE1H57JxNRvM7StVYUT1nBYaHm/kDd0LgFTq3dWdoCnK0pR9b
 EA4ol2fl+zo7FfvB/EVKc4OOBrl9d731BqOJyrgFPLBBdt+8bSVVBchZWOOK0OPC/f+E581qAVd
 XTs7QGCtvQroB3TElEppGuAj9pXA4QBTfjfJtDHX6U2JnD+3Binjaw2WgibXrEBjmdBPoXb0knr
 raxgSIjtGp7HXuqepeNyDWIKtpKf+rf9XXvwM2DaguEr/A/xD1GxyeR6WXUAPcY2AuNwjTIhQWp
 QHIyWHVlcjl+DIyO5Vg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXyLfR7Q0K0ICT
 fMi07pPTMV/ngIoxKUphQO3km/f0Ae3zx7ZkMJEuDsljOTzGkyXwG0zfoNuPrsEKTqbVHoQFTfy
 VGYcjDlJ6ZdfAZY6Ni2jTQkYqkTolOg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 suspectscore=0 clxscore=1015 impostorscore=0
 spamscore=0 adultscore=0 priorityscore=1501 lowpriorityscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_173504_320289_A0BA2399 
X-CRM114-Status: GOOD (  19.40  )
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

Add a PCI_EPC_AUX_MSIX_TABLE auxiliary resource type so an endpoint
controller can expose the memory region backing the MSI-X table and PBA
and report it to function drivers through pci_epc_get_aux_resources().

The DesignWare endpoint core reports such a region when a glue driver
populates the new dw_pcie_ep::msix_{phys,size} fields, letting a function
driver obtain the region via the EPC auxiliary-resource API instead of
reaching into the controller's platform device.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-ep.c | 76 ++++++++++++++-----------
 drivers/pci/controller/dwc/pcie-designware.h    |  4 ++
 include/linux/pci-epc.h                         |  3 +
 3 files changed, 51 insertions(+), 32 deletions(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware-ep.c b/drivers/pci/controller/dwc/pcie-designware-ep.c
index e6060bb0bbbd..cf7082b6a32e 100644
--- a/drivers/pci/controller/dwc/pcie-designware-ep.c
+++ b/drivers/pci/controller/dwc/pcie-designware-ep.c
@@ -864,14 +864,15 @@ dw_pcie_ep_get_aux_resources_count(struct pci_epc *epc, u8 func_no,
 	struct dw_pcie_ep *ep = epc_get_drvdata(epc);
 	struct dw_pcie *pci = to_dw_pcie_from_ep(ep);
 	struct dw_edma_chip *edma = &pci->edma;
+	int count = 0;
 
-	if (!pci->edma_reg_size)
-		return 0;
+	if (pci->edma_reg_size && edma->db_offset != ~0)
+		count++;
 
-	if (edma->db_offset == ~0)
-		return 0;
+	if (ep->msix_size)
+		count++;
 
-	return 1;
+	return count;
 }
 
 static int
@@ -887,7 +888,7 @@ dw_pcie_ep_get_aux_resources(struct pci_epc *epc, u8 func_no, u8 vfunc_no,
 	resource_size_t db_offset = edma->db_offset;
 	resource_size_t dma_ctrl_bar_offset = 0;
 	resource_size_t dma_reg_size;
-	int count;
+	int count, n = 0;
 
 	count = dw_pcie_ep_get_aux_resources_count(epc, func_no, vfunc_no);
 	if (count < 0)
@@ -899,35 +900,46 @@ dw_pcie_ep_get_aux_resources(struct pci_epc *epc, u8 func_no, u8 vfunc_no,
 	if (!count)
 		return 0;
 
-	dma_reg_size = pci->edma_reg_size;
+	if (pci->edma_reg_size && edma->db_offset != ~0) {
+		dma_reg_size = pci->edma_reg_size;
 
-	rsvd = dw_pcie_ep_find_bar_rsvd_region(ep,
-					       PCI_EPC_BAR_RSVD_DMA_CTRL_MMIO,
-					       &dma_ctrl_bar,
-					       &dma_ctrl_bar_offset);
-	if (rsvd && rsvd->size < dma_reg_size)
-		dma_reg_size = rsvd->size;
+		rsvd = dw_pcie_ep_find_bar_rsvd_region(ep,
+						       PCI_EPC_BAR_RSVD_DMA_CTRL_MMIO,
+						       &dma_ctrl_bar,
+						       &dma_ctrl_bar_offset);
+		if (rsvd && rsvd->size < dma_reg_size)
+			dma_reg_size = rsvd->size;
 
-	/*
-	 * For interrupt-emulation doorbells, report a standalone resource
-	 * instead of bundling it into the DMA controller MMIO resource.
-	 */
-	if (range_end_overflows_t(resource_size_t, db_offset,
-				  sizeof(u32), dma_reg_size))
-		return -EINVAL;
+		/*
+		 * For interrupt-emulation doorbells, report a standalone resource
+		 * instead of bundling it into the DMA controller MMIO resource.
+		 */
+		if (range_end_overflows_t(resource_size_t, db_offset,
+					  sizeof(u32), dma_reg_size))
+			return -EINVAL;
 
-	resources[0] = (struct pci_epc_aux_resource) {
-		.type = PCI_EPC_AUX_DOORBELL_MMIO,
-		.phys_addr = pci->edma_reg_phys + db_offset,
-		.size = sizeof(u32),
-		.bar = dma_ctrl_bar,
-		.bar_offset = dma_ctrl_bar != NO_BAR ?
-				dma_ctrl_bar_offset + db_offset : 0,
-		.u.db_mmio = {
-			.irq = edma->db_irq,
-			.data = 0, /* write 0 to assert */
-		},
-	};
+		resources[n++] = (struct pci_epc_aux_resource) {
+			.type = PCI_EPC_AUX_DOORBELL_MMIO,
+			.phys_addr = pci->edma_reg_phys + db_offset,
+			.size = sizeof(u32),
+			.bar = dma_ctrl_bar,
+			.bar_offset = dma_ctrl_bar != NO_BAR ?
+					dma_ctrl_bar_offset + db_offset : 0,
+			.u.db_mmio = {
+				.irq = edma->db_irq,
+				.data = 0, /* write 0 to assert */
+			},
+		};
+	}
+
+	if (ep->msix_size) {
+		resources[n++] = (struct pci_epc_aux_resource) {
+			.type = PCI_EPC_AUX_MSIX_TABLE,
+			.phys_addr = ep->msix_phys,
+			.size = ep->msix_size,
+			.bar = NO_BAR,
+		};
+	}
 
 	return 0;
 }
diff --git a/drivers/pci/controller/dwc/pcie-designware.h b/drivers/pci/controller/dwc/pcie-designware.h
index 6d788aa00011..1d31e522f7d0 100644
--- a/drivers/pci/controller/dwc/pcie-designware.h
+++ b/drivers/pci/controller/dwc/pcie-designware.h
@@ -518,6 +518,10 @@ struct dw_pcie_ep {
 	void __iomem		*msi_mem;
 	phys_addr_t		msi_mem_phys;
 
+	/* Optional MSI-X table region a glue driver wants exposed in a BAR */
+	phys_addr_t		msix_phys;
+	resource_size_t		msix_size;
+
 	/* MSI outbound iATU state */
 	bool			msi_iatu_mapped;
 	size_t			msi_iatu_mapped_offset;
diff --git a/include/linux/pci-epc.h b/include/linux/pci-epc.h
index f247cf9bcf1a..afe18d677a19 100644
--- a/include/linux/pci-epc.h
+++ b/include/linux/pci-epc.h
@@ -65,6 +65,8 @@ struct pci_epc_map {
  * enum pci_epc_aux_resource_type - auxiliary resource type identifiers
  * @PCI_EPC_AUX_DOORBELL_MMIO: Doorbell MMIO, that might be outside the DMA
  *                             controller register window
+ * @PCI_EPC_AUX_MSIX_TABLE: Memory region backing the MSI-X table and PBA,
+ *                          which a function driver can expose in a BAR
  *
  * EPC backends may expose auxiliary blocks (e.g. DMA engines) by mapping their
  * register windows and descriptor memories into BAR space. This enum
@@ -72,6 +74,7 @@ struct pci_epc_map {
  */
 enum pci_epc_aux_resource_type {
 	PCI_EPC_AUX_DOORBELL_MMIO,
+	PCI_EPC_AUX_MSIX_TABLE,
 };
 
 /**

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
