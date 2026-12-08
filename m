Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7598606A330
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 03:46:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=1/W/qDcu;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WC9VPHHl;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EQWGvSNU
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=xGA5318XIk5SRbsqOV8/Qvx4Kz1bSXVvy6knBItmR2g=; b=1/W/qDcuDLKAeJfbNr4zQIfRMs
	RXChHNv77IXgnekPF8OvcQn8pfX13m3CEYXKcOCBnPfXv6HOAPlef0GLa0OeCl/Z6jWU/YdwTqcIi
	Asg9BAA/zgtUxxRBl1p1vvsOwx8UYv/SrPE/m+i77U/xu34iYpVDV9/s6fTCKZUnQELFoyvE04cTj
	Swr2GMx9B2+FDw/EHagEzcLHS0HOShBFS6KDw1pdpA0+bbfawRYWaVsQ7VuAOYVzl70OqZLrFdhd2
	PMfGTTM+TKxJyj+WdCbY7WaQuvrlEhXzBYkmrL6eD6ltNssR9Zm1dIbBuNoMIWgvYwSL6T96k5YSF
	zkXPJI8g==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamA1-000000086qJ-22Mq;
	Tue, 08 Dec 2026 03:46:37 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xam9z-000000086pH-31Kr
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 03:46:36 +0000
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDJiE4098309
	for <linux-phy@lists.infradead.org>; Tue, 8 Dec 2026 03:46:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=; b=WC9VPHHlXfrCBT/4
	if3vyQVoHKFA3Tcun4J+VPIKr5KLUNtwenHvLMsQIvrh5ex4kuU5S4KIouCxL87e
	dzVVbzF+dSTsOgdVWelsYVaMjIXlDAk4Cjsz272+q9+T+99rdz7lHNNvNBBL1oOv
	eJGZ50NwQsnMXy97vkFWBjQ5okaQ4x4FUBQUc8S55a0OwGTPnP+8g9g15fkKTFK4
	ekBl6JT85NcqQYM8g4LzXfgaPuqc4wOhIr9f+UjXTkIYMa0eif0ucRFNQVkI3jLd
	ySWuGK8NuwdY3Os/tgKehjGmBSw47YitMagZqgpI7kVKHz+mr0ottaStKtvfE0HP
	j1RmTg==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4je58fh11y-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 03:46:35 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f02c63901aso37931635ad.3
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 19:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701594; x=1797306394; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
        b=EQWGvSNUpNPo94pjG7TmtxDVknnrDtBo0wndj7Ei/f/yBwO6oJy+L6kIMO4Z7Zam2a
         62FwPYtGZnWc7M+x82dWz0yDV+MQJH3/PpKuo6RlPWDxiavYh7LBNFNr7TeOnMX6faAr
         Fmsou4Vtr7Bi0pvFFS4PRAgA51OB+jKq9+a6xv9sjFKZtZlnNLqniyPQpRvlUNXKpVtT
         p75Y3jcytLb3bvwWT1UGsO8LCoApFGE4gP1wMTv2ABL8NeXfjySkjeMI1n9N/DuNXUmU
         anZGFwzNRatzyg8P4rH2GPdezJ35J8fllN0o+yQOrbWNxB7qUv2zpJCrU0MGSNiAqZyU
         Hyig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701594; x=1797306394;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U76o2UQy3uK4+RAwPLj9SJkBd1wP5GpTKJyOn4qBgtw=;
        b=UXbO6xy5K33P+d2hhscKztMOLRZ+Oim/dWzAusKuv2BuqDndGyeeaApD1JlAu5YMtt
         EjeNL/w5qlC6rnCzBU/Z+swkP2C54r3UzVlr47VRMTqiSK1cNVIXdGXCUQBwpqdfvy7G
         HL/x7HpW4zhIsuO3JNeQZ5H45dHWebE+CwTkpHqK1KPdPNhgfEHLejdF5ba+kF2ZEKpc
         QyE9D6XRD1/jzyoPFabEbZnLVmi55TtCcQKjFDaienk1LGvSBP+/NiF8Q0ODO2CVdA32
         Zd/mqzzksyRQH54Ee0YksxZuQ/952qQ4RxYrDzxHgSlrh0RWFNVZ4TfS5B8Is5jfs5dq
         j+Zw==
X-Forwarded-Encrypted: i=1; AL+hErFpQQrAZhziDcs/XaFgeomVt7js+PRa4gN+GrBFbBnvr5PhwV+zsP/57ZpoWVLJ1yAn6i4JlskZICs=@lists.infradead.org
X-Gm-Message-State: AB4q+uHEoUr4R088/k5lLZRirGwk1qTgbHCrnc1C7my5Up4f+hc08wRW
	FwEj4ahOP0/XV/cuEIy44B7e71cxffTsQ8CFL4pERPJjxZkn9YjkpeC3jhc3etxWAaLXj9D/40i
	dlYhjViwejhRsAdLkKBkLl4WeI9sOulBy+e9VBLmhhu31FZ3N+XpKDeJmxNdCH6b+8paI
X-Gm-Gg: AZFdTZdYG64JL92jy83HbdUZ+hwAjrIyDOnKbS6T5FoY3iysX3IHf6G7Zli0Hn4oApx
	cskQLtzAO+tRbhvckFfnKX6xqer9L0+8w8iphbn3/63f9HeoouFfc/nmkTCuzLN2J0eaBiCpZvn
	0cl/wt76LTN1rYmtfgC6Vxxk2iUKdnHplXyL3VxOJfKRKDHWlRd3ZbTeCJPBMAar3ym31MdJWsO
	dG5dwxjek/7c4QSGspDlXgEfRQs6Co9kiZ6/+2W7ojQF663JB0txFZil558+tPKGc5zvqB7Thby
	nhcwnyfgHXQZ3f9G4wWNn+HQsEUnfWh2OkBVfo79D6ABJ5V69D+nfSxEtB8PNyZaWKphtmUTeNa
	+urfcmjgkoBKp6ZClAC+d1OrLG234Q9QaN0pelH+e5Rtj6Hp5QWiM7Kwcxf/yBHJ+bt33rI4VRg
	OmocYR
X-Received: by 2002:a17:902:ec8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f1ba2569b3mr131977915ad.62.1796701594279;
        Mon, 07 Dec 2026 19:46:34 -0800 (PST)
X-Received: by 2002:a17:902:ec8b:b0:2ed:2e3a:1fa4 with SMTP id d9443c01a7336-2f1ba2569b3mr131977575ad.62.1796701593803;
        Mon, 07 Dec 2026 19:46:33 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.46.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:46:33 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:15:54 +0530
Subject: [PATCH v2 3/9] clk: qcom: gcc-qcs615: Register set_hwmode_dev
 callback for USB, PCIe GDSCs
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-3-9d9ef2e48434@oss.qualcomm.com>
References: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
In-Reply-To: <20261208-usb-pcie-gdsc-suspend-v2-0-9d9ef2e48434@oss.qualcomm.com>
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
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Proofpoint-GUID: BZ7MCJb7chmcvc5nZIHp3DeYzQr5wyWU
X-Authority-Analysis: v=2.4 cv=bKyDs/+Z c=1 sm=1 tr=0 ts=6b177d9b cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=zroWNzDgHOBiqxzc7EQA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX0klD2Pm6zr1N
 jT/SD1XvahQTCeTVT2MBg5ANTn2Dc/gJmDoxjx9xHKu1awyJ85dOWvLwbs4mb9/zMU8lZRUTy7q
 +EjhJyYRPTDncc6rEvVIb2dE67jWPjQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX+D64aA0DHqsk
 aZS24JNQjTKHgkHZfWys16Aisxohxg34JIKRLtxL5rFdvgQyDPPVW5QtWKTZt7vvWJf6xZTHX9c
 4mSpyDKa3N4mvAfqKwsXPy261y7UXAdBy9CG3TmBcUV+Vu5WgecNoUy6DXpeDT8alPf2ffNZMPp
 POR+5uPpU6ZeS1MR2CiQLzSCXi6F0mgGN4RDYRLrFGU25ibq3Cjwu1y5X86EwzOP0ucFlGH7kVt
 sSFl4sbi5DtA8qpXvXZ20P2H+GqSClu5uK5Wyd4+NdE9dw+LevTx92lxGDmbYPo1VCX3XzQ34+O
 3gg6dLmfRRqMDpBa7C45igcR8uBOkrbPBbrxkByELyA4lk8iftVJ0n4/YjYN1cTE6jV4D4ramfg
 zMnp79ORxWeJObXyYyo3tWs4Ny4rsZB++T3+q73dZcues7P81wSZgpzzpxqW7PnnpJqZy1fEFXm
 c4C+ddLe8LdgefvVxCg==
X-Proofpoint-ORIG-GUID: BZ7MCJb7chmcvc5nZIHp3DeYzQr5wyWU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 phishscore=0 priorityscore=1501 adultscore=0
 malwarescore=0 clxscore=1015 suspectscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_194635_770317_F0A9811F 
X-CRM114-Status: GOOD (  12.33  )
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

Register gdsc_set_hw_stay_on as set_hwmode_dev callback for USB & PCIe
GDSCs to allow the USB & PCIe consumer drivers to keep the GDSC ON based on
the requirement in USB host mode and PCIe non-D3 cold usecases.

Reviewed-by: Taniya Das <taniya.das@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/clk/qcom/gcc-qcs615.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/clk/qcom/gcc-qcs615.c b/drivers/clk/qcom/gcc-qcs615.c
index 4c7d44187dae420d8e7358b0caff8b26723286e9..db0d8fa2555e24fa7c16715762254d715ff21239 100644
--- a/drivers/clk/qcom/gcc-qcs615.c
+++ b/drivers/clk/qcom/gcc-qcs615.c
@@ -2654,6 +2654,7 @@ static struct gdsc pcie_0_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "pcie_0_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };
@@ -2676,6 +2677,7 @@ static struct gdsc usb20_sec_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "usb20_sec_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };
@@ -2687,6 +2689,7 @@ static struct gdsc usb30_prim_gdsc = {
 	.clk_dis_wait_val = 0x2,
 	.pd = {
 		.name = "usb30_prim_gdsc",
+		.set_hwmode_dev = gdsc_set_hw_stay_on,
 	},
 	.pwrsts = PWRSTS_OFF_ON,
 };

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
