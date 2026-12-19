Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 075F3606A332
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 01:36:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=CCT4et7t;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZbjoDmq8;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DOjWzMYe
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=qixevfSm58VCVy73frTpZ0D3Hyc3Xx2WkOVxwc/zFWc=; b=CCT4et7tgU0EhAJk3MweavrLGI
	P5S+ZLfHsmOstikSyFQc6yFGo6h1wAyjGhXEm/ryuhHRdNP+4sRD6eiA8QWRoZWpEFKYEHPzOqfLe
	VXzhh+TWuXdxExT5oP6AoFZaA0Rf/haKASWNyqho8AoZpn2oj7wxZcoU0FrzLk4z45k7X9orG+aF4
	GXfUzuG0KPfjyTLKHeV0xVyjHJ34RhUieRFeC5cGjICcp6T3lsg4LiShw4hz+GBvbYzcvH5vojJX+
	SOdKsTWRCSLtlItSoSELOnnIgCRVgTSnsqbO+nuhrri5Vwei+XmwpyQwNo5qPlyMXmLgkg1+lpZOo
	vOie6fLA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejMl-00000003tqM-30vk;
	Sat, 19 Dec 2026 01:36:07 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejMd-00000003tp2-0Eh3
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 01:36:06 +0000
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BINQsWT012827
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=; b=ZbjoDmq85C/Tofzd
	04++1h4fT5mNkiksA49e9+/2exrpJB3EBDGdmNT2kxLKRwTIufsi8REbqWpumWnJ
	JGMeaeGBv8LOse0bJToPmDpIYBAXtdIVTufguzLIxgPzGPghJKzvJEKY+JZ11h6m
	GFiNnw/r8K6cqqS1F/nqYAHipYUC9UkYbkPVIzDSLUgCLOkXOKUU/qbnSZe0qsN9
	fEwJzLXpBVsloHSgytj2IaC+WxI9kLTVw05B9e+HgJqwO1Md3M9J56e7eedau6X+
	fqN4JhXdU3no2ZvvF5ltqtiNThpu/DZrjGQsWOFTFpJK6Bkq/Y3k8xjYDoYbmCSX
	4g678g==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn8hf1kkd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:57 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1dd962a3eso2645014a12.1
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 17:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644157; x=1798248957; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
        b=DOjWzMYe2pUUBmsUCoH3FZg36hjqDxUp43hkSuiTHdeOKmaqkBPeZBE0uSH04NwynX
         Bv2oP4QLCp8OgN3XhiOZu6Pf3Uo20MwObM31lX6cmRe04qjqXMxf3aLkil4uPe6fHt0w
         YfDHYJiKNaVqOL1OvNsae4uQXKuq1yDT11dcTqCnZFp9ODOryHnGGNaybnMZ/ehdHuB3
         D9C7aHOVEqOCONeppDpOkviFMgZjLvY78DwewJfcChenrBGfvAx0QYJiOlgEj9weAvK9
         f/oCCxfrTb/qeoyQk2v3c5tHZq716bGR8cofudoHuC8h9WxBD7g/dTXcSFzPfZUdtB0O
         Oezg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644157; x=1798248957;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NjfRF9Et8gSmXa1+9QNTFhTt4CPmXuMvPn9uuaTNa/Q=;
        b=RVZ2CWQa1llI+XKymXWJPFuBf1NAqv3uSRrSd3QglYaHSnNnOHVSmxuSSHhGqdjme5
         fzT04Zr/BO5VqedLgtZD0/rxviL0KGB5ig9jUee+jS+cVs4Q1EpQMOI4K7vkfLsmuav2
         F4HjnifaHzBzZ489+ocmCdYCQmL3+fCYn96NlYQE+EYFW+6FpPQ6uz892HuaO0PIULF4
         5qs5JKJYe9vQ0nlQVsga9PQ09r61IdqzNR82RRqDeuXHL+xzabWhLHexAElJHDiLR8Ps
         CJLLqW7SZfnPxixie5prIGGBHd6vmCrW4HlHY+FuSPUVy3MmLlMK6BgW/ELG2v5i+hFg
         qqeg==
X-Forwarded-Encrypted: i=1; AL+hErH7IS51Fh/Qo5WSAZ6cKXPt3FqzyP4jRNNDyczgwB4OFK8jEATzz/Wrzt3OjEFR6PL6uCC1H+hbwpY=@lists.infradead.org
X-Gm-Message-State: AB4q+uHcENARiBgJHexuuF9PsyOHQEeMKioGroz3duf+boeLsey5UHNZ
	rHnhx1ZVBzy7n21D+cHav6wWsUXg6HBAvRH0VyyrywKy2XsQvPwExJ1ktdB/OPoGBINTQq8n3Hc
	VDiw6pOteDKEHEnP6le41cuZP0H+OD74nTC8DVB6ARxgGy5bo6y0J79rNhjijOPoGPNvC
X-Gm-Gg: AZFdTZcGZT0CSiS1FlFNvmMYHnCcEx+LvfICxTRcA6BHgkWcb132XsFmZyMFVsCmdNM
	gVgZKnJwBq6AL7sO6zAFW0byIo9fOv0uLJTPLEeK+lbIU6B3PQsnuDPZvjA/4qSVfgKP2AMlp1Y
	p3RrdtNbsqZbp62eUxOLpiHkLuQRGCY1n6nTInvoXgi0gaGNRhpgYGCR6CtRf4Mk98yaH0bIwZw
	9FR7yoREjx19yNWDqamZVRlqyOthJu1fLkVFjC5aywsdbacKznnak9VHGROZTmZh2B4wT4vijpX
	ETRJI3OSeKIETbh6Cm6pS8M66xEYRytFLvUX39GNwYRFN2QKnI/CDhngOOmWjc3bYSg3omu3LPS
	DaXuESvxrQK0YTvsACcBJF4kdjSV0E9vMDSjyqW2DUUaVp3AQdiC5YcWyRI0rNNF4tVbNfjyruT
	lh7pPgEqpP0rMbwOusyIQ=
X-Received: by 2002:a05:6a21:e083:b0:414:a197:5709 with SMTP id adf61e73a8af0-42cd208839dmr159215637.45.1797644156866;
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
X-Received: by 2002:a05:6a21:e083:b0:414:a197:5709 with SMTP id adf61e73a8af0-42cd208839dmr159190637.45.1797644156374;
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:56 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:46 +0530
Subject: [PATCH v2 10/13] PCI: qcom-ep: Add Nord PCIe Endpoint controller
 support
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-nord_ep-v2-10-1e2287dffd23@oss.qualcomm.com>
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
        Frank Li <Frank.Li@nxp.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=2482;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=FC1bd0RED6sswov+4YoWFYELCH3BOFrqCZueWQiENzY=;
 b=1qBousGr9OuaJaGl8f8Bv5QUsMVJekeFXJ67Q0hFc+n79j5psZWQiEQs3zUfqTbzF8nhGPoM2
 8wJQ331mmJEDGenl96OMoknwq7gsnAhzwi3Japa16377EcBOcJ05m+F
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Authority-Analysis: v=2.4 cv=J7Q/fwnS c=1 sm=1 tr=0 ts=6b25df7d cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=v3XsYOnbjY9NYLbxQCcA:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX+MT/NXv9yg4E
 Q0LHgFPTX/jytTgBj3a4sOxsn914rD1O/kI5SH3ibA2Pwpyg31Z5AH9aqAwpHUy7b/MKiqjeoKq
 0OckesNJyO0e7ivwlkcYmwQ3gQ35FRo=
X-Proofpoint-ORIG-GUID: lA95TPhuuYMLI7ds2yXg70jNRXyzhACT
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX9N/Du8Q/6NVl
 xTc/CSJlr3y9tKnjwHuCaOXr71ndNKqd603jiUowp1Xy+1P3ehRQamYJV++mt9zd75Hd2u3ULid
 uigBIAnYKAxmcofwkKPUp53Jz4ivdF7sE5dbfg9pfaJQVSbuJhyJvIasvKlyEz73mtl1uvnz4IL
 h+oQeAoH9U0jNNGc9d95Hov/qMFpuUcymLefW3SN6UGBoMWbx3DjrLeskosNiK+59PKLuIsyBJY
 ETWskZcOBpNMpz4aZnMD8bch1UorgP0tKHHKaur5Tjm9rt3aqAObnQaeD1eNsJ14SiGlHmVdS+9
 njumIcVTD16u6tfg9Thuu/xv99rfmKp8PzWPT8MtI+tHBaHmEF5Nrp+84vF1so4qCyKV5KFEm5w
 +PzE8F0Tlg2Cai9x8bB+zQFQ4ev/qX8FFLnVE8euPYM6+R1igBIzMpk14GNLcnhFx112Pel1Sii
 UHnoeAlB8oTFexYF3Pw==
X-Proofpoint-GUID: lA95TPhuuYMLI7ds2yXg70jNRXyzhACT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 spamscore=0 suspectscore=0 adultscore=0 clxscore=1015
 malwarescore=0 bulkscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_173601_730886_85AEF4A5 
X-CRM114-Status: GOOD (  14.93  )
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

Add support for the PCIe Endpoint controller found on the Nord platform
via the qcom,nord-pcie-ep compatible. It supports HDMA, overrides the
NO_SNOOP attribute and disables the MHI RAM parity check, and is MSI-X
capable.

The Nord HDMA block spaces its per-channel register blocks 4K apart
instead of the dw-edma 256-byte default, so program edma.ch_space_sz
from the SoC config.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/pci/controller/dwc/pcie-qcom-ep.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom-ep.c b/drivers/pci/controller/dwc/pcie-qcom-ep.c
index a95b86d08be7..2072a959fd62 100644
--- a/drivers/pci/controller/dwc/pcie-qcom-ep.c
+++ b/drivers/pci/controller/dwc/pcie-qcom-ep.c
@@ -171,6 +171,8 @@ enum qcom_pcie_ep_link_status {
  * @disable_mhi_ram_parity_check: Disable MHI RAM data parity error check
  * @firmware_managed: Set if the controller is firmware managed
  * @epc_features: EPC features to advertise; NULL selects the default set
+ * @ch_space_sz: HDMA per-channel register space size in bytes. 0 selects the
+ *               dw-edma default (256).
  */
 struct qcom_pcie_ep_cfg {
 	bool hdma_support;
@@ -178,6 +180,7 @@ struct qcom_pcie_ep_cfg {
 	bool disable_mhi_ram_parity_check;
 	bool firmware_managed;
 	const struct pci_epc_features *epc_features;
+	u32 ch_space_sz;
 };
 
 /**
@@ -914,6 +917,7 @@ static int qcom_pcie_ep_probe(struct platform_device *pdev)
 		pcie_ep->pci.edma.ll_wr_cnt = 8;
 		pcie_ep->pci.edma.ll_rd_cnt = 8;
 		pcie_ep->pci.edma.mf = EDMA_MF_HDMA_NATIVE;
+		pcie_ep->pci.edma.ch_space_sz = pcie_ep->cfg->ch_space_sz;
 	}
 
 	platform_set_drvdata(pdev, pcie_ep);
@@ -995,7 +999,16 @@ static const struct qcom_pcie_ep_cfg cfg_1_34_0_fw_managed = {
 	.firmware_managed = true,
 };
 
+static const struct qcom_pcie_ep_cfg cfg_nord = {
+	.hdma_support = true,
+	.override_no_snoop = true,
+	.disable_mhi_ram_parity_check = true,
+	.epc_features = &qcom_pcie_epc_features_msix,
+	.ch_space_sz = SZ_4K,
+};
+
 static const struct of_device_id qcom_pcie_ep_match[] = {
+	{ .compatible = "qcom,nord-pcie-ep", .data = &cfg_nord},
 	{ .compatible = "qcom,sa8255p-pcie-ep", .data = &cfg_1_34_0_fw_managed},
 	{ .compatible = "qcom,sa8775p-pcie-ep", .data = &cfg_1_34_0},
 	{ .compatible = "qcom,sdx55-pcie-ep", },

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
