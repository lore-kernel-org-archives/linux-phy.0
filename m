Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86D30606A31A
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 10:54:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Rvdmefkq;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=ce8zY/Kc;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XblhKLnR;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PTQslWs2
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=0jj6voVLkH8nj/9eKWSWmU/nRa/L5pLKL71zgue9MMc=; b=RvdmefkqrWvMQeWPyIsY9VI0SI
	BsW1aUIlfIgqw3DqRix0tGHau7nxScWNmSYeZcTY9cHYAwvCpE4VnYjUcEl0RGVKxPNolNTeLKvgP
	RL4e8yGHF547afuuEX2yZzf9Y0sYXl7itSABgKsCcibMdK+/CUdKTAdXAzFi9JZ7FSblMcS0IQsDt
	Jc+qRU+UR83k/E+yhob8WRwIQXWi1ClUzRyZ8iyYfh50rJQROxnD73VQMM8HAXcsvSlqkSXVnEtIc
	xvOevn0vSe69jftaFP47zcSoFyd6pKZgCf53XxQhUfiKs05GbE4EnmHtaSOvEF8Vpx0vlNt6fMP49
	AFuXSUrQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyGo-00000000UvN-1EjY;
	Fri, 11 Dec 2026 10:54:34 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyGn-00000000Uuy-2kJ7
	for linux-phy@bombadil.infradead.org;
	Fri, 11 Dec 2026 10:54:33 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=; b=ce8zY/KcrIxF2/CXWPHGszjDCI
	O5WLR+lxZd7eXl14hgTZsOofMsDQkxaEIYmnpYnFDfFwFNEArpWOVIhGCvrAbfz70q2jMjttHZ6Uf
	mReCDq4EvzWhVqSOQdoyatBD/mF3+ilV6oQyew6nBVSx4whJ3jjzAN+xNT/6/OTkHQNQCnBJLbcCg
	AtPdL8LPxWa5qxBIdEhpar9AAjex1j2KQQiasuIoKeiRrfF34Ogd/YeltAfr/vVqM0++SB754JoW0
	1bpnP4utCErd9HuNxvLVBCradAslqwmJNz3hqnfxl+Xac8MMWOJXfLjwHsWZEBsQCERmnrm4Lo710
	s7VsbVOw==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyGk-00000002YS8-2KZt
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 10:54:32 +0000
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pUfJ3513016
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:54:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=; b=XblhKLnR5F6J36g4
	yD/17u1ptuNOivGfpbCAALiLVbRpRPoroDXmTLKwjiWAQg+/Hop5Voh/Vixna/Bw
	8YWuUhCLhK1OrHClcNqhltiU7k45Z9kGpw6IbXnNHtphljRtmXUY0Y1sNr/w+hC5
	ppFQULbakayvwzNqU8fY+jl8DA99QlQMBqzvgXYL5nMEl/utyNFltrbi/db9dWir
	J7DuARLRnFYWSx8vYERnLqhxLgH5P14IXujHyXRsxElY33ffEBmzZu/ImdJVa3sQ
	lfbxnZHJUocyIE9DikFrCrNgH9Ih5jHzS0EY2dHAlCJGN1ZKYCz6RA0av3LiSGXa
	jp1zIw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg2hdaxw1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:54:28 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40e7f4fa2so1192997a91.2
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 02:54:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986467; x=1797591267; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=;
        b=PTQslWs2fldxlqSl5ptsC+hRLNAAbQPVTmFf2slIPcsxGtzUAwibX9LXaEFAF1C8ZI
         m6/AHtmy4IM7FM55+wB2qrnm44RivG00qORxyjqTNLBy5HhzG29mOJOSaZD77wnJUr8/
         ZPYMaW2K6PPpm6PBQynUA4nHMHkwNqX+NmWKPAt9+3aX0Lgs7hghRJbytkstS8jKgCiP
         +bSo2iTd6uapZvf0mS0SAsVxhDrJp3LUglFBNO54MUeZIXitHQyfK61uhw8amqaZ1Kjd
         wSiv1ztcIAOWSJ3oWinQ4Ls2s0EKExyuDTyTzBQgbV7e/wlSzj9wrbXA9mJ+4YSUVUSP
         zbNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986467; x=1797591267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9Te0mIITrE2nxRAgGhOD0nyZO+lP1z6RqhdxAMrbouw=;
        b=P9xFRQUmRO+2AqFVNKn7S7EcSRM6bnflEL7ixQo319P56SGVEPpvwsW0tZvyDXcPnf
         oFyTJxK+rUQlttOspwWmmscWZs1cbY0I12uE5l4CRpTLGRaqMGIewWdvVk1RXsI6r03U
         BvCGKSBaKuI+FULxaE2XltW0DT68rYiqtgPj8+Lqu72VU9mA3+td/nM75EYDm8OcIxzF
         rBekpJ6h7erIydd8N9Ry0M0zBcVXpXz3gp1betBg7f1FqofEGwQ8YDFp4PA0wiaa8dct
         sZvhD79VVXX4aspupP2FNkDdrCkRO1XssDvFbBPFUeOig7tf5olcymXQEsxEkRvvxu/q
         xNTA==
X-Forwarded-Encrypted: i=1; AL+hErHZ4mPC790h9UMaUhAbcuHoTprCExwE1w12kULt6qGzskpcsha87K9Y5JBVPmlwUylqiJzjozh73H4=@lists.infradead.org
X-Gm-Message-State: AB4q+uHTCrpKohZzbvOBrBHKlT0VfmN+ysU3pX986s3ilDUKnKfo2woV
	EQT4W7dZ5H93NMBpPUfoIUStl3jlqdo8vPWDaE6z9BPWiYMNXrOtLYQ12WYj0EuNQhcT7zEqwjg
	6x5ArKp6UQy9hRXWUN7AyTkwlO3kRhoMrHNQNzlrP+Xu8KQB3yhiU/jGcP7KORjcwaowb
X-Gm-Gg: AZFdTZdivEfpz6CHSoy0LmYStjpg51rJM5f8DUNAMLGMoJMYqGZJWPGvkfYldNty/hf
	mwy93HLSwCraAMXaEQsOvFRyfhRKUbtUuYDaXCj33pc0X+Xfn1nYm8raISxv714yr48Lx976Bnv
	wY0ZeT0f8s46sNVTolkBTIlNTSo7n/8D2nIvi4IDOUY/VsYB2uf1HQGAA2M1LfOivFu+ga0h71K
	AOxM4HGfmCOT+KoRvgg1Zpe05gR7ud7bVLkRw3bSHDHS3niTNtCVYUatRwwVOGrg55dyhXMK92m
	f3UWL1ooz3oM90krC73iP33wzlVPoRQbL3bkfGbUlXBPHGc7S3xa6FhLDuoN7hgHYFqK9RbFrdi
	P4lmA7zBoiV17MIZfdLTeqweRvVbAuxyCEep5qTLWvMyNZ4XRxbYHgWTOrzCTNrSV23hJm1VSth
	4=
X-Received: by 2002:a17:90b:4d0a:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b8ba8281f0mr1773775a91.44.1796986467605;
        Fri, 11 Dec 2026 02:54:27 -0800 (PST)
X-Received: by 2002:a17:90b:4d0a:b0:3b3:fc1f:a5ba with SMTP id 98e67ed59e1d1-3b8ba8281f0mr1773754a91.44.1796986467151;
        Fri, 11 Dec 2026 02:54:27 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:26 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:47 +0530
Subject: [PATCH v5 03/10] dt-bindings: display/msm: qcom,sm8650-dpu: Add
 Qualcomm Nord Soc
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-nord-drv-dt-v5-3-e33a86730caa@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=1032;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=eO/TJnZ2SIk/YJneXgxGAEfprr0DLuOEP6u+lHuvGFU=;
 b=OlX3DaQkR7kRGIUmvsO4COe8A6tjCgLpPxs+nbJqvU2NFBwbe70NiR3pwBlOcfW0jLiUxVhJy
 smy2jqy2JjjC3mVwX8+xEAlhHmcti6SQL6oUj3LqIoiehmpipnJFUFl
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-GUID: 1JyiedX-2p4pS4GzoULtabb8vkIHPZ_c
X-Authority-Analysis: v=2.4 cv=RYUFmFtv c=1 sm=1 tr=0 ts=6b1bd664 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=N1C_6yC1a-OohJVF11cA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-ORIG-GUID: 1JyiedX-2p4pS4GzoULtabb8vkIHPZ_c
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX9ViVX0diOS+L
 YeGIiCnyxVkyXinr2HFbNtd87zmgif5iLXC1ce2Frl4AdehVZaGd28alGK2XtZpZ52IDcg4rJ+L
 fg6apOs4E1nugK93vY0ayHcY2CyYa72NfjxJ5V7WKErVGYio6vsHt1G+Wi/B1gxFe8sQIycH/V5
 8iIF9FsfNo6t6KnCvntY8jrJL+ND54+ov+leOaqpgocLscM/Xp6cKFOVMECtqnB272cq62zQz/r
 BjkykVJ3NKxeRqRo2dmGWkWGZBfO2xR+/OJcFxOrJqxqO6Y7kvI/7yMqEwC42KZlCIYv/KYzw2z
 yLLkAi5H4gwY9b9IoIAqBf6AfSg/ipbvq8/EDd5Wbjl14mYtMhs4o5pKowTZQYbvxOxUDcVVHpp
 RroaB8N5r1YS5Ra/PuRA1hwydVgaztDO91TNFt4zEsFUfgq+oWP25rX6WynkxJtoXFHtHZkpHX+
 8NqnrTgL9z2vxC6aowQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX/GZx56OEVP1a
 uBzcAPr5yMrCmcKYSwQPoZ+7a0L3BPSQ6hOT5TpnDKZjnRIzSg0JJb4wUoSMQ5MVz0QwbhZWxDi
 p7E9vlbG/D3xvX837hcxuRTbX23nEFs=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 clxscore=1015
 impostorscore=0 adultscore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_105430_873614_04D61FEA 
X-CRM114-Status: GOOD (  10.82  )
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

Add DPU (v12.1) for Qualcomm Nord SoC which has noticeable
differences against SM8750 (v12.0):
 - Added additional DSPP blocks
 - Added INTF_6-INTF_10 and removed INTF_1,INTF_2 and INF_5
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
