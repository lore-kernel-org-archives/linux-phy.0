Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3931A606A32F
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 01:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=dZbq/p0u;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jsvy3D8p;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=b9RmoLst
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=bs1x3L47VOhXKHheXFylMa66LPyUIfZWTXdOb9MkxPQ=; b=dZbq/p0uOGOf7zTxoaUCoj6DCY
	e6no0RzpN4pVWNFTmixuebLqSPU/+6xZkH81TB084GaqOekgIH3FMEVnXJsDVsJYtny85xXn2C049
	Ul7kB0QC8l+92xZCcG1kEunR2jTHZV8RMYnNaSvWX85hzSgt9wZlUm/77M0zeVtU9AWw2ym65TKbk
	W4S7SJyYsNcMuPrBBlsF6dzBFefBesBN0BaGKtkY/tWSLbUe80eBs/Sicpz4itcjFdN7sF7rY92CT
	uGKumtsX0xCjFmNttD0k8pwwEWvOl0FyLnBFT3ymV5MJjrcfVo7LOfuBWu6uCtf0jnPnzfVRD5GyP
	eEum79Sw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejM1-00000003tiE-3xSu;
	Sat, 19 Dec 2026 01:35:21 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejLy-00000003thX-0e57
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 01:35:20 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0Jbwi1308959
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=; b=Jsvy3D8p8EvR+Lts
	UOxSEIfySkM2hYRfiincu39eXjCjgVw5x5HNFfDHb6uYHaBXoNzLnZPcdvmM7sSh
	rhI8STo+RnXyKa92PKcmf8lwxN4FQNjBsP5JYLYG87wz8BvmvqcOC3ZdPb+fAZTE
	2rxDwhfA9bvNcm935fVxjrj2sQBg7nJeAj9C2vAu/9q4uCAIGQCdV4A67MBLuchN
	ZVb+ax7JfE7YqrDAF8e6nJZW1TxNjLcCqxPZ2rclIZGVQg0RZe7oW2hEOXBNLzqy
	G3GPD2azsPR3QN1/N572SqMfzTjG55vSFTr0qo+o/snpJAE2CIfaY2DE9aTI7U37
	ChyKcA==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnf9nr58t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:17 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cd652c0385bso1824159a12.2
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 17:35:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644116; x=1798248916; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
        b=b9RmoLstXUM3Ko34WLanZ8uxNQ2CNTYDmDaG8iVKBDEwXbgGb7FBTvgiTpMXIz6kWR
         sLPm3S7jeig7wHHiSRLbxNh30lJM+tXqjrLqAiBNTmrYa/G20s8dxg2ziIzwCb7nKnL+
         bGvpuR+JaEfNByxt/L3dZ6fhF//5cA3OWlVubWYFnNN7GTtLfGsIUM/qQJ28F6pxzuSl
         /yXRBvCWjK06w1JU/R0sO7DtvtfNO0pQi8BWnlbmMqmsgnuwCiyyMzVUTvTID/HXyOme
         qwJxIWCOf+IYLLHoH+ZmxL0KYIUDVkyhfKQKCq+f8GbuCARIrNCmX7XFUONRwbq2J9R3
         7huQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644116; x=1798248916;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=leJhfPTELu1HmzFT6qO/qW/gXmx8ZiSaCgkyHzm9kms=;
        b=kRDFD4ifPzuNX4x8b4YyFoJTp4RK65QKCud0m40PkzF+vRRIummT7hgFDB1/8vVMSB
         kNSRWA4T0RPdeLzsZlUOjum36ChpUFcRCZ5REFP6ZyvBAUmmT1AgteoEeXJmWaBuNpZ/
         brr1cnJElhWYdj5yHqgR/sA2JkbI76ILJ/Zwod7O8fpZysXShKaSo7VHVM+GgF1s4AdT
         bCAAL35oIYO6cbevT9Gn3uUMWRn+thjaB79TazkUaUKtGHjGG6tuOgFlfBYtw1Tip+/p
         +zm5C6agNqZNHx16hwS1pKLry3rJtjBy+bO++UH0oyodxyjkS9GHaUuCyTWeRxZRq1b5
         2bBQ==
X-Forwarded-Encrypted: i=1; AL+hErGpS+cpFHTeATInZ8RPtFpHYVpjXyVsS1CdfA50y8EQwEd94Ryh/FVpJC4pPGsM1oHthPlzHbxpnfY=@lists.infradead.org
X-Gm-Message-State: AB4q+uE+NA59VP3E5jn8A/SEkmUP111W5CBdC6A31eK6m0uIvGGKfwlk
	5XzU/yLsM4fKTmQ6UqK7qSeAm9IOsnII/zsI8t96nHcRlWOtJlWLj7CCEl8dgZYXxdv88s0epfm
	nocdjexeyLz4LRkeBy5knCmE0Ua4IN6aXnoWWEyyrmB6pKtqSgwRahDQRW10XUgW6qTfe
X-Gm-Gg: AZFdTZfmGx/bsE6u9jtBM7WT6oYf0YhAC96A2ylB+0hWW7mGeCd3Ervca7HnToikKG3
	1Dgn90og2lwd9P0npFNYiOQuq+RRQMiQ+/AyCfCB5D1HUzSDdiJ93SGWgmQO6OCSu39nHDvZrH5
	FQ2H79UK1V3FsjNq58hMJjT4jswugz57AdqQ19CIziy2r+L8iWtrpLhrVHV1/W3KDJfDl8UcXro
	jqWAj3EXyQNd6a5WfqhWYVlAn/QX53Gn9qHboeblHc8oziRVXmOkn/K6xjyWnpVdB3IhL2QiSlT
	izWu4DhN/tRviN0hkkrc8I322Veu9GG47uHaYQSQezDFIUmIMkqg3gelEQ+Drp2wbU0TcGLj/dc
	oyvPaw7kT1o6WNGp1DdgOfROOHbRK9Ffgwfo5LAbdPZ8IfyxsI3SDsRdNIF2JQprHM/AKjzZShK
	YaPPE6ZCKC261jI5p49Cw=
X-Received: by 2002:a05:6a20:7d99:b0:428:53d7:1233 with SMTP id adf61e73a8af0-42cd14ab27amr166386637.74.1797644116186;
        Fri, 18 Dec 2026 17:35:16 -0800 (PST)
X-Received: by 2002:a05:6a20:7d99:b0:428:53d7:1233 with SMTP id adf61e73a8af0-42cd14ab27amr166350637.74.1797644115692;
        Fri, 18 Dec 2026 17:35:15 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:15 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:40 +0530
Subject: [PATCH v2 04/13] PCI: qcom-ep: Add MSI-X support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-nord_ep-v2-4-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=3573;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=95XHMGw8CzqUOL1m6mkjmo49ozisyg+bJjctZF+8KLQ=;
 b=qg65rB1wMg+lveN55T8bntIkbB5UNbgNhnzGMuDS1K0nm07/V5ixYYbd51csU5RpZEeXav6ED
 JhA3IuGNLG/Biv0FCO+CDZvS/JQ/DOEVBNtn3sTyWQLrrkc1ngN+qyE
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b25df55 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VkfZPzEoNDJlzTjSGh4A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-GUID: IHvxXSxNom_z1OyWeZ-gZ9eUHWdpaf2L
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX9R3sr4lFVxA+
 H8ZBConQoHiU2eg0AxncndSsy6wMsl3df/PB/aaqKSgc9LFVbE7d6Mh1wriko3F3rFe/7yCJKwz
 hZkz30v5Dw1J0jDVvgtw0rERDKOIMelDTD50UdUdK0W93lkIFQEKxfIupB085FOL8wyHJ/EfS/v
 PVkSfPOOla304E3BQcjyclXL0N0slmtSmT28xVbyvKbFjjZYuy0V60sL9XP5J9ZKgmZlV98t4Z6
 fapglfVlo1iHB+UcZgfb7lZJZP/OKSeZT8dUvLrx4D9d0gvy2c0roimFvpLvtjpljP8QomGxSrJ
 pTG+0+G5JYApGab7ICm1ejHMtEGWCpd9AxB3+leq6ZoJHnwJd6OKmocm9oB2Qczf3ILUWAaxMBz
 YP+tchV7R7+1W2tFSgF2OViq+dqStLKOk83OzM9zzPD1d9sU1hj5tT4j/YW1U+lUUIfts1ghM+B
 Kz6h8inCwNrFIXWcAlQ==
X-Proofpoint-ORIG-GUID: IHvxXSxNom_z1OyWeZ-gZ9eUHWdpaf2L
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXz+ASwN0piJo3
 0p2Jq3wKM2J95Cs920YLYGuApChg9y9nVoul+QsopxEJSSqFltxpxyv5PXnDqdxIoWdkGCX0iQn
 G3LS2sSct7TJdx/FqvFxL3ovyE9VAhE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 spamscore=0 bulkscore=0 malwarescore=0
 phishscore=0 lowpriorityscore=0 adultscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_173519_627174_FFFC9319 
X-CRM114-Status: GOOD (  18.00  )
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

The controller can signal interrupts using MSI-X in addition to MSI.
Add an MSI-X-capable pci_epc_features variant and let a SoC config select
it through a new ->epc_features pointer returned from ->get_features().
Route PCI_IRQ_MSIX requests in ->raise_irq() to
dw_pcie_ep_raise_msix_irq_doorbell().

When the controller's device tree provides a "msix" region, record it in
struct dw_pcie_ep so it is advertised to the endpoint function through the
EPC auxiliary-resource API, rather than the function reaching into this
controller's platform device.

No functional change for existing SoCs, which leave ->epc_features unset.

Signed-off-by: Anvita T <anvita.t@oss.qualcomm.com>
Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom-ep.c | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom-ep.c b/drivers/pci/controller/dwc/pcie-qcom-ep.c
index 2d7ddf8d173f..a95b86d08be7 100644
--- a/drivers/pci/controller/dwc/pcie-qcom-ep.c
+++ b/drivers/pci/controller/dwc/pcie-qcom-ep.c
@@ -170,12 +170,14 @@ enum qcom_pcie_ep_link_status {
  * @override_no_snoop: Override NO_SNOOP attribute in TLP to enable cache snooping
  * @disable_mhi_ram_parity_check: Disable MHI RAM data parity error check
  * @firmware_managed: Set if the controller is firmware managed
+ * @epc_features: EPC features to advertise; NULL selects the default set
  */
 struct qcom_pcie_ep_cfg {
 	bool hdma_support;
 	bool override_no_snoop;
 	bool disable_mhi_ram_parity_check;
 	bool firmware_managed;
+	const struct pci_epc_features *epc_features;
 };
 
 /**
@@ -611,6 +613,17 @@ static int qcom_pcie_ep_get_io_resources(struct platform_device *pdev,
 	if (IS_ERR(pcie_ep->mmio))
 		return PTR_ERR(pcie_ep->mmio);
 
+	/*
+	 * Optional MSI-X table region. When present, expose it to the endpoint
+	 * function via the EPC auxiliary-resource API instead of having the
+	 * function reach into this controller's platform device.
+	 */
+	res = platform_get_resource_byname(pdev, IORESOURCE_MEM, "msix");
+	if (res) {
+		pci->ep.msix_phys = res->start;
+		pci->ep.msix_size = resource_size(res);
+	}
+
 	syscon = of_parse_phandle(dev->of_node, "qcom,perst-regs", 0);
 	if (!syscon) {
 		dev_dbg(dev, "PERST separation not available\n");
@@ -806,6 +819,8 @@ static int qcom_pcie_ep_raise_irq(struct dw_pcie_ep *ep, u8 func_no,
 		return dw_pcie_ep_raise_intx_irq(ep, func_no);
 	case PCI_IRQ_MSI:
 		return dw_pcie_ep_raise_msi_irq(ep, func_no, interrupt_num);
+	case PCI_IRQ_MSIX:
+		return dw_pcie_ep_raise_msix_irq_doorbell(ep, func_no, interrupt_num);
 	default:
 		dev_err(pci->dev, "Unknown IRQ type\n");
 		return -EINVAL;
@@ -852,9 +867,25 @@ static const struct pci_epc_features qcom_pcie_epc_features = {
 	.bar[BAR_2] = { .only_64bit = true, },
 };
 
+static const struct pci_epc_features qcom_pcie_epc_features_msix = {
+	DWC_EPC_COMMON_FEATURES,
+	.linkup_notifier = true,
+	.msi_capable = true,
+	.msix_capable = true,
+	.align = SZ_4K,
+	.bar[BAR_0] = { .only_64bit = true, },
+	.bar[BAR_2] = { .only_64bit = true, },
+};
+
 static const struct pci_epc_features *
 qcom_pcie_epc_get_features(struct dw_pcie_ep *pci_ep)
 {
+	struct dw_pcie *pci = to_dw_pcie_from_ep(pci_ep);
+	struct qcom_pcie_ep *pcie_ep = to_pcie_ep(pci);
+
+	if (pcie_ep->cfg && pcie_ep->cfg->epc_features)
+		return pcie_ep->cfg->epc_features;
+
 	return &qcom_pcie_epc_features;
 }
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
