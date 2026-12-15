Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDC5606A321
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 16:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=QlVmynxU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=C8zoejWQ;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YmJiN1Lf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=jE81XPcWjLaQUVuiXfaxi0QJj66q6UQ9aQITf+WSqcs=; b=QlVmynxU1+wMIbf1E5haLbOIuk
	4Otq2me7ObLOb50nJq1fbfv0pDjtePWPmSmXuwE09mDGlYJbFSGGSnH/BLZLz2lY5FFCC7Djf6w5z
	9swPPa1w3CODBVgvIky+r8GlU03M6RawtVG8ufUQ9YrMAkOop/1/cnFTnMHKdoSfro4O6YsQ9elHF
	XH4nfarVjTrBDxd7QhHGtgGKc2xH5A2DTEKYcTZwRNqhS/V1xIF/HPxP0DpqLzX2vVBrGetJYhG7Y
	qxMiDtyZP1iV7S6xOehiRcBRAqFtU499GGVFsO//66QzAyYZncfhwUQGt7fqrNkYvfDqKMJkicov9
	rJ3qXGUQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVQP-0000000BAou-0Eop;
	Tue, 15 Dec 2026 16:30:49 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVQL-0000000BAmv-1rAf
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 16:30:48 +0000
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1DWf2602856
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:30:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	DQnDdgIKILtC2ovvvJaJFwlfBWAlkEhPtqaX4DOv/no=; b=C8zoejWQu3BZ/3JI
	fb72X87JBYS1EeAHNyzLpYEJe8gm+8o75Mg4fSJj3RAcnmqNmBJDQbnZTkB0XQsP
	hVyELeOeBZz3TJh6zeMr0eSEbrNcEKOb7zRuQRa1XLgGYuYkkoE4ZpTAgG9z/d++
	GuD1uHJZNs1rqiON/XTumE8zTmyiiE86+igNbzJnG2ki8XwgmQGgvVM7CZ+bEgV/
	U+ngGD/kAzzRsSCJThrUcbcSKWsvp0hUmc+NU4zSHX8RiArCUQKdmWLQMt8ghLdY
	pej7grC7kZTpTwuCGihgZ4PBmCwlYoUg81V2y+t4SCmfijrn7fNb0mIWXN3DpDoL
	0jgUlA==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk0ma2k0c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:30:44 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc4149b885so570691137.2
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 08:30:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797352244; x=1797957044; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DQnDdgIKILtC2ovvvJaJFwlfBWAlkEhPtqaX4DOv/no=;
        b=YmJiN1Lf1CqW63hwMGTZsd4vzvhbdB84H0IoGBPHJet3mNN/HY2Hg4XvFphn0h0VvC
         PNhoTMOxSHXomEKLrBUeiQBrD9d27xCFbyaAUpEmGcvta4kIhTSGneS4lgMGSxzrlIho
         RGdNBe5crnxSsUZ0+MFGvEnXzQdKtVaT0VHOWbNUpFlS5PMBpx4TNKgqgzK9DFlzGMxO
         xGdjjQLRml7xrGSmwbSdDecmWXyY2paooNf+4D2bDrtSKYMJjKVYu4Vcpm92oXUwLwiC
         CJbyljQkSRBL9jJBiyxQNHxV0KuyGNCa+XVIFSGuw7PchSkJz2VEqRvLSz66nXX/BFyx
         yy3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352244; x=1797957044;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DQnDdgIKILtC2ovvvJaJFwlfBWAlkEhPtqaX4DOv/no=;
        b=lSpNoONM3RJNa6YOHW9UNWklL2XzQMRlmOesZm1IfXbEq+hNiflTkUJ6+YQQ99v63a
         8txfYrB/7bveOVEDc6BPUPNKmrG9Ls159QJYOe+a1LL1l5Gs0bxSqwzEGpsTNHF6dgfn
         zQhq72WOfL+Lu3OuLnQMSQsFUk3sOaoKNrJvN0nOnlLQ7Gcz0N1/RHjdjljPkexNy049
         C+wubpZPgRlyC9tHcIbeE6/YNDqYIpsVJbv6uaLkDegCRfiowYqnGa6wDLijfuZMFUM1
         9HA6sjUJ25A5CJDhiCcjmy4UCxz9t4jsDwGNWMNNoh0q+J6pxdAjLPijjyDU0B9i+q7I
         6q/w==
X-Forwarded-Encrypted: i=1; AL+hErEoMeMRsdSLOJSgUpXLrQn+KgDl2Xt8QjQZsKEdyiq8ZVa8xYqtX5hG43d01XZq1VGS99HIaIj6ciw=@lists.infradead.org
X-Gm-Message-State: AB4q+uEU95jLxsLxnmCYBuzisEKI1/CgoM4un1SQhCJ3gRNpW8xEZvGo
	C7H4szBN43Ox+sdFuktNhG7s6m5414yYKkTE4XKrbgF/YFiVJ49vfMz0CxrVOFQSFlUNaVRW714
	CYhz7QkYK2TVrgvVdLFl58zshN2Ii0bOYe8SP0WbET22Cx6leQ5LyuLdjQ9gTnZKAuAWB
X-Gm-Gg: AZFdTZfSBlSaFSKMWInxLVszgKuMywGWxvx9MDCJULa7G2EBwBwqhUDO3cJYv7u/nue
	MzDrFn6LD51NSsuZM8Zu0y4HZpHWLRf5PvSSiKZqFSB8d78nCdB9GDrw+AhLM3FgWgvOX2/FGUM
	rRzA3wr6mi7whhaaLnSbl7fSrvyPoahtqbo/KSuPtI36+5qWX5jJfn1hBcNYr2vFBLSvCGOFs6C
	Rkv/SveCzSFalLNuShOw5XjxUGP+zQf1sKVUrTlYo+W0Akfb4DBmAsIec/lsvGFNZUl+oebsprs
	71mhWlXIIR+SRWm2/UzSPRbzQwVk0xqJ6FZTFL+y4igYQ7QXdIM+6Ml56FA/034RZDrJz1FAL9f
	PgkLCf1DnRW/4ggQjLUqZALnSYHWlPMhqcJWpCFOeFYfApfriZ34AkHmnlz8XjdXDaOz4T6kza5
	FpBbHLLUpa/AJNegdgxR/2/viyLSqYhtM6Mvyq7mxHjU+HxPXMDzeZMIVNUshutBX76nppuW5D
X-Received: by 2002:a05:6102:3593:b0:7cc:26a8:e726 with SMTP id ada2fe7eead31-7db8e1906a5mr5227438137.26.1797352243635;
        Tue, 15 Dec 2026 08:30:43 -0800 (PST)
X-Received: by 2002:a05:6102:3593:b0:7cc:26a8:e726 with SMTP id ada2fe7eead31-7db8e1906a5mr5227406137.26.1797352243113;
        Tue, 15 Dec 2026 08:30:43 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d326sm570370e87.58.2026.12.15.08.30.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:30:41 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:30:19 +0200
Subject: [PATCH v4 3/3] phy: qcom-qusb2: describe autoresume bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-fix-qusb2-v4-3-0cec74b14d48@oss.qualcomm.com>
References: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
In-Reply-To: <20261215-fix-qusb2-v4-0-0cec74b14d48@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Krishna Kurapati <krishna.kurapati@oss.qualcomm.com>,
        Baruch Siach <baruch@tkos.co.il>,
        Kathiravan T <quic_kathirav@quicinc.com>,
        Kishon Vijay Abraham I <kishon@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=7114;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=/6HGFQn0ixUH9D7pAVn/IF6RYAhWsdMPStjkCrSa47o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIWsqynljoSh1dDQy6gccXr2rJbanugEquW+H7
 yP0uqh1tk2JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFrKgAKCRCLPIo+Aiko
 1TM/CACjW5gUIaF2NwgSR5Y/fXadEG6RL8EYh6wWbTatcGqynDoW6emEjf3Fn4WXTMj6Mrs/uoY
 Q3d6L7+lbjmMXy+9kDj/iCjhyyeoam+1t60QwU6MfLjLkU5EJpRrJswYePD1ibULrgCXF2emms9
 fpDjdvkWa0sFv5mC8EDF9CFlxfTU8pN2LQ+SF/qtF06ef3z2vJjqH1kC7lNxzWo712cmTqz7c9l
 bU8BBveI//STeCaDwL8b0jqUXjEpPLA1KIDE2QSLlpWj142Md7QVHGy4whKwicFUubn36XS+IBw
 cidi5lGs15ZLYjFXyr+oEkxTDaHeJiNBHp/TiY8hJoN/mWV0
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX6deYTrinad18
 G8q5UV73gta4ap2lnsDRgbch3ZgNL97d8o1m0q+l4xcexkyFeF+dnQ1AT4VRoiQJoFc3kRdbrts
 cJezlD360k5ej5OGNr+vVkUyad2vIbY=
X-Proofpoint-GUID: xagHIxCLqiLkchfoD28BkSe_VgH0N3sv
X-Authority-Analysis: v=2.4 cv=Qu/LTlyd c=1 sm=1 tr=0 ts=6b216b34 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=L5Q2xXFK3JrXYAvVyFMA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX2Zbpuq7Cqd3I
 LZYspMm0vLkqI52B9VV7Avpj20gO/Zu42/jtNkIMafqfG94+ZnfmIBmcaMAvdkU14rCGSTURRf2
 kKUsK11aq8c30m/Cyz1IsMTMHPxd0WBuaMrNbeWUZV4P48bDipqPct/1P4gKRTJlsicRWnPC3jT
 Bv/CMIKIWc4v92wQyFWQwMvsrgRlUeRcr87K/Db3gAfn9eJ3UPtojqOdrAmgMeSzZf2SNVS7mg8
 7Rocv29ytjOFqkZcuhqchKYtxbF0RhAp6U7HSaBZFy/y6h2Zop03cbV4bjAltEq1/FSDMm4NBOk
 rRU0MLYr75naYDp/17r3OmlYqLjyiSXRfsdY0a0mPOZUR+NOqCY5zSqmyKmNpV7rU46afo0Wt7q
 Cj/dyPi0vkTsNwYLoJwF8kkAjTQ9ySoZu+M1Ci1oGIB8Ym6RdIcmwEXI40JWy+DNFQ4rObbrUjP
 cmaDyoxlIwa+4y93+3A==
X-Proofpoint-ORIG-GUID: xagHIxCLqiLkchfoD28BkSe_VgH0N3sv
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 suspectscore=0 malwarescore=0 priorityscore=1501
 adultscore=0 impostorscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_083046_516660_F26415BA 
X-CRM114-Status: GOOD (  19.44  )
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

There is a confusion regarding the autoresume bit. Some versions of the
QUSB2 PHY have it in the TEST1 register, while on the others it is a
part of the TEST_CTRL register. When adding support for autoresume bit,
the code attempted to simplify the handling of those registers, putting
both registers to the TEST1 layout entry. In the end,
ipq6018_regs_layout ended up correctly defining TEST1 register at 0x98
(because platforms using that layout didn't use autoresume), while
msm8996_regs_layout used TEST_CTRL offset (0xb8) for the TEST1
layout entry.

Update the platform data to specify the register to be used for
autoresume handling, define both TEST1 and TEST_CTRL registers and merge
ipq6018_regs_layout and msm8996_regs_layout which become identical
afterwards.

Shikra uses the MSM8996 layout, but never set autoresume_en, so its
autoresume writes were no-ops. It now gets autoresume enabled, like the
other platforms using that layout.

Fixes: 891a96f65ac3 ("phy: qcom-qusb2: Add support for runtime PM")
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qusb2.c | 48 +++++++++++++++--------------------
 1 file changed, 21 insertions(+), 27 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qusb2.c b/drivers/phy/qualcomm/phy-qcom-qusb2.c
index 23a8e64972e8..35c51423e5e5 100644
--- a/drivers/phy/qualcomm/phy-qcom-qusb2.c
+++ b/drivers/phy/qualcomm/phy-qcom-qusb2.c
@@ -126,8 +126,13 @@ enum qusb2phy_reg_layout {
 	QUSB2PHY_PORT_TUNE5,
 	QUSB2PHY_PORT_TEST1,
 	QUSB2PHY_PORT_TEST2,
+	QUSB2PHY_PORT_TEST_CTRL,
 	QUSB2PHY_PORT_POWERDOWN,
 	QUSB2PHY_INTR_CTRL,
+
+	/* layout of the autoresume bit */
+	QUSB2PHY_AUTORESUME_REG,
+	QUSB2PHY_AUTORESUME_BIT,
 };
 
 static const struct qusb2_phy_init_tbl ipq6018_init_tbl[] = {
@@ -159,19 +164,6 @@ static const struct qusb2_phy_init_tbl qcs615_init_tbl[] = {
 	QUSB2_PHY_INIT_CFG(QUSB2PHY_PLL_PWR_CTRL, 0x00),
 };
 
-static const unsigned int ipq6018_regs_layout[] = {
-	[QUSB2PHY_PLL_STATUS]              = 0x38,
-	[QUSB2PHY_PORT_TUNE1]              = 0x80,
-	[QUSB2PHY_PORT_TUNE2]              = 0x84,
-	[QUSB2PHY_PORT_TUNE3]              = 0x88,
-	[QUSB2PHY_PORT_TUNE4]              = 0x8C,
-	[QUSB2PHY_PORT_TUNE5]              = 0x90,
-	[QUSB2PHY_PORT_TEST1]              = 0x98,
-	[QUSB2PHY_PORT_TEST2]              = 0x9C,
-	[QUSB2PHY_PORT_POWERDOWN]          = 0xB4,
-	[QUSB2PHY_INTR_CTRL]               = 0xBC,
-};
-
 static const unsigned int msm8996_regs_layout[] = {
 	[QUSB2PHY_PLL_STATUS]		= 0x38,
 	[QUSB2PHY_PORT_TUNE1]		= 0x80,
@@ -179,10 +171,14 @@ static const unsigned int msm8996_regs_layout[] = {
 	[QUSB2PHY_PORT_TUNE3]		= 0x88,
 	[QUSB2PHY_PORT_TUNE4]		= 0x8c,
 	[QUSB2PHY_PORT_TUNE5]		= 0x90,
-	[QUSB2PHY_PORT_TEST1]		= 0xb8,
+	[QUSB2PHY_PORT_TEST1]		= 0x98,
 	[QUSB2PHY_PORT_TEST2]		= 0x9c,
+	[QUSB2PHY_PORT_TEST_CTRL]	= 0xb8,
 	[QUSB2PHY_PORT_POWERDOWN]	= 0xb4,
 	[QUSB2PHY_INTR_CTRL]		= 0xbc,
+
+	[QUSB2PHY_AUTORESUME_REG]	= 0xb8, /* TEST_CTRL */
+	[QUSB2PHY_AUTORESUME_BIT]	= BIT(3),
 };
 
 static const struct qusb2_phy_init_tbl msm8996_init_tbl[] = {
@@ -212,6 +208,9 @@ static const unsigned int msm8998_regs_layout[] = {
 	[QUSB2PHY_PORT_TEST2]              = 0x250,
 	[QUSB2PHY_PORT_POWERDOWN]          = 0x210,
 	[QUSB2PHY_INTR_CTRL]               = 0x22c,
+
+	[QUSB2PHY_AUTORESUME_REG]          = 0x24c, /* TEST1 */
+	[QUSB2PHY_AUTORESUME_BIT]          = BIT(0),
 };
 
 static const struct qusb2_phy_init_tbl msm8998_init_tbl[] = {
@@ -254,6 +253,9 @@ static const unsigned int qusb2_v2_regs_layout[] = {
 	[QUSB2PHY_PORT_TEST2]		= 0x258,
 	[QUSB2PHY_PORT_POWERDOWN]	= 0x210,
 	[QUSB2PHY_INTR_CTRL]		= 0x230,
+
+	[QUSB2PHY_AUTORESUME_REG]	= 0x254, /* TEST1 */
+	[QUSB2PHY_AUTORESUME_BIT]	= BIT(0),
 };
 
 static const struct qusb2_phy_init_tbl qusb2_v2_init_tbl[] = {
@@ -288,7 +290,6 @@ struct qusb2_phy_cfg {
 	const unsigned int *regs;
 	unsigned int mask_core_ready;
 	unsigned int disable_ctrl;
-	unsigned int autoresume_en;
 	bool autoresume_disable;
 
 	/* true if PHY has PLL_TEST register to select clk_scheme */
@@ -313,7 +314,6 @@ static const struct qusb2_phy_cfg msm8996_phy_cfg = {
 	.se_clk_scheme_default = true,
 	.disable_ctrl	= (CLAMP_N_EN | FREEZIO_N | POWER_DOWN),
 	.mask_core_ready = PLL_LOCKED,
-	.autoresume_en	 = BIT(3),
 };
 
 static const struct qusb2_phy_cfg msm8998_phy_cfg = {
@@ -325,20 +325,18 @@ static const struct qusb2_phy_cfg msm8998_phy_cfg = {
 	.mask_core_ready = CORE_READY_STATUS,
 	.has_pll_override = true,
 	.se_clk_scheme_default = true,
-	.autoresume_en   = BIT(0),
 	.update_tune1_with_efuse = true,
 };
 
 static const struct qusb2_phy_cfg ipq6018_phy_cfg = {
 	.tbl            = ipq6018_init_tbl,
 	.tbl_num        = ARRAY_SIZE(ipq6018_init_tbl),
-	.regs           = ipq6018_regs_layout,
+	.regs           = msm8996_regs_layout,
 
 	.disable_ctrl   = POWER_DOWN,
 	.mask_core_ready = PLL_LOCKED,
 	/* autoresume not used */
 	.autoresume_disable = true,
-	.autoresume_en   = BIT(0),
 };
 
 static const struct qusb2_phy_cfg qcs615_phy_cfg = {
@@ -348,7 +346,6 @@ static const struct qusb2_phy_cfg qcs615_phy_cfg = {
 
 	.disable_ctrl   = (CLAMP_N_EN | FREEZIO_N | POWER_DOWN),
 	.mask_core_ready = PLL_LOCKED,
-	.autoresume_en   = BIT(3),
 };
 
 static const struct qusb2_phy_cfg qusb2_v2_phy_cfg = {
@@ -361,7 +358,6 @@ static const struct qusb2_phy_cfg qusb2_v2_phy_cfg = {
 	.mask_core_ready = CORE_READY_STATUS,
 	.has_pll_override = true,
 	.se_clk_scheme_default = true,
-	.autoresume_en	  = BIT(0),
 	.update_tune1_with_efuse = true,
 };
 
@@ -374,7 +370,6 @@ static const struct qusb2_phy_cfg sdm660_phy_cfg = {
 	.se_clk_scheme_default = false,
 	.disable_ctrl	= (CLAMP_N_EN | FREEZIO_N | POWER_DOWN),
 	.mask_core_ready = PLL_LOCKED,
-	.autoresume_en	 = BIT(3),
 };
 
 static const struct qusb2_phy_cfg shikra_phy_cfg = {
@@ -397,7 +392,6 @@ static const struct qusb2_phy_cfg sm6115_phy_cfg = {
 	.se_clk_scheme_default = true,
 	.disable_ctrl	= (CLAMP_N_EN | FREEZIO_N | POWER_DOWN),
 	.mask_core_ready = PLL_LOCKED,
-	.autoresume_en	 = BIT(3),
 };
 
 static const char * const qusb2_phy_vreg_names[] = {
@@ -687,11 +681,11 @@ static int __maybe_unused qusb2_phy_runtime_suspend(struct device *dev)
 
 	/* enable phy auto-resume only if device is connected on bus */
 	if (qphy->mode != PHY_MODE_INVALID && !cfg->autoresume_disable) {
-		qusb2_setbits(qphy->base, cfg->regs[QUSB2PHY_PORT_TEST1],
-			      cfg->autoresume_en);
+		unsigned int reg = cfg->regs[QUSB2PHY_AUTORESUME_REG];
+
+		qusb2_setbits(qphy->base, reg, cfg->regs[QUSB2PHY_AUTORESUME_BIT]);
 		/* Autoresume bit has to be toggled in order to enable it */
-		qusb2_clrbits(qphy->base, cfg->regs[QUSB2PHY_PORT_TEST1],
-			      cfg->autoresume_en);
+		qusb2_clrbits(qphy->base, reg, cfg->regs[QUSB2PHY_AUTORESUME_BIT]);
 	}
 
 	if (!qphy->has_se_clk_scheme)

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
