Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9681606A33C
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 01:35:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=wTDyfnJ7;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lT1Odt1L;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SM20T21A
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=Vr8Li3pgDdnAJQUjpba4jJmxmjBk2zAAWeYQ4ogiMUE=; b=wTDyfnJ7QanyPyI6cDF/mY887Q
	nNrAiymPmkmTmnuAs4P4pC+4vkBLD9GCufOPxhPh2ihiyAjMFAp3YukYezb8vxQRAgVHJKqe7JRDf
	pJQTMMmaKKw8D16lnHi0GceHPiiFXlhDUFj+a9+tilIm3VBNv+O9jwEksnWILKtU1a58fctqd8Tg/
	gDIAmoqhbIsnuIbIHIELCtGzzUANCWfCgKxRxj94yrVlxJ2Cw0Qpin9AtE80GjFhJM2PiOGJmaSJS
	9T3YyTqrrAvZEPYqPzOKyhUEBwscTNYLSqsVpIdj4dXglI9IMf50GEicLCOGS0hkerD8mXqOTmf1P
	EFZzwsng==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejMJ-00000003tlB-28e0;
	Sat, 19 Dec 2026 01:35:39 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejMB-00000003tje-0159
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 01:35:36 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0gbhV4193373
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=; b=lT1Odt1L+kmkNlbX
	YMo0ipBy2ZBF1v+nmySqPhm4O3p3YskJ2me7TPF/+01p6ZPxXSy43t4Os2JpKen1
	YBEWUXShkimkY9jaPYI3FPwiAPBV0EnusbEkEJuq1BJM4dg8o4BUx4YQ4ZO37DOJ
	hALQkZvH5UdaFFl7d8xztI2IdrJXaJI7ohvNDDNVuS0z5GddHtLdKX/w2edKNpeI
	zXllOqekpkTLgYjD3U0FFjgguGgVdBvzg4phN8Ie/ietNO5C1jdwIu8n5Xx9spS4
	xyc4AemFyN+1c3Q8qeWQM516WhcEePoH05xLTt2wIFLWx02rjkHJUttxlH5bR6GR
	O55QlA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmer3wh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:30 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cd65070d3feso791929a12.0
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 17:35:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644130; x=1798248930; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
        b=SM20T21AdYIQx5Mt7IpPtKSSqGPgDsEV5d0z9+imM8cY92jsoAPitoQKd6ZXYEk9PQ
         n7mDgzslgQC6nwzhkBkT9KalgGH6WjJjmk/ftEPDo5apDVFt5OfObSZMGGPc+FYk5Iag
         q93uBLM/uCFp3kyGcVRIId7vVijHU44fVjLL3IooT1XrAjYbkcmGrWDf5gfsJwXDtyKH
         bsjj7JXivrAFSpCPlAht2AbxkT9fBZSxvIJFL98C+F8kth7YQvV141SSx7+u8mft5/wV
         SogtTgTBB0IpsTwQ7Ygjqo3URGlZStgc2pfZppYEc6c34qR28IPblgoVQSHq+5NOINs4
         nyWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644130; x=1798248930;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mg9SP7rsmLt7J8HFSihMrsdzzecLkvi6rZbgLarLq0g=;
        b=lh1Wztl0Aa1SJa4S71gUDJKGRlNWFhHYtJ6uVyJSkJfWmVC2mINzqLMrTlZymfIAoM
         JIIuk2kZ0OPPU9RXb9YfK/IakzTk5rn6ySRGJr8dGADUhkvtsF7GYAQvLl6ot0FCLnFN
         OoqKuv4efs+Gr/Cv0l+lcj7xxEKg/LOATFr9lWrXX3YBG44emMBJjuiSAWBn+Bh2UPLH
         E5qC10zADzgJ7qfa2ygiEROGzGr/w3PwxbJ9NX/Uztzd+bEtWcPeuuZ3Q6JoDjcz3gcG
         DIYllDAsrXJGzY13HI60Y3jEFDZhLP39ZdcAQsmUkRrYM7YWfnxe9jr0Yjmoomwp6Vmt
         lt0A==
X-Forwarded-Encrypted: i=1; AL+hErGXPJ2Bok8Fx+2wz0MPYdMGS0QnsGeJpthme6JjiWL7g2PP80GXrOk2QcmQHt4HSy1ZU8meYquXeTs=@lists.infradead.org
X-Gm-Message-State: AB4q+uHK4sjw79RnMnDFP5oYW481qNQKBEqxtLk19Vn/JSJ/uqacXOSE
	c7ty8zDn32hXazQTPnaY6qyj1tjqS5y7fH109A4frHQ40RxLqWBLxhM+WNrBUQH7clF/V1OWXIN
	A6JbRwrNXlJNKduCBgmyo5u7tstJbq9KXeAf5SH/LOYu4DTRmcKpfATM4iitKYLzdnokt
X-Gm-Gg: AZFdTZcgJgJg46FM9Y3l2z8YgblG0+C4aeft96uSq8cSe9/G5I/YVIMUxqErdxYWe91
	4dmSPCU11rGbYm9QxrY06Gye4x4PUoSicXZCxv5GPHI8CiDkP+1hKLt04F9W5o7Kkh7DD4+M7vW
	rj2uvZvAuixRSBgBSn/FgzkrGSEiews/HThPmKaJMV5wRSOvU5IjbgxFVJO/01Dac0xHGMaiKPk
	cHjo3VQ5XN128HFP9/rLoTnOKK2iEtmCRi7N701eKrwrAjDv7RUJfZOSXmYkQYDnHyv/UfULCMG
	/8LRmXP/AHCVdWqwdNGTfiRR+uxZvq4I7qsdPJclvWGIDMRFXSfuvCp0PxHrNIOJxyxN2ieUkGF
	FxX9c9vUZ8/F1tTUGd4DALMmi86M6jIz0BEGBsRVeLadU8f8saIeUoAuOMYVe1m4kCd4rY2AGOb
	6q8kDidS+MFZXXKs5skCM=
X-Received: by 2002:a17:90b:4d85:b0:3b8:b869:4a2b with SMTP id 98e67ed59e1d1-3b9a65f50a5mr1193034a91.44.1797644129749;
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
X-Received: by 2002:a17:90b:4d85:b0:3b8:b869:4a2b with SMTP id 98e67ed59e1d1-3b9a65f50a5mr1192997a91.44.1797644129280;
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:29 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:42 +0530
Subject: [PATCH v2 06/13] PCI: dwc: Preserve glue-provided eDMA HDMA
 channel separation
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-nord_ep-v2-6-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=1352;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=f5KfoZVwc0jh8Pqm82qpezqij36eguXYghN0d5I/VSw=;
 b=eU0NRfih01e6WjYeTiHw0fVn17dp0iPbWY+1WahQzMLGIlmTL9ta07ISuuu5tF2651dzB92Hu
 /ryz+PRU35OBctrp9mbLC4ynPeJ7K7kmL7W6DsAy9mLsYSdbYnCnz5H
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: dIyY1fzxb_miVncpNGErCpuBoFmKHguq
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfX8XgWQ1guu1nx
 k+ejhLSETqOU1tm2e5ToaPrsr9i7NtYbDW532C5ZF7nWYgZbZytlHYGapiP5OzNtUhcese3Oeda
 HG80ihJwhhLRSAtaN0rODpXQ0GARwhZzBqdqXQaiTkYHwcK36OQ6r0cNSHDhkp/thZ9+iOYBh5F
 myjDFmcsoqSIdzlHXgRj45hFgCQFdu2o1BjipwMQix8hlTr2uv0MSQNbk+QeV+9gLiXKlEClBtD
 zg5+ii4ivak058TffoTROhBoyvjDTP3vrzKxXNMfGvZLqZcT4Lfx/4tiSaJFFBmb1neEmYVjoaQ
 KM8gYQxN+fDiJcVOhZwSbpHrGcHcAJQ1J1Nv3+9Nzky5vGQN7jhq85fA8yNAb5Ke+3o4+DG2BH4
 i55+pPToHqbluh0J6bpWeP2S3GN0gF0+YLhddC7vI1yRx0n2UGaqzw3egZlgP2yPc6RoP/F1G2o
 aeuEGblrrrEQSz+EV/Q==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b25df62 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=8AirrxEcAAAA:8 a=Lb0v6K7ttqxKYt_8ejUA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22 a=ST-jHhOKWsTCqRlWije3:22
X-Proofpoint-ORIG-GUID: dIyY1fzxb_miVncpNGErCpuBoFmKHguq
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNiBTYWx0ZWRfXzkl/84bhUfqh
 M+U6JoS2DTDMmSp7SReVi5HdUNJtp+wuVpkAMbt25rNM2vkbncLNb3L07XKMQKB57J9jqbxo9xA
 EHSRRf14LddmDA5dU59/SdIg9gZrU9U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190006
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_173531_065913_4210A0CF 
X-CRM114-Status: GOOD (  14.11  )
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

dw_pcie_edma_init_data() unconditionally programs the HDMA channel
register space size (ch_space_sz) to 256 bytes. Some controllers space
their per-channel HDMA register blocks further apart, and a glue driver
knows the correct separation for its hardware.

Only apply the 256-byte default when the glue driver has not already set
ch_space_sz, so a glue-provided value is preserved. No functional change
for existing drivers, which do not set it.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Frank Li <Frank.Li@nxp.com>
---
 drivers/pci/controller/dwc/pcie-designware.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/pci/controller/dwc/pcie-designware.c b/drivers/pci/controller/dwc/pcie-designware.c
index b38cf25a8435..3c203d93d4bd 100644
--- a/drivers/pci/controller/dwc/pcie-designware.c
+++ b/drivers/pci/controller/dwc/pcie-designware.c
@@ -1042,7 +1042,10 @@ static void dw_pcie_edma_init_data(struct dw_pcie *pci)
 		pci->edma.ops = &dw_pcie_edma_ops;
 
 	pci->edma.flags |= DW_EDMA_CHIP_LOCAL;
-	pci->edma.ch_space_sz = 256;
+
+	/* Default unless a glue driver programmed a different separation */
+	if (!pci->edma.ch_space_sz)
+		pci->edma.ch_space_sz = 256;
 }
 
 static int dw_pcie_edma_find_mf(struct dw_pcie *pci)

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
