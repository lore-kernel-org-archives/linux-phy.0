Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152DE606A32F
	for <linux-phy@archiver.kernel.org>; Sat, 19 Dec 2026 01:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Cwwge+Z+;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kgM54eVp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ccITm192
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=fPiSXqDb8p8a4sNLb/e3mFk0fVzYEZKasCBaNFToXyc=; b=Cwwge+Z+fCafADTEt+WC6Hkh52
	pL2YdBOXi2DNq/cc1FiAvYA9Hgp/W3lDx1ZYaWf0w4UVm5OhrmfYdKX21jrCBLwIfMZzSKG05vlBn
	FEhfGi4NUu3Qc4hGzmQjf1w/pGzXViE0+UefGppdvyBS2g7CuUBR6nuZxFqWFq8cY4eC56Mdj1iWz
	V7VUj1MH/9JaSxIBhiP7a98dU5h6Udted0DT/ZMsQfYthDfmDrr5oR8DyBqS0Wrkj6kk8V49IukV+
	L36hhmMBqnG8jD4QaSi9uNfLt24MOB2Z60n93baUaFYQl8rjpKIEnstAyt4LqJI9uLeDx1RVozoKO
	yoNQgaOQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejLs-00000003tgp-3J83;
	Sat, 19 Dec 2026 01:35:12 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xejLq-00000003tg3-1h5Q
	for linux-phy@lists.infradead.org;
	Sat, 19 Dec 2026 01:35:11 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ0goC34193949
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=; b=kgM54eVptU+/TcOS
	P7lKmlH6kV68mZNPNoupnDLGbwKj3Dcb8RBLKcv32GxVJoLUdP1OFZdkFkydNUX6
	OzmLAA0Vgl65HNY7xcD4y8IxtrKzn6lvIWMrx/UPevaL1QQy+9vnlxUipZzLEpsh
	fAPnlB3E3vQTfGkmh3pZs41Bbtc2BVcnaFlI4fDVUIBJV3A2I3bwtxAFpaV0vC2u
	DzaADMYuYF7TLl+yDMsIoYgI74sk/2J2MTPz8rpntwUX/C32nkv7rIbzN2YUXcg/
	XH8VmUc9Ok0F4fimT2FgXqjh7rah+Q3jOL0lsNDSpW1zdgQ1+R0DYyJvEWc7Ev9d
	zMbvKw==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmer3v4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Sat, 19 Dec 2026 01:35:10 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4ca90ed93so2196602a91.3
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 17:35:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797644109; x=1798248909; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
        b=ccITm192J59sNyiSwbs/deI6xf8y61g6c0vnKGdnEo17ZIW8uiF3D9mVlKaxNco0C2
         K5subIRAbJhI+mtKjmVGv2J+iWjTXt8Jw1ScXwm9VvXyf6xmLhnQ5mXaAxc2/Is4f7CY
         z2LvjC1cp7A2un5zyoHt4+xTlGzpd/MbyWEnYjhVzmfctkYwmvg4+cCLDqupiHXsIUsD
         gxqkFKX9Wsf3ikmbOivaCqotpmlDeVrFsf+aNOQgCFiSzWV/Jaenm6fqWthZF2utFgKI
         EifllfHJPUUJ3goYyg6t6M33vEFX+lWcPBP02hF5yy+wKDGW8/DOedpGD4bKAW1e0NxI
         bJFw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797644109; x=1798248909;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qCJWym0rB0pS6nQYvvpZ0MtgA/wvpt0/FTWM3RLbUeM=;
        b=FSwMPs6+JzkD3WzLutRDSKDtClMz3tjo711NKP95ws74d2E17bRu9J8zC217CuKL9H
         LS0d83iG1Gc8TwVmygGXC2EoNtgrcd6IVmPMHVKHknAbVxGAIYqr30mKVRQgUf75aabC
         HimkemH0FnOphgBTld12SH9eiXnnN8LJd/vbddupbucw5HR9AegTk8PJlWEDBB6n9IUY
         VYy93HXsdRKnT2xh2e1C5JTXbvu1noTaMpnW6sX+ajcGVuBd1ZfnmV0azbKfWnQ+rdRc
         +1Re2Vt2QFTFIQ4LuTJJd+d+YJCbom62qFxWLqP50GG87J4cpo7/NGWOHNJVldB+M9sM
         Ly/g==
X-Forwarded-Encrypted: i=1; AL+hErFaFwPqqdpIgwmOtPDlesm+cLuJlmr/3XZdCshhfwbn7FOk5HhZRNci4JP4ixnV8Ualbi1D0j2AmPA=@lists.infradead.org
X-Gm-Message-State: AB4q+uHtLW3j4sCdUlqURDPypMImqQ8li3eQjk+r0Z1ugKj4f4Tsf8uM
	AbvmaG9wGJa9yj3pmyYqXvCjpadeBmtI+52btE2GhIQyyGASY4Ux21CjQL3Xb0A1t1P2cg+WFds
	9dxIhvKMsa40I6ow9P7yZpGDhV+FvgUZt4kYPpYsL9WW+EUeJat7hCbxr4DNznhsYKnHX
X-Gm-Gg: AZFdTZdeTT2l9p2F1SeXT9pwUgEQ/ai5wBY6YbzA04qw9Ja0tqmJdJ4JVZF2irjNOiM
	RxcaXjrWn+MorC8sfhGktHIMxsK2wrjGTBEIosRYaX+JBwajxrwIG4/Lswvp8da1mNY8JgxGjVb
	eRoPBMdbmP+EBl4N99AwWlsi1UczRKWcU8fnyLeTqXWRiO7oIwvMyXyLdJm1M6t5PTUsXcfFkBt
	m7iyrUgnXSbN8Gwci/Q6QQXbV7+Kr/Ne3lVfejAQve4k9JkE3yCzlg3hyVEAz/kluoIm8PuijcN
	3DjS3vh0jHMw1csJQjtOMn8IXClJzbg6netfVTlyt2rVT6wJ3VdXqipkCa1qWikJexd9RdJFeKU
	zxGxNCh1hS6YDZL5t7O45UugnJaWyZ+vOxEwZW/FVM5mB6fZKTpgE7v9O0rss56mzDYZc7uYECW
	wG/iTprgv8Rmxzbdcnovc=
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr161250a91.3.1797644109333;
        Fri, 18 Dec 2026 17:35:09 -0800 (PST)
X-Received: by 2002:a17:90b:2643:b0:3b3:b5b4:e4a9 with SMTP id 98e67ed59e1d1-3b9b654a842mr161229a91.3.1797644108884;
        Fri, 18 Dec 2026 17:35:08 -0800 (PST)
Received: from hu-krichai-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d1535besm231524a12.17.2026.12.18.17.35.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 17:35:08 -0800 (PST)
From: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 07:04:39 +0530
Subject: [PATCH v2 03/13] PCI: dwc: Export
 dw_pcie_ep_raise_msix_irq_doorbell()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261219-nord_ep-v2-3-1e2287dffd23@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797644082; l=940;
 i=krishna.chundru@oss.qualcomm.com; s=20230907; h=from:subject:message-id;
 bh=t0V/J1Gi50dkKHuPcfjC3HnGBRXFsxAOUWmHoFp+cn8=;
 b=CQO94Q5ulbNwsHYra63efVIT4DIJ+LkSnSUVLv6h9AEaTETiNBy6H4tnPBcyVqo070K0h4MJz
 w+BsozOoIsFC6rtEGnBuMgmP8nDib0RcDf8x4CKpt03BX0hMp0MAMSP
X-Developer-Key: i=krishna.chundru@oss.qualcomm.com; a=ed25519;
 pk=10CL2pdAKFyzyOHbfSWHCD0X0my7CXxj8gJScmn1FAg=
X-Proofpoint-GUID: vWE8WX4q4FHcPbGejMr7cyA59QyH-VxS
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfX4MeMmcYpHETu
 7HiyE5hoXtuw25TpK1QPXNbla1/0sKv+4fvO+6W96RzQFnhJxJJZOBD7/tDkYNiWvFiw5vJVOl8
 gCnEHoybXL+/xzVgJwAxCpAPH5vvJEgPkRc6gbRmZ6ESWMM1ArK+AowhmOBMAI60K2ajxx6voR1
 CChRUSiDu+Lgds7nvOCSLf2SuBtngMMVzZCv3KYRhJwLoK8orRR5Gq1i1VCm7+V+wCJkwWohkwz
 +khL3ueISNn/hIw60JnfwMcQuhKus6O4YAVb/vZdzcL3ZZ1z9jNQ+MJ4JxskGw/XKX0atINQBaF
 p1Svr/tTww989IbT+cHcslhqg6BaBzIHQq8bkOiMDafb6Y5q1TyReE78EQ9khdy+GUJifTkYuyZ
 GUSjKRo9AY75sDFRm1GZGBSqYv0D+oVvDI4BKR2DcXJ8pXSkBV01UuPj3JId5gMPlTPfcYIKZRT
 EJjQLRefrwzcTyzG+xQ==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b25df4e cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=sWPuQUKRFby7b3gGRUgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: vWE8WX4q4FHcPbGejMr7cyA59QyH-VxS
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAwNSBTYWx0ZWRfXztlautQDPMM4
 5T2M3bGiOllwC3BMtTYHcIwnSjrN9Ic9gWgWHaKF4aWwex58EumGavArC8MXRP2n6957y9UBWkS
 mF2rMiFYmU991NDvtTm2/+OALI9k1mw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_06,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190005
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_173510_518374_E668EEF1 
X-CRM114-Status: UNSURE (   9.96  )
X-CRM114-Notice: Please train this message.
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

dw_pcie_ep_raise_msix_irq_doorbell() lets glue drivers raise MSI-X
interrupts via the doorbell. Export it so controller drivers built as
modules (such as pcie-qcom-ep) can call it, matching the other exported
dw_pcie_ep_raise_*_irq() helpers.

Signed-off-by: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>
---
 drivers/pci/controller/dwc/pcie-designware-ep.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/pci/controller/dwc/pcie-designware-ep.c b/drivers/pci/controller/dwc/pcie-designware-ep.c
index cf7082b6a32e..7b5789a02ec7 100644
--- a/drivers/pci/controller/dwc/pcie-designware-ep.c
+++ b/drivers/pci/controller/dwc/pcie-designware-ep.c
@@ -1095,6 +1095,7 @@ int dw_pcie_ep_raise_msix_irq_doorbell(struct dw_pcie_ep *ep, u8 func_no,
 
 	return 0;
 }
+EXPORT_SYMBOL_GPL(dw_pcie_ep_raise_msix_irq_doorbell);
 
 /**
  * dw_pcie_ep_raise_msix_irq - Raise MSI-X to the host

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
