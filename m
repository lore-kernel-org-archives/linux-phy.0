Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AB7D606A334
	for <linux-phy@archiver.kernel.org>; Fri, 11 Dec 2026 10:54:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=lists.infradead.org header.i=@lists.infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=lLTRj2nB;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=desiato.20200630 header.b=incsEOPD;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lvBUZDR6;
	dkim=neutral header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=CGWQcAt7
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.infradead.org; s=bombadil.20210309; h=Sender:
	Content-Transfer-Encoding:Content-Type:List-Subscribe:List-Help:List-Post:
	List-Archive:List-Unsubscribe:List-Id:Cc:To:In-Reply-To:References:Message-Id
	:MIME-Version:Subject:Date:From:Reply-To:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=K1AqydOg435KypHQsnROnJAX/QU0aGhP75H/EUU/k5A=; b=lLTRj2nBpSPyhpJOE1GXlrEmdf
	wYp+12XxzQCv53zZZ733zeScDHvrEYl7K3CKDEHSz5kZc3YONxrIXevZg1MoJsE70Yg9C6+xqSul2
	NmMJ1JsYjZYktrlU0nG57X410ul5dwAdfCXq8zvWCPr95KyABgcQZAogU/dIpYOt5uQbh4rQWvQSl
	+QPr4UrVELSTzcLPVISV18TcOMzQi5/fopalCbMvmTXvZVCnqZA6/Bp5BtHeH5vVJg2tZJhKDr3xl
	ph1YWrJiwelDjgQ7efQwXKyaPtFTWSQZqJSxESVWMYjQuV38FfkdquaCB8a9JFUTSqO895TGN1c3s
	OWRZtDGw==;
Received: from localhost ([::1] helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtp (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyGh-00000000Uu8-13En;
	Fri, 11 Dec 2026 10:54:27 +0000
Received: from desiato.infradead.org ([2001:8b0:10b:1:d65d:64ff:fe57:4e05])
	by bombadil.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyGg-00000000Utp-1NDd
	for linux-phy@bombadil.infradead.org;
	Fri, 11 Dec 2026 10:54:26 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=desiato.20200630; h=Cc:To:In-Reply-To:References:
	Message-Id:Content-Transfer-Encoding:Content-Type:MIME-Version:Subject:Date:
	From:Sender:Reply-To:Content-ID:Content-Description;
	bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=; b=incsEOPDypRUVqksrFal8Npu04
	psS+iw78w/6PK9sNu+yNQzOJYX5EVU+vBiChsukdY7Om2QMq7BPm8qA+1ARMDnIqXBixP6+MnAbNC
	h6hO5qqbM3AvencktppMg09T/YDd1TcIhG5zFBC+wpFI/XFribCyqrb60s71M491P6bS8ObcajrXa
	fDoHGvHqrN56RDsc2c7AhQW5h3dA+Gtylwqv5xBXBSLcTTzUpHiPt9WXr4WB/AV3/GBY9rO3NQoDE
	mPMHl7Jcn5yx1OwL+IF5uJpDjAJSXfU3i1237xIDPvykvBy3tzLpi1hR+czIjYJKDbo+Qczt+pX0B
	p+tDMRWQ==;
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
	by desiato.infradead.org with esmtps (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbyGc-00000002YQk-3s3p
	for linux-phy@lists.infradead.org;
	Fri, 11 Dec 2026 10:54:24 +0000
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pSVH2956576
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:54:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=; b=lvBUZDR6BsABdDcz
	J1SyYvX/PLvzVltTbMWPdQ9HX12Ksb5deQjC+f7iKi1vm+7k8ERKxycDlM8yZEws
	6hyssXkJjf0nuRhg2Ss5uVRYTyemhaJI0UlAfknp3w9ZMfaPbMJ78qxiMXamT8tQ
	nO1kzKsQDtB6BSjMdMZiwyreFn8R02Dnm0Ye1uDWVtEgFYDEFhTq+HkKRAhoCen0
	kv7pdeM0Sm7Wab1sFkNVQREdLB7u/h7anIW5pQWYBpaeSvqUz8P91zp9KZ1GUYDV
	3Jqq2kGBv+KqtiSsz9+WH9LlAXnbo/XqgVcDzvt1QiF/WVdMiU56DAQAi+UHCYdB
	D0Y2Fg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw2ns1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 10:54:20 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b890462b83so860487a91.3
        for <linux-phy@lists.infradead.org>; Fri, 11 Dec 2026 02:54:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796986459; x=1797591259; darn=lists.infradead.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=;
        b=CGWQcAt713nLDisC/aG03KIMJ6fqyhx1+QduVwbyDJQmYU6mNzdjILkqsKjvgDh6uC
         v3RgIvA8frdarD/xpJXX9plrbhA0lKR8ZKCbcY1/97sthhLTwNeLn9fP/QVzE1A5ccHj
         D4wIc0lC0pbZT1rNMbZsNc53eLFdwWVR+oJJYTsopsc9v+iR1gcPCCT02BU50iwZwtXO
         bEtGJTeRoT1eaiCO9z7mgUgxB/e3rptlNF/BKmEg4+LcQOY+N948ul3i6CTdGAk9kkJV
         tD4LsscLZXNHDZk9SHPIDK+Rrm6p+rDOzDmOQ4wlOr+idjn0tu6Qi6tynZWkedR9qs0f
         37Ow==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796986459; x=1797591259;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=45Ml/MKYhVD+Ym8utvg5HtT/QDOHVYMJKUm8fbKbufw=;
        b=QAjgtfKGG5+/3xWwKmqmou0xxb6KIv8TpKTU9kMRWQp/bzRt7fNuZN3edBeMHyuV7y
         MsMZSh31Usq1aWNF6fz28R74h3RaxdQTqtCL3fb28g0F7trG64pxvnAzGcuc3wmJuwkK
         VGeZl1aMmninI8q0brEXRxNwzCIvFOmwBoBWyay4orwP2TkxhKqel9fwDOqq2ucJx9XK
         a/Y380GuIdAhNS5Pxr1cfGfkIIRxeaJo5A1UM+tUIOSslYLShr+05gRGr75kUQ9ifdvv
         pNZOEQtqzQ2O14ejFgRe5jpDSV8wbJxrLCKOoO+Q2ngHT2GfDopB0fxy916JqJFXnj4R
         GFDg==
X-Forwarded-Encrypted: i=1; AL+hErHIQ0BvuJRI4MMvUchPoRz+4fJtH2FTmZmAO3PrFQRX4z50cK8PY4e3Dyf1gO7oG3oTEwn+SxI8Hac=@lists.infradead.org
X-Gm-Message-State: AB4q+uGIsD9XPxxKY+khBRMhhLIABw6KBEMBqLfqlkjXXGpvCJSlcY3R
	YTquFVJazBjNOG3A18HPYjWqoxkDxr4gzuuMoQqyWYC9OLVAVYxAxYZAWnkwXda0wuSpDUF7eUU
	9x05bVmAUqgSOZXevBMxWsWp9mfJCwd3ewRuXnqFUb5scfsN+l3HbZWZBbHCujhlmY+E6
X-Gm-Gg: AZFdTZf5ErHXjr+HOSYQ/ZoiGdPrvpM3MphuwWHeLhVUsgXESjUux0BTMZCss0lXDCk
	PUHPy/bizoyBCcoNHh23+MBJUWzEIoRcsGTb13xMoJRw4AdqkFhR8wZ1j5GnEVrpz0Hz1iTaThl
	88GEoUyr1KKWDFQSLaTWJMohhQ6r//mnjOljqB1CZ6T5YYrV88xg1x+HFRC9j0kARhF4rVAim1Y
	By+KRojnd1cwH/03iNFNDmyw0vXr1Jsw4WD60cRoK5y2+u3PcMRq/fnjAWrT/XrzSI5SnWyIB0V
	1j7iKxBYI8FhJm5nDbdBQzdFVuT6bslDUaMkWqzJh2DkiflFE0J+j8reefo0mhaEdPEZAYG9wwn
	MPuJqqfbkk1nY/tbnsssq2z16qXKm6VlxCEfsqfJ9Kr2c7EqN0/cz1IfmIi4VGBeyjvUK9+vj+r
	4=
X-Received: by 2002:a17:90a:e7c2:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b8ba856d17mr2094651a91.49.1796986459483;
        Fri, 11 Dec 2026 02:54:19 -0800 (PST)
X-Received: by 2002:a17:90a:e7c2:b0:3b5:aa21:c5e2 with SMTP id 98e67ed59e1d1-3b8ba856d17mr2094614a91.49.1796986459035;
        Fri, 11 Dec 2026 02:54:19 -0800 (PST)
Received: from hu-naala-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4d8c3csm3079962a91.10.2026.12.11.02.54.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:54:18 -0800 (PST)
From: Nabige Aala <nabige.aala@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:23:46 +0530
Subject: [PATCH v5 02/10] dt-bindings: display: msm: dp-controller:
 Document Nord DisplayPort Controller
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Message-Id: <20261211-nord-drv-dt-v5-2-e33a86730caa@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796986433; l=966;
 i=nabige.aala@oss.qualcomm.com; s=20260520; h=from:subject:message-id;
 bh=rP3NUFIqjFeO+Gf4WIzn9Gx0TXF3uLkB3pDS6a52/FY=;
 b=/Pz18z1Ea+nXMf2jrW3Wp5hKTP7yrTQLci6kgcPzmYpIm8Wa+t3c5Rfgcg1gZ2lJZiw+8NXyh
 sOeU2EZ8DVSDyAOmx4vzJisCOmjdbw/AlIZTGm4GMUrA0fRisThwNH+
X-Developer-Key: i=nabige.aala@oss.qualcomm.com; a=ed25519;
 pk=PYHJom8sPos1IGkrbCCsWiE7XTBQrQZd9jzAo051tgw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX5vr+VCkA/B4P
 ywQkNKOmwjn9RDFN+OSITwRdQVUIcO/wSBIDBPr4wH/kNmQvZ4AvRR/w+iVIa9XHVZUB02MWURQ
 Ej2wB8R2cCkEGzJzmDa9hHsP6ApM9h6JY1ddjsNx3ZfMzZl37lwi3WZfa+xnc+OPmUYhvVvFpL+
 WIlQb8fHyKKrvSljAsm/2MHQvOEC+4PRViyl7RpwtXRQsczc4BmqC+/zer+SsN3zNaq0A4IuBuI
 0sloC+/2jqfXFwCHO5Ga/W9UT03oAq0IVm86vxn2/LX2NAV3oSwDiSp0odiUdjaZSenw0fhqBGX
 FmCwz6Qop4veHEF1jI3qCCoUXYnn7qw5vjb7VAMvsnhfhOnRSme4XErNkURBDnYHJBW0FJLgtVS
 2I4vFumimxGWFDwq7qrByFCsr6QVMjKMt9t0rpxnGFtwrqTlPN5Vtq8GGqyvZ3qGH8yEJoofy9q
 7x1xwxzISbxQut5fTfw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bd65c cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=lCWEfuFUYIIHy-HYLagA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-ORIG-GUID: KUyDfaii7pnfoWlSuEkxkzKETt-jLHlg
X-Proofpoint-GUID: KUyDfaii7pnfoWlSuEkxkzKETt-jLHlg
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MyBTYWx0ZWRfX4NdtM6KNNVjr
 +lXWtIE9nlu9eTFpkyTayIMHW8kzgE5EkCbduYK91LNV7gXxkjtWPfJlZPbo6Thgw2zxeQqx6ev
 gCIzlF+v25MEWd4ZTihGMBdtzfYRsrc=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110043
X-CRM114-Version: 20100106-BlameMichelson ( TRE 0.9.0 (BSD) ) MR-646709E3 
X-CRM114-CacheID: sfid-20261211_105423_257958_61C9EF71 
X-CRM114-Status: GOOD (  11.26  )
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

Nord's DP controller is compatible with SA8775P in terms of register
layout and clocks. Add qcom,nord-dp to the sa8775p-dp fallback group.

Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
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
