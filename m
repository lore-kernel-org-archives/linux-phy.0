Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40FD9606A32F
	for <linux-phy@archiver.kernel.org>; Tue,  8 Dec 2026 03:47:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=I8VhuccZ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OmbbOFrE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HosgGVwk
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=zNRsrcymeKbuZmCYiFfxT0/v+SzJv5235f4Xek5IXFY=; b=I8VhuccZ1VuyG6ZY47bDhHTGNX
	8AKvrBxyNK3xs9bsSvWmlrGOx2yIyMXdbHvioitKhEYHL1oV6BT1Jf0Gf1SUu1jzW4ysYuhK2b/rI
	092WOTXWcOqTizFkFib6nVOHSZ4MBKbOUn6pR7VGQ3wHnQ/ZtaT6/U/x+MUlEwhCOyCV/RUUwP9eO
	8yzYBba/D8YghuKdwT+qML+PFXwfmwiyP/1P0D3b1d1wxiHOKIMu3HRISQw4kIzINbwdKy6mr/uVq
	FHMXdnru9IvcqzFkCQFyI8qgfKL12Gdv3GgHAIh8h/Ow+Q11+D4XvJwk7CVtYerPnOESzgd6ybHtU
	s5paIBPw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamAp-0000000879v-46Qd;
	Tue, 08 Dec 2026 03:47:29 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xamAl-0000000879K-2y5d
	for linux-phy@lists.infradead.org;
	Tue, 08 Dec 2026 03:47:26 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7NDQ3O3117925
	for <linux-phy@lists.infradead.org>; Tue, 8 Dec 2026 03:47:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=; b=OmbbOFrEGQcB19N7
	mQzcJt25/NUYDrRrwUROMn8O82yerD6z1bessthvGJrnykuhxA5bSfJjEdDldm1c
	Cb9zpTvlUvQA+3+qNNiJVd1dPocHUk8Y9Zz62FVKjEiG7M93eAULsm12FOf1bkXx
	gHJSWbL9ud6pkDbVSKgfh5FlxJYWfV3FZ3k+V6oUa5t0fuJFjpQMJdVqLd3zIfyt
	vRlJLkKCcq75SY7W3znYFFnD/KDEB0rMNS9HHOvzmxBT2dDNE4YPgvP4zA1TCgub
	qGGmW9ZcOWZguTTK0W/eVcholJJIxO5y8h3USVht+4DUnTvUOB1mPJtkY2CxEWkr
	zE78bQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vub6w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 08 Dec 2026 03:47:22 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0a5868265so39921305ad.1
        for <linux-phy@lists.infradead.org>; Mon, 07 Dec 2026 19:47:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796701641; x=1797306441; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=;
        b=HosgGVwkM4Q5XWencxDvbbdqI2uHctv2rNVtTLxLV6UZ/xxyqYPsC6yHIJUZroA/w/
         T06XmVxX3rNHGscHFA74f3uGa9zdkxksye9o/a6sTg2h+t6/AYlkQdLS8AWLDwMfasOr
         8rRRbVC0sNe2havQLRfXEdFUJW5TQTFf8/UqrOppTAVkZrDZ9gGqLFOI9zTkPv5fICBf
         TZq7F2uNI0Fhzr+orDyKpP+jzFhkeuGHYJA0YdlNkvQolmjAX+X31WSM7EYRRyKhJLmJ
         I5HMd8C7X+NmuuvQLWVkiVrvCXtP2xWVWIFp7h8+88+lvu3u1CEfA95KNugNsHjKCRK4
         PZeQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796701641; x=1797306441;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=K0CTVAF0eNs3XJu5aF0IjWPsl5YY81hTmKAwEZ0hXDU=;
        b=Y+LkiraGeYeSC++WbI4IBYva376e/we0i4lSjkjQi08Am8VKpcAuoBlcYV/RQu+CVg
         Zd+Ly3/2r2L+aFvSNJijN1Y0cCtn0VojKFxAtYbuGK00NZRJjXoeMX609akHLnC0Rh/Y
         Cr75kl/AQ8+xTGVTQ421mqaqUAH4FrRLO2XJKotm9pz2R7b6+JDFjl+GyiIaNkuJz2KS
         pdL4kMjjcC1uCyUCHOvNbSuLit3ijNr1NUC0rq7NJO2ym2n+MvLgcUkO+/k3ftFOfWsk
         aCHB3Z5llMLpI60NFqKGG9w6WmU+bg120etKCMvs4Pqv7BFKMNfv3QY/V8ia5ITBp29c
         Ujww==
X-Forwarded-Encrypted: i=1; AL+hErGtPrfmzBTHsjqVIBQW8foAlfckpc5wxE5tlq2CLccj8J9UztHRekeGY6P7sT0yxLbr95bSPxUS6V8=@lists.infradead.org
X-Gm-Message-State: AB4q+uEr7rj/bZ54tz3u+PcSfzGi58+UA6iftpe3RBPUWF7fBeAU4Pun
	VjkyQyxP+k/5iWfwKq5gDwISW3UB1ezIP21joIbqNKGHP7oWBKqWX1UK4dD1G2Gkthq8MnPCjDr
	Wsj+Yfo6bJBRidvxqUO68KJtkPeONsw/mTGmVV10WJdjAGM0i3rddsNseCo5YZ+EWmzUJ
X-Gm-Gg: AZFdTZcyFD3R3gVftYq0QRloFUCGgLyuF5W9Eyw6A+0x79XMRTTykp7dHnRUeKdjKBM
	YocZ7xXk2SMnqUvy2T86KJBcRKVz37lODA8TLc3X4PHWNPiTZYEx/3js4r3IIRppaNJHfFkBPvv
	t8qVBfDiMvMmROEwRtDgl6ATMSb4JxW+n0dEqf4vwpgm2P7FR+F5F45rLlRSiUxFqmUr4+0PhkE
	EQQojLv1B9AX50icHQeG5KBy2pfdbues4LBzK0lnnqBWrBHgblZAnlPKZtCiMF/P/xBDneuqx+a
	DzxxSshOns3ABS5I6u9T4oZqr/9vdlpbay4yw2L/sePrCOjtvJ3ojF9FenjP3Ju+Y1CFV3/Khmq
	ty42cu6TuNq9HcyAM5nzAOj4jKIghHLB5Unfw7WjxXaFqS7NEmygnh2SMfMs76e9lT7td4Xca0U
	goGh+a
X-Received: by 2002:a17:902:ec8f:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f1ba1583dcmr117151185ad.46.1796701641447;
        Mon, 07 Dec 2026 19:47:21 -0800 (PST)
X-Received: by 2002:a17:902:ec8f:b0:2f0:313b:3f99 with SMTP id d9443c01a7336-2f1ba1583dcmr117150935ad.46.1796701640962;
        Mon, 07 Dec 2026 19:47:20 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b793f321sm58800275ad.46.2026.12.07.19.47.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 19:47:20 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Date: Tue, 08 Dec 2026 09:16:00 +0530
Subject: [PATCH v2 9/9] PCI: qcom: Keep GDSC enabled during non-D3cold
 suspend
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261208-usb-pcie-gdsc-suspend-v2-9-9d9ef2e48434@oss.qualcomm.com>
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
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Ulf Hansson <ulfh@kernel.org>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b177dca cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=qWrkvF7FP1bAQ4F7tlgA:9 a=QEXdDO2ut3YA:10
 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX+HPznchFqQRV
 eTV1Oe0ziek+pD7m7NCb6fXtgwDGifGiCIErkyLLS5OpgGDntzmgiJhGO96cRP+8ZC/i0Q6Zg9F
 43143HykRYG4qnGF7brJCQY/9SfKABdr/4C74GLVNI4p3EvplDLmMQqk9x/hRvwbIN3VnJClJce
 XxvG7NQTlzZX4DkTcZHMbd9V6fjvHfkmQBZJstOpmpXKPZBUREisPVC+d+YseRJaBvMxshORWsl
 NderOSsWOp9Mr7C1XZSBRuQSAAvrgG+IAvF4ntkrGIFfOHTr+jmiTeyCXdID4HVkwstMcfPf3lV
 VKpBgJHBZPXJR0Cm6B5tL7fxWqz/PobasgH5WTPEOrd5kX+qi1SyorJyi90QpV10pYtJyfI/SEM
 EDuAfEbBJk+ve8RApnbmbub+TE/AxaQkhVNLlOuMDH2Tx0v6/NvyO+G3zE5sr8dvy7tYKC0F0jz
 +1xA8/qgqaOJ4U1CD9g==
X-Proofpoint-GUID: 7Zh-ePy3b9XaNm3Our0R5wWdMZJkiKvf
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAxNCBTYWx0ZWRfX8rW8UCZUFmh1
 KmcFpydW7h6JRxJ30iKJ8tASHIiUex8Vh8sEBwqMSYAESAhfQQPGpNIOjqQqd+J4QNAEZ8Kn1ob
 MCb+gg0LfZ/pU5XUuC/VKrpXgh1wPBI=
X-Proofpoint-ORIG-GUID: 7Zh-ePy3b9XaNm3Our0R5wWdMZJkiKvf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080014
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261207_194723_869916_4FC65B02 
X-CRM114-Status: GOOD (  14.49  )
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

From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>

The PCIe controller powers down the link during D3cold suspend but the
GDSC is required to be kept ON for non-D3 cold usecases.

Set the GDSC hwmode to true for non-D3cold suspend paths to keep the
GDSC ON during suspend since the link remains operational and the
controller resources are still required and set it to false for the D3cold
link shutdown sequence to disable the GDSC.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Reviewed-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-qcom.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/pci/controller/dwc/pcie-qcom.c b/drivers/pci/controller/dwc/pcie-qcom.c
index a890acd3ddb19cca47d2233d5be24db7adf69572..8fba93c91ba6559a9a6c80a8adada749c23730d4 100644
--- a/drivers/pci/controller/dwc/pcie-qcom.c
+++ b/drivers/pci/controller/dwc/pcie-qcom.c
@@ -26,6 +26,7 @@
 #include <linux/pci.h>
 #include <linux/pci-ecam.h>
 #include <linux/pci-pwrctrl.h>
+#include <linux/pm_domain.h>
 #include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
 #include <linux/platform_device.h>
@@ -2527,7 +2528,12 @@ static int qcom_pcie_suspend_noirq(struct device *dev)
 
 		if (pcie->use_pm_opp)
 			dev_pm_opp_set_opp(pcie->pci->dev, NULL);
+
+		dev_pm_genpd_set_hwmode(dev, false);
 	} else {
+		/* Keep the GDSC ON in non-D3 cold usecase. */
+		dev_pm_genpd_set_hwmode(dev, true);
+
 		/*
 		 * Set minimum bandwidth required to keep data path
 		 * functional during suspend.

-- 
2.56.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
