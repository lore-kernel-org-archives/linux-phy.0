Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75A36606A336
	for <linux-phy@archiver.kernel.org>; Wed,  9 Dec 2026 09:01:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Zfp2H8Gg;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nz0svx0j;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DHeoga3L
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=5nWuF3kN/5OOnfDAUW9xnVNhIcOEIzCifEPBe3m8IRQ=; b=Zfp2H8GgihZfDq3XcM3NzJfFFT
	ETRBKDmSvrpTGhtRh1egppdSvylYpKY1V6/QNkrl7BwJVmStS8+yQ5bIVkgSzAFjPUuS6Qjvljcsi
	4fiUfRTr1arjbuLEeKZrRmn0qObZ/IAXUup8Jgl04kqZupklNEpkMV1DHueSe4W5/+/E5cxRL/BTE
	tx0DvpfGg81A7KyLWPSgprKkwnnA4iq31KmoFp3tB17SJBWPNbA/RGC6NwACqZ1A5r3xIjgAfrdqY
	3qD303y4sdT78m32YyPcBAK/YMSenHXgn43kRt/z87gfICmmL0MWYuhzRJanw59nc6abj7Nfi8KiQ
	8mZU1QAw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXs-0000000BJVj-0QrI;
	Wed, 09 Dec 2026 09:01:04 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbDXY-0000000BJOY-1Uu3
	for linux-phy@lists.infradead.org;
	Wed, 09 Dec 2026 09:00:56 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97Zofv1928959
	for <linux-phy@lists.infradead.org>; Wed, 9 Dec 2026 09:00:44 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FDdjrzrBQCnu7E3nOE4jrMbV3E61QJOwnUcByHIxZoQ=; b=nz0svx0jCriMTo5E
	FsWVVHW6eLpuJ8luIEX/fVFxFR9B3D8lLifs2VM/Qt7jlcgUEbpQLAO6bEfp/aV5
	WCXi/O90ayUZi7hHT5dFWO/7GDgKFVI8sfX1+ZzBUpceJDP7N7fJb9Be1d0okcGv
	/+EkVH6GM4DajMgdjaWX0xX8BwWrd0Yt/K469XAxDXDDdhe6WQZ8yPlXX/E9TjFl
	NTOiK5ONZZ4IRg2/I8D8BSx8UJlXWSwILWazVYnnTLWx2iIYPbAVwLzK2hcp++pP
	gITZ55T1JBaT4atNT3gQAxQBb3nlgzClH5bAIlFjs4+W/x/pQUW3rK7GNifYDtQk
	LOBUYA==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf2amgdf5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 09:00:43 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f053f95aadso8501475ad.2
        for <linux-phy@lists.infradead.org>; Wed, 09 Dec 2026 01:00:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796806843; x=1797411643; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FDdjrzrBQCnu7E3nOE4jrMbV3E61QJOwnUcByHIxZoQ=;
        b=DHeoga3L8ra7dvszhXmWIf93sjRcxppaHWOae5v3QJ/XMwdBGNhH2wQFcFOKZQUsAO
         8TPySJefSC9l62AbHUzzSQ8xs4/XAI5oGL+aN8vIKGhhIlSv8YlwjUN5jGTUIYWZ0lKS
         QHkc3HD8jMRRjYEOo6cZalbTx9rIO+mzxipVgBRxObPjglS9rdARtt1ZnM15gLzDMHLe
         CAk2oXU7KqCDF/wSSAUWSdvoMoHsnDZlQy6KogDDoPX9oQnLb4GZ0RlMGy67CvE3sh95
         q4JbFvCioCAS1+pEJ42JrTdHEHNrW/4FQWDKGHGTK2f4b0WP/cmOZMcjRInr4c8nUI+T
         YTrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796806843; x=1797411643;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FDdjrzrBQCnu7E3nOE4jrMbV3E61QJOwnUcByHIxZoQ=;
        b=vturMzfs+afef9VUx7tQy1c/dtGx9/qdGjAKbMJmMX8E/M7h4Jn+hcF0S2AN/akenE
         V+BlJXxAjxplmb2BnNHnjkxRbu8OErAbKAiSsqPYVe2FIW4QJcvZb0LJBieQns/sdUG0
         4ryN+HTyfmK6d3PLOZDr1h9jiVReo47zB2RlBW1uptfB3mdbdTH6vN+mBFUZOw4s1+84
         3qCBcQKl9GefVpiZY1Nc4LfHalKwW5IwveSGmjWScoE0Q8exG1y8j18D5dYQDZcmXgBC
         9IiHy9/gtHMtqZMdOKPUdEF4/2dWZXfGr3lOW8dpUNS2vNQHfUAd2gHt7RHIvI6PA83B
         dANQ==
X-Forwarded-Encrypted: i=1; AL+hErH/k0I1cf26tDQGxHTm07iiXYh9kGmzSidKFOYF+LHCgMTXvqLBrtrNjOq98K1uFRnyICBPhAtX9io=@lists.infradead.org
X-Gm-Message-State: AB4q+uGobB7f6bkCiThJfYsbVnciUdMsw6qKw+/aUATuN7qWndSXAE1w
	whQiHiEfSL2o6fbGTeSdfO8uRbDOHALv9LULRTiIsA4YZIpzm6eZYAAwlKIIaq1MM2uTCZ8FCQr
	nBK5qUUW7tXfQTLVMwy5ZqOeq7fxiPUg9jGFhw6xMPU58bWBcJ9ZmksAOEjPNw+3TQdlQ
X-Gm-Gg: AZFdTZdCH9+bAjiOy03XiQAHn9hcjJ6z2IXHSVe4CdVBzngAsCVVI1k4tPIjKZwaPmU
	H+Qz/NdQ9IJxhxQdXfr6LJLuXVVmkFXpFsKJGZMb9IZiVO/GYriMQAhsSKePP4w95mSK5UGj9LA
	TbbR1S77lmZqbwRnTpWpuV6hcmJfF7RxdAqvjCnVwhmTuXd/gevCtIDi2sIRzQbtSg5XzevPx0f
	qCcBrwxWGkMMElHUJzcdjSB7WOrU9zBEs3PbivzIk5bFxlNFcu24mEtttVSaqB6tmxYqsuP2d0H
	PE3A8yEyAt5dO7ghMajb+UNlEnFeKgCysKBK7/vb5x84TM1i3jNbU54gbVdpwW6ktQCyAU+i3Ux
	xSHi0S1Lh/+rG+GUfR61+CQ2sNJPreF3S713nlg71KQuW3rH/pI0ALBM5+bKTEQlExRz9EWjaG+
	iD
X-Received: by 2002:a17:903:b8b:b0:2ed:2176:2455 with SMTP id d9443c01a7336-2f42c42ad29mr21068625ad.38.1796806842723;
        Wed, 09 Dec 2026 01:00:42 -0800 (PST)
X-Received: by 2002:a17:903:b8b:b0:2ed:2176:2455 with SMTP id d9443c01a7336-2f42c42ad29mr21068145ad.38.1796806842216;
        Wed, 09 Dec 2026 01:00:42 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b5932sm11963775ad.12.2026.12.09.01.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:00:41 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:29:31 +0530
Subject: [PATCH v7 08/11] phy: qualcomm: qmp-combo: Remove VCO_DIV
 programming from qmp_v8_configure_dp_clocks()
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261209-glymur-phy-v3-v7-8-f4fbde8755a0@oss.qualcomm.com>
References: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
In-Reply-To: <20261209-glymur-phy-v3-v7-0-f4fbde8755a0@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>,
        Bjorn Andersson <quic_bjorande@quicinc.com>,
        Johan Hovold <johan+linaro@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-kernel@vger.kernel.org,
        Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Jeff Roach <jeff.roach0@gmail.com>, Luke Macken <luke@phorex.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796806791; l=1790;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=NQhpiacik4Nc/2mvPPY+jXWoP+uz0mYVuTKLUZXwM9g=;
 b=aOjCYnXQaLIBaoxCpk9C+Aq5oAQYTlzA+x7pZ3RQdd3hjV/yxGQ7v7Mq1xblDBF5umNynTAX/
 +JXkA4lOIxHAY64P3aowjyzjyoCeboiSgxSYmR/LnLmhRc7T3CbP62h
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: VuGSq9ER6IMs_fF_ZHwx3O9e_cYFAUaL
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX5/dkbVK+rUP6
 kIVB2+o8zBCcTST7yLWU/MdMHi/PSywp2xELS4q8s4cd9hqDYppcR/Pen/buyT5VHxd3eYXIpVu
 J5kUO2ELAf+Ux4Hy8f8UnmitW+NUSVppei/yjC9JZWCLs8/9639vqlxmnLpSQVZP84x8rGhZ+xx
 dNe/QO5xaQWDyJH+aR0MBiRTfbhxRR/xS5FhD78Dk/b6APimBJ6InX1GldnXGpoQ4qw9S0c0ifW
 bJxKjxO8na/jB0Byx8Xid8DH+6zBJpGg5l+FnmkxU4Sw2wuJys/4/0y+FphRAZbGyIa768MDmpM
 RxCzUeMJgL0pZijFvXx3Dz/5Z9zR3OaOkTsuQ6+mrIWVZESnAgzrMQmnPwbsOUseD5L7aLdtdYi
 KFJ6M9Ca8xP8dR+asLzHpQFO8Jk2RQNtXDtdAUZceJWCMTpkulfg3TsmHfEonQk23rFgFGeHntl
 63CaCrPwvJR2TJly6zg==
X-Authority-Analysis: v=2.4 cv=QYTzLcbv c=1 sm=1 tr=0 ts=6b1918bb cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=pGLkceISAAAA:8 a=mO8_gwkcAAAA:8 a=VniZYPIeq2n4UU9-3AgA:9
 a=QEXdDO2ut3YA:10 a=uG9DUKGECoFWVXl0Dc02:22 a=InTEqNb8lIr1xazlwGwc:22
X-Proofpoint-GUID: VuGSq9ER6IMs_fF_ZHwx3O9e_cYFAUaL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzMiBTYWx0ZWRfX4c8jsa4ffwbV
 ng8zaOToJcE5CnvyWmHBU5fTp6t5HTkjGdaOQ+GwVr3ldJRbrn196CREoaOrDtL/SaeDWWnHjYA
 NgWZ4m5+tco32hzdi9EzEMJhxnWVv+Y=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 impostorscore=0 spamscore=0 clxscore=1015
 priorityscore=1501 bulkscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090032
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261209_010051_808277_EBF76FCA 
X-CRM114-Status: GOOD (  11.56  )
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
X-Spam-Status: No, score=-17.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>

QPHY_DP_PHY_VCO_DIV register does not participate in the
divider of vco_divided_clk, it can be left as it is- No impact

Fixes: d10736db98d25 ("phy: qualcomm: qmp-combo: Add DP offsets and settings for Glymur platforms")
Signed-off-by: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>
Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Tested-by: Jeff Roach <jeff.roach0@gmail.com> # HP OmniBook X 16 (Mahua)
Tested-by: Luke Macken <luke@phorex.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 drivers/phy/qualcomm/phy-qcom-qmp-combo.c | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
index 8d6d1f6a1440..ae671b2981af 100644
--- a/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
+++ b/drivers/phy/qualcomm/phy-qcom-qmp-combo.c
@@ -3950,32 +3950,26 @@ static void qmp_v4_configure_dp_tx(struct qmp_combo *qmp)
 static int qmp_v8_configure_dp_clocks(struct qmp_combo *qmp)
 {
 	const struct phy_configure_opts_dp *dp_opts = &qmp->dp_opts;
-	u32 phy_vco_div;
 	unsigned long pixel_freq;
 	const struct qmp_phy_cfg *cfg = qmp->cfg;
 
 	switch (dp_opts->link_rate) {
 	case 1620:
-		phy_vco_div = 0x4;
 		pixel_freq = 1620000000UL / 2;
 		break;
 	case 2700:
-		phy_vco_div = 0x2;
 		pixel_freq = 2700000000UL / 2;
 		break;
 	case 5400:
-		phy_vco_div = 0x4;
 		pixel_freq = 5400000000UL / 4;
 		break;
 	case 8100:
-		phy_vco_div = 0x3;
 		pixel_freq = 8100000000UL / 6;
 		break;
 	default:
 		/* Other link rates aren't supported */
 		return -EINVAL;
 	}
-	writel(phy_vco_div, qmp->dp_dp_phy + cfg->regs[QPHY_DP_PHY_VCO_DIV]);
 
 	/* disable core reset tsync */
 	writel(0x09, qmp->dp_dp_phy + QSERDES_DP_PHY_CFG);

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
