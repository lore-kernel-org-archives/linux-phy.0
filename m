Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D1E1606A333
	for <linux-phy@archiver.kernel.org>; Thu,  3 Dec 2026 10:36:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=l3upUpR/;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SaLkgfsp;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=I9NfCSC5
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=rCC5BOWjpHDaoBQ4AUkuqCHrC/esO1lghDZY8hQ1YKM=; b=l3upUpR/9ltMk8AIIgh4E3oKRJ
	JDEW1m6DaRteZxWJB1xrYAHHDioaJNzOwK1SRuY7wE6V2V9p8UVNh4+w9fTES6yRA8ejMYMzim7SZ
	q+wW2+ECQfSK4RgfOirknFzvJ+jdWcenOIHmX6nZ9AQeNX/F0RoZQVmmv+LMfuOYI5zB8Ru3lvgwn
	j1nBkeO4cg4NXhPXxY0rv8LOpv0yHIxlw+GAMChJgQX31WOYbF3dG7RkxyNM6s+IUyg34LPtPO1vr
	T8kWkJdSbaNviL6A9Bf8MvHwNEUQXp0X386f+JZ6Hi21Svf7BHsVSGqqiBPN/qUPi9ifcxS58DBAw
	o3UE3vOA==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4BI-0000000EBeK-0mUk;
	Thu, 03 Dec 2026 10:36:52 +0000
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xZ4BE-0000000EBdE-2etA
	for linux-phy@lists.infradead.org;
	Thu, 03 Dec 2026 10:36:50 +0000
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3AG1Oc3603416
	for <linux-phy@lists.infradead.org>; Thu, 3 Dec 2026 10:36:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=; b=SaLkgfspDARs8Cyf
	oT5Pf1hbM5cFRwm6I6ReZqw4fo0S0k+sWf1c27aZ7Gbz8pRESn+6jLuRVwbxiPqf
	N/Y9V4r5oWbHvv8iEr1sZvKmQxItpn707y1WpIBE8RIF2EQFLj8ioAAOrOlF9djB
	k5ia1s1XZHIHTJ9dto+5TQw60gJDIvSn8jMItI/YyhbxUgUchiVmhq1bMbXQ1HH7
	geupBWOMwJYEnvxZMT4RK/j8aFrtn9IJw8KACfDQEr9Xe/IxcUV4UjME3AycC4jK
	QynthzpdgwZBJIbfqlW8QGKj7GH19SRExXIcjVgCYkHCUoNs/J/1g8Dp9bLD9wqX
	PYPHrg==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c98rdk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 10:36:48 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-cdec55db650so3919703a12.0
        for <linux-phy@lists.infradead.org>; Thu, 03 Dec 2026 02:36:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796294208; x=1796899008; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=I9NfCSC5Qjq1joSkKvoF/lgza3F4VJRV1YgsfWdP3CPkkaBVLJi23pHEJ8BK7QimOs
         7Oe54TMlrQKi7q8b1gHPYpysUjczC/2qBJIBYq87oIHzuAkTsSuWIEVbu0dLAbTrBWV5
         /x9sbaYPUuHrqY9fshQBocLxH7/A2cRkqsAvpWpraClfsoK6j1kyQMkQpdWAaeVknqaK
         0lj0mDAIlgLLsLTGhzLlXeU02CEggDZuGeMsd94ad1+xLAeiJZBfUldBUoJTjLkdRdA3
         LFb0Jqm1X43f+yZ8JvQc8zMPxZ1ZHQqDDmDSQ0qrAwwgCMJfX3asKm9jBfGnCMiAjGPp
         QjRQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796294208; x=1796899008;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1w0FWR5wWQFDU0ye3GVQmTCZT/x5MR8HdbR0B68w3LY=;
        b=x50PF6l0PFFaAUJY9WQnfxOh9QTOO9u0RWkFnbkT7oVgbeVKGC6p+/es7aHgF57A2g
         winmkHRDensMCX3x804gZm09VRABCtuybWu8HkJbI+UKHpovXYweIjr8DwNlAcg6eJxE
         wAQ9494R4KbfcNvyXVPBuhhlPJ/qPqk1WsLghHcef8+5pfqYYtUJMduntLjB2odc86Sy
         m+nLsxxt2tETHHIh58BEQurvGX/oEittHKth+XSbkV25LWKqmVtMZnqgxgvmF8BvZuex
         9QGC7GW02/EvxhpG9f77KIljtptu/2gsbrBCdThXs8gkvaCqIDk/rfpz+HOWRc9K+Cf/
         53Lw==
X-Forwarded-Encrypted: i=1; AL+hErF1wdkRDYplqeXXqpD3m8pQWRMngwudsP2dW9nyNEAtlr9lKdRwd+5dvyNxCd1T2ODk5GwM98wr9eE=@lists.infradead.org
X-Gm-Message-State: APuU4Z/npZhOmuiWhDxK6ff7QGdNE4VIYNWCOfM/nGyEYjaQni6J9CQZ
	dOznva5e+Y0UM7KxGJCnkckHoqFJkh6iccTdmnijQe7FQZ92cdlhyIQZezV60RCRGQLGq97Ru/6
	Jz8IWan2uasvEfjZYWuYRjqnz5kUvA6l15Ss5hkWq+QoPdruaADT8fC/SmgrUAWjajKia
X-Gm-Gg: AZFdTZffVOSR+1KvplKhNzw6hmG71/oiGdYWdcvGrHM71ZC3uzlQAd8C0iYWjVWPSUU
	PSxhzuAr7EQ/RkoTewAUbAZHepVZJVkUjqREfC4Dm236IqMubRnC4KANqiuE5iMRzsvRypA82cW
	rR4fLddF8pDl8JTmXht5G1BjgedoBhvLzBS0jn55T6Cgz0s5dbIUpcxfcSONVYeMM+Qz+kZhyoU
	QkLKD0RdVGDy8+LWkTsUPafg6vlOR+B2FTYRFwi/4wDRII14VNIOv/Y0qzN0KRs5Ntipkx6qAnp
	YNj452WapbRCbJPHJBeFPuXHkHoiLMPU3PveV7FpNy49kFdALpaAGPNLi+Itej75hTXcllk0e/A
	lScbgZbQ+fGNvNKtlWSZTfo8MH4hH1lSiOJzexnZ417prAvTOmk/AbT4inU2Bxp/S32rv4UE1Uz
	1i
X-Received: by 2002:a05:6a20:a109:b0:3f9:7db7:7358 with SMTP id adf61e73a8af0-4014b65a870mr46356548637.38.1796294207591;
        Thu, 03 Dec 2026 02:36:47 -0800 (PST)
X-Received: by 2002:a05:6a20:a109:b0:3f9:7db7:7358 with SMTP id adf61e73a8af0-4014b65a870mr46356530637.38.1796294207135;
        Thu, 03 Dec 2026 02:36:47 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872951febsm23361403b3a.14.2026.12.03.02.36.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 02:36:46 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Thu, 03 Dec 2026 16:06:11 +0530
Subject: [PATCH v4 01/10] dt-bindings: phy: qcom,edp-phy: Add DP PHY
 compatible for Nord
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261203-nord-drv-dt-v4-1-a899d23af07a@oss.qualcomm.com>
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
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16-dev-d5d98
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796294189; l=1366;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=htFubjaJPIibVGGK/b3gnFKqJhVT4tGAGnQz5T8JsPY=;
 b=chBWV14x1wI58GsAiStYfuLAg5oq0xOFqbId69uS3mSXfW66MKiXMU7HJMkGdk7g2ahNyRVIb
 T0grncM5qfICeiB+N+5uNEPc5nMZQs/MGbbBimZVx8ltREEOGMV+rzD
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b114640 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=kfPMoZk3nD7OVdbVor8A:9 a=QEXdDO2ut3YA:10
 a=_Vgx9l1VpLgwpw_dHYaR:22
X-Proofpoint-ORIG-GUID: IObNi9l926jy3TschOdXE3jzu0EY9Nly
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXyJOJQzVLOuRb
 uoWpRlVOkepa7jfLSQyas/mhQUhL0WZbBUcbaaU2z5MMZK1rjI94tN/a9fk9H8NkJp/dy5X6nfN
 gU5YU1sUJbETYV9aGCOPc57o4X4dEOb48UB783GOVW2+cDbDGwxhYmKhuWZVpNXEBPw+F9/4oln
 ZSw598WuC1GymwKZYJWOwhd14KRPYzhD0FRbmGKcSmzFDU0fpnaZefeVWhT9FfMu5wAQSysy0He
 ubcaRGNdPEX6PeH7DNJkoGaJ5Qdkzjqn6YVksVZEKWHhb6cLINi2D4/CeudvbKE8437X+cTDMgw
 reU5AMJFlP/s8k4jrzN+iU5r8EKOwjLhjfiEqtL0+l4tsSOS50PHIb5dsacguh/hx6+2AZlMvqZ
 h8A/U9f8WHHwqfNJ/VkoLL+BdVwK6aYPPWBDvq3ERHzVVUmNd+jYV/57aUsLJCMsmmEWbyImHSK
 6hBHqitXB6BPW8wi2QA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA0MiBTYWx0ZWRfXw9RdmBNcrxEO
 AXDxP9qvwrde/EQWMfQjUEZQZ8Q80IGRTegXb7/sUUFo6YI0nWhTZ2FChqGcA0IXjIOnt49DxYy
 MkteV7DdVSGFXWy9r79ZsnVZi3z/JXQ=
X-Proofpoint-GUID: IObNi9l926jy3TschOdXE3jzu0EY9Nly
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
X-CRM114-CacheID: sfid-20261203_023649_334749_2D9BBED0 
X-CRM114-Status: GOOD (  11.14  )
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
