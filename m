Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40218606A31F
	for <linux-phy@archiver.kernel.org>; Tue, 15 Dec 2026 16:30:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=VNR26Hac;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Z1f0obdU;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=H+kbW74S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=6wFPH5+M+oSoVRKaz5r/7TKIg+9yhV9lAJTW7sLjmkQ=; b=VNR26HacE/XJcmg2iwZqEe9n4V
	jvQGrkOwn6/2xY8/KBr/dEk+keGXsa4V8XquFQQWaKl/1IJK8gpPDhAblk/0OKCTVI1Vd4m/KavxU
	0ePk5DpUcMacgu0KB0qCtqp6nJ1Zaq3oAozLFxC1OZ8m3+PxAWGA9h4COxzQ32f5nYFJ1Xgev67DX
	rHpczSADFIvoOMQutMmHoMYRtq0PcPu5ZQpe/pBKT2ccJM7KLVWi+iLEGMoJmwUMl6zc60iXR7GPl
	qeg3XHV0WR5CwQ8GV005c4AN/1NPOSiAkb+AALE2gDmqAtsuTvmPwl5bMflNivF7KZ5tpsWv+FpLW
	+irHwCxA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVQP-0000000BAol-02co;
	Tue, 15 Dec 2026 16:30:49 +0000
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdVQJ-0000000BAlm-16eP
	for linux-phy@lists.infradead.org;
	Tue, 15 Dec 2026 16:30:45 +0000
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1AFD1238324
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:30:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NET8z7Eijj3/3fm3rERq86HhcbY1Mh59H1h4p1bKj/c=; b=Z1f0obdUzs1lMiPK
	0pAfNjT3iGi/Ysm6C4iXxARhLk5Z8J2qRpUty866emzH3WCLnDHj0HwmhkkMEihD
	44BUdHWfDYqHhF3L08jby5RH2NmBXwvNGrW3r2u9DLjW+TRNKV5gJyvfHExJw0b8
	vplQGKJLo/u8c7JTWvl8h3c2c60aQf2D0y9ChtS4WVW+oaBO3vr4oosMqiGsChBg
	m1J9V7Rgt1iLOMRBM3Jcnud76k4gAgPaPRNBK9QgOfadJYVwWJMq9lSimr5gWZWQ
	pJ4xR5QuEC4XjhN6wesUKkLUd4gkWVF9NF/9R3QWdOLqrtIbXP0xdZeBXZrqf27H
	eFXzBQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjy2mjwxu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:30:42 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7d2d5cc693fso108583137.3
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 08:30:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797352242; x=1797957042; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NET8z7Eijj3/3fm3rERq86HhcbY1Mh59H1h4p1bKj/c=;
        b=H+kbW74SZgMlN1cOnBujxL/IEgh0LvhFOJbf4lhh0zvoSm1PxQ1EE+0ZX7FlZ7iof7
         dS0he1APVSgkiyOO5Fx2nl5d511fadZGbwY6cso9JjzPouE7LGpbM6fS/CBN0XyU9qCQ
         6cHB9t0cn6gDo2UvlxXSd4CeQsRWhp7ZjpQLt6JVSMlTxv4/ryTDnOvWsW/9H2Q0c4Jg
         DQ8Ef8XwqGQbY0JAaekzn21E3SR1JnZ2ZxMhx3Lw0Sjm8NZ7dWAXjJgpGt571fIAlv7v
         hcuLzemXKX9rvgDUETCZhiNErxwjIdqAf2InPecpUPq2/u8Pi1/MA7XnrPsF7Xoq1yQm
         EyfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352242; x=1797957042;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NET8z7Eijj3/3fm3rERq86HhcbY1Mh59H1h4p1bKj/c=;
        b=lFC5ol1wUhSxlGvcVIYD0wvsRf84Qk6lfXxEqQtfIKN/Z8SMpXcPI9eZv/JJSC1doR
         2nqSavQhpUeET2o8dilrcop9VdkeBEUolVm+rUaDTja4zgYnCGKgZBo1QiJk5qJ25xeC
         ADVRphscZULJqTwftgNNujYleaJbJ29bAPS0YiUhkbcKoiO8yasVmbsqTw4i66usnt8+
         TzBA9iywoTHK2CeHDI8eoOkg3hDN3HDJ9wmR0ibmIhr/aSH+qu7oNi0i2xzAqRS4VlC8
         bTj9gZ8W32+egvYyQF0rRolsonCinOEP36aDF8WW5jlZ4oqXcoWECcabUBt6CwxDFmx4
         ++1Q==
X-Forwarded-Encrypted: i=1; AL+hErE8277bpSqK3HlP499vHhqbxkAdbJTfmMat1UeNNtJnqnN2IV3z4GO9ZqKXApoBTcdfNADytgRnFtg=@lists.infradead.org
X-Gm-Message-State: AB4q+uGOnAcRUBDxvDFLfX4DiOljRVRhMpz4Tr2Noqr0AACOTWKlLvfy
	PvyNS8t9HZuIB/DShoJwUuOOFe9Kk6ZddMdbQEmnVpEGidrmMnKTSy0nLoaIM9/i6I8Etx4KxkI
	T4X3w/1JET1jtn2aWzCspbM4DaGZoGzTk++oOWNLP61aDVO1ctLC1lcz6iY0DJzeqRdBD
X-Gm-Gg: AZFdTZe/ZTLa9u2oaqCCQ4SFaxRke5n9pplnlW9LjC0P9qutXM5dQ46ZHTxk+QuEZ0d
	xBqnwFFs8IHzhZejBuFI39kRHXmS7Bv+8M/b1lQWRF7ntJy01P2lYCJobpiWVLRKsz91Xmn5xGY
	YkrLjehrcGd8lbXORmjqbu38K2q9u1AyWaFkicyHgVUYagUZ1k5NVq7hQfN+Q/uNDyWhm3crukm
	HBV+EOFRIqJJptR80rqkxLHjSUvEJJ70OMW1skdlFhjCbJCAPPKAcPsdTSuY4NPQzbJx8mKPeN1
	EHGHbRooO9CyKB7ib2/D6qGOCl+9ugraZcgq6maGrTpV7/exTcX2WzamcOTzBgqW8XSq7FmM7oc
	qnq+T/JRobGv6DezRtB9UlE1g6GD05d6gNcKQjcnS/Giz+rChHJt/EvAxDsuTC9T8YAl+68ADgm
	XFtLfelvujBFzyY/uFVLdy9aeaR+IG498ASf2cFFS3/44Ww9D9Grfme7Gq7WYAA9lmELTF+73c
X-Received: by 2002:a05:6102:2d09:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbbf4f716bmr1116951137.28.1797352241412;
        Tue, 15 Dec 2026 08:30:41 -0800 (PST)
X-Received: by 2002:a05:6102:2d09:b0:7cc:26e4:1943 with SMTP id ada2fe7eead31-7dbbf4f716bmr1116909137.28.1797352240877;
        Tue, 15 Dec 2026 08:30:40 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040d326sm570370e87.58.2026.12.15.08.30.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:30:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:30:18 +0200
Subject: [PATCH v4 2/3] phy: qcom-qusb2: correct PHY description for
 IPQ6018
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261215-fix-qusb2-v4-2-0cec74b14d48@oss.qualcomm.com>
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
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1930;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=fxJgykaXnnt69wro0SmDzmkOEumCo2OyUi9QiUvqy8w=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIWsp7bMBd4bm9z9TQjSD5lTMw009x7teiIYth
 odwt4FpLqmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFrKQAKCRCLPIo+Aiko
 1cpqCACFqrL7Rnddd6SCg8++JSUpqpbqMWh5OMEOuDqRnuWcwiNRVxXHsC8nCjesz8smNbvOIRI
 Cftr2sTRbEQdHHw6kdX9WY2a4lZlA9EwKGS+m/Fu37T1iJrKRDyicc/e9ii8QNqP5ffULkybPzc
 mUEO6cPS7zutVakhqd0BonfznwD3QkeNj4UJgQopEhtKVcDg4J04ib/RrptCJ9feU/LdxqM+nCB
 H+J461Pci6tOticcsiEmWpnUTEaify4WPQPvz4Hjq4OohFooRPRAH66yJV5DRRnzhxNXmpqxMDH
 HvIQPkuMA7wbSfUgormxGTKbMEERnOGqJR5xL4oMMXPhcsWa
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: Y_tRjot5w2oa93R8Z460pXJ3Fyay3XwR
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX/+U1BsAZ860u
 MyrwE3CVrhCwM0AfbzqnzB/pOBfb2FCVUCVYtgfyH73o4NIpsL/IIs7lO0ijcRN1Tj5oY+NG9qn
 dsV3UvS1OfUKQKv8dRHwsNRQlFPnxB5tkWoqGc02gSm98sZOB4I8bjPgCv10t7/Gg1Z+TEXxw5N
 N10VtA/Anm9qGtcSlneD0Wn4KTcJcvSvY1K2wvmmd9bEN5XNjDEOVvmxNGITfY07iiGnomafxSi
 wespL70wQCrTIQ/fMO/X2lDW+s1mveSRjWQUVbbPPd0aDbaEBWiyhhGn1LSoD8nLQZAq6CCOrSg
 XlIikezE4284cifjO9B6JHCIiXC81Ud8FM4I9vdgJ+ghBDuqMNdJeaWlvJoG6BkDiEBx3o+tXeo
 harI8t8uttEgFmORFSLi6t0Dm9UIAUD37BblhtKIQRWUhI86QCWCy5b96tw9UvwHnDmc+LxSWoU
 A1rC8Aeb6tsJpEzlmVw==
X-Proofpoint-ORIG-GUID: Y_tRjot5w2oa93R8Z460pXJ3Fyay3XwR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2NSBTYWx0ZWRfX6GeFSEnXzPni
 tsey/fa+AilM3sbIJZ9G5a5fui12/007RbeuzOxrY/JB5prqVA5DMamRZ8cBm0K3nqBF7imYz+m
 gfHa/zZdM2/Sem446FdasjuVVMLt9eg=
X-Authority-Analysis: v=2.4 cv=BZlNQbt2 c=1 sm=1 tr=0 ts=6b216b32 cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=rLpG3bFX5iBGt7CpEVUA:9 a=QEXdDO2ut3YA:10 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 bulkscore=0 clxscore=1015 adultscore=0 spamscore=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150065
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_083043_431953_46E15993 
X-CRM114-Status: GOOD (  17.82  )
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

Qualcomm IPQ6018 doesn't need to reach power collapse or retention of
the USB voltage rails, so autoresume is not used on that platform.
Instead of programming a fake register bit (BIT(0) of TEST1, while the
QUSB2 platforms on that platform should use BIT(3) of TEST_CTRL),
explicitly disable autoresume programming on these devices via the flag
in the platform data.

Fixes: 2cfbe6765b7a ("phy: qcom-qusb2: add QUSB2 support for IPQ6018")
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qusb2.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qusb2.c b/drivers/phy/qualcomm/phy-qcom-qusb2.c
index 25bf41d3428f..23a8e64972e8 100644
--- a/drivers/phy/qualcomm/phy-qcom-qusb2.c
+++ b/drivers/phy/qualcomm/phy-qcom-qusb2.c
@@ -289,6 +289,7 @@ struct qusb2_phy_cfg {
 	unsigned int mask_core_ready;
 	unsigned int disable_ctrl;
 	unsigned int autoresume_en;
+	bool autoresume_disable;
 
 	/* true if PHY has PLL_TEST register to select clk_scheme */
 	bool has_pll_test;
@@ -336,6 +337,7 @@ static const struct qusb2_phy_cfg ipq6018_phy_cfg = {
 	.disable_ctrl   = POWER_DOWN,
 	.mask_core_ready = PLL_LOCKED,
 	/* autoresume not used */
+	.autoresume_disable = true,
 	.autoresume_en   = BIT(0),
 };
 
@@ -684,7 +686,7 @@ static int __maybe_unused qusb2_phy_runtime_suspend(struct device *dev)
 	}
 
 	/* enable phy auto-resume only if device is connected on bus */
-	if (qphy->mode != PHY_MODE_INVALID) {
+	if (qphy->mode != PHY_MODE_INVALID && !cfg->autoresume_disable) {
 		qusb2_setbits(qphy->base, cfg->regs[QUSB2PHY_PORT_TEST1],
 			      cfg->autoresume_en);
 		/* Autoresume bit has to be toggled in order to enable it */

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
