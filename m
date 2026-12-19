Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3036606A334
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 01:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=kY6/nlKK;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e2TlyQsU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dVwtEkx8
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=O3Amx0DTOs14b9qdf/hJFUH8NV9A0JBfjUiBjbCarI0=; b=kY6/nlKKpAjLI3IdLQPBGFcD3R
	t6vy64EldFmCWjUJ9kyBB/w/cpGkd7QclwbIPNefDUhJ2WAdtdHuFzUir8KyKxq3zRsyuNh45quKg
	sITw56cJ0wztm1E5MhPqKz/L3G00XEoBUwz5BF+53iAiBM2gGxOwznBUYfPMLH1y7FkTBNkX0/EeE
	CaVSZ+Vhh2WVMSAD4xdHXXn/3nLBbW2nvcAkAf/g28YFvW+LAtIBUEGmopajgpqwyxTfpx0iafbp/
	TkiJ21KbGYv0+a4PgfyO2PMSZg//AyatjwRQbVGdRzSr44NWOm2O01zKO2BVmkAnmupW/NST6I4IW
	drn84akQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejMH-00000003tkI-06Mz;
	Sat, 19 Dec 2026 01:35:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejM4-00000003tif-1ZIe
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 01:35:30 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINR9DT3118987
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=; b=e2TlyQsUbzpOZsc3
	HfdILuL4wmQkqhL+7/2nATrwncQFjl8OGpx8ifeA4si5QhlTBd2eTZpszrIXKahl
	t/TTWLxHAyzQUtX0ji/V+iDGsZiOA/ZK2pGSmYoITgHRcbt/fY54FPOXwihrA+vR
	x7EZzv+YoNC2YPAMBOSO9DCTY73lJv8QGL1P9jghVcw94nU2SPn+0c3O6LFY2ddH
	eUhS+UhHqggQ4WuXWKv/znLaPN//ynFvnZTcJ3Srme7LuptKNzY/ijlgy9G7GB62
	UO3PCH6+p17IR019SqhAQ8AeVDXpoKMLuW32V8G03bHPmoh/zKw+PSBB+wkah2eC
	EGqDUw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn4v3tmh3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:23 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cd66551e02cso3349610a12.2
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 17:35:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644123; x=1798248923; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=;
        b=dVwtEkx8yYzLYpIidcJqXBfYNpg2kyzajhnNHQkd4XNRO5lJSFo75BUE11e8d1sUF5
         8V7N0lwFqsieN2/fJh80pkM/iZ4okBI5ItkoB/WWSOyXnyso1nzuTFyJjFSrKG5ZCyri
         DuaV39Vh/yyD/gfLcu0mXYnRq0uvGKUZ5j72qrFixk0eucHi/DlCTu0S8ORoOzMNsX2H
         l4ZBKVnLPcwmsAmBKVTkohu5M2fhvXE+5OPa7G3zO6Ck6hNbf98uLZPLhjeUqX324VCQ
         mThCRJbStslyx8x0hOhBUg3CTp7mcLD7YkVM2dPMwqs1z4FeOKZis4P/tpI2QjMAGhpq
         zfwQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644123; x=1798248923;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AMuygw6hCOXaQvL8X6yWaRdmsxBO7tkY+G+piV6Owy0=;
        b=K+gMkE3/OH/krfE31wd/pf0xdJmI24E5wMVV1kh7NGDTBmLvpaZy6z1uLnMKsAcwIi
         HZbQ1KyQbxgnkmaIqUoLDQiw+FKuhHwfCm+i7IY+yJEQTq5TSVFOrPOXQs9AdPVZI2bq
         yxROh7ofyUyTm87vWaN9xbE1Cv/auwNJQuLcIIra/K7t54NnURez2fyWt94wTwSnFB0e
         esTjevF9Kqed62oxsYKQmX1mVSC9xZD4hGvRzeGrq7VlgjpZ2h6rmhN21EknAswVf6Ag
         j7jh27qmiNuUDxzCX5em89L+BM2Mz39YhQtCuiQAlW481xBbqyAr7sRI9GjtB1iMhz7X
         C4Xg==
X-Forwarded-Encrypted: i=1; AL+hErHSYAfJy/LkMQHjCH+FL5gPlYc9Ip9f/asWaaSGq1ZfOgUr5LgZkmELrd4oCJKhI7tHgUwJnTGeHpo=@lists.infradead.org
X-Gm-Message-State: AB4q+uEXtq+qQItoUtqXqX3CTsnL4FjjBCv2S72eOROs6ZyGcmjPE1JD
	opETnDqsQiuaUlZqTfQWsvuqDnNqAlmXQg3fAQfQaAGm+nGy/FfLijr+ASvuMvIZovWGfZr9nFa
	KJHyC62QDflq3sulqKS6BKgS45G8/Oi4oAwlxA47kaalEExPBfJPzVPIfCtKKqygHf6+2
X-Gm-Gg: AZFdTZf1+Art0XuHC2jmS8rd64bkmXeLCojBYEvAPOoEhHiv1AavnIGlc04BUGUuP/i
	rTBab9nLdg3b3BNRpeGQ0DaaA8KMjkjtLAXqKzlb9jK4cUsJZiyMWnBg3le8b0u+BxN9Ulgs131
	ewxhCFvlZpH2rjv3ms8AfBVjSC0zRLcIYe7pH6At2HklUp2vV9uMl20wNsNXRQ1hkKvV2B03m2l
	wzxipu3JBThsx0gAJngg6C2VTvCoPFBKVbCousx1ikzxptRMzpAxcmWrJsA+Ya9cxVIcl5cNUoW
	i2MEbSSuvGbydsKvHFx2k9kuFdqQQGZVU+GeNn8QOmlbcV0aXScNMXUqw4TBBYfkrQ6uUinYgI3
	r1V8+6VMllm9OWpzo1P8hr0ltnoEBZFvIVJaXRs5FqiHpUdzJF1dSFn9cgTRWOcSxWqcK1ogqxn
	d5p2yfwbSVF1pqlYID89c=
X-Received: by 2002:a05:6a20:3d05:b0:424:4526:f0a7 with SMTP id adf61e73a8af0-42cd1d9711cmr162407637.37.1797644122988;
        Fri, 18 Dec 2026 17:35:22 -0800 (PST)
X-Received: by 2002:a05:6a20:3d05:b0:424:4526:f0a7 with SMTP id adf61e73a8af0-42cd1d9711cmr162381637.37.1797644122484;
        Fri, 18 Dec 2026 17:35:22 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:22 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:41 +0530
Subject: [PATCH v2 05/13] PCI: epf-mhi: Add MSI-X support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-nord_ep-v2-5-1e2287dffd23@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Anvita T <anvita.t@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=5831;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=6EANcJ3VZ+1O22MzceNHwL1IgzNwTZFTf/2LqZv7q9M=;
 b=+ciHekBAGjqdrZovZ9GHALh3BvHwZOI6VhlmG04juZNIh1kUA8xnjfgSLRhBNFmAcPj2uvB8P
 Wof/Rybd0AXCpBE4zJDxYFHU1Q5dTnyM7L8bMzfFEBzC5hnRkO4BWq8
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-ORIG-GUID: ANlC6eO-DUj9Uk0GCEenYIgG04JLSPrM
X-Proofpoint-GUID: ANlC6eO-DUj9Uk0GCEenYIgG04JLSPrM
X-Authority-Analysis: v=2.4 cv=dZYVTnXe c=1 sm=1 tr=0 ts=6b25df5b cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=HmmMj9HcjZtNFE-1y1IA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX8SoOJDWI8KLj
 ENRPcvNe5clANQM3Pw9dPBk0+USE06z9GHohq++rzn9IsYPCzX0VKPVPWp7j4GtGMsqWsl1EmuT
 E+8z1DmihaTy9DiWXLM2HUNMN0ncjobrLRfV+ZUwdR3I0bz1Ub43Qv74yKEkudjWSc4KyjFPU/I
 DS0OWhRb0zSA+xIwVAYG8SwSpBCVs/r0tneduptF0mUbQEFf5CXoLKS8xUMDXMeg1KqzSrxCNGF
 qMD2b71iaD+l1vFMFvIIBXdOn9SzuBt5RqsoMqZoWSWbsj7JuwyW6T1Xij0XV3S+sLirv3aFKm+
 aYJEx1yVolJ5vC1pAGnNsslnD6HZST0uwZZVBjb5OO2T1IdW5q4Yqx/TTjpluc5+Q1h8XSTKcTU
 ol1fHOTU1Z2UyxE5Z7hfCTBNO7dPxkqp/s/w12B1Dlist5MUBe/z68V718BHDu6QsYu7r4y+6OK
 10Yog+XaJF71PwkgHWA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX7xtjgzYxFAd5
 6cnie6RfcsQwfIy6qdJRIZdF8zYikjHRgKiPGmkuPj75MapJGaZrAveGQvu1qbD2Bsas9+Uv/uX
 a9VzYwfTEMoh41aLeZi2z3gLSffAxLQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 spamscore=0 bulkscore=0 suspectscore=0
 lowpriorityscore=0 impostorscore=0 clxscore=1015 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_173529_103893_2D388E4C 
X-CRM114-Status: GOOD (  23.89  )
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

From: Anvita T <anvita.t@oss.qualcomm.com>

Allow the MHI endpoint function to signal interrupts using MSI-X when the
endpoint controller supports it. On controllers whose epc_features
advertise msix_capable, obtain the MSI-X table region from the controller
via pci_epc_get_aux_resources() and program it into a dedicated BAR,
selectable per personality via info->msix_bar.

Fetch epc_features earlier in epc_init() so the MSI-X capability can be
checked before setting up the BARs. At interrupt time, select
PCI_IRQ_MSIX over PCI_IRQ_MSI based on whether MSI-X has been enabled by
the host.

Signed-off-by: Anvita T <anvita.t@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/endpoint/functions/pci-epf-mhi.c | 70 ++++++++++++++++++++++++++--
 1 file changed, 65 insertions(+), 5 deletions(-)

diff --git a/drivers/pci/endpoint/functions/pci-epf-mhi.c b/drivers/pci/endpoint/functions/pci-epf-mhi.c
index 52cfffcfd5ca..351b7b5315fe 100644
--- a/drivers/pci/endpoint/functions/pci-epf-mhi.c
+++ b/drivers/pci/endpoint/functions/pci-epf-mhi.c
@@ -34,6 +34,7 @@ struct pci_epf_mhi_ep_info {
 	const struct mhi_ep_cntrl_config *config;
 	struct pci_epf_header *epf_header;
 	enum pci_barno bar_num;
+	enum pci_barno msix_bar;
 	u32 epf_flags;
 	u32 msi_count;
 	u32 mru;
@@ -230,12 +231,17 @@ static void pci_epf_mhi_raise_irq(struct mhi_ep_cntrl *mhi_cntrl, u32 vector)
 	struct pci_epf_mhi *epf_mhi = to_epf_mhi(mhi_cntrl);
 	struct pci_epf *epf = epf_mhi->epf;
 	struct pci_epc *epc = epf->epc;
+	unsigned int type = PCI_IRQ_MSI;
+
+	if (epf_mhi->epc_features->msix_capable &&
+	    pci_epc_get_msix(epc, epf->func_no, epf->vfunc_no) > 0)
+		type = PCI_IRQ_MSIX;
 
 	/*
 	 * MHI supplies 0 based MSI vectors but the API expects the vector
 	 * number to start from 1, so we need to increment the vector by 1.
 	 */
-	pci_epc_raise_irq(epc, epf->func_no, epf->vfunc_no, PCI_IRQ_MSI,
+	pci_epc_raise_irq(epc, epf->func_no, epf->vfunc_no, type,
 			  vector + 1);
 }
 
@@ -714,11 +720,63 @@ static int pci_epf_mhi_epc_init(struct pci_epf *epf)
 {
 	struct pci_epf_mhi *epf_mhi = epf_get_drvdata(epf);
 	const struct pci_epf_mhi_ep_info *info = epf_mhi->info;
+	struct pci_epf_bar *msix_bar = &epf->bar[info->msix_bar];
 	struct pci_epf_bar *epf_bar = &epf->bar[info->bar_num];
 	struct pci_epc *epc = epf->epc;
 	struct device *dev = &epf->dev;
 	int ret;
 
+	epf_mhi->epc_features = pci_epc_get_features(epc, epf->func_no, epf->vfunc_no);
+	if (!epf_mhi->epc_features)
+		return -ENODATA;
+
+	if (epf_mhi->epc_features->msix_capable) {
+		struct pci_epc_aux_resource *aux;
+		phys_addr_t msix_phys = 0;
+		resource_size_t msix_size = 0;
+		int naux, i;
+
+		naux = pci_epc_get_aux_resources_count(epc, epf->func_no,
+						       epf->vfunc_no);
+		if (naux > 0) {
+			aux = kcalloc(naux, sizeof(*aux), GFP_KERNEL);
+			if (!aux)
+				return -ENOMEM;
+
+			ret = pci_epc_get_aux_resources(epc, epf->func_no,
+							epf->vfunc_no, aux, naux);
+			for (i = 0; !ret && i < naux; i++) {
+				if (aux[i].type == PCI_EPC_AUX_MSIX_TABLE) {
+					msix_phys = aux[i].phys_addr;
+					msix_size = aux[i].size;
+				}
+			}
+			kfree(aux);
+		}
+
+		if (!msix_phys) {
+			dev_err(dev, "No MSI-X table region provided by the controller\n");
+			return -EINVAL;
+		}
+
+		msix_bar->phys_addr = msix_phys;
+		msix_bar->size = msix_size;
+		msix_bar->barno = info->msix_bar;
+		msix_bar->flags = info->epf_flags;
+		ret = pci_epc_set_bar(epc, epf->func_no, epf->vfunc_no, msix_bar);
+		if (ret) {
+			dev_err(dev, "Failed to set MSI-X BAR: %d\n", ret);
+			return ret;
+		}
+
+		ret = pci_epc_set_msix(epc, epf->func_no, epf->vfunc_no,
+				       info->msi_count, info->msix_bar, 0);
+		if (ret) {
+			dev_err(dev, "Failed to set MSI-X configuration: %d\n", ret);
+			return ret;
+		}
+	}
+
 	epf_bar->phys_addr = epf_mhi->mmio_phys;
 	epf_bar->size = epf_mhi->mmio_size;
 	epf_bar->barno = info->bar_num;
@@ -743,10 +801,6 @@ static int pci_epf_mhi_epc_init(struct pci_epf *epf)
 		return ret;
 	}
 
-	epf_mhi->epc_features = pci_epc_get_features(epc, epf->func_no, epf->vfunc_no);
-	if (!epf_mhi->epc_features)
-		return -ENODATA;
-
 	if (info->flags & MHI_EPF_USE_DMA) {
 		ret = pci_epf_mhi_dma_init(epf_mhi);
 		if (ret) {
@@ -763,6 +817,7 @@ static void pci_epf_mhi_epc_deinit(struct pci_epf *epf)
 	struct pci_epf_mhi *epf_mhi = epf_get_drvdata(epf);
 	const struct pci_epf_mhi_ep_info *info = epf_mhi->info;
 	struct pci_epf_bar *epf_bar = &epf->bar[info->bar_num];
+	struct pci_epf_bar *msix_bar = &epf->bar[info->msix_bar];
 	struct mhi_ep_cntrl *mhi_cntrl = &epf_mhi->mhi_cntrl;
 	struct pci_epc *epc = epf->epc;
 
@@ -773,6 +828,8 @@ static void pci_epf_mhi_epc_deinit(struct pci_epf *epf)
 		mhi_ep_unregister_controller(mhi_cntrl);
 	}
 
+	if (epf_mhi->epc_features && epf_mhi->epc_features->msix_capable)
+		pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, msix_bar);
 	pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, epf_bar);
 }
 
@@ -896,6 +953,7 @@ static void pci_epf_mhi_unbind(struct pci_epf *epf)
 	struct pci_epf_mhi *epf_mhi = epf_get_drvdata(epf);
 	const struct pci_epf_mhi_ep_info *info = epf_mhi->info;
 	struct pci_epf_bar *epf_bar = &epf->bar[info->bar_num];
+	struct pci_epf_bar *msix_bar = &epf->bar[info->msix_bar];
 	struct mhi_ep_cntrl *mhi_cntrl = &epf_mhi->mhi_cntrl;
 	struct pci_epc *epc = epf->epc;
 
@@ -912,6 +970,8 @@ static void pci_epf_mhi_unbind(struct pci_epf *epf)
 	}
 
 	iounmap(epf_mhi->mmio);
+	if (epf_mhi->epc_features && epf_mhi->epc_features->msix_capable)
+		pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, msix_bar);
 	pci_epc_clear_bar(epc, epf->func_no, epf->vfunc_no, epf_bar);
 }
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
