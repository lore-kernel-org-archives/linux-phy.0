Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5088606A688
	for <linux-phy@archiver.kernel.org>; Fri, 18 Dec 2026 12:36:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=ChyF4qcI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XgLd9ksp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XSPTC/1S
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=8GXyzel534GuaKKXWOWATomqT4+D5wicraKrI6TejbI=; b=ChyF4qcI6Q9srdogGyFzk/EhqF
	NrZDGquL0xzAPG1RDf7WlBReHSKs3GEuVNGnt/IfR7bsI2upqYVKmYlY7D/cThXusEI1ZgFICIoAS
	Zu885VfkYGDX2kSMPB7zXfdAq268o/lrQr9OnLrWQgSaXjrrRMRS7ahPW9mqyAn/TMXlh5sLyr3cu
	sTFy9mEfRhmZm5PldCB4Ii3XrysaEryZmkhMCrsnbT2+RkCDbviEU/MF6zAGvWqdWaCdl+ioHFcB8
	ss/jhagjkpAnDZX67MhQpgg+I68pDE7LgKPDHNRI6PlsczSW5wJGpJzYWTgOnUa1BYCUh7sDCuT3w
	jDho6D7Q==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXCA-00000002Qd7-2gnl;
	Fri, 18 Dec 2026 12:36:22 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xeXC6-00000002Qbv-0AiE
	for linux-phy@lists.infradead.org;
	Fri, 18 Dec 2026 12:36:21 +0000
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIBg6rp173561
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:36:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=; b=XgLd9kspTgp+B6xO
	fFz92Nde02KXfw7FQ2UcnyYwqnxOna+bpPzH/FQbj1A7RtMmFKPhWkixO6J7PeFW
	Es2X0TQS+2bqCPGaLqQhjv4Cmg8rJt8LqHGEzznPfCOEK5+/Xbiiz4pe4ymIxfZf
	EYmdKIqpb7WtJiZrAaibBii1rPLpzfW9X+pLSN3kyG5fenZBGJHtjjFejPolZ2Po
	xfPQQjadnrQlSoEHeYfbHDAL59fIpzD/E93u88DOiaExfkUqZaW3wwYhTcs4mY3c
	53iQt/9tpEEkDF1bNw7EciITmhkrf2tdKciv1736SAvK8Y8T7b/2HtmvlxGts/Ev
	5bOakA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90vsv0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 12:36:17 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b505a2bb1cso1778982a91.2
        for <linux-phy@lists.infradead.org>; Fri, 18 Dec 2026 04:36:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797597377; x=1798202177; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=XSPTC/1Sf59VCN0r5YSIMf0Q7gwNg24joE6+DdaRwZ5R0TeIxzms+nqWxLzfoQaRjD
         c3A5eZGpYTSOSLOJlCPo+CitkJHK1gK4dCzegd1lPtqWBNIfl1GBjcpqfWUAEisjXuYn
         Nud0JoMNAjPqVwVowPlVlpPmgzMbLb/khm68Z8g/A3ei1b0dTaS/dzxkdJDgyLWvW6Pd
         y9xZAmTA0hwY3W7bvBhhAjEJiVoSDV+A8to1bOHCIAoCCPWCz4GMukatrAO6ou3/+kS5
         w+Thb5TdIBAnZpB32kMvwBkDqOv1BUpZloikjiaujlot8JUj6h5NQc8HmLLGbNW3yZuZ
         mtYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797597377; x=1798202177;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rUeOkPtktgWZllNODze8M6byIvMsptPSkoYUu4kSSgU=;
        b=oy9bcCfWbljuC6gTIvvAB6kdqIqGg5TP9tYratqGdgvOYsTgmsg/7uUVerOJD3WZjD
         QVDD4SKHqaD2xinY0GWh4Kz5GEsNhxTBOiC9u/l3z4LBa9aNJiL6JsVnGDEJYw3YYEMr
         8T8E5eaqxx6n+9qrtyJfr3yA0bGy7SS2FXwn6uY1NGIb8vA4zWWKj7rU5seo58BqMOuX
         qyRttHCQcQZ0anc95J+qbnSVs9Mrr6ZnKC0LuDx9pXaoQdFE/5VEVL30kCC7n9IwIuTn
         KTGyU0HFZOnf6diUoNN+g9fGWMSQN45/pJblgkot+5/kOjFafrLzgjM7pPL5qMFYD7+R
         zAeg==
X-Forwarded-Encrypted: i=1; AL+hErHQbopVrx9Fyqh39GSYvkbr/83NszdKPsp8U9std317Fmq4aqZx0IwARAI5ExlAkHhOiI9/bgj2pKc=@lists.infradead.org
X-Gm-Message-State: AB4q+uH6IJ/EO94I/EZH7820u0vCF4sYNs1Ho4hZRjZGCTwzSYPuH8TV
	Wy2XBhX+JRaRUrj8MJUqb7IyeNI5+cgVk1PC2V30BR7B7CKdkJJoNH/vR7c7wZSD/PuKU8K8Q1p
	g8k1GrBrebMsX060dTnfto4z0WMMoy5dNdcbwqBQFakvhMKX3TvVESNotLp/WDqDSv6sT
X-Gm-Gg: AZFdTZfZ9wSWw+ObDf747fz+/RRHmiqky++oiCfXyCQIoqvmIgvR1HqkIY5SBiYAWEh
	BdHwnrPllzPKjqn1S05iWJNwCfb5zoqFzPznl7yIalD1MdgYtFzFBs+UomFV18pXA7P8Zf1rlRk
	GrnzLBC44MKh7JwiixjNn/6QtUp7FoV2hO3beIRZxNuOjKfVBso4KGT453ti0ITeKTTcIVj9PtH
	65vgK/bVmqrA+6COyX9xnUCzz4ZbGZah8WqZCVtolxvZa5Cf/px9oDKlXHlLgWqTLLPW/GYpJqm
	uXTkASgh9yo3hYVHFJBXu1MO1BSBd7x/6YN7tUGTOBALrv/qey0N845lBBz8zFOZ0UhKhoN8Op4
	hOmv77WnnIcg9wIYEBG8dVFRnDUy8cxB+Hlox/3BYN535R5CyC5+yOUIsPn+nKS78qrQCyV/HyN
	ccbTZY1kvj1Tg=
X-Received: by 2002:a17:90b:48d0:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b9701fbfdamr3525426a91.23.1797597376748;
        Fri, 18 Dec 2026 04:36:16 -0800 (PST)
X-Received: by 2002:a17:90b:48d0:b0:3b4:393:452a with SMTP id 98e67ed59e1d1-3b9701fbfdamr3525384a91.23.1797597376140;
        Fri, 18 Dec 2026 04:36:16 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9351d78dfsm21599067a91.5.2026.12.18.04.36.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 04:36:15 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 18:05:38 +0530
Subject: [PATCH v6 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261218-nord-drv-dt-v6-3-ee40272a9c80@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797597341; l=1033;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=97GWNP4IQ7JtTDZlSHIiENcj1pqRVEarHw2QvPKT/b4=;
 b=vWZ0NdCD4rhYu1UVY7bJSMcJQHwT3IuVq+xs8xoP9oBp1u6NZ8OkUki0j3ubH25BPL/g3SlD6
 x1FUp4cOHhBD/OItgCgyoxLc4eEM7SKb1f9y9uB62jSGpi6BRM6aLxV
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: 5KqxG76EseuBGjMPgKSO4kLFiKEaZrCY
X-Proofpoint-GUID: 5KqxG76EseuBGjMPgKSO4kLFiKEaZrCY
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX3gK0GjbetuGx
 a0/WlnczXV1JsNE7gYqkRQdkQKFrz6Y5/taeeqNBevp5UI1wadCdTs6YrquwVl8GevAU05Cfi/l
 lQZQxyCk2hhFa8/UJv7tVI7FdtTVUkGhrQRnI5pW1MLCTvw/9kTt6x6B9eGp5CoMZKB2PNIoTeW
 z6vVnc8f6zz31ncN28jOkXXnfZpbGEB/4N/Sb3Dvd3mCuhvvSuohcednJb+uBhJAl0dO3L+w0SS
 KCm3TvbTx+b2pQe0OfUvTWEsFc7zcfbsA0mJQc3w3D4/sJpucfIkStYnaw4v8YQBQ9hoUgdrHOn
 jONOijlBe+II3dqIJm0P7RyYU99ix5OMtt8Oo3m7yEyscGmGOBoynVrA2+lzLYbdkm91sLSUOTB
 WjZJsTjAbBtZnkEhhf0T7ggjb5PMdOeRbEZnPjVU+wXsFoYdH6W87K9Q3L0aQHztO1Mb/l4VHw9
 tnFzgxUfhXdAkOeiddw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA1MCBTYWx0ZWRfX+K+zwUcwajoD
 OPaEWgCRv/4A9zPsONvSc0MBSe99848lgFw3M0B7CoZosIbcjo9ahK/WbATWYXFRk1TZ/ZXG3J4
 4fn7EloQVuC7vNgspcBLHoSoPVo0gVY=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b2528c1 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180050
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261218_043618_853541_72F8EA26 
X-CRM114-Status: GOOD (  10.41  )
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

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added additional DSPP blocks
 - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INTF_5
 - Added one more DP

Acked-by: Rob Herring (Arm) <robh@kernel.org>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml b/Documentation/devicetree/bindings/display/msm/qcom,sm8650-dpu.yaml
index fc19bedfbc0a..a77d3b887fa6 100644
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
