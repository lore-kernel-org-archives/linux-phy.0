Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD847606A31A
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 11:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=LiJPUYzE;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HnxHTh1a;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SDZG+WHN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=NEsT25DaK/rfmMpElai2BSw5SOUsTNhdMb3bOSYXoGQ=; b=LiJPUYzEqVGPQdeMkRmlYM/g1J
	1QzpKKPx9vf8abhl+Dfioxdv9OGTwDaVgZ5L8eHWYRWc3Mv5ZicQ10r44wFQbrseEZ2g6iTXv9IT8
	6EHbn6vrL/pImeXa7hAyUFhhgnC+eaiACO0lPVKYwcllYU1ejpHqsubA+Wi6FyWVMznF9WP7QczCs
	P4cQv/hrMOKvVhfGLuHX0joRbu4pIlyjRGxhgeIgoe+FqQ+vDp32Hkshq4/EWEmWHFEO0FvmeRQyT
	VwdDDUMkXOoC25argtkvLPUZamBp7/hLBfN8nEmIDg5zN4jb/BP4MPSAr3cxUdm1FPKefEoDAusfq
	GWMXPfSg==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiHy-0000000BHTA-2Qjz;
	Wed, 02 Dec 2026 11:14:18 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYiHw-0000000BHS2-2ioS
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 11:14:17 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26pe3m4111531
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:08:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=gBqHGtrG7Y6
	A662EzfbTcxcCZjXDExxirgzyZVy/QuQ=; b=HnxHTh1amRQ2st29Mn6LwisbXuv
	Jfjr4rFSIJu46MUGlqzJ6ilGEXsvbGmRK4DvqUhclAHql9Gd6XyK8VN7tnoBLYpd
	CVQ1kGMjfhD3BhY2O7i7nMAQSfsxj7y8JUokW1zy6BFDmrmq6EhlXaaO2zvIq92M
	wU4OH2qLFmg1036Ffzs8Mm9OemiOsWFiwXP+THmpGO0rQKPsplO8TQYAD19NCyKu
	GtyC0m7LhYDq2nVrJV2OE/bEgt8ydyQ30dXzCLOOJfOY9lpE1vxOx0nPGAZeWVwg
	BYKlOPJhbBl9L0kxzz4yYoeiOSgFSAkEjH1O+cvx/zbFHJQ5mtv/sc3dc+Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vkrkd-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:08:56 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f0e3ffabe0so91022795ad.0
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:08:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206135; x=1796810935; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gBqHGtrG7Y6A662EzfbTcxcCZjXDExxirgzyZVy/QuQ=;
        b=SDZG+WHNIhB4dHPR1PyeKkKjwvlxbeSN/55jVf0hM5JaZTnnSJXuW/1fVWNoji+qg+
         O05zo2zdZ0rq14+oK19KgQHakfu/k3D0HN42+zni4/bwHNpMdmPw3AjE8zzyH9pB8Ue4
         zPXfjRcQUEP1VClsMdZMhfGg9YWIB0uQOzyf/9w9vPPB8gRG0mTql5TwyVtfJiqsZtMA
         yGMS+cW7Zp9vXQ3/TipZOHf6tmmTDOH/ZmF4MveYe6IXM0Fc3Y0NEdPqQ2lvhQdnW2yL
         /9KwOJWdm4zSfns+hNMQ5/jJqbq+doYYrgObUEgMt6Z6tXC6mgY8AmXJTwQzE2eYlXup
         nxaw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206135; x=1796810935;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gBqHGtrG7Y6A662EzfbTcxcCZjXDExxirgzyZVy/QuQ=;
        b=xBSON/xKJSP9X+hBfIYkLmNQsJeKeFEOVVOJOD15vWF6RNuCzj2fRIwKRXO+fdWrXK
         3NJRgDVuLOZbdkcJ4Y7Q+l3g/BOKkVfz5Gjnxgq5QFsUiB8rHhLDD2NeAJb/hl+ZkN3q
         Jtu5xxiXFxE1fa09eQtszHzmOenJQeLo/PfTjQXnDPoPagT/3wcaRe/vPipGJmzn/ZpJ
         /3Cf8XepnTo/NfRNLLujxymj3Y859c9/9AMqhGqSVeMwMf1Ur3MQ+FmyXlXHZKs7Ve5X
         NRhyL2gA9TwkxWFChCCd2HAZGjxFIWjTr2LMnZaqEHHxv6XdSQElAW8tZHpz/VX1i6QX
         IBwA==
X-Forwarded-Encrypted: i=1; AL+hErF39h0x4XPq2iHBbZ1OUj9lMrVGyW/V0olRI5oUmf4uFwiqSPn30P25OXXexMvIrru5P4z7gIbrblA=@lists.infradead.org
X-Gm-Message-State: APuU4Z9jGjNsFohp6ePDXL/3b2reBFK2vgDPymY+xubBcN1rXPAXJ9QV
	10GoSJ6O/XBOWBdshbq4PsJvudRNjdcTT3VA4wqN7Z7b1ZmhAfc8USlGvyTGxijUPU+QmEO3Y8b
	k2PvuVlmg+wr2r2E+OpTZWMy5434g0vAuSTEngJoQdwCj1bhGB7b6s+V7UNNeG9jsbdzBO8G86J
	QY
X-Gm-Gg: AZFdTZdNJzCRVPF4OFcfZXjFq1M5NoNKOyZiVI4lcaNd7CEmG/yoDWSuY9zErYBs8+0
	yuoDfk99pMtwc2R+k6Om5mD86RQjVTmvKAE1BzqVI3TBuH6p41xPhjkSVaKG7xYcOLF6vglL/e1
	InO/xeelklk1sm7DqkhgZBuUluNjJCaNs1SlURdxmKSKULFoVq0a7jl2zS+jLoI0aeuTmeuOyF8
	o6JSc7moob3Uk8qpz8Wp8kg/ds/9t4zcE7nV42pVGNwNApMcejELYpsRtRwV3H9JkXTmiLqreIT
	BBDUaPTC57/rw3bOmfWS4j4R14q4w2dZalG1mvrqQBSXomAnoH3U4yQ13spU08Jl4Al+o75wU8R
	W4GkBg0VLEqH7LU8zX9lm3IBKeuMFeDOLVad8c6mQ77rTgyrRvgCD0czI5v4ZWexH6sHk9CMYub
	IvtQ==
X-Received: by 2002:a17:902:ef4c:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f03f1cfb63mr409418655ad.19.1796206135477;
        Wed, 02 Dec 2026 02:08:55 -0800 (PST)
X-Received: by 2002:a17:902:ef4c:b0:2d9:4358:73ab with SMTP id d9443c01a7336-2f03f1cfb63mr409418345ad.19.1796206135015;
        Wed, 02 Dec 2026 02:08:55 -0800 (PST)
Received: from hu-prashk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm204391955ad.2.2026.12.02.02.08.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:08:54 -0800 (PST)
From: Prashanth K <prashanth.k@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
        Prashanth K <prashanth.k@oss.qualcomm.com>
Subject: [PATCH v3 2/2] phy: qcom: qmp-combo: Add PM suspend/resume callbacks
Date: Wed,  2 Dec 2026 15:38:15 +0530
Message-Id: <20261202100815.3144017-3-prashanth.k@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
References: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX+qrAAw7jxSsP
 wQMIErQkz+G9lTc2omu8IBVXUgGnmGyLVqdCcs+sc3p5Mq3n2MTmScNSisz4J/3TMiE7eV1elJ7
 txwXNyHsPUCVFw0f9jgNzCNd9Xt4FEec3VDapl7XlTe8OugdZAEKSw1y6FYfFZkmrGj6UlxS4Jh
 wQgEFsZVNPapbHlRTY/XlYppRaR3kFY1ugdsfY64uGlyyscAhAZ0pnmyW4qLx1hlBUkWVfn/fMF
 i1F6MEHTdlQymgQfegt7tPGb2AXkWvM2bBa0F8dWTcxKT+cf2RKs3objk7SfcE4cPJgFrc845pF
 ZzqHasQrwQo0chGssWAo1Rb2RUZ+4wsjbdZYkLMbt6n9dtSjRoVkQSQVBouvJ7MY8AJlFFCBnSn
 YvwxLEiJg+VrdHBUCLpqnygNRQrzYYrCNss/lGnWeddZUN7kRx/0M+MyyCZFhsa/DnxzP9QqDeD
 9v9O18tS8FUIwAzcKnA==
X-Proofpoint-ORIG-GUID: leaZcYd5alXe-XvVgb4kciTgTMcHlD6M
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX5+x1WOI0jdy3
 BsSEJFglum7riKVTMSg/Bt3TOxICuKhb5wahrnPThMTb2QvbTHpntbmLhzKtZN01qxMgvcUIEgj
 4TfSF++SSQ56GPFUuGH81i6yADXrpJc=
X-Proofpoint-GUID: leaZcYd5alXe-XvVgb4kciTgTMcHlD6M
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0fee38 cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=OhzqtntE-aYjV8cgDogA:9 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_031416_704003_78997AC0 
X-CRM114-Status: GOOD (  15.84  )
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Currently when we perform system suspend, the phy clocks aren't
turned off leading to power leakage. Prevent this by adding PM
suspend/resume callbacks for the qmp-combo-phy which toggles
clocks on/off correspondingly.

While at it, add mutex guard in runtime_suspend/resume in order
to prevent any race between RT operations and phy_init/exit(),
as it can lead to unclocked register access crash, underflowing
the clock enable counts.

Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 61d8b7a5ce8f..8e5dfdd55c3c 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -4717,6 +4717,8 @@ static int __maybe_unused qmp_combo_runtime_suspend(struct device *dev)
 
 	dev_vdbg(dev, "Suspending QMP phy, mode:%d\n", qmp->phy_mode);
 
+	guard(mutex)(&qmp->phy_mutex);
+
 	if (!qmp->init_count) {
 		dev_vdbg(dev, "PHY not initialized, bailing out\n");
 		return 0;
@@ -4737,6 +4739,8 @@ static int __maybe_unused qmp_combo_runtime_resume(struct device *dev)
 
 	dev_vdbg(dev, "Resuming QMP phy, mode:%d\n", qmp->phy_mode);
 
+	guard(mutex)(&qmp->phy_mutex);
+
 	if (!qmp->init_count) {
 		dev_vdbg(dev, "PHY not initialized, bailing out\n");
 		return 0;
@@ -4758,10 +4762,9 @@ static int __maybe_unused qmp_combo_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static const struct dev_pm_ops qmp_combo_pm_ops = {
-	SET_RUNTIME_PM_OPS(qmp_combo_runtime_suspend,
-			   qmp_combo_runtime_resume, NULL)
-};
+static DEFINE_RUNTIME_DEV_PM_OPS(qmp_combo_pm_ops,
+				 qmp_combo_runtime_suspend,
+				 qmp_combo_runtime_resume, NULL);
 
 static int qmp_combo_reset_init(struct qmp_combo *qmp)
 {
@@ -5748,7 +5751,7 @@ static struct platform_driver qmp_combo_driver = {
 	.probe		= qmp_combo_probe,
 	.driver = {
 		.name	= "qcom-qmp-combo-phy",
-		.pm	= &qmp_combo_pm_ops,
+		.pm	= pm_ptr(&qmp_combo_pm_ops),
 		.of_match_table = qmp_combo_of_match_table,
 	},
 };
-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
