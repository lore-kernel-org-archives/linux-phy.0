Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AC6D606A32E
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 10:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=gS3j3PGI;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=iRwqMQOj;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=j8TGEfhH;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g3sTMZs3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rCC5BOWjpHDaoBQ4AUkuqCHrC/esO1lghDZY8hQ1YKM=; b=gS3j3PGIMLgBldY0uFyW9RscWu
	d+4Y6vmrOUTbAvzdWtNaF3ZK8P1cl8b1UUSNTeDDP18w4ujEVJqnbH6d0gEryMu6CMD+2VvoNR7JQ
	IzOGYlqFYHbI4cU5tZevSX5PTE8GH/0prm/q0mSFP3nxck0ZqxDzOCUnWyq9B1LK4XcWPSI+CQy5P
	oHddUMes/vy/KIp1G9HNM5MMv4odboAkW8TPDtnWlgENI+ONvUYqNPikZc5GOSss860Gofdg/YNdi
	6MCxtp8MUlubeWfgaRn9f0xqU1bnMr5d44RRHo2aYBW32xZwo1EED/TcQJE5QcaYyZ1Dy1GMN99H/
	4QYptuFQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyGc-00000000Usn-0fg8;
	Fri, 11 Dec 2026 10:54:22 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyGa-00000000UsZ-2qIk
	for linux-phy@bombadil.infradead.org;
	Fri, 11 Dec 2026 10:54:20 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=iRwqMQOjaaMxxtZ+SSXh3sm5rt
	4gtG+P43TnbLZj11BzXXIBOEwjeJ3GwXzkaY8voO/xRu8Wz4KcKa0itd0ZMpDjq/vlZl14jHm4TeX
	dwoXAi1boB+nMFMxgd+L2VBo9rfIFFiJZ/OkUFpKp37AC2oFVP/7XyZ0cYfInRPfAvgvChjOnoLu1
	qLw/pqBu9DFzJAh8BGSbjP2/jORhdRLX09HzhD8o+Ktw2xSb6Kr2/Zt96YVKTxICJc31K7+AowNW2
	Zsys4/TSbM1Ra7OQDtfIoz9AXzvKjrccjVmEfcq7dYugsH37+SK7/aC5WGncDJlaVgiPQo1culPK9
	u729o7lA==;
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyGX-00000002YPp-2SDy
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 10:54:19 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pRNG3405957
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:54:12 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=j8TGEfhHSoSP+VaW
	sBJ/e1LvzumQkMMunICGovhsmINh2aL/UXLgGarFoK55WMGQYpESA8EHR/1VyAX2
	M9XHx5CICorNILmT8eAIW4+6eZhKrcYBlRjbvfqsi18OcVVHWqKTkicX/kvOig68
	dJB5EXrsnOn3Q6Xot77tqEkVVlwX//ui5giUDP0czF1XwQlZxkhSZYn7dbP6E8eI
	642Zngmos7FGROth+hgW8/RiC0GsWooZt62B9CQJgS8o/RvxuHpDNBp+hG9t9hYY
	CFX7gfWt3vlTzpHJb/jyQe/8g/Y5H9poh2SA1/UIpNrUTepeGNrYhkrOY3Hvfw4R
	4vTxqA==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg5xba6jj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:54:11 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdd97f89731so411236a12.1
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 02:54:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986451; x=1797591251; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=g3sTMZs39n3BU9bDTNsusli5eryVfImGLEJofpcNaDAI2mkD2MuT9qnuqCSyD+3Ln4
         gmeJTdlbVjcsYtEO292i7NFEOwy3RUkEeT3nsVrSxR3+S8+DT26hmOUf6oz9vNn+qKzC
         HI2bYky43WXxaT/GKp+/5RlfioeHeGnGXO5fTetJYna3VsjSVrEZkmb402cYCwXTXyzX
         i6OGA+d2f2KT58tjCeRIQcVUnkv2KQ6FqchWYY91satBCAMFIDz1kJLef9KS9vsKtYK8
         j1Zoo/6gjUjfBYDTUURddEoPCC/QbaetVMzFKI5X2Ag399mEagOdBI6gMoXdt98vzfbH
         bxrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986451; x=1797591251;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=F8aEFzhW0lvDdNn0ahrxIIe+96+zHdz4wjlTfQlnTu50fOHKigyM+FNif5JSqrugW+
         Zv0RGgOI5F0pToLy6BhzwsZQu5kw+kg6eYz+Ot8x7GDY4SbrrMB3+KdujffDG1zlV9iR
         4RTyrghqi+Y3ZYxnmC1zT7FzOciFwY09cUcf0z/wiFLccKLF22uS4UbQgxmixfkK52yM
         1mwKUzPpFPgW3p/uBVdPGtUJju6c+BNgj+cXnJ7ezBqnIBMdyRjqhsKSq/+lJztfNFeS
         bWQuBbMwy1zvUtzVBxrSNZV8Ax8/NLQ+0D+VxAll7Mad3thAJEhxz6idW3dOnwM6R3JY
         hF4g==
X-Forwarded-Encrypted: i=1; AL+hErEbBKGjE6h+bY4hq5j6Cq0K0Jgngbaffsf5yDiWLv8I1WpHX5wt4r7AvGPcOQP1n19dIr47llcEO1s=@lists.infradead.org
X-Gm-Message-State: AB4q+uED3aE3DLt8Or3zBh/qf0tfBWAilM9HXicxxrLdyjs088MUjI7t
	GmZ/BZIaot/+w//AcjS4ituAZyQd3b4ZNlroFt1kWyRRsHzuHjImjUn36doIE/pa5vQ16EigtP6
	SVeNFUiVi4BJSxJx9KeHG4aDLcE/4Ou6COM9qSjXZwnCe2lajUvu79Tndb6r1VUxnTcFw
X-Gm-Gg: AZFdTZe+GyhAo08U2lha53nBIoI/Ju9dgix6A+X/gwo4T31oWi1riD2V1b4lPuc02FT
	yWasNkvM5TTx5G5188xpTxpyXT/YE4uJmk4t22rQTyoUHWLjPqt6ldVFmZ/x1SNrgp2dYzlLkEv
	wPRdmssnft6fD0A8qHYS7j1Hh7xK48ZbpJb6yhsSgpwhxEIFOFr+sJ9v1tijevQmuawVcpHdunW
	7eSM3OcNQqtDsThcx0guoaqzdTCIY9ppmQBTNxm2vYF+3L2nZXD5o9MA9sWi6BltGU5AlIXyEq2
	0MjCfuWbLKKOEzBuBgEYoEsuqY+AS0RJ/kqi1asMjnpnsLgPgtaW88wHf00nXGmI+hwgCCAWEaw
	zUOz+g7wo1zDYmTiB9kQsqnPP7cPXLuJ02JG/FBnQ5pvK5Z5wHVvquTIWF88bN1V1NJWdN4bNEv
	Y=
X-Received: by 2002:a17:90b:2248:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b8c2fbfe2dmr736081a91.25.1796986451148;
        Fri, 11 Dec 2026 02:54:11 -0800 (PST)
X-Received: by 2002:a17:90b:2248:b0:3a0:d82b:237b with SMTP id 98e67ed59e1d1-3b8c2fbfe2dmr736058a91.25.1796986450676;
        Fri, 11 Dec 2026 02:54:10 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:10 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:45 +0530
Subject: [PATCH v5 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-nord-drv-dt-v5-1-e33a86730caa@oss.qualcomm.com>
References: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
In-Reply-To: <20261211-nord-drv-dt-v5-0-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=wyHN32OxiJFW9qc2FhCg9yD0JZVS04cib3/J63OZDhCC8f8ViFp8dKNqExh481k4+ypzJppT5
 VMO5JOG/RzBAcL8T2QIJ7nt1hG2LVWrqVobf4s3sEV7N4NHriJGV0oP
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-ORIG-GUID: g1HAzbW-9O-L44ABOS__JI68XjFnwGRX
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX1Huw26QJuoiz
 ZZjhF/cdrRTz+HxBx5eYFKfsgtHUZLV+Cx2Lp0XsUckIY2LCR6TBhyeqH5ky0I1eAHJsJt5JCuT
 XWKFfv0tId2VC0uTY8XCfvBp4i4fwDfurcrhjWvFBOaC+7yUniNUqeJAvW2dZ879R/GWxIAQKBv
 yNkMlHP+9itdVgvpML38ykbjA9oe01LJVj0F6SK8lFQ2+RLwLPkDydR8Xg9F55rXDri8dhjcM+2
 cWVyBs2riadTPOLSeMmUnOHJkuqju4muYXlnnhO7m8dmzfS3kvhXstL8HrjnaxSLD6CAZyeIw+0
 vxfCneavxedfQ+VSmIbRsO/MVpIZKLoaT8PBg29UTa+jaQQlDa1fK2yvXlU0mCcN3+JwBvdUhdd
 BWQ5Dz6U1EElNQBv4D88ZjVuwXRvnLo+VdQ5IPX9Ob4LxbDvzccvB8DRksCteDpVCst41B4oiV1
 t+8ZRxn6B1bCsEsKa1g==
X-Proofpoint-GUID: g1HAzbW-9O-L44ABOS__JI68XjFnwGRX
X-Authority-Analysis: v=2.4 cv=LLPz05W9 c=1 sm=1 tr=0 ts=6b1bd654 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfXx6NoJePbyZXO
 wFsJH6KOP4hafv2m4KQDGsR3SDgJk3Qe05aVeQFP+0LalnzgYuwnI2iY5ayzxem6bF3mK/h5Ood
 SwtkXzRd99Yn9gjGLVVGdMtdmDYudyY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 adultscore=0 malwarescore=0 suspectscore=0
 priorityscore=1501 phishscore=0 impostorscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_105417_989028_07630CBE 
X-CRM114-Status: GOOD (  11.48  )
X-Spam-Score: -0.9 (/)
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

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord relocates several PHY/QSERDES registers relative to existing
SoCs, so it cannot reuse an existing compatible. Add qcom,nord-dp-phy
to the compatible list. Nord also needs a dedicated ref clock besides
aux and cfg_ahb, so add it to the allOf condition that requires
three clocks (aux, cfg_ahb, ref).

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
index 0bf8bf4f66ac..0ff07ddcb76f 100644
--- a/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/qcom,edp-phy.yaml
@@ -19,6 +19,7 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-dp-phy
+          - qcom,nord-dp-phy
           - qcom,sa8775p-edp-phy
           - qcom,sc7280-edp-phy
           - qcom,sc8180x-edp-phy
@@ -74,6 +75,7 @@ allOf:
         compatible:
           enum:
             - qcom,glymur-dp-phy
+            - qcom,nord-dp-phy
             - qcom,sa8775p-edp-phy
             - qcom,x1e80100-dp-phy
     then:

-- 
2.34.1


-- 
linux-phy mailing list
linux-phy@lists.infradead.org
https://lists.infradead.org/mailman/listinfo/linux-phy
