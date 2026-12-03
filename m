Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCBB7606A32F
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 10:37:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=nX0yPxbH;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Th6XhCMn;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QXce7Egn
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=1O0fel7XlvKuCi4FfS+pi29B6tFEWM/4vn+sHjWmJLk=; b=nX0yPxbHAe4LM1I3IpAkwrn43T
	lVMg1TIEco+ukPb0moSs5PXc21ilVPhbJzN389eTzFgguvy4wq+G/HQ8rXzaqeLt8aqhxdb4sI2oA
	/89K3l6/buu5KnxzFBp/3PFDDk6dsaErApxKcNvXZdX1VgfS0Y5iFV+KJcmKYB/Dn/aQP2lgT6FfV
	pc1cJcQ9b5/EDiWI2ysYimo8sRIORXr9Q//7y76VvpUtjCh3IQ/lIPCwKLrv2209W5oymSjRDa1F9
	ayNPxuFqpGGMsjnufedbHGr4i3JDWjLZuO6X3EqMCWCHXbPsZsd8UD8K+EsUwrSV8bz2l8OnaS2iV
	KggYqQ9Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Bi-0000000EBlB-1qsE;
	Thu, 03 Dec 2026 10:37:18 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4Be-0000000EBkF-2ILc
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 10:37:16 +0000
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG0Vw346113
	for <linux-phy@lists.infradead.org>; Thu, 3 Dec 2026 10:37:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=; b=Th6XhCMnTRBljtFp
	g+/oipY3iNjMy9LdQjO9ar0Df8iBJeuWCBWf9eYv8hc2MUFowv6T+/voJ/irAu4m
	Wut4el+O3OrTskHHHREz5611nIDTXTiC+dkmcVC+Q9ch5xktE9Hsp24kaPbscmVZ
	LzcRZIBXxUvHn8cEoTsSyIhMnq7DUD4i8FO7Kt0idbhIaxLbwfqRvWOQvpiIyujq
	do9Uk/+QHcV1YSDt1IFNu1VQ1ozuIza+xTOCveUe0ALH3VAMgz+QRxPOd+lhf15d
	2J/2lsPBZIf8kQ/7+vNkbmEI5IKykAapJbVg+/RL1Iw1h7z1fLog756MIa3zYPtk
	kpv7cw==
Received: from mail-pg1-f197.google.com (mail-pg1-f197.google.com [209.85.215.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb2sqh5pn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 10:37:14 +0000 (GMT)
Received: by mail-pg1-f197.google.com with SMTP id 41be03b00d2f7-cde75c957a7so617136a12.0
        for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 02:37:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294233; x=1796899033; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=;
        b=QXce7EgnJdNbkKAFOyJTol3Hpo7c5KugzfRZFRDQn28v8wu6ToobIjZgZBxntI1a5Y
         HLn4fH9Aabfgjpvoy7mqYY16/Cend2ScfjYrYfy+usWP4vhsLVunaZkWI5ouMziegdXY
         D7iEpvVckr3vtlFYuczl6Ny3wcrR81E/i/5h+Hg6f9URPPv+qFMug3tqVwzrlWJEbZrD
         2bmIxXQmx571KDkGF+vmqBk/eTi/rU87XEkw7pnzzcXNv/kyNKr6UnsultK9MgXi33gE
         j3e0C+L27Y8zdzDNMAZCGNm3ii4WJd67dGsqYlTKGCseq19NFZjVFVpn2fMbg+xGxyxt
         gwNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294233; x=1796899033;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=71U4UvGJYpXyt3jjK05rrhurBh4olru/b6+0RHqNbKQ=;
        b=qWxAFyfcmV+tXD3834q+mXQWDoZX8noD0Co+eUhw1O9SXSDek/aPCGVfon7XaLVM9H
         w9budxoxATkXwE49Cwe09t/rAsdsqgbtADnHQp1Oi59kfYJLrO3K84Imojm2ZfdwaXHU
         4j0tZvi+GnGe4p8CDG6qp7+6uktWolIV2rWJELYUWcmakA1XgV6RaXu4rBiaD+2JVLxU
         b1YcHV8j3SvqRRsMp07/2lPFUjIpJwcDI+zEixLz8vE9DTCpc45FIg1Ct+ChkqOlt2fZ
         webqXWALRCpeRTHSRdyJqoKeueyhCQLiOz8apSOWH27vy75T/F4gsFnZoyMZQN6m6ud7
         h3Zg==
X-Forwarded-Encrypted: i=1; AL+hErFmt3D22oCxIPYtwarvczwpTACkJAKGumz4KSJVcTLdNr2bgPhml63edIhE6ueyS0IhXsaUFs5+uvk=@lists.infradead.org
X-Gm-Message-State: APuU4Z82UU7MV09zRyrHs/LzxG0VYGNFyZbXzW4Aw2tPUci+sIcaUyzV
	aJw5hkpSVhBqtfCl5yYgXYfxK8rmDpyWwQhj6KIMqJWAavuD++95KjAyk/lAgDIbfSvQGKNTtj5
	MyLi6adk/snWF7nnAVF7A95N6eB1OrfI+mYJfcyrH0c89vOwUdtGPNT+4cFKPZJ+8w5uT
X-Gm-Gg: AZFdTZfMwviWUkKkLft61NmZRqydYoovIMxGzway0YyZVcT7LdDe9/stWGe90TUd07t
	DQ2PziVEI8BqkAgoNkjEgJwF2EZauSUmXqXtLMWsaRHj28/sVUg6fSiIfLlCxfK5h+xWUV2wtB6
	JELI7/aJ8mpjw8aLVR5sHVeU6UbHX7eJAvlBeEULjSXxCCfi7KZxctc0ul3zfL7GGii9/Zd+F/W
	urcChLD1oxxO2oltTT8QU98qQr8+r8H0qXp5SXrqTLIV7nAM5rhGqPkq8ABtRA5CSqKRqgaNZnX
	FQ/xZfOVK1sghELe9eF+XMsdDs2gPDdpMf77sBQXh0h2pshcYg8BCDq8zav5atfU3bpdVdOk464
	rc3dZUGaKtJGHisfk52ooTDbXEWQsBoNgOSlFlcihP6k5nfNNLgdCotwXURY8O+eFVfLui+oDPm
	T2
X-Received: by 2002:a05:6300:6710:b0:40a:55aa:5ef1 with SMTP id adf61e73a8af0-413f757d1ddmr1240881637.22.1796294233414;
        Thu, 03 Dec 2026 02:37:13 -0800 (PST)
X-Received: by 2002:a05:6300:6710:b0:40a:55aa:5ef1 with SMTP id adf61e73a8af0-413f757d1ddmr1240857637.22.1796294232931;
        Thu, 03 Dec 2026 02:37:12 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.37.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:37:12 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:14 +0530
Subject: [PATCH v4 04/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-nord-drv-dt-v4-4-a899d23af07a@oss.qualcomm.com>
References: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
In-Reply-To: <20261203-nord-drv-dt-v4-0-a899d23af07a@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=1016;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=XpmlXHAXMBqmX1oiOMHmWG9k7h7oWVdLII7Kj4Y9tE8=;
 b=8mKe0a+59kyNsJmMQpACa9Wn/y0qge+D+UxB8FhAd3/3jZ2sYDFyQ0jhs/vZlE9/r697+07cr
 eA1jNC1b/FIAFJBqLY6ktL6vuvd1tV4WBe0C9V4jL1zXe27IRmlK6f1
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX+oXdgqxFhXrI
 /HuiJV6Q/9JkbIKhRBR688V1lAlTj7K08pZETMFPtsCbiGFn/T4r8kPZFBH8pClgzsKwyrFpw/k
 +YLctZjdLYsCiL3jQaBubqt5VfM7nbAGIMCj/XpXQp6d7ZbuQgD40ByCcep+XzmIUcqvNBxSyEq
 nq9eBXfTrfSLwI1yLQ2mEKR/c1CGATh0a9iA5qP1krQ0G8BFyrfxIcrYixY0NIcfpOhwASRDKs/
 v1ponyc3x0Z04lW2osuwI64AhMZaj/AXKLqeKkUcRykLqqbK3Vr3mxxylF0CXpOW5q59NiqzFPB
 aRseTjJ68BgJt1UyL0YRvjHi/YUV7ugh8WZJ4vpzPLUiLf43k5v3NgrVoyy/9Ix/KVx2G0iWzQi
 o3/Zg4kH18Xw0BdicKQHhwk/jCtJD0msmYzSXYgUN1GldgBCuE7tu6uhqjDI7AlI/x2q7B7Fq9O
 oavUCl/uZRFO0isaprw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXy9YilKQQSVLv
 jQnmkb+Kkuqkb+WP9YwxHLOgZ8sVQjgLsKXnHbTU1Op3D0cPk3tcd2smigreCYf9nn14JNrsxV3
 2KqfJtt1vtfk009NEbdzNz6ZBzMpW4I=
X-Proofpoint-GUID: DLQxae3Ed4nG_ABDiYn8JsROVD9khMnh
X-Authority-Analysis: v=2.4 cv=B4IsQ+tM c=1 sm=1 tr=0 ts=6b11465a cx=c_pps
 a=rz3CxIlbcmazkYymdCej/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=bFCP_H2QrGi7Okbo017w:22
X-Proofpoint-ORIG-GUID: DLQxae3Ed4nG_ABDiYn8JsROVD9khMnh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 suspectscore=0 lowpriorityscore=0 bulkscore=0
 impostorscore=0 malwarescore=0 spamscore=0 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612030042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_023714_621639_CA2F58B4 
X-CRM114-Status: GOOD (  10.40  )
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

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added DSPP blocks
 - Added INTF6-INTF10 and removed INTF1,INTF2 and INF5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index aa0cf0ec5b93..430fa02d18a7 100644
--- a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
@@ -19,6 +19,7 @@ properties:
           - qcom,glymur-dpu
           - qcom,kaanapali-dpu
           - qcom,milos-dpu
+          - qcom,nord-dpu
           - qcom,sa8775p-dpu
           - qcom,sm8650-dpu
           - qcom,sm8750-dpu

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
