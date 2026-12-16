Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FCB8606A31F
	for <linux-phy@archiver.kernel.org>; Wed, 16 Dec 2026 00:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=oXS2rnpp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cOwoeN+n;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XzoqopFX
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=hn/hhBgJbS36Fqq8dWpIpuAH6FZBDhncazJ6L0xn++0=; b=oXS2rnppVTFDhOQebkVGZVhiFF
	mbGFsOPtW0tu8qpH9qHy9zavJ8pHzn2eW6Hfv1T9mRF23B6kF4x1r4PXjRuf3CUClcFF75J2m5oGc
	na6Z3XkoHkc7z4ohke4dsWBmtgNvFXxyE7+avb7QTGmtL/TkMcf2wDjcAcubNnJlLCP7xcGTqAzkV
	u18tChm4sO2FQ5nCBPQyHGtmsCqYWaW4yPIHjefCTfO4oRUOfbtbHTRIiC8ZroARbPyIGCqH6KW+N
	8hjHaL3lKInzfYacfP68LW+JlpiNij84o2FA44rZoEJb4mBakZXif0r0Y5UbTx2tKSE1stfjtowCZ
	w63OEArA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcqn-0000000BwLu-3e7Q;
	Wed, 16 Dec 2026 00:26:33 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xdcql-0000000BwJy-1aHK
	for linux-phy@lists.infradead.org;
	Wed, 16 Dec 2026 00:26:32 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFLGq4m2376133
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=; b=cOwoeN+n+lRWYN1M
	Rtt/RlOSmNmK5/EgOn0ql8+oQxQ77bVWZsosDf7+qbb3xYxyCjJPE6BVaIN4vTkn
	2dKVLW/TVDUkHh/5KLd4I1rwltCnakKyD/JK07bwXAcOC3YEvREEBOssYy4MVQQg
	YscdML7lBX6rETUY61XhAIKjeybRMSl7FJh7r1ZTpEs96CBlzhhoDwxtUsIffeay
	DIVgT3nFuB2sUe/zITW+y62FMtYDd4ySS4Ya+bQsTxZBEcV5BNKeK8lHbiSAnCt5
	ZiqSbb+8AB5wW8YAoPk/lGI3HLy/WhGUmmNd8YDkoHsKEtckWFEx7EcZEu4OkyTT
	HYrw2g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkb1f12v5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Wed, 16 Dec 2026 00:26:30 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-536720195ebso26376381cf.1
        for <linux-phy@lists.infradead.org>; Tue, 15 Dec 2026 16:26:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797380790; x=1797985590; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
        b=XzoqopFXFVOr4op5htXuIidyy1NckDxIvTpTFHbiyMeLEpnOJo05GXdFJLj/xQ4uLn
         wULgpwGb1bswdFzK/sSTks8uJnCQUFBwR4E5KO08HSfkVuyF7aZEzG4lNzkbu4zMaksf
         rg//jvCYPsq72CgIwCegokjlujwgJ8egzJTZcuUHHvCl8/mZXa4LlySzzCXu/kKabaAk
         BCO2e5aBk4fobFrn7YcfB6f7EMyDzc9vcZxZldXH6ckLrvj2CDs3tgJV5MO3ojkdUrHW
         +uSva3M9nFUyeWxUQ1/7m02bGl6lT13NFP1Aiz5I2VBlOIt+2jcieE+HJzimBO7IF97R
         56vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797380790; x=1797985590;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TSB2jSqbFG4wZHW9BKqiq6EtrT7ZogtXDri40H8cvf0=;
        b=1+O3PzXoZ7/9YAvTdSt85lubPthEeVeVQT+Xxm21hZZI/js4AjtrWKdszXVOrHG+EV
         tPPrDmtfasFGLzo8ZY8iMbzowYTXTVgSJGKSotPSXlWsF3EUKSrBZWfz5HcgEWOsVAEr
         ZT9IatHQXBXbQP55uyflRngvIvn7pwsIp8Fgo1CMKyK8mVD4prveihyGjyCSzCzZPKDk
         9ZNCk53StVbOjysx1eisTwBmYjDezfBBoP4+E+eGWpfYOJv9/9nj9DoIF6eOGmnmnYZU
         A1FxN49HA+E7HLczeWSy9bNGueUI5v8Ec3zYLsaoGD45KQP6bhQh+V4y+PB/S0L2hcNz
         mL7A==
X-Forwarded-Encrypted: i=1; AL+hErH2pP/IZGVNp7bQ74iY3e+rYVKObPWeZQnIo44/dJL0C2vRwO16JN1yXJNaibcjiifeAKA/baJUPW0=@lists.infradead.org
X-Gm-Message-State: AB4q+uElLVEl13MpMCUa2bJLjIGnPGRSZKRgJX7M9Dz9iZGsN/nHHZdi
	zcPYRGBbfGQjNSW+kAQE2hqSrz/02/4+oumP45Pf3WY6r4qTakkLnrS/PgiyzzVFSivtI2mWLuc
	Kf1DBqIYOY9PuSZJktfWPgoILHRvMxgzQoRJ1Gmn862mYAwdc57cYMuOl+Ct/zOdErHnPUk0uUX
	y1
X-Gm-Gg: AZFdTZe/Io2NfuE5cOUlaerj7fRJ9t519zoDhBb6kKhdFKWqyNWI6aYndSM37F/bL/i
	41p7tWz+CoNurkPtU5rlYghihEIfoPtrnH816iyf2ksdRi3/v+e+MCMUF2fyd/mVmmb4ZG77pCt
	jJrL7zJhkDzjGuTVl/XWR/KvBwFwq9Tg9bB+uzjzawEQ4ltSuItASYZbcKHglYEemu3LViiUcXx
	4dJIGE/vbCp44Je2Li/OPRBs8+osVnvErYot9QsomY5+Sg7qW57P5bHZe2ii+SVV/MU13K5uUS3
	fOLNN+u3A05aTcoJhu8ZFd5FrS+Ne7S3jbFebcZmRzyGaXajiET6+TkTYCH9LjGBZr+1yM/pIRM
	ca3ixoX+NCHse7rRdJni298+gsleqoFcjO5tkspJCdHo+MFUysi3NZ7h/Psx7/cvsJhkLDxpcw9
	VRsQR6lsBxcD+VJlhL/v6qbCDWQVPUp1qLXdLcOXz2X1qoRimVCYCV2KwMN+GYYzsKn+m6rqGU
X-Received: by 2002:ac8:574b:0:b0:537:5488:dee4 with SMTP id d75a77b69052e-5603dc7a7eamr24014991cf.25.1797380789715;
        Tue, 15 Dec 2026 16:26:29 -0800 (PST)
X-Received: by 2002:ac8:574b:0:b0:537:5488:dee4 with SMTP id d75a77b69052e-5603dc7a7eamr24014381cf.25.1797380789155;
        Tue, 15 Dec 2026 16:26:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54027220bsm826334e87.4.2026.12.15.16.26.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 16:26:27 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 02:26:10 +0200
Subject: [PATCH v3 03/18] dt-bindings: phy: qcom,ipq806x-usb-phy-ss: add
 MSM8974 SS PHY
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261216-msm8974-usb3-v3-3-22f424155c58@oss.qualcomm.com>
References: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
In-Reply-To: <20261216-msm8974-usb3-v3-0-22f424155c58@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Philipp Zabel <p.zabel@pengutronix.de>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1140;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=+KuXjLmD3YEaAKbZt2yVjOhYNPWF8c4XqR8W6lCt9kY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIdql+LNFVHTgOwE80x3wrXw0u+mhvl7qH5H6F
 PRMSeoGqvGJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayHapQAKCRCLPIo+Aiko
 1XFcCACxyL4LRshfddBRGyg2K6wKl4okubCek+0mcf6384KBFGclPh3G75sP9GEO2C4q5ua3kFQ
 8S1B+o2G4zcclyqyRBDbgv7FXXYamg5vgPYi4hWJdBvGEhw0Dab3KkboMnnSaa/H/sUBPW5PtP6
 5xILu5TiVB8BWm78YPLxfHAlz5kgljPD1qvmg980LPohs9Xod/QAmFSSG3maNESrlw3AwsinoLb
 WAKdScJLn7g42/IRD72JpUZfT+9TCXdC4HJ/f1K/KJkiQ9HbS3LvCMrpayn60CSOBG9b8uA38+U
 Ccu4co9YdssEAPIROdGpTpcRfjFVkaENKCe3qXY4s26JLRFm
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-ORIG-GUID: r2MJjwJ9hT9jMix3d0V1EAa8pIOJ73Rf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX44gBPbDqgdMJ
 QwcqbfbjexvVwvdM+bTCyRT1L1LxcOg/bG631ZpmUvcViIe3CMQxYka7TijtWQoFCB1T0SvMKXy
 mMQbNzwI6YghLCjt+ST/drFDmmdqeRFso/Hvm/2oUKLMVFKlPrj8sBHPLI1I96Bhsc90e4QXN/7
 IpqDjmdh8RSJRtLq/qP7mnAn78zyqeepX/zfcJypbmHLV5W/hoEv03VRp+fBDngniUooPiS4tzF
 pKAjp0/BC93JoXQNHLY/smSS7kGhyw+103oivpcZcEWEMY4LLg/Xwboyu8BRHqiLCtxTqXIqGt7
 qfK4dvL/bX990t7r8fr8dvq2J9T2xtugwgzMGuzONlNGFswfBwZiY7fhy3TTGK2ZQFTsyjZqapO
 YY/W+CoYlUUk+KVA/LtJiFJ+wNIPBltj7nPBTIAsCX2/thCGDJCUvtOkUYiYOuz/poQ74BLAdXB
 EfPvksO2E3/t9GO1K+Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAwMSBTYWx0ZWRfX4QJitLdyyvgi
 QKdOo8bYQ0klR7GtjiCvkczTfBlZf/Em3cP01g8KcHYQd2BGH7ypfWQDVl+lxpF1beyXG6aDYfx
 jLEiXIvfNV3LZHBw9dqgKSql4TxoRFo=
X-Authority-Analysis: v=2.4 cv=HvbjiETS c=1 sm=1 tr=0 ts=6b21dab6 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=kaDxNF_GQ7L6msPqR2MA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-GUID: r2MJjwJ9hT9jMix3d0V1EAa8pIOJ73Rf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 adultscore=0 impostorscore=0 suspectscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 phishscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160001
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261215_162631_446145_CEDB8217 
X-CRM114-Status: GOOD (  12.25  )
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

The MSM8974 DWC3 wrapper contains the same QSCRATCH-controlled
SuperSpeed PHY as IPQ806x (SS_PHY_CTRL at qscratch + 0x30 with an
identical bit layout, CR protocol port for the lane registers), but the
binding only covers IPQ806x.

The analog parameters programmed into the PHY differ between the SoCs,
so add a separate qcom,msm8974-usb-phy-ss compatible.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
index 6cf5c6c06072..67f86521c580 100644
--- a/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,ipq806x-usb-phy-ss.yaml
@@ -16,7 +16,9 @@ description:
 
 properties:
   compatible:
-    const: qcom,ipq806x-usb-phy-ss
+    enum:
+      - qcom,ipq806x-usb-phy-ss
+      - qcom,msm8974-usb-phy-ss
 
   "#phy-cells":
     const: 0

-- 
2.47.3


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
