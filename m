Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C843606A322
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 10:37:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=u86JowS5;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QdxrF85s;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=SKMvwvs3
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=CA/ekeTaL2nzhPXGhZjR2VMc0/llXBkch4W8FmjdJpc=; b=u86JowS5nedxjTk/QAUYH1xv02
	cP5z1DKa5jx87oyrKqJ8m2yGYTBOuZPRvRXdHFj+9Pk3gVGwElhpDXj8V3zqcQEvR9ysIts+APmPN
	TlS1Q2uvQ0v3povQyzYqdT/3eWOyJZHM43P4MsfAAkvx4epdYgGxFhXKqFZoq8od97/D6nH4QX76f
	Jh+AW3UYaBAWqWMwwIbGpnW8Rnghqvp8g+n9GZHNrq8fU09nn35cQhpGGq+jQp0Hwx5AQEKWv+aBb
	gIurb2q3gYn1f1xSW8hXKzkTzASwC4pf6FJiIPBq6LYsVNeFRnhrFV+oUSFAA5rfFfUxOW+qH4v9I
	1VFeOhwQ==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4BS-0000000EBgw-10p6;
	Thu, 03 Dec 2026 10:37:02 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4BN-0000000EBfG-2Bvy
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 10:37:01 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG4eO3603550
	for <linux-phy@lists.infradead.org>; Thu, 3 Dec 2026 10:36:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=; b=QdxrF85sXxP/ANeE
	rKMCx+62k3+O+jwhrv3wD3YmGIwm229FctXwykqqvHYY2sx6oYQzW+v2tmMf+zAM
	UkwHo5GOsX0wPrx2+gDa6w6J6flVx4GdYe8xLa8mTV32Fp3x5gPBtLfpGlNN6Jlu
	2qzYOTpdJsSkSZDEzd81Vy4P2pszRQtxtDqK03DLJNygWVqII7/h/FAArC0SGDD+
	jzHM4TQBph6HZsMaFeHJL8pzlmeQQBAfHafYP9pKaRZMP7fX26QAxgudGWoVNb7C
	HdmZbJTX47jjYZcGafvp+WegUR1Ss+wFXNAbvXBYUXMXVs/ewKLef9pvs+IfyIWM
	S+ONrA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c98rey-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 10:36:56 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-cde6bb2c56dso7661362a12.0
        for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 02:36:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294216; x=1796899016; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=;
        b=SKMvwvs3obwhbTRACpaI3Rka/1zVSzdSCaZ3Deek7eXu6iGM1+4KpyjNlpk9nlT+BH
         Wrau86PqWWzIp0npgu9T4zktywzu/dl59ttHQyHpZkX1LZZp9WlAxiIukb6mHlW0YkWM
         h/1nOrGahE8kSYf+u60w3fbj/wlkHDr6h11VfsKTpx3IKqUFrMAc062kz9X4+h0udL9E
         ASUVQ2HjufVrnhFiNaZN97GBj6919twwIbaQkJYDI7b3P8pgftsIBozBtcs35ZoA9EKr
         NKTDgpGTvy7E7wMbQeBrnuV69jv/CBoAqCfSE/A0iwwXMOGxlcfcpOdxvXlr/QUbypd0
         WIWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294216; x=1796899016;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wxmbv859QlUkZ2hNyXj+/fTcvcAf0WWcoLhssMvn1rQ=;
        b=Dr2DAahJp/C64iGaMoXa0u72dm1YbABOW1hkeFNtQnw03rWr3mMb++MATrap5TurwK
         yJqcuiyNieQEDOSWpp57l64hB4x0V5MBPtyau0oIUGTuJfuo/VMnV2GyCr4noWnWElpw
         rZwTONgSp4HmvGI5WVuthkuS762SINqBwIT1I7n9/Ax+ypcrchU2t3B0EVTGt2QjV/Zw
         eyy+j+YXhGBPwO20s82BObSw020l09fFn+vUH8qATo+Bv70RvQWx2KWop2IGpxLGoasp
         amPNbYIwdeGPmB9sOcgioj0EfCKRFQHQ34Y/dU16vtPLVS6irSdBqEZeocmCf1p6DgDT
         bA0A==
X-Forwarded-Encrypted: i=1; AL+hErFiYAl2axeym5dcUNrwsfj6hg2QfUkrW2zzNkGV1Jr0CfogAvTJaCcJ5r1ueBf4aaTgDhUVwqkaA4Y=@lists.infradead.org
X-Gm-Message-State: APuU4Z9O7jorgM2Eln6X3X9WrXi2cADec+rTSehoW0YQI56nAev1dc/r
	gO6eSxjguzjbssgVEXL7IkkjXD608V3v/g1SmlMlJwby+clU1SeJGdmTGyUsB65NnhMN0ctiHuR
	JZMvm+kFfF9AqVtOIxlD3zhfGcHYXIDuTj+cZ/A+qyOshbxoXbZkesK777Ccoy82FqYRo
X-Gm-Gg: AZFdTZcR9KPy6lKhV4esCx9jZLHVNUjZv09faee5yRtN3vsOdzbGz+PXGQHGd53feJn
	0LEnNuQQiEwASRhadmWC21+JMPPqk0Pib+LSH8ZT1clFAwiiOrNw+wBy0TBxfCz8TJ3x8gp22LQ
	afGVMFvEmestgFJE7T5H4fqlaWi7gYqjrqemkCiFN5h9lDxBNTkmWu1d4Byc8diVHjm+EmgNyvc
	tPx9KV/zQ1xiwsYBC/cE//zpgTej7V9jEN3V0iHP5mumVgVd7uS25xX4fQ9zyopYj7d2UCWp6SX
	+tL4TsSVKzsO70kbdC+qIGTyRTG9CLRvkA2vh0XQr7Tmq6MTy1vOtO6Qk6woEPi1fp9eMFK86Z0
	Ft7gCC6f6IoMUYRmeO52C9VNHlAd9BrgAGnW3d2v2axFXdpOBCkHYe+bxNjDkOD6MEICAgLxdHb
	PR
X-Received: by 2002:a05:6a21:7484:b0:3fa:a265:c974 with SMTP id adf61e73a8af0-4014d1593c7mr44458314637.35.1796294216097;
        Thu, 03 Dec 2026 02:36:56 -0800 (PST)
X-Received: by 2002:a05:6a21:7484:b0:3fa:a265:c974 with SMTP id adf61e73a8af0-4014d1593c7mr44458300637.35.1796294215619;
        Thu, 03 Dec 2026 02:36:55 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.36.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:36:55 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:12 +0530
Subject: [PATCH v4 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-nord-drv-dt-v4-2-a899d23af07a@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=896;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=qoLsula9OU7Li8/jIy5V+B+v5ScALXuGDHJ4z/HtcXc=;
 b=pM53Sl4/EnUPqHG5GnurTqah0qz1RJPhPAvoYQqdZhBWhwyacNbSa2Zf12wpWMbeXIN9qQAWk
 hl8Ju9z4j/YAPnSlBDqcx3uEUc85cdiWWeeorfj1BaxTff8jsYCnIPl
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b114648 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: cgQTvzgcPxuSQgvfq-6mY3VjNuI3KoZi
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX3ETP1SmZF66x
 BUUKxMpOX4nij3Rqh0O5oGZPmH3dF9E8FddnOv8kHBbfVxpqmBrXQgdAd5ILg/FSoy005Z/VC5u
 24jiZiGl4iEqXkFP0Tg1AinU7JjMwepuGM7jkh8mSXDtrpM9hwnbdYxUpHzcvXqSPIIVS2dUMGV
 JMn7AKGXPQyyjPV9U8E7L11CWc5RLzPooVPsOzEktaTWevZ26CO6Gv2MNqdUYeKS4h1ImNvOQO1
 Zkc5M1S021zUG5JQGgm3u8fLdJO0PFi8u8y5uV7/xaqABGRnBzyoFOUDv5eBx6Aq4S+lZYg1Sty
 62pCfiMmHncVtbtnB8WaZ2EFKV6knHlU0znsZsT9AgpuyJeL4k1makXvQGdLZf0Ksu3Vup0BCh0
 arhKnLFMHeEXYKKX1+l9VObH/+9A/9H4rs3vZ9pg9ea19Q5w04aJ4mt9iv3gRAw3hfHIIteccp0
 EPCTbTc+fT6BkcH1b4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfX/iERNXWrJAvR
 8qRoEKx2fRlimFgBnazoTTEQ77L0piTBfZcoRD0DZ2RGXBeeB3BuRwtSL8jLRgqDN9rlgn6wYg2
 nXQBo3PEVAMvKzE+1/AsBBLAhCb1dXw=
X-Proofpoint-GUID: cgQTvzgcPxuSQgvfq-6mY3VjNuI3KoZi
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-02_07,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030042
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261203_023657_580579_E8084CF3 
X-CRM114-Status: GOOD (  10.90  )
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

From: Mahadevan P <mahadevan.p@oss.qualcomm.com>

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/display/msm/dp-controller.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/display/msm/dp-controller.yaml b/Documentation/devicetree/bindings/display/msm/dp-controller.yaml
index 094a6383bb77..703971a506be 100644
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
