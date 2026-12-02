Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18EAA606A696
	for <linux-phy@archiver.kernel.org>; Wed,  2 Dec 2026 10:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=aKCMgsHG;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=cuZY80ag;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P1DBDldM;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RUlTmcVa
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:MIME-Version:References:In-Reply-To:
	Message-Id:Date:Subject:Cc:To:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=+4V1j+MpHMkhU7KwozrKcrM4ILdfyx1NC04jQffbdgU=; b=aKCMgsHGjE6hH0Af5XjDMVq/VA
	/bCh05eztPn3rAQbpyhPK1wQSRqsqy660xxLgKVynDO9ukltWgEHwlSR/RUbjsXJCdxXloAhE9WsU
	XPw+Vdlt4KF9r9c5y8DNvd42jkBaXBM8FSKm3j44sytBcVtsdbHpzieR+xVtI6tebdncjCymqLiOa
	DIvYGW5rmNwRQLi1V1Ytz0dgINA2WGrnY5KW8n11xcdMkKrMABGUz8xpGZHrbq6m4JggV8rVyqcsW
	xklYKJV4qbYimc7azrQwBLffDOLbJR15MLPe4ZTkZVRQJpVzTNuBMLMnP2pruO36K9eVHPq/Yd4rx
	fxm9qpYQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhH9-0000000B3KP-2xWp;
	Wed, 02 Dec 2026 10:09:23 +0000
Received: from casper.infradead.org ([2001:8b0:10b:1236::1])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhH5-0000000B34q-2GNH
	for linux-phy@bombadil.infradead.org;
	Wed, 02 Dec 2026 10:09:22 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=Content-Transfer-Encoding:MIME-Version:
	References:In-Reply-To:Message-Id:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-Type:Content-ID:Content-Description;
	bh=3pPQ2MPJWP7iHxqrkweJijxjZURjy7kGO4poiPjcDec=; b=cuZY80agC0MA4HiKgw/j4dt+AG
	/S4mtrbKJ4bBLXWkpCeGRfr4Du31EWz6+0Dm0c4kxliXNvhxx/VRVYTWEK1hqarxqcbJNrGVX48oY
	pK9YLvfQk6XF6n3baa3YPQ8IiebNxPRoCHGb4dbnlg5FHxFVnkIkkPxOue2e6amXjkJdkCfM17ZpN
	fq+SEeaQngD0x/x4UWAPw448RtbNnmvRb5wu6AVpXelnyH2mTZZUgYnJvsgbvm+qSsqInkIDnEKCp
	tVbtHugWTpXmYzx7mBTeNkS7JROwy/g2XqSfabnURodk80Nzm2tmZDGxNeF+TIzMhry25UGZ6/HcK
	L6BnL04A==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by casper.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYhGk-00000006V6C-2icW
	for linux-phy@lists.infradead.org;
	Wed, 02 Dec 2026 10:09:00 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p4hV3576196
	for <linux-phy@lists.infradead.org>; Wed, 2 Dec 2026 10:08:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=3pPQ2MPJWP7
	iHxqrkweJijxjZURjy7kGO4poiPjcDec=; b=P1DBDldMAJpD0QXXomLu8EnPL+6
	T/yZX9PU+jVm/jQx3dDZB/tZOZfzA01uq/JvIcjZjxHt712/sNLHI0tXvKnbCCB/
	RwEMt6K/ZNkUOyQku9o2TeRhfpnuhoBuLTveL47yDwRtjBetnvNFyVXTrqWO7TVm
	RT0jQ4Fvu6bCaC4G2II//RmMHVlhY6vJV2aQR5gx/yg6+gjflqQ7VgyvLFmUrZq/
	sOuiH2kLAy4e1Z6wpsBHpatHoFvMpIXh7A1bMFn403Nwt+YbbSity6IRCTEYOtev
	2VemIodrAXGFLJgasAQTvse6zBlpManC1lpJNPpXywY3lObrd2FlnbIeabA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja3aj3cjb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 10:08:52 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f04561ee04so75582625ad.1
        for <linux-phy@lists.infradead.org>; Wed, 02 Dec 2026 02:08:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796206132; x=1796810932; darn=lists.infradead.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3pPQ2MPJWP7iHxqrkweJijxjZURjy7kGO4poiPjcDec=;
        b=RUlTmcVaxE/XmEcZZkD9OUv1PkMSGYGkhC898FvF4Bd9CiZ0FQSK+g+h558gZ5B6t/
         CmD2838uvMqWDl25KVe/BQvfBf6eSNRsgT1q1BT/fxV4qZDm0xbYbqPgGyjlW7b1Y5KT
         AwUqre3HidMNcvSobS9YnbH9XzyWJYo9gvasgf+tGZfrMv14pqubncn5z2L+hbTsBxz1
         Vrms8wwM8W9WFE41i50nJ7F00k8bA6+qDxmhI68yC646dXw3+MWshch7utTKQbXMNZ80
         TKQYzy5I8qGP+MF7t0CTn8Oa4WFT8YaEDMDWkuUtabDqvlyOmgVv1SGiDnC+FKP3u7Q3
         Yjug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796206132; x=1796810932;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=3pPQ2MPJWP7iHxqrkweJijxjZURjy7kGO4poiPjcDec=;
        b=sngEaAmuLSzUdzYaut8RXH6onzr6vLD7llTSKjpvdWdpMejTKfHUVSMnrr4H4q7kFH
         lY9CwhYMNPoiKLv+wRvK/xxQx0UibDJbEvMpDBI1FpqtT/Razo6Bx7YytzwxOSc/h1JQ
         6JkpWvxpJVsqQKWHTb7ivlnNmcgb50Jos3KH4/WS0iSxou9GuprBky8AHvKrXcECqQ5i
         GAyr5D2wtDQ3Mb6vX9rmz/kHEMdO81WwGK7ALgA/NLTqB9wok6sA8AZsaUtkrngBlFkq
         NQrIurEtGNjFanBFtvY1xtD6hQK5yjvHhdLhn8TjHX3yAcNuj0L0YuFxflshWHMCwBdb
         lm6g==
X-Forwarded-Encrypted: i=1; AL+hErEGwSnG+iNJXrmm2j9tj/eHxtS7NnQzCNAc8H/k/RFaWJO6mKZxOzY6lwlqBtktY+umON8jT5bPKPc=@lists.infradead.org
X-Gm-Message-State: APuU4Z/6jchCSY6KMKimrsO4brtYZHoPd88y9DlKFA14eXyT5uRoSxuT
	WblEc5Xnzql+cwer0pHMMe4L9PLE4JHUZ1dWyl2rSYvHije6x2YinJepl6fYosieAX31YETv7Ap
	McCbdLugj4vikIsyv3fdF1l5EQS+G0agt4MdNFIxKHAi4ooYxC2BAuf0zm+0z5uv9uj2O
X-Gm-Gg: AZFdTZeNsC2V/j32WntTr/IdCSCGNsfdAdeVbIYmeCm04HwA3hC6Fs6aaST145KEilG
	2F5VHkE1RkyeLFpWMKMc/NtX2EdBcnJh6D+o7Fms7v0yf/C68xr1FRqtr2gD1ZnB05igZon+8Ab
	whdLb9L+nIEwTQOBoDuyZQasadsBw6/5EMHxaWxXe9iKO+qZ/pgxlP6SiHUBSM58g2yI3lIT/4h
	AdKVCbnULn/Szfffvofcyys8xyJrxYCTyG4M1VLURwLGVs1P8MYOeU6xlQr0//Dx78P82241Fhw
	TU45DnmhTbSvXORiD7bSu6/ybo73pEpOtmFekn1kLyIkeNqzij9GdvgsSvC+HhKJK8ml5ztGF9q
	Hzfqo6CU3D5Q8qpdkHwXGxHAiX1cnPm/bsJ6D9DKodPX8Afo5kTejCeyxYYDEMhkqnfwSY6JmwX
	SzSw==
X-Received: by 2002:a17:902:e543:b0:2f1:2fce:ff4f with SMTP id d9443c01a7336-2f12fcf0118mr148897215ad.16.1796206132141;
        Wed, 02 Dec 2026 02:08:52 -0800 (PST)
X-Received: by 2002:a17:902:e543:b0:2f1:2fce:ff4f with SMTP id d9443c01a7336-2f12fcf0118mr148897005ad.16.1796206131664;
        Wed, 02 Dec 2026 02:08:51 -0800 (PST)
Received: from hu-prashk-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03ee844acsm204391955ad.2.2026.12.02.02.08.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 02:08:51 -0800 (PST)
From: Prashanth K <prashanth.k@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Kishon Vijay Abraham I <kishon@kernel.org>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <mani@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org,
        Prashanth K <prashanth.k@oss.qualcomm.com>
Subject: [PATCH v3 1/2] phy: qcom: qmp-usb: Add PM suspend/resume callbacks
Date: Wed,  2 Dec 2026 15:38:14 +0530
Message-Id: <20261202100815.3144017-2-prashanth.k@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
References: <20261202100815.3144017-1-prashanth.k@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Authority-Analysis: v=2.4 cv=Y7xtIReN c=1 sm=1 tr=0 ts=6b0fee34 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=vCST9SBtFqtK-UOPRAwA:9 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-GUID: AW46yjV8IhPskAN16S0z3Bg7xcpI4p7s
X-Proofpoint-ORIG-GUID: AW46yjV8IhPskAN16S0z3Bg7xcpI4p7s
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX8KxJapISVyV3
 4rioQcBWfBcu8+gZFq43qi8BiBWCQdL1oYFWLFbWdin1tmcLBsneWjW8UwHTV1dfAAwd4Vml9XA
 qB+1tEgeQXv2LL/P1xp9tR1L/SPYRkI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA0MCBTYWx0ZWRfX+Ge6q9o4iFJK
 3DCF6DUg+pmUm/9V+Yh6XHI/CDS94KUm/1xDca27qktqAdnEXBXYPEmpfpz/Qk+df01xe7VN39U
 HR39qo3OLkc30mcNVkc+xXww42MuJ1qjOD+AW+XN9FawjMyOiUHDHGgG1RNRJ5onYHcta0/Agne
 sb3fCHBIsBLsmGJIYnUhSci/rYh78SKbqQMztevpuDR78fNR+z03/ZjRkR69Z+tvuJa4ocmEyh6
 dQM0LPsXdUUdndqrKyFRmoEgo47kF7lzaZ+RPT6a5dWSbgJbBESBtmj3ukBR8M8DAkP7jvs/Y8F
 JECssh/HjGJ+jF431bL+6ekKBaUq8rvCvt1bnhV0rnHnEmJpBW1nqEDl/ReVmSDYf5gFIImNFBt
 tEBAo7CQ7Q3iBPokF7uh6PUMNAEp62G4D144z8bQfcHKhlN9+yCahXDzYJzUc3mfkd3pL9kIru3
 3Ff6qoRA5rUvvrYxm9w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 suspectscore=0 malwarescore=0 clxscore=1015 spamscore=0
 phishscore=0 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020040
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261202_100859_067205_25426020 
X-CRM114-Status: GOOD (  13.89  )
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
turned off, this leads to power leakage. Prevent this by adding
PM suspend/resume callbacks for the qmp-usb phy which toggles
clocks on/off correspondingly.

Signed-off-by: Prashanth K <prashanth.k@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-usb.c | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
index 6348bb68d822..9e056956100b 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-usb.c
@@ -2126,10 +2126,9 @@ static int __maybe_unused qmp_usb_runtime_resume(struct device *dev)
 	return 0;
 }
 
-static const struct dev_pm_ops qmp_usb_pm_ops = {
-	SET_RUNTIME_PM_OPS(qmp_usb_runtime_suspend,
-			   qmp_usb_runtime_resume, NULL)
-};
+static DEFINE_RUNTIME_DEV_PM_OPS(qmp_usb_pm_ops,
+				 qmp_usb_runtime_suspend,
+				 qmp_usb_runtime_resume, NULL);
 
 static int qmp_usb_reset_init(struct qmp_usb *qmp,
 			      const char *const *reset_list,
@@ -2509,7 +2508,7 @@ static struct platform_driver qmp_usb_driver = {
 	.probe		= qmp_usb_probe,
 	.driver = {
 		.name	= "qcom-qmp-usb-phy",
-		.pm	= &qmp_usb_pm_ops,
+		.pm	= pm_ptr(&qmp_usb_pm_ops),
 		.of_match_table = qmp_usb_of_match_table,
 	},
 };
-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
