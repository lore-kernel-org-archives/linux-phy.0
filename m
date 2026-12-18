Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A577B606A68F
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 12:36:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=g8B47KIp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Dw6ggDvz;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HoU0vMkJ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=IjHweUEXFVaPUxvapFfegv48GvsxhLZ9wci/AEhOHFg=; b=g8B47KIpNjuLO8Q4TDwjIWAav6
	op8b0IiqaVFyOM2hHvzmJWjZDG00lSHsDKyPsWOAok1p0sGl/2B6cOcWCyLH7/c0EWpAc3amqCSrD
	rDpR4oqeZsEj/3Na/ToyYVcjp4GaQjgEH9j6odNJww63wR77oB/KHs1cXpveBiT2FVSIeLAKS6+TF
	JIj47cygx1xqEarhjBNUsougPdSQZj9eXbAN4s8N9EZ67Tob6ehqdijeCTaxwW/rBdbLdW5uwUr+j
	7AmjaaP9rJ5Bs0jqiej+I+7ZZ1jg6sOKhwdtJWQ8/h6p3eFDBgWmUBq+m6PhDn8eGM9vghdcltB0P
	GcMXUn0A==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXBz-00000002Qay-3npW;
	Fri, 18 Dec 2026 12:36:14 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXBx-00000002QaB-29b3
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 12:36:10 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBfsGw2436754
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:36:09 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=; b=Dw6ggDvzJcg4uuL5
	YjelwxGiHOa3g4Lfmc6+MaERGxQTwvB2DLShPtL109kjXELiHh7++JNcLzKd3H3b
	Y9zVaA9ivDoKlHCf7as0MWdi9SP66Z50fS4iLHwAcYOgMW5zSdryhvhGjr3BJ2qN
	hUy/DmQKquR/TCERfDknmYeM4EbToWGk9Mm8xvOl6wS/2vS3li6PlDkJV9+nqGI0
	CwZOqEy/UFs6xD/3QfW7IaXW79TP30nC19rF6BT1oToIlLcOQb6hv8lLYp3J62et
	MvNhtdrdIFUBXQqMXz9TJFEcHPwdTVJ6JzgwK0Q7mcPASdX2LPdEOAQqPglO5yLC
	xsV1lA==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmt4a2mpc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:36:09 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b94b4d05a7so1510857a91.1
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 04:36:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597368; x=1798202168; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=HoU0vMkJ/0ZVYoAzH6uCereGPbixLrriofos2bdOnYjHxFxqxAtiLVTdWrMs4BD3+f
         +9nCd8gStXq0klYtqLyDcANNl8daLZ6hRVkUWJAy6qaD04aBh+etDW1+36V5pSSy0dZB
         hirTtkRRigpcdNEQ6hJzioyv2wZwuzLEOFPOtE3bhveY7MXky9IL579FjEKHPxctDzLO
         HTeGQcZrb4NoYDupLOFffE1flLOJVpiZ1WJPSL6S34li+4T0/VajAjNheXGKUXF+ffPA
         Sm4PVQCAr+1QfOTT5ZHvJzlyDVZdUbIHwa651HDmQqH1493VkL2DBRIRNyAyB3p4YA1U
         CtOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597368; x=1798202168;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5Gv881U+YgACX34YsviI/LXy8KgKR4yYm81zliKZ2M=;
        b=lpovtp0koMMfWtGIn63ZkLeokXJ6+KjVnSqvSCPfVkj5gu0zRbarqx13QuTT5+j2+9
         P9bJGw/yCvPrew3IOFe/O3PeW3nzhX56fC9bQugzQ0cBbWG9Qxjezw8hBP0T/8uN6MIH
         cfNMJLIoSVyTDuJMLDeme2El3Vh/hlgyn/NyHtihzOWlSoFLvBJJZj6aBGs8/m+RI83m
         JoHb+irGE9Ngh2KlrBa5x2qviXIx0MNsq1wARiVn9DdtipSljFQ1wNdbaqQSy08Y+rA3
         sYen1lAEmbNWRjmRd5myLkwPs5cQJG4sR4jYQ5fqKCuc4dFiiUCgJRIF7c+4zWOYnVUH
         SusQ==
X-Forwarded-Encrypted: i=1; AL+hErHJQH9XNDOMTrLPaSBxrF82HXPv6Qg5cagaYV7oCKBwsLcMGu50sEiNwOvWKHCvKkMqVV0w4XT694I=@lists.infradead.org
X-Gm-Message-State: AB4q+uGBLeOlfmQxd996RqcggpdAXqaASZs8zkzQ1gc6uJZSYSESqB18
	wnh6ADqj8HLxThp4MTDYnn+aAgQYPGBg/3DfFFFgCvobhDO+DRTnEAYFaVzjdDcZiGoWtJp/2Ij
	0J0nxID/11X6sEwDYjLUeW0LUJrDH7w5fDTuZx5BiJFVpZV548R4WgG9Q6XklAC1ZfLcD
X-Gm-Gg: AZFdTZd8PHvpi17SpFQAHONUdGS58IUQoZhK+ZDGEPCTxm8R4hzJeA3TaW3uPj18g6J
	NHBa59weODdCRtpZqhopzLqNJeZiuAb1cRqV/kVo12BMa+ZNpyloEa7pIgTVQAWLrKGQJgrydqm
	pBjCKOYaoQEFoijR6qGdWAyWN1iMzRVivr/uSaAXOUq7gtEadhCvT2u0BMom5VpPj/HyK/7MsBI
	MYhyGDGFzCKJk+Li2rUpgvmRluQl7ondU4TeKecxvcBDgJKo867sC3g2pNQVOxGWqSSSInLxBtR
	AkUKZdqgwGWLnd3kI2s9ROCiHRUSF9bMck8PkmtKEib8sSS8GX8rN6tu5LxFf0G1qI2a51COtQm
	pbg4UQrxs1V34Y+1ZhvLx5TmUAvkHWrP1quJ46Zfn4LO3oqMJnMlCSU1mCLRypyAtHnZ02vVosX
	YvT+MLpP0RFHk=
X-Received: by 2002:a17:90b:2709:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b970215f32mr3859488a91.64.1797597368405;
        Fri, 18 Dec 2026 04:36:08 -0800 (PST)
X-Received: by 2002:a17:90b:2709:b0:3b4:f260:72de with SMTP id 98e67ed59e1d1-3b970215f32mr3859444a91.64.1797597367894;
        Fri, 18 Dec 2026 04:36:07 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.35.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:07 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:37 +0530
Subject: [PATCH v6 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-nord-drv-dt-v6-2-ee40272a9c80@oss.qualcomm.com>
References: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
In-Reply-To: <20261218-nord-drv-dt-v6-0-ee40272a9c80@oss.qualcomm.com>
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Kuogee Hsieh <quic_khsieh@quicinc.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Ritesh Kumar <ritesh.kumar@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Nabige Aala <nabige.aala@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=p4iAYVe7hv0KJJ/wEFjbBj3b17PpFfeA1PMXLtaW6qk=;
 b=iVCRQjtxsgOW95TaPI2sxo7qCiKgHHzrKNvN9vexSBZNVHbGzdECRETDDMzcJlvqgn348wOOd
 X2ww2YB+EeHB5NEJQTPyLVHa1ep6GhA03RziD/IjV5/NlOjtMBUS06X
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=Kf9HIgYD c=1 sm=1 tr=0 ts=6b2528b9 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX5qDPikgXgbss
 84JbVqGw+cUgVOF8gC2Cb0tzg/v1nAJ5tayu2sB+j19jE4S80byMBJpIx3Bot/HMMDNpmhn5y/a
 lnNmGo1pdDJfJuMlaP9/WCNbYg9Xh2exVh5uBQoLSdx+ksm4JSV/pzm40c8Lf8+4NWFavzrP+RN
 one0pA7SFkwYmTX1sUkxiknlSrWnO5FCrhIW22YHpkYRgVNJSFMTp3iJesE+o9FNRA7efp/6tFV
 K8RZ86GUll+DqhsbkgFJcttqC5owmI1/x8duwRQSDY7KyAdfasbjmpDfXTQgIflSp9f3MmrxeHY
 6FU0Mw9IANDvtE4NhllFvKyWLRBnP8gh9cM90JD6PAx/0flbe/Sawz/Z1XJljeQz/ibMARWqjMT
 nBgrvvLGryL5fRqZYmYEdluF689mouVf3MkF6NBpiBs2sdudTngC+eMcYr50etN4DV4SBvnTi19
 /VG47HmhtBoBXvKsnXA==
X-Proofpoint-ORIG-GUID: vuk0lukFOrx9gRqdkJwZkpAYlxx18z5v
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX8OweRuXuy9Bw
 Njhnq7b35U46w/G/Iw6gYlAic38EpCo5VcyiRFdyvBZnQouuvVdQAd3ldBL1z86Vt9vu1eVXQmN
 N/XPaJzJJ/ZqS0I5IeQG0rlIAMk27ns=
X-Proofpoint-GUID: vuk0lukFOrx9gRqdkJwZkpAYlxx18z5v
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 malwarescore=0 bulkscore=0 priorityscore=1501 impostorscore=0
 adultscore=0 lowpriorityscore=0 phishscore=0 spamscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_043609_565765_3CB7F8C7 
X-CRM114-Status: GOOD (  10.49  )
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
X-Spam-Status: No, score=-18.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 51956b1691cb..8fc4f34dd310 100644
--- a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
+++ b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
@@ -34,6 +34,7 @@ properties:
 
       - items:
           - enum:
+              - qcom,nord-dp
               - qcom,qcs8300-dp
           - const: qcom,sa8775p-dp
 

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
